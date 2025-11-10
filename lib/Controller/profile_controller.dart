import 'package:get/get.dart';

import '../api/api.dart';
import '../model/profile_model.dart';

class ProfileController extends GetxController {
  final ApiService _apiService = ApiService(
    userId: '2', // Replace with actual user ID
    authKey:
        'ef3f608350b95048a811a0537013dfc918f9900eacb7c1f1d3cbeaac88e6c7f0', // Replace with actual auth key
  );

  // Reactive state variables
  var isLoading = false.obs;
  var userProfile = Rxn<UserProfile>();
  var privacySettings = Rxn<PrivacySettings>();
  var userInterests = <Interest>[].obs;
  var userLookingFor = <LookingFor>[].obs;
  var userVibes = <Vibe>[].obs;

  var errorMessage = ''.obs;
  var successMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadProfileData();
  }

  // ============ GET METHODS ============

  /// Load all profile data from server
  Future<void> loadProfileData() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      print('🔄 Loading profile data from server...');

      // Load all data in parallel
      await Future.wait([
        _loadUserProfile(),
        _loadPrivacySettings(),
        _loadInterests(),
        _loadLookingFor(),
        _loadVibes(),
      ]);

      print('✅ Profile data loaded successfully from server');
      successMessage.value = 'Profile loaded successfully';

      // Clear success message after 3 seconds
      Future.delayed(
        const Duration(seconds: 3),
        () => successMessage.value = '',
      );
    } catch (e) {
      errorMessage.value = 'Failed to load profile: $e';
      print('❌ Error loading profile data: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _loadUserProfile() async {
    final response = await _apiService.getMyProfile();
    if (response.status && response.data != null) {
      userProfile.value = response.data;
      print('✅ User profile loaded from server');
    } else {
      throw Exception('Failed to load profile: ${response.message}');
    }
  }

  Future<void> _loadPrivacySettings() async {
    final response = await _apiService.getMyPrivacy();
    if (response.status && response.data != null) {
      privacySettings.value = response.data;
      print('✅ Privacy settings loaded from server');
    }
  }

  Future<void> _loadInterests() async {
    final response = await _apiService.getMyInterests();
    if (response.status && response.data != null) {
      userInterests.assignAll(response.data!);
      print('✅ Interests loaded from server: ${userInterests.length} items');
    }
  }

  Future<void> _loadLookingFor() async {
    final response = await _apiService.getMyLookingFor();
    if (response.status && response.data != null) {
      userLookingFor.assignAll(response.data!);
      print('✅ Looking for loaded from server: ${userLookingFor.length} items');
    }
  }

  Future<void> _loadVibes() async {
    final response = await _apiService.getMyVibes();
    if (response.status && response.data != null) {
      userVibes.assignAll(response.data!);
      print('✅ Vibes loaded from server: ${userVibes.length} items');
    }
  }

  // ============ PUT METHODS ============

  /// Update display name directly on server
  Future<bool> updateDisplayName(String displayName) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      print('🔄 Updating display name on server: $displayName');

      final response = await _apiService.updateProfileBasic(
        displayName: displayName,
      );

      if (response.status && response.data != null) {
        userProfile.value = response.data;
        successMessage.value = 'Display name updated successfully';
        print('✅ Display name updated on server');
        return true;
      } else {
        errorMessage.value =
            'Failed to update display name: ${response.message}';
        return false;
      }
    } catch (e) {
      errorMessage.value = 'Error updating display name: $e';
      return false;
    } finally {
      isLoading.value = false;
      _clearMessagesAfterDelay();
    }
  }

  /// ADD THIS MISSING METHOD: Update birthday directly on server
  Future<bool> updateBirthday(String birthday) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      print('🔄 Updating birthday on server: $birthday');

      final response = await _apiService.updateProfileBasic(birthday: birthday);

      if (response.status && response.data != null) {
        userProfile.value = response.data;
        successMessage.value = 'Birthday updated successfully';
        print('✅ Birthday updated on server');
        return true;
      } else {
        errorMessage.value = 'Failed to update birthday: ${response.message}';
        return false;
      }
    } catch (e) {
      errorMessage.value = 'Error updating birthday: $e';
      return false;
    } finally {
      isLoading.value = false;
      _clearMessagesAfterDelay();
    }
  }

  /// ADD THIS MISSING METHOD: Update pronouns directly on server
  Future<bool> updatePronouns(String pronouns) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      print('🔄 Updating pronouns on server: $pronouns');

      final response = await _apiService.updateProfileBasic(pronouns: pronouns);

      if (response.status && response.data != null) {
        userProfile.value = response.data;
        successMessage.value = 'Pronouns updated successfully';
        print('✅ Pronouns updated on server');
        return true;
      } else {
        errorMessage.value = 'Failed to update pronouns: ${response.message}';
        return false;
      }
    } catch (e) {
      errorMessage.value = 'Error updating pronouns: $e';
      return false;
    } finally {
      isLoading.value = false;
      _clearMessagesAfterDelay();
    }
  }

  /// Update bio directly on server
  Future<bool> updateBio(String bio) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      print('🔄 Updating bio on server');

      final response = await _apiService.updateProfileBio(bio);

      if (response.status && response.data != null) {
        userProfile.value = response.data;
        successMessage.value = 'Bio updated successfully';
        print('✅ Bio updated on server');
        return true;
      } else {
        errorMessage.value = 'Failed to update bio: ${response.message}';
        return false;
      }
    } catch (e) {
      errorMessage.value = 'Error updating bio: $e';
      return false;
    } finally {
      isLoading.value = false;
      _clearMessagesAfterDelay();
    }
  }

  /// Update location directly on server
  Future<bool> updateLocation({
    required String city,
    required String countryCode,
    required double lat,
    required double lng,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      print('🔄 Updating location on server: $city, $countryCode');

      final response = await _apiService.updateLocation(
        city: city,
        countryCode: countryCode,
        lat: lat,
        lng: lng,
      );

      if (response.status && response.data != null) {
        userProfile.value = response.data;
        successMessage.value = 'Location updated successfully';
        print('✅ Location updated on server');
        return true;
      } else {
        errorMessage.value = 'Failed to update location: ${response.message}';
        return false;
      }
    } catch (e) {
      errorMessage.value = 'Error updating location: $e';
      return false;
    } finally {
      isLoading.value = false;
      _clearMessagesAfterDelay();
    }
  }

  /// Update gender identity directly on server
  Future<bool> updateGenderIdentity(int genderIdentityId) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      print('🔄 Updating gender identity on server: $genderIdentityId');

      final response = await _apiService.updateProfileBasic(
        genderIdentityId: genderIdentityId,
      );

      if (response.status && response.data != null) {
        userProfile.value = response.data;
        successMessage.value = 'Gender identity updated successfully';
        print('✅ Gender identity updated on server');
        return true;
      } else {
        errorMessage.value =
            'Failed to update gender identity: ${response.message}';
        return false;
      }
    } catch (e) {
      errorMessage.value = 'Error updating gender identity: $e';
      return false;
    } finally {
      isLoading.value = false;
      _clearMessagesAfterDelay();
    }
  }

  /// Update sexuality directly on server
  Future<bool> updateSexuality(int sexualityId) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      print('🔄 Updating sexuality on server: $sexualityId');

      final response = await _apiService.updateProfileBasic(
        sexualityId: sexualityId,
      );

      if (response.status && response.data != null) {
        userProfile.value = response.data;
        successMessage.value = 'Sexuality updated successfully';
        print('✅ Sexuality updated on server');
        return true;
      } else {
        errorMessage.value = 'Failed to update sexuality: ${response.message}';
        return false;
      }
    } catch (e) {
      errorMessage.value = 'Error updating sexuality: $e';
      return false;
    } finally {
      isLoading.value = false;
      _clearMessagesAfterDelay();
    }
  }

  /// Update romance type directly on server
  Future<bool> updateRomanceType(int romanceTypeId) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      print('🔄 Updating romance type on server: $romanceTypeId');

      final response = await _apiService.updateProfileBasic(
        romanceTypeId: romanceTypeId,
      );

      if (response.status && response.data != null) {
        userProfile.value = response.data;
        successMessage.value = 'Romance type updated successfully';
        print('✅ Romance type updated on server');
        return true;
      } else {
        errorMessage.value =
            'Failed to update romance type: ${response.message}';
        return false;
      }
    } catch (e) {
      errorMessage.value = 'Error updating romance type: $e';
      return false;
    } finally {
      isLoading.value = false;
      _clearMessagesAfterDelay();
    }
  }

  /// Update interests directly on server
  Future<bool> updateInterests(List<int> interestIds) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      print('🔄 Updating interests on server: $interestIds');

      final response = await _apiService.updateInterests(interestIds);

      if (response.status && response.data != null) {
        userInterests.assignAll(response.data!);
        successMessage.value = 'Interests updated successfully';
        print('✅ Interests updated on server');
        return true;
      } else {
        errorMessage.value = 'Failed to update interests: ${response.message}';
        return false;
      }
    } catch (e) {
      errorMessage.value = 'Error updating interests: $e';
      return false;
    } finally {
      isLoading.value = false;
      _clearMessagesAfterDelay();
    }
  }

  /// Update looking for directly on server
  Future<bool> updateLookingFor(List<int> lookingForIds) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      print('🔄 Updating looking for on server: $lookingForIds');

      final response = await _apiService.updateLookingFor(lookingForIds);

      if (response.status && response.data != null) {
        userLookingFor.assignAll(response.data!);
        successMessage.value = 'Looking for updated successfully';
        print('✅ Looking for updated on server');
        return true;
      } else {
        errorMessage.value =
            'Failed to update looking for: ${response.message}';
        return false;
      }
    } catch (e) {
      errorMessage.value = 'Error updating looking for: $e';
      return false;
    } finally {
      isLoading.value = false;
      _clearMessagesAfterDelay();
    }
  }

  /// Update vibes directly on server
  Future<bool> updateVibes(List<int> vibeIds) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      print('🔄 Updating vibes on server: $vibeIds');

      final response = await _apiService.updateVibes(vibeIds);

      if (response.status && response.data != null) {
        userVibes.assignAll(response.data!);
        successMessage.value = 'Vibes updated successfully';
        print('✅ Vibes updated on server');
        return true;
      } else {
        errorMessage.value = 'Failed to update vibes: ${response.message}';
        return false;
      }
    } catch (e) {
      errorMessage.value = 'Error updating vibes: $e';
      return false;
    } finally {
      isLoading.value = false;
      _clearMessagesAfterDelay();
    }
  }

  /// Update privacy settings directly on server

  // ============ HELPER METHODS ============

  void _clearMessagesAfterDelay() {
    Future.delayed(const Duration(seconds: 3), () {
      errorMessage.value = '';
      successMessage.value = '';
    });
  }

  void clearError() {
    errorMessage.value = '';
  }

  void reloadData() {
    loadProfileData();
  }

  // ============ COMPUTED GETTERS ============

  String get displayName => userProfile.value?.displayName ?? 'Not set';
  String get bio => userProfile.value?.bio ?? '';
  String get pronouns => userProfile.value?.pronouns ?? 'Not set';
  String get location => userProfile.value?.city?.isNotEmpty == true
      ? '${userProfile.value!.city}, ${userProfile.value!.countryCode}'
      : 'Not set';
  String get birthday => userProfile.value?.birthday ?? 'Not set';

  int get genderIdentityId => userProfile.value?.genderIdentityId ?? 0;
  int get sexualityId => userProfile.value?.sexualityId ?? 0;
  int get romanceTypeId => userProfile.value?.romanceTypeId ?? 0;

  List<int> get interestIds =>
      userInterests.map((interest) => interest.id).toList();
  List<int> get lookingForIds => userLookingFor.map((item) => item.id).toList();
  List<int> get vibeIds => userVibes.map((vibe) => vibe.id).toList();
}
