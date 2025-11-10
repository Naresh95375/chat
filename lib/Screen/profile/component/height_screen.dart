import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HeightSelectionScreen extends StatelessWidget {
  final String? initialHeight;
  final Function(String) onHeightSelected;

  const HeightSelectionScreen({
    Key? key,
    this.initialHeight,
    required this.onHeightSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<String> heightOptions = [
      '5\'0" (152 cm)',
      '5\'1" (155 cm)',
      '5\'2" (157 cm)',
      '5\'3" (160 cm)',
      '5\'4" (163 cm)',
      '5\'5" (165 cm)',
      '5\'6" (168 cm)',
      '5\'7" (170 cm)',
      '5\'8" (173 cm)',
      '5\'9" (175 cm)',
      '5\'10" (178 cm)',
      '5\'11" (180 cm)',
      '6\'0" (183 cm)',
      '6\'1" (185 cm)',
      '6\'2" (188 cm)',
      '6\'3" (191 cm)',
      '6\'4" (193 cm)',
    ];

    int selectedIndex = heightOptions.indexWhere(
      (height) => height == initialHeight,
    );
    selectedIndex = selectedIndex == -1 ? 8 : selectedIndex;

    // Local variable to track current selection
    String currentSelectedHeight = heightOptions[selectedIndex];

    return CupertinoPageScaffold(
      backgroundColor: Colors.black,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back_ios, size: 20, color: Colors.white),
        ),
        middle: Text(
          'Select Height',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () {
            onHeightSelected(currentSelectedHeight);
            Navigator.pop(context);
          },
          child: Text(
            'Save',
            style: GoogleFonts.poppins(
              color: const Color(0xff9457EB),
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
      child: SafeArea(
        child: _buildHeightPicker(context, heightOptions, selectedIndex, (
          String newHeight,
        ) {
          currentSelectedHeight = newHeight;
        }),
      ),
    );
  }

  Widget _buildHeightPicker(
    BuildContext context,
    List<String> heightOptions,
    int initialIndex,
    Function(String) onSelectionChanged,
  ) {
    return Column(
      children: [
        Expanded(
          child: Align(
            alignment: Alignment.topCenter,
            child: Container(
              height: 300,
              child: CupertinoPicker(
                backgroundColor: Colors.black,
                itemExtent: 50,
                scrollController: FixedExtentScrollController(
                  initialItem: initialIndex,
                ),
                onSelectedItemChanged: (int index) {
                  onSelectionChanged(heightOptions[index]);
                },
                selectionOverlay: CupertinoPickerDefaultSelectionOverlay(
                  background: Colors.transparent,
                ),
                children: heightOptions.map((String height) {
                  return Container(
                    height: 50,
                    alignment: Alignment.center,
                    child: Text(
                      height,
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ),
        const SizedBox(height: 100),
      ],
    );
  }
}
