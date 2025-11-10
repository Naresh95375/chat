import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_chat_core/flutter_chat_core.dart'
    show
        InMemoryChatController,
        TextMessage,
        ImageMessage,
        AudioMessage,
        VideoMessage,
        User,
        ChatTheme,
        Builders,
        MessageGroupStatus,
        ChatThemeExtensions;
import 'package:flutter_chat_ui/flutter_chat_ui.dart'
    show Chat, Composer, SendButtonVisibilityMode;
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:photo_view/photo_view.dart';
import 'package:record/record.dart';
import 'package:uuid/uuid.dart';
import 'package:video_player/video_player.dart';

class AppColors {
  // Screen/background
  static const Color background = Color(0xFF0B0B0E);

  // Message bubbles
  static const Color sentBubble = Color(0xff9457EB);
  static const Color sentText = Colors.white;
  static const Color receivedBubble = Color(0xFF1A1D24);
  static const Color receivedText = Color(0xFFEDEDED);

  // Slightly lighter surface for chips / minor elements
  static const Color surfaceHigh = Color(0xFF252A33);

  // Composer (input) colors
  static const Color inputFill = Color(0xFF111217);
  static const Color inputText = Colors.white;
  static const Color inputHint = Color(0xFF9AA0A6);
  static const Color sendIcon = Color(0xff9457EB);
  static const Color attachIcon = Color(0xFF8F93A6);

  // Audio recording
  static const Color recordingRed = Color(0xFFFF3B30);
  static const Color waveActive = Color(0xff9457EB);
  static const Color waveInactive = Color(0xFF8F93A6);
}

// Custom Painter Classes for Waveform - Updated for compact layout
class WaveformPainter extends CustomPainter {
  final List<double> waveformData;
  final double progress;
  final Color activeColor;
  final Color inactiveColor;
  final bool isPlaying;

  WaveformPainter({
    required this.waveformData,
    required this.progress,
    required this.activeColor,
    required this.inactiveColor,
    required this.isPlaying,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    final barWidth = 2.0; // Thinner bars for compact layout
    final spacing = 1.5;
    final totalBars = waveformData.length;
    final totalWidth = (barWidth + spacing) * totalBars;
    final startX = (size.width - totalWidth) / 2;

    for (int i = 0; i < totalBars; i++) {
      final x = startX + i * (barWidth + spacing);
      final barHeight = waveformData[i] * size.height;
      final isActive = i / totalBars <= progress;

      paint.color = isActive && isPlaying ? activeColor : inactiveColor;

      // Draw bar with rounded top
      final barRect = Rect.fromLTWH(
        x,
        size.height - barHeight,
        barWidth,
        barHeight,
      );
      final roundedRect = RRect.fromRectAndRadius(
        barRect,
        const Radius.circular(1.0),
      );
      canvas.drawRRect(roundedRect, paint);
    }
  }

  @override
  bool shouldRepaint(covariant WaveformPainter oldDelegate) {
    return oldDelegate.waveformData != waveformData ||
        oldDelegate.progress != progress ||
        oldDelegate.isPlaying != isPlaying;
  }
}

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});
  @override
  ChatScreenState createState() => ChatScreenState();
}

class ChatScreenState extends State<ChatScreen> {
  final _chatController = InMemoryChatController();
  final ImagePicker _imagePicker = ImagePicker();
  final Uuid _uuid = const Uuid();
  final AudioPlayer _audioPlayer = AudioPlayer();

  // Audio recording
  final AudioRecorder _audioRecorder = AudioRecorder();
  bool _isRecording = false;
  bool _isPaused = false;
  String? _currentRecordingPath;
  // Audio recording - Replace these lines in your state variables
  final StreamController<int> _recordingDurationController =
      StreamController<int>.broadcast();
  Stream<int> get _recordingDurationStream =>
      _recordingDurationController.stream;
  int _recordingDurationSeconds = 0;
  Timer? _recordingTimer;

  // Audio playback
  String? _currentlyPlayingAudioId;
  bool _isPlayingAudio = false;
  Duration _audioPosition = Duration.zero;
  Duration _audioDuration = Duration.zero;
  Timer? _audioProgressTimer;

  // Video player controllers and duration storage
  final Map<String, VideoPlayerController> _videoControllers = {};
  final Map<String, Duration> _videoDurations = {};

