// // lib/controller/lookup_controller.dart
// import 'package:get/get.dart';
//
// import '../api/api.dart';
// import '../model/lookup_model.dart';
// import '../model/profile_model.dart';
// import '../services/profile_scrvices.dart';
//
// class LookupController extends GetxController {
//   final ApiService _apiService = ApiService(
//     userId: '1',
//     authKey: 'ef3f608350b95048a811a0537013dfc918f9900eacb7c1f1d3cbeaac88e6c7f0',
//   );
//
//   final SharedPreferencesService _prefsService = SharedPreferencesService();
//
//   // All lookup data
//   var genderIdentities = <LookupItem>[].obs;
//   var sexualities = <LookupItem>[].obs;
//   var romanceTypes = <LookupItem>[].obs;
//   var lookingForOptions = <LookupItem>[].obs;
//   var interestsOptions = <LookupItem>[].obs;
//   var vibes = <LookupItem>[].obs;
//   var pronounsOptions = <LookupItem>[].obs;
//
//   var isLoading = false.obs;
//   var errorMessage = ''.obs;
//   var usingCachedData = false.obs;
//
//   @override
//   void onInit() {
//     super.onInit();
//     print('🔄 LookupController initialized');
//     loadAllLookupData();
//   }
//
//   Future<void> loadAllLookupData() async {
//     isLoading.value = true;
//     errorMessage.value = '';
//     usingCachedData.value = false;
//
//     print('📥 Loading all lookup data...');
//
//     try {
//       await Future.wait([
//         loadGenderIdentities(),
//         loadSexualities(),
//         loadRomanceTypes(),
//         loadLookingForOptions(),
//         loadInterestsOptions(),
//         loadVibes(),
//         loadPronounsOptions(),
//       ], eagerError: true);
//
//       print('✅ All lookup data loaded successfully!');
//
//       // Print summary
//       printApiCallSummary();
//     } catch (e) {
//       errorMessage.value = 'Failed to load lookup data: $e';
//       print('❌ Error loading lookup data: $e');
//     } finally {
//       isLoading.value = false;
//     }
//   }
//
//   // Generic method to load data with caching
//   Future<void> _loadDataWithCache({
//     required String cacheKey,
//     required Future<ApiResponse<List<LookupItem>>> Function() apiCall,
//     required RxList<LookupItem> targetList,
//     required String dataName,
//   }) async {
//     try {
//       print('🔍 Checking cache for $dataName...');
//
//       // Try to load from cache first
//       final cachedData = await _prefsService.getLookupData(cacheKey);
//       if (cachedData != null) {
//         targetList.value = cachedData
//             .map((item) => LookupItem.fromJson(item))
//             .toList();
//         usingCachedData.value = true;
//         print(
//           '🎯 USING CACHE: Loaded ${targetList.length} $dataName from cache',
//         );
//         print('   🚫 SKIPPED API CALL for $dataName');
//         return;
//       }
//
//       // If no cache, load from API
//       print('🌐 MAKING API CALL for $dataName...');
//       final response = await apiCall();
//       if (response.status) {
//         targetList.value = response.data ?? [];
//
//         // Save to cache
//         final dataToCache = targetList.map((item) => item.toJson()).toList();
//         await _prefsService.saveLookupData(cacheKey, dataToCache);
//
//         print('✅ API SUCCESS: Loaded ${targetList.length} $dataName from API');
//       } else {
//         throw Exception('Failed to load $dataName: ${response.message}');
//       }
//     } catch (e) {
//       print('❌ Error loading $dataName: $e');
//       rethrow;
//     }
//   }
//
//   Future<void> loadPronounsOptions() async {
//     await _loadDataWithCache(
//       cacheKey: 'pronouns_options',
//       apiCall: _apiService.getPronounsOptions,
//       targetList: pronounsOptions,
//       dataName: 'pronouns options',
//     );
//   }
//
//   // Update loadAllLookupData to include pronouns
//
//   Future<void> loadGenderIdentities() async {
//     await _loadDataWithCache(
//       cacheKey: 'gender_identities',
//       apiCall: _apiService.getGenderIdentities,
//       targetList: genderIdentities,
//       dataName: 'gender identities',
//     );
//   }
//
//   Future<void> loadSexualities() async {
//     await _loadDataWithCache(
//       cacheKey: 'sexualities',
//       apiCall: _apiService.getSexualities,
//       targetList: sexualities,
//       dataName: 'sexualities',
//     );
//   }
//
//   Future<void> loadRomanceTypes() async {
//     await _loadDataWithCache(
//       cacheKey: 'romance_types',
//       apiCall: _apiService.getRomanceTypes,
//       targetList: romanceTypes,
//       dataName: 'romance types',
//     );
//   }
//
//   Future<void> loadLookingForOptions() async {
//     await _loadDataWithCache(
//       cacheKey: 'looking_for_options',
//       apiCall: _apiService.getLookingForOptions,
//       targetList: lookingForOptions,
//       dataName: 'looking for options',
//     );
//   }
//
//   Future<void> loadInterestsOptions() async {
//     await _loadDataWithCache(
//       cacheKey: 'interests_options',
//       apiCall: _apiService.getInterestsOptions,
//       targetList: interestsOptions,
//       dataName: 'interests options',
//     );
//   }
//
//   Future<void> loadVibes() async {
//     await _loadDataWithCache(
//       cacheKey: 'vibes',
//       apiCall: _apiService.getVibes,
//       targetList: vibes,
//       dataName: 'vibes',
//     );
//   }
//
//   // Print API call summary
//   void printApiCallSummary() {
//     print('\n📡 API CALL SUMMARY');
//     print('=' * 50);
//
//     final types = [
//       'Gender Identities',
//       'Sexualities',
//       'Romance Types',
//       'Looking For Options',
//       'Interests Options',
//       'Vibes',
//     ];
//
//     int apiCalls = 0;
//     int cacheHits = 0;
//
//     // Count based on usingCachedData flag
//     if (usingCachedData.value) {
//       cacheHits = types.length;
//       apiCalls = 0;
//     } else {
//       cacheHits = 0;
//       apiCalls = types.length;
//     }
//
//     for (final type in types) {
//       if (usingCachedData.value) {
//         print('✅ $type: CACHE HIT (No API call)');
//       } else {
//         print('🌐 $type: API CALL MADE');
//       }
//     }
//
//     print('');
//     print('📊 SUMMARY:');
//     print('   🎯 Cache Hits: $cacheHits');
//     print('   🌐 API Calls: $apiCalls');
//     print('   💰 API Calls Saved: ${types.length - apiCalls}');
//
//     if (apiCalls == 0) {
//       print('   🏆 EXCELLENT: No API calls needed for lookup data!');
//     } else if (apiCalls < types.length) {
//       print('   👍 GOOD: Some API calls saved using cache');
//     } else {
//       print('   ℹ️  INFO: All data loaded from API');
//     }
//     print('=' * 50);
//   }
//
//   // Print cache status with expiration dates
//   Future<void> printCacheStatus() async {
//     final types = [
//       'gender_identities',
//       'sexualities',
//       'romance_types',
//       'looking_for_options',
//       'interests_options',
//       'vibes',
//     ];
//
//     print('\n📊 LOOKUP DATA CACHE STATUS');
//     print('=' * 60);
//
//     for (final type in types) {
//       final cacheInfo = await _prefsService.getCacheInfo(type);
//
//       if (cacheInfo == null) {
//         print('❌ $type: No cached data');
//         continue;
//       }
//
//       final savedDate = cacheInfo['savedDate'] as DateTime;
//       final expiryDate = cacheInfo['expiryDate'] as DateTime;
//       final isExpired = cacheInfo['isExpired'] as bool;
//       final daysLeft = cacheInfo['daysLeft'] as int;
//       final hoursLeft = cacheInfo['hoursLeft'] as int;
//       final itemCount = cacheInfo['itemCount'] as int;
//
//       print('${isExpired ? '❌' : '✅'} $type:');
//       print('   📦 Items: $itemCount');
//       print('   💾 Saved: ${_formatDate(savedDate)}');
//       print('   ⏰ Expires: ${_formatDate(expiryDate)}');
//
//       if (isExpired) {
//         print('   🚫 STATUS: EXPIRED');
//       } else {
//         print(
//           '   ✅ STATUS: Valid ($daysLeft days, $hoursLeft hours remaining)',
//         );
//       }
//       print('');
//     }
//     print('=' * 60);
//   }
//
//   // Force refresh all data (ignore cache)
//   Future<void> forceRefreshAllData() async {
//     print('🔄 Force refreshing all lookup data...');
//
//     // Clear all cached data
//     await _prefsService.clearAllLookupData();
//     usingCachedData.value = false;
//
//     // Reload all data
//     await loadAllLookupData();
//   }
//
//   // Format date for display
//   String _formatDate(DateTime date) {
//     return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year} ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
//   }
//
//   // Helper methods to find items by ID
//   LookupItem? getGenderIdentityById(int? id) {
//     if (id == null) return null;
//     return genderIdentities.firstWhereOrNull((item) => item.id == id);
//   }
//
//   LookupItem? getSexualityById(int? id) {
//     if (id == null) return null;
//     return sexualities.firstWhereOrNull((item) => item.id == id);
//   }
//
//   LookupItem? getRomanceTypeById(int? id) {
//     if (id == null) return null;
//     return romanceTypes.firstWhereOrNull((item) => item.id == id);
//   }
//
//   LookupItem? getLookingForById(int? id) {
//     if (id == null) return null;
//     return lookingForOptions.firstWhereOrNull((item) => item.id == id);
//   }
//
//   LookupItem? getInterestById(int? id) {
//     if (id == null) return null;
//     return interestsOptions.firstWhereOrNull((item) => item.id == id);
//   }
//
//   // Update methods
//   Future<ApiResponse<UserProfile>> updateGenderIdentity(int genderId) async {
//     return await _apiService.updateGenderIdentity(genderId);
//   }
//
//   Future<ApiResponse<UserProfile>> updateSexuality(int sexualityId) async {
//     return await _apiService.updateSexuality(sexualityId);
//   }
//
//   Future<ApiResponse<UserProfile>> updateRomanceType(int romanceTypeId) async {
//     return await _apiService.updateRomanceType(romanceTypeId);
//   }
//
//   Future<ApiResponse<List<LookingFor>>> updateLookingFor(
//     List<int> lookingForIds,
//   ) async {
//     return await _apiService.updateLookingFor(lookingForIds);
//   }
//
//   Future<ApiResponse<List<Vibe>>> updateVibes(List<int> vibeIds) async {
//     return await _apiService.updateVibes(vibeIds);
//   }
// }
