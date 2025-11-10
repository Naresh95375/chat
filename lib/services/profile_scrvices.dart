// lib/services/shared_preferences_service.dart
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesService {
  static final SharedPreferencesService _instance =
      SharedPreferencesService._internal();
  factory SharedPreferencesService() => _instance;
  SharedPreferencesService._internal();

  static SharedPreferences? _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    print('✅ SharedPreferences initialized');
  }

  // Save lookup data with timestamp
  Future<void> saveLookupData(
    String key,
    List<Map<String, dynamic>> data,
  ) async {
    if (_prefs == null) await init();

    final jsonData = json.encode(data);
    final timestamp = DateTime.now().millisecondsSinceEpoch.toString();

    await _prefs!.setString('${key}_data', jsonData);
    await _prefs!.setString('${key}_timestamp', timestamp);

    final savedDate = DateTime.now();
    final expiryDate = savedDate.add(const Duration(days: 7));

    print('💾 Saved $key data to SharedPreferences (${data.length} items)');
    print('   📅 Saved on: ${_formatDate(savedDate)}');
    print('   ⏰ Will expire on: ${_formatDate(expiryDate)}');
  }

  // Get lookup data with timestamp check
  Future<List<Map<String, dynamic>>?> getLookupData(
    String key, {
    int daysToExpire = 7,
  }) async {
    if (_prefs == null) await init();

    final dataString = _prefs!.getString('${key}_data');
    final timestampString = _prefs!.getString('${key}_timestamp');

    if (dataString == null || timestampString == null) {
      print('📭 No cached data found for $key');
      return null;
    }

    // Check if data is expired
    final savedTimestamp = int.tryParse(timestampString) ?? 0;
    final savedDate = DateTime.fromMillisecondsSinceEpoch(savedTimestamp);
    final expiryDate = savedDate.add(Duration(days: daysToExpire));
    final now = DateTime.now();

    if (now.isAfter(expiryDate)) {
      print('📭 Cached data for $key has expired');
      print('   💾 Was saved on: ${_formatDate(savedDate)}');
      print('   ⏰ Expired on: ${_formatDate(expiryDate)}');
      await _prefs!.remove('${key}_data');
      await _prefs!.remove('${key}_timestamp');
      return null;
    }

    final daysLeft = expiryDate.difference(now).inDays;
    final hoursLeft = expiryDate.difference(now).inHours % 24;

    print('📂 Using cached data for $key');
    print('   💾 Saved on: ${_formatDate(savedDate)}');
    print('   ⏰ Will expire on: ${_formatDate(expiryDate)}');
    print('   ⏳ Time remaining: $daysLeft days, $hoursLeft hours');

    try {
      final data = json.decode(dataString) as List;
      return data.cast<Map<String, dynamic>>();
    } catch (e) {
      print('❌ Error parsing cached data for $key: $e');
      return null;
    }
  }

  // Get detailed cache info
  Future<Map<String, dynamic>?> getCacheInfo(
    String key, {
    int daysToExpire = 7,
  }) async {
    if (_prefs == null) await init();

    final dataString = _prefs!.getString('${key}_data');
    final timestampString = _prefs!.getString('${key}_timestamp');

    if (dataString == null || timestampString == null) {
      return null;
    }

    final savedTimestamp = int.tryParse(timestampString) ?? 0;
    final savedDate = DateTime.fromMillisecondsSinceEpoch(savedTimestamp);
    final expiryDate = savedDate.add(Duration(days: daysToExpire));
    final now = DateTime.now();
    final isExpired = now.isAfter(expiryDate);
    final timeRemaining = isExpired
        ? Duration.zero
        : expiryDate.difference(now);

    try {
      final data = json.decode(dataString) as List;
      final itemCount = data.length;

      return {
        'key': key,
        'savedDate': savedDate,
        'expiryDate': expiryDate,
        'isExpired': isExpired,
        'timeRemaining': timeRemaining,
        'itemCount': itemCount,
        'daysLeft': timeRemaining.inDays,
        'hoursLeft': timeRemaining.inHours % 24,
      };
    } catch (e) {
      return null;
    }
  }

  // Clear all lookup data
  Future<void> clearAllLookupData() async {
    if (_prefs == null) await init();

    final keys = _prefs!.getKeys();
    for (final key in keys) {
      if (key.endsWith('_data') || key.endsWith('_timestamp')) {
        await _prefs!.remove(key);
      }
    }
    print('🗑️ Cleared all cached lookup data');
  }

  // Check if data exists and is valid
  Future<bool> hasValidLookupData(String key, {int daysToExpire = 7}) async {
    if (_prefs == null) await init();

    final dataString = _prefs!.getString('${key}_data');
    final timestampString = _prefs!.getString('${key}_timestamp');

    if (dataString == null || timestampString == null) {
      return false;
    }

    final savedTimestamp = int.tryParse(timestampString) ?? 0;
    final savedDate = DateTime.fromMillisecondsSinceEpoch(savedTimestamp);
    final expiryDate = savedDate.add(Duration(days: daysToExpire));

    return DateTime.now().isBefore(expiryDate);
  }

  // Format date for display
  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year} ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }
}