  // Store waveform data for audio messages
  final Map<String, List<double>> _audioWaveforms = {};

  @override
  void initState() {
    super.initState();
    _addInitialMessages();
    _setupAudioPlayer();
  }

  void _setupAudioPlayer() {
    _audioPlayer.onPlayerStateChanged.listen((state) {
      if (!mounted) return;
      setState(() {
        _isPlayingAudio = state == PlayerState.playing;
      });

      // Handle audio completion
      if (state == PlayerState.completed) {
        if (!mounted) return;
        setState(() {
          _isPlayingAudio = false;
          _audioPosition = Duration.zero;
          _currentlyPlayingAudioId = null;
        });
        _audioProgressTimer?.cancel();
      }
    });

    _audioPlayer.onDurationChanged.listen((duration) {
      if (!mounted) return;
      setState(() {
        _audioDuration = duration;
      });
    });

    _audioPlayer.onPositionChanged.listen((position) {
      if (!mounted) return;
      setState(() {
        _audioPosition = position;
      });
    });
  }

  void _addInitialMessages() {
    _chatController.insertMessage(
      TextMessage(
        id: _uuid.v4(),
        authorId: 'Prince',
        createdAt: DateTime.now().subtract(const Duration(minutes: 5)),
        text: 'Hello! How are you?',
      ),
    );

    _chatController.insertMessage(
      TextMessage(
        id: _uuid.v4(),
        authorId: 'MR D',
        createdAt: DateTime.now().subtract(const Duration(minutes: 4)),
        text: 'I\'m good! How about you?',
      ),
    );

    _chatController.insertMessage(
      TextMessage(
        id: _uuid.v4(),
        authorId: 'Mahi',
        createdAt: DateTime.now().subtract(const Duration(minutes: 3)),
        text: 'I\'m doing great! What are your plans for today?',
      ),
    );
  }

  ChatTheme _buildTheme() {
    final poppins = GoogleFonts.poppins().fontFamily;
    return ChatTheme.dark(fontFamily: poppins)
        .withDarkColors(
          surface: AppColors.background,
          onSurface: AppColors.receivedText,
          primary: AppColors.sendIcon,
          onPrimary: AppColors.sentText,
          surfaceContainer: AppColors.receivedBubble,
          surfaceContainerHigh: AppColors.surfaceHigh,
        )
        .copyWith(shape: const BorderRadius.all(Radius.circular(18)));
  }

  // Message Deletion Methods
  void _deleteMessage(String messageId) async {
    try {
      // Find the message by ID first
      final message = _chatController.messages.firstWhere(
        (msg) => msg.id == messageId,
      );

      // Remove from chat controller using the Message object
      _chatController.removeMessage(message);

      // Clean up associated resources
      _cleanupMessageResources(messageId);

      _showSuccessToast('Message deleted');
    } catch (e) {
      _showErrorToast('Failed to delete message: $e');
    }
  }

  void _cleanupMessageResources(String messageId) {
    // Clean up video controllers
    if (_videoControllers.containsKey(messageId)) {
      _videoControllers[messageId]?.dispose();
      _videoControllers.remove(messageId);
    }

    // Clean up video durations
    _videoDurations.remove(messageId);

    // Clean up audio waveforms
    _audioWaveforms.remove(messageId);

    // Stop audio if currently playing
    if (_currentlyPlayingAudioId == messageId) {
      _stopAudio();
    }
  }

  void _showDeleteDialog(String messageId, bool isSentByMe) {
    // Only allow users to delete their own messages
    if (!isSentByMe) return;

    showDialog(
      context: context, // Make sure you have access to context here
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppColors.surfaceHigh,
          title: Text(
            'Delete Message?',
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          content: Text(
            'This message will be deleted for everyone.',
            style: GoogleFonts.poppins(
              color: AppColors.inputHint,
              fontSize: 14,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'Cancel',
                style: GoogleFonts.poppins(color: AppColors.inputHint),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _deleteMessage(messageId);
              },
              child: Text(
                'Delete',
                style: GoogleFonts.poppins(
                  color: Colors.red,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildMessageWrapper({
    required Widget child,
    required String messageId,
    required bool isSentByMe,
  }) {
    return GestureDetector(
      onLongPress: () {
        _showDeleteDialog(messageId, isSentByMe);
      },
      child: child,
    );
  }

  void _showSuccessToast(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: Colors.black,
      textColor: Colors.white,
      fontSize: 14.0,
    );
  }

  void _onAttachmentTap() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header
                Center(
                  child: Text(
                    'Choose Media',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildOptionButton(
                      icon: Icons.photo_library,
                      title: 'Gallery',
                      onTap: () {
                        Navigator.pop(context);
                        _pickImageFromGallery();
                      },
                    ),
                    _buildOptionButton(
                      icon: Icons.camera_alt,
                      title: 'Camera',
                      onTap: () {
                        Navigator.pop(context);
                        _pickImageFromCamera();
                      },
                    ),
                    _buildOptionButton(
                      icon: Icons.mic,
                      title: 'Audio',
                      onTap: () {
                        Navigator.pop(context);
                        _showAudioRecordingSheet();
                      },
                    ),
                    _buildOptionButton(
                      icon: Icons.videocam,
                      title: 'Video',
                      onTap: () {
                        Navigator.pop(context);
                        _pickVideoFromGallery();
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextMessage(
    BuildContext context,
    TextMessage message,
    int messageIndex, {
    required bool isSentByMe,
    MessageGroupStatus? groupStatus,
  }) {
    return _buildMessageWrapper(
      messageId: message.id,
      isSentByMe: isSentByMe,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        child: Column(
          crossAxisAlignment: isSentByMe
              ? CrossAxisAlignment.end
              : CrossAxisAlignment.start,
          children: [
            // Message bubble container - only wraps the text
            Container(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.7,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                color: isSentByMe
                    ? AppColors.sentBubble
                    : AppColors.receivedBubble,
              ),
              child: Text(
                message.text,
                style: GoogleFonts.poppins(
                  color: isSentByMe
                      ? AppColors.sentText
                      : AppColors.receivedText,
                  fontSize: 15,
                ),
              ),
            ),
            // Time outside the container
            Padding(
              padding: const EdgeInsets.only(top: 4, right: 8, left: 8),
              child: Text(
                DateFormat(
                  'HH:mm',
                ).format(DateTime.now()), // Use actual message time
                style: TextStyle(
                  color: isSentByMe
                      ? AppColors.sentText.withOpacity(0.7)
                      : AppColors.receivedText.withOpacity(0.7),
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionButton({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 55,
            height: 55,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.grey),
            ),
            child: Icon(icon, color: Colors.white, size: 25),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  void _showAudioRecordingSheet() {
    // Start recording immediately without showing bottom sheet
    _startRecording();
  }

  Widget _buildControlButton({
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color.withOpacity(0.2),
          border: Border.all(color: color, width: 2),
        ),
        child: Icon(icon, color: color, size: 30),
      ),
    );
  }

  String _formatDuration(Duration duration) {
    // Show minutes and seconds (MM:SS)
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
    String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
    return "$twoDigitMinutes:$twoDigitSeconds";
  }

  // Generate random waveform data for demonstration
  List<double> _generateWaveformData(Duration duration) {
    final random = Random();
    final barCount = 35; // Slightly fewer bars for compact layout
    final data = List<double>.generate(barCount, (index) {
      // Create more natural waveform with peaks and valleys
      final position = index / barCount;
      final baseHeight = 0.2 + 0.6 * (0.5 + 0.5 * sin(position * 2 * pi));
      final variation = 0.2 * random.nextDouble();
      return (baseHeight + variation).clamp(0.15, 0.85);
    });
    return data;
  }

  // Audio recording methods
  void _startRecording() async {
    try {
      final tempDir = await getTemporaryDirectory();
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final path = '${tempDir.path}/recording_$timestamp.m4a';

      if (await _audioRecorder.hasPermission()) {
        await _audioRecorder.start(
          const RecordConfig(encoder: AudioEncoder.aacLc),
          path: path,
        );

        if (!mounted) return;
        setState(() {
          _isRecording = true;
          _isPaused = false;
          _currentRecordingPath = path;
          _recordingDurationSeconds = 0;
        });

        _startRecordingTimer();
        _showRecordingUI();
      } else {
        _showErrorToast('Microphone permission denied');
      }
    } catch (e) {
      _showErrorToast('Failed to start recording');
    }
  }

  void _showRecordingUI() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => Container(
          height: MediaQuery.of(context).size.height * 0.4,
          decoration: const BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Header
                  Text(
                    _isRecording
                        ? (_isPaused ? 'Recording Paused' : 'Recording...')
                        : 'Record Audio',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Recording duration with StreamBuilder
                  StreamBuilder<int>(
                    stream: _recordingDurationStream,
                    initialData: 0,
                    builder: (context, snapshot) {
                      return Text(
                        _formatDuration(Duration(seconds: snapshot.data ?? 0)),
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.w500,
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 20),

                  // Recording visualization with animated waves - FIXED HEIGHT
                  if (_isRecording)
                    Container(
                      height: 60, // Fixed height to prevent overflow
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.mic,
                                color: AppColors.recordingRed,
                                size: 24,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: StreamBuilder<int>(
                                  stream: _recordingDurationStream,
                                  initialData: 0,
                                  builder: (context, snapshot) {
                                    return _buildWaveAnimation(
                                      snapshot.data ?? 0,
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _isPaused
                                ? 'Paused - Tap resume to continue'
                                : 'Recording in progress...',
                            style: GoogleFonts.poppins(
                              color: AppColors.inputHint,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    Container(
                      height: 60, // Fixed height to match the recording state
                      child: Center(
                        child: Text(
                          'Tap the button to start recording',
                          style: GoogleFonts.poppins(
                            color: AppColors.inputHint,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),

                  const SizedBox(height: 20),

                  // Controls
                  Container(
                    height: 80, // Fixed height for controls
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        if (_isRecording) ...[
                          // Cancel button
                          _buildControlButton(
                            icon: Icons.close,
                            color: Colors.red,
                            onTap: _cancelRecording,
                          ),

                          // Pause/Resume button
                          _buildControlButton(
                            icon: _isPaused ? Icons.play_arrow : Icons.pause,
                            color: Colors.blue,
                            onTap: () {
                              _togglePauseResume();
                              setModalState(() {});
                            },
                          ),

                          // Stop button
                          _buildControlButton(
                            icon: Icons.check,
                            color: Colors.green,
                            onTap: _stopRecording,
                          ),
                        ] else ...[
                          // Start recording button
                          GestureDetector(
                            onTap: _startRecording,
                            child: Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.recordingRed,
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.recordingRed.withOpacity(
                                      0.5,
                                    ),
                                    blurRadius: 15,
                                    spreadRadius: 3,
                                  ),
                                ],
                              ),
                              child: const Icon(
                                Icons.mic,
                                color: Colors.white,
                                size: 35,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWaveAnimation(int duration) {
    // Create animated wave bars based on current time
    final waveCount = 20;
    final activeWaves = (duration % waveCount);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(waveCount, (index) {
        final isActive = index <= activeWaves;
        final height = (index % 4 + 1) * 4.0; // Varying heights for waves

        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(horizontal: 2),
          width: 3,
          height: isActive && !_isPaused ? height : 2,
          decoration: BoxDecoration(
            color: isActive && !_isPaused
                ? AppColors.recordingRed
                : AppColors.waveInactive,
            borderRadius: BorderRadius.circular(2),
          ),
        );
      }),
    );
  }

  void _startRecordingTimer() {
    _recordingTimer?.cancel();
    _recordingTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_isRecording && !_isPaused) {
        setState(() {
          _recordingDurationSeconds++;
        });
        _recordingDurationController.add(_recordingDurationSeconds);
      }
    });
  }

  void _stopRecording() async {
    try {
      final path = await _audioRecorder.stop();
      _recordingTimer?.cancel();
      _recordingDurationController.add(0);

      if (path != null) {
        final audioFile = File(path);
        if (await audioFile.exists()) {
          _sendAudioMessage(
            audioFile,
            Duration(seconds: _recordingDurationSeconds),
          );
        }
      }

      _resetRecordingState();
      if (mounted) {
        Navigator.pop(context); // Close the recording sheet
      }
    } catch (e) {
      _showErrorToast('Failed to stop recording');
    }
  }

  void _cancelRecording() async {
    try {
      await _audioRecorder.stop();
      _recordingTimer?.cancel();
      _recordingDurationController.add(0);

      if (_currentRecordingPath != null) {
        final file = File(_currentRecordingPath!);
        if (await file.exists()) {
          await file.delete();
        }
      }

      _resetRecordingState();
      if (mounted) {
        Navigator.pop(context); // Close the recording sheet
      }
    } catch (e) {
      _showErrorToast('Failed to cancel recording');
    }
  }

  void _togglePauseResume() async {
    try {
      if (_isPaused) {
        await _audioRecorder.resume();
        setState(() {
          _isPaused = false;
        });
      } else {
        await _audioRecorder.pause();
        setState(() {
          _isPaused = true;
        });
      }
    } catch (e) {
      print('Pause/Resume error: $e');
      _showErrorToast('Failed to ${_isPaused ? 'resume' : 'pause'} recording');
    }
  }

  void _resetRecordingState() {
    if (!mounted) return;
    setState(() {
      _isRecording = false;
      _isPaused = false;
      _currentRecordingPath = null;
      _recordingDurationSeconds = 0;
    });
  }

  // Audio playback methods
  void _playAudio(String audioId, String audioPath) async {
    try {
      if (_currentlyPlayingAudioId == audioId) {
        if (_isPlayingAudio) {
          await _audioPlayer.pause();
          setState(() {
            _isPlayingAudio = false;
          });
          _audioProgressTimer?.cancel();
        } else {
          await _audioPlayer.resume();
          setState(() {
            _isPlayingAudio = true;
          });
          _startAudioProgressTimer();
        }
        return;
      }

      if (_currentlyPlayingAudioId != null) {
        await _audioPlayer.stop();
        _audioProgressTimer?.cancel();
      }

      // Play new audio
      await _audioPlayer.play(DeviceFileSource(audioPath));
      setState(() {
        _currentlyPlayingAudioId = audioId;
        _isPlayingAudio = true;
        _audioPosition = Duration.zero;
      });

      _startAudioProgressTimer();
    } catch (e) {
      print('Audio playback error: $e');
      _showErrorToast('Failed to play audio');
    }
  }

  void _startAudioProgressTimer() {
    _audioProgressTimer?.cancel();
    _audioProgressTimer = Timer.periodic(const Duration(milliseconds: 100), (
      timer,
    ) {
      if (!_isPlayingAudio || !mounted) {
        timer.cancel();
      }
    });
  }

  void _stopAudio() async {
    await _audioPlayer.stop();
    if (!mounted) return;
    setState(() {
      _isPlayingAudio = false;
      _currentlyPlayingAudioId = null;
      _audioPosition = Duration.zero;
    });
    _audioProgressTimer?.cancel();
  }

  // Custom Message Builders with Delete Functionality
  Widget _buildAudioMessage(
    BuildContext context,
    AudioMessage message,
    int messageIndex, {
    required bool isSentByMe,
    MessageGroupStatus? groupStatus,
  }) {
    final isPlaying = _currentlyPlayingAudioId == message.id && _isPlayingAudio;
    final progress = _audioDuration.inMilliseconds > 0
        ? _audioPosition.inMilliseconds / _audioDuration.inMilliseconds
        : 0.0;

    // Generate or get waveform data for this message
    if (!_audioWaveforms.containsKey(message.id)) {
      _audioWaveforms[message.id] = _generateWaveformData(
        message.duration ?? const Duration(seconds: 8),
      );
    }
    final waveformData = _audioWaveforms[message.id]!;

    return _buildMessageWrapper(
      messageId: message.id,
      isSentByMe: isSentByMe,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        child: Column(
          crossAxisAlignment: isSentByMe
              ? CrossAxisAlignment.end
              : CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () => _playAudio(message.id, message.source),
              child: Container(
                constraints: BoxConstraints(minWidth: 150, maxWidth: 250),
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: isSentByMe
                      ? AppColors.sentBubble
                      : AppColors.receivedBubble,
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Play/Pause button
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isSentByMe
                            ? Colors.white.withOpacity(0.3)
                            : Colors.black.withOpacity(0.3),
                      ),
                      child: Icon(
                        isPlaying ? Icons.pause : Icons.play_arrow,
                        color: isSentByMe
                            ? Colors.white
                            : AppColors.receivedText,
                        size: 12,
                      ),
                    ),
                    const SizedBox(width: 8),

                    // Waveform visualization
                    Expanded(
                      child: Container(
                        height: 24,
                        child: CustomPaint(
                          painter: WaveformPainter(
                            waveformData: waveformData,
                            progress: progress,
                            activeColor: isSentByMe
                                ? Colors.white
                                : AppColors.sentBubble,
                            inactiveColor: isSentByMe
                                ? Colors.white.withOpacity(0.4)
                                : AppColors.receivedText.withOpacity(0.4),
                            isPlaying: isPlaying,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),

                    // Duration
                    Text(
                      _formatDuration(message.duration ?? Duration.zero),
                      style: TextStyle(
                        color: isSentByMe
                            ? Colors.white
                            : AppColors.receivedText,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 4),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                DateFormat('HH:mm').format(DateTime.now()),
                style: TextStyle(
                  color: isSentByMe
                      ? AppColors.sentText
                      : AppColors.receivedText,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageMessage(
    BuildContext context,
    ImageMessage message,
    int messageIndex, {
    required bool isSentByMe,
    MessageGroupStatus? groupStatus,
  }) {
    return _buildMessageWrapper(
      messageId: message.id,
      isSentByMe: isSentByMe,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),

        child: Column(
          crossAxisAlignment: isSentByMe
              ? CrossAxisAlignment.end
              : CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () {
                    // Open image in full screen
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Scaffold(
                          backgroundColor: Colors.black,
                          appBar: AppBar(
                            backgroundColor: Colors.black,
                            iconTheme: const IconThemeData(color: Colors.white),
                            actions: [
                              IconButton(
                                icon: const Icon(Icons.download),
                                onPressed: () {
                                  // Add download functionality here
                                },
                              ),
                            ],
                          ),
                          body: Center(
                            child: PhotoView(
                              imageProvider: FileImage(File(message.source)),
                              backgroundDecoration: const BoxDecoration(
                                color: Colors.black,
                              ),
                              minScale: PhotoViewComputedScale.contained,
                              maxScale: PhotoViewComputedScale.covered * 2,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Image.file(
                      File(message.source),
                      width: 200,
                      height: 200,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 200,
                          height: 200,
                          color: Colors.grey,
                          child: const Icon(Icons.error, color: Colors.white),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
            // Time display at the end
            const SizedBox(height: 4),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                DateFormat('HH:mm').format(DateTime.now()),
                style: TextStyle(
                  color: isSentByMe
                      ? AppColors.sentText
                      : AppColors.receivedText,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVideoMessage(
    BuildContext context,
    VideoMessage message,
    int messageIndex, {
    required bool isSentByMe,
    MessageGroupStatus? groupStatus,
  }) {
    final controller = _videoControllers[message.id];

    return StatefulBuilder(
      builder: (context, setState) {
        final isPlaying = controller?.value.isPlaying ?? false;
        final isInitialized = controller?.value.isInitialized ?? false;

        // Add listener to update state when video state changes
        void addListener() {
          if (controller != null && mounted) {
            controller.addListener(() {
              if (mounted) {
                setState(() {});
              }
            });
          }
        }

        // Initialize listener when widget builds
        WidgetsBinding.instance.addPostFrameCallback((_) {
          addListener();
        });

        return _buildMessageWrapper(
          messageId: message.id,
          isSentByMe: isSentByMe,
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 4),
            child: Column(
              crossAxisAlignment: isSentByMe
                  ? CrossAxisAlignment.end
                  : CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (controller != null && isInitialized)
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          // Video container
                          GestureDetector(
                            onTap: () {
                              // Open video in full screen when tapping the video
                              _openVideoFullScreen(
                                context,
                                controller,
                                message.source,
                              );
                            },
                            child: Container(
                              width: 250,
                              height: 260,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: Colors.black,
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: AspectRatio(
                                  aspectRatio: controller.value.aspectRatio,
                                  child: VideoPlayer(controller),
                                ),
                              ),
                            ),
                          ),
                          // Play/Pause button for thumbnail - only show when not playing
                          if (!isPlaying)
                            Positioned(
                              child: GestureDetector(
                                onTap: () {
                                  // Toggle play/pause when tapping the play button
                                  if (controller.value.isPlaying) {
                                    controller.pause();
                                  } else {
                                    controller.play();
                                  }
                                  setState(() {});
                                },
                                child: AnimatedOpacity(
                                  duration: const Duration(milliseconds: 200),
                                  opacity: !isPlaying ? 1.0 : 0.0,
                                  child: Container(
                                    width: 60,
                                    height: 60,
                                    decoration: BoxDecoration(
                                      color: Colors.black54,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      Icons.play_arrow,
                                      color: Colors.white,
                                      size: 35,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      )
                    else
                      GestureDetector(
                        onTap: () {
                          // Initialize and open video in full screen
                          _initializeAndOpenVideo(context, message.source);
                        },
                        child: Container(
                          width: 250,
                          height: 250,
                          decoration: BoxDecoration(
                            color: Colors.grey,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.videocam,
                                color: Colors.white,
                                size: 40,
                              ),
                              SizedBox(height: 8),
                              Text(
                                'Video',
                                style: TextStyle(color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
                // Time display at the end
                const SizedBox(height: 4),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text(
                    DateFormat('HH:mm').format(DateTime.now()),
                    style: TextStyle(
                      color: isSentByMe
                          ? AppColors.sentText
                          : AppColors.receivedText,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _pickImageFromGallery() async {
    try {
      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
        maxWidth: 1440,
      );

      if (image != null) {
        _sendImageMessage(File(image.path));
      }
    } catch (e) {
      _showErrorToast('Failed to pick image from gallery');
    }
  }

  Future<void> _pickImageFromCamera() async {
    try {
      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.camera,
        imageQuality: 85,
        maxWidth: 1440,
      );

      if (image != null) {
        _sendImageMessage(File(image.path));
      }
    } catch (e) {
      _showErrorToast('Failed to take photo');
    }
  }

  Future<void> _pickVideoFromGallery() async {
    try {
      final XFile? video = await _imagePicker.pickVideo(
        source: ImageSource.gallery,
        maxDuration: const Duration(minutes: 5),
      );

      if (video != null) {
        _sendVideoMessage(File(video.path));
      }
    } catch (e) {
      _showErrorToast('Failed to pick video');
    }
  }

  // Message sending methods using proper message types
  void _sendImageMessage(File imageFile) {
    final imageMessage = ImageMessage(
      id: _uuid.v4(),
      authorId: 'user1', // This will make it appear on sender's side
      createdAt: DateTime.now().toUtc(),
      source: imageFile.path,
    );

    _chatController.insertMessage(imageMessage);
  }

  void _sendAudioMessage(File audioFile, Duration duration) {
    final audioMessage = AudioMessage(
      id: _uuid.v4(),
      authorId: 'user1', // This will make it appear on sender's side
      createdAt: DateTime.now().toUtc(),
      source: audioFile.path,
      duration: duration,
    );

    _chatController.insertMessage(audioMessage);
  }

  void _sendVideoMessage(File videoFile) async {
    try {
      final videoPlayerController = VideoPlayerController.file(videoFile);
      await videoPlayerController.initialize();
      final duration = videoPlayerController.value.duration;

      final videoMessage = VideoMessage(
        id: _uuid.v4(),
        authorId: 'user1',
        createdAt: DateTime.now().toUtc(),
        source: videoFile.path,
      );

      _chatController.insertMessage(videoMessage);

      // Store controller and duration for later use
      _videoControllers[videoMessage.id] = videoPlayerController;
      _videoDurations[videoMessage.id] = duration;

      // Force a rebuild to show the initialized video
      if (mounted) {
        setState(() {});
      }
    } catch (e) {
      _showErrorToast('Failed to process video');
    }
  }

  void _sendTextMessage(String text) {
    if (text.trim().isEmpty) return;

    final message = TextMessage(
      id: _uuid.v4(),
      authorId: 'user1',
      createdAt: DateTime.now().toUtc(),
      text: text.trim(),
    );
    _chatController.insertMessage(message);
  }

  void _showErrorToast(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: Colors.red,
      textColor: Colors.white,
      fontSize: 14.0,
    );
  }

  Future<void> _openVideoFullScreen(
    BuildContext context,
    VideoPlayerController controller,
    String videoPath,
  ) async {
    // Store the initial playing state
    final wasPlaying = controller.value.isPlaying;

    // Pause the current video if playing
    if (wasPlaying) {
      controller.pause();
    }

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => StatefulBuilder(
          builder: (context, setState) {
            bool isPlaying = controller.value.isPlaying;

            // Add listener for video state changes
            void addListener() {
              controller.addListener(() {
                if (mounted) {
                  setState(() {
                    isPlaying = controller.value.isPlaying;
                  });
                }
              });
            }

            // Initialize listener
            WidgetsBinding.instance.addPostFrameCallback((_) {
              addListener();
            });

            return Scaffold(
              backgroundColor: Colors.black,
              appBar: AppBar(
                backgroundColor: Colors.black,
                iconTheme: const IconThemeData(color: Colors.white),
                elevation: 0,
              ),
              body: GestureDetector(
                onTap: () {
                  // Toggle play/pause when tapping the video
                  if (controller.value.isPlaying) {
                    controller.pause();
                  } else {
                    controller.play();
                  }
                  // Update state immediately
                  setState(() {
                    isPlaying = controller.value.isPlaying;
                  });
                },
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    AspectRatio(
                      aspectRatio: controller.value.aspectRatio,
                      child: VideoPlayer(controller),
                    ),
                    // Play/Pause button - only show when not playing
                    if (!isPlaying)
                      AnimatedOpacity(
                        duration: const Duration(milliseconds: 200),
                        opacity: !isPlaying ? 1.0 : 0.0,
                        child: Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            color: Colors.black54,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.play_arrow,
                            color: Colors.white,
                            size: 40,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );

    // Clean up - if video was playing before fullscreen, resume it
    if (wasPlaying && mounted) {
      controller.play();
    }
  }

  void _initializeAndOpenVideo(BuildContext context, String videoPath) async {
    try {
      final videoController = VideoPlayerController.file(File(videoPath));
      await videoController.initialize();

      // Open video and wait for it to close before disposing
      await _openVideoFullScreen(context, videoController, videoPath);

      // Dispose the controller after returning from fullscreen
      videoController.dispose();
    } catch (e) {
      _showErrorToast('Failed to load video');
    }
  }

  @override
  void dispose() {
    _chatController.dispose();
    _audioRecorder.dispose();
    _audioPlayer.dispose();
    _recordingTimer?.cancel();
    _audioProgressTimer?.cancel();
    _recordingDurationController.close();

    // Dispose all video controllers
    for (final controller in _videoControllers.values) {
      controller.dispose();
    }
    _videoControllers.clear();
    _videoDurations.clear();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = _buildTheme();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios, size: 20),
        ),
        title: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [AppColors.sentBubble, Colors.purple],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.sentBubble.withOpacity(0.5),
                    blurRadius: 8,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: const Icon(Icons.person, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Prince',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  'Online',
                  style: GoogleFonts.poppins(color: Colors.green, fontSize: 12),
                ),
              ],
            ),
          ],
        ),
        centerTitle: false,
        actions: [
          IconButton(
            icon: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.surfaceHigh,
              ),
              child: const Icon(Icons.call, size: 20, color: Colors.white),
            ),
            onPressed: () {},
          ),
          IconButton(
            icon: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.surfaceHigh,
              ),
              child: const Icon(Icons.videocam, size: 20, color: Colors.white),
            ),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Chat(
        theme: theme,
        builders: Builders(
          textMessageBuilder: _buildTextMessage,
          imageMessageBuilder: _buildImageMessage,
          audioMessageBuilder: _buildAudioMessage,
          videoMessageBuilder: _buildVideoMessage,
          composerBuilder: (context) => Composer(
            backgroundColor: AppColors.background,
            inputFillColor: AppColors.inputFill,
            textColor: AppColors.inputText,
            hintColor: AppColors.inputHint,
            attachmentIcon: IconButton(
              icon: Icon(Icons.attach_file, color: AppColors.attachIcon),
              onPressed: _onAttachmentTap,
            ),
            sendIcon: IconButton(
              icon: Icon(Icons.send, color: AppColors.sendIcon),
              onPressed: null,
            ),
            sendButtonVisibilityMode: SendButtonVisibilityMode.hidden,
            inputBorder: const OutlineInputBorder(
              borderSide: BorderSide.none,
              borderRadius: BorderRadius.all(Radius.circular(18)),
            ),
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
            minLines: 1,
            maxLines: 4,
            keyboardAppearance: Brightness.dark,
          ),
        ),
        backgroundColor: AppColors.background,
        chatController: _chatController,
        currentUserId: 'user1',
        onAttachmentTap: _onAttachmentTap,
        onMessageSend: _sendTextMessage,
        resolveUser: (userId) async => User(id: userId),
      ),
    );
  }
}
