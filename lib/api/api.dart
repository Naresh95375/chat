import 'dart:convert';

import 'package:http/http.dart' as http;

import '../model/profile_model.dart';

class ApiService {
  static const String baseUrl = 'https://linksbundle.me/api/chat/';
  static const int timeoutSeconds = 30;

  final String userId;
  final String authKey;

  ApiService({required this.userId, required this.authKey});

  Map<String, String> get _headers {
    return {
      'X-User-Id': userId,
      'X-Auth-Key': authKey,
      'Content-Type': 'application/json',
    };
  }

  // ============ GET REQUEST ============
  Future<Map<String, dynamic>> _makeGetRequest(String endpoint) async {
    try {
      final uri = Uri.parse('$baseUrl$endpoint');
      print('🚀 GET API Request: $uri');

      final response = await http
          .get(uri, headers: _headers)
          .timeout(const Duration(seconds: timeoutSeconds));

      print('📥 API Response Status: ${response.statusCode}');

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        print('✅ GET Success: $endpoint');
        return jsonResponse;
      } else {
        print('❌ GET Error ${response.statusCode}: ${response.body}');
        throw Exception('HTTP ${response.statusCode}: ${response.body}');
      }
    } catch (e) {
      print('❌ GET Network Error: $e');
      throw Exception('Network error: $e');
    }
  }

  // ============ PUT REQUEST ============
  Future<Map<String, dynamic>> _makePutRequest({
    required String endpoint,
    required Map<String, dynamic> body,
  }) async {
    try {
      final uri = Uri.parse('$baseUrl$endpoint');
      print('🚀 PUT API Request: $uri');
      print('📦 Request Body: ${json.encode(body)}');

      final response = await http
          .put(uri, headers: _headers, body: json.encode(body))
          .timeout(const Duration(seconds: timeoutSeconds));

      print('📥 API Response Status: ${response.statusCode}');
      print('📦 Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        print('✅ PUT Success: $endpoint');
        return jsonResponse;
      } else {
        print('❌ PUT Error ${response.statusCode}: ${response.body}');
        throw Exception('HTTP ${response.statusCode}: ${response.body}');
      }
    } catch (e) {
      print('❌ PUT Network Error: $e');
      throw Exception('Network error: $e');
    }
  }

  // ============ GET PROFILE APIs ============

  /// GET: Get user profile
  Future<ApiResponse<UserProfile>> getMyProfile() async {
    try {
      final response = await _makeGetRequest('GetMyProfile');
      return ApiResponse.fromJson(
        response,
        (data) => UserProfile.fromJson(data),
      );
    } catch (e) {
      return ApiResponse(status: false, message: e.toString());
    }
  }

  /// GET: Get privacy settings
  Future<ApiResponse<PrivacySettings>> getMyPrivacy() async {
    try {
      final response = await _makeGetRequest('GetMyPrivacy');
      return ApiResponse.fromJson(
        response,
        (data) => PrivacySettings.fromJson(data),
      );
    } catch (e) {
      return ApiResponse(status: false, message: e.toString());
    }
  }

  /// GET: Get user interests
  Future<ApiResponse<List<Interest>>> getMyInterests() async {
    try {
      final response = await _makeGetRequest('GetMyInterests');
      return ApiResponse.fromJson(
        response,
        (data) =>
            (data as List).map((item) => Interest.fromJson(item)).toList(),
      );
    } catch (e) {
      return ApiResponse(status: false, message: e.toString());
    }
  }

  /// GET: Get looking for options
  Future<ApiResponse<List<LookingFor>>> getMyLookingFor() async {
    try {
      final response = await _makeGetRequest('GetMyLookingFor');
      return ApiResponse.fromJson(
        response,
        (data) =>
            (data as List).map((item) => LookingFor.fromJson(item)).toList(),
      );
    } catch (e) {
      return ApiResponse(status: false, message: e.toString());
    }
  }

  /// GET: Get user vibes
  Future<ApiResponse<List<Vibe>>> getMyVibes() async {
    try {
      final response = await _makeGetRequest('GetMyVibes');
      return ApiResponse.fromJson(
        response,
        (data) => (data as List).map((item) => Vibe.fromJson(item)).toList(),
      );
    } catch (e) {
      return ApiResponse(status: false, message: e.toString());
    }
  }

  // ============ PUT PROFILE APIs ============

  /// PUT: Update basic profile information
  Future<ApiResponse<UserProfile>> updateProfileBasic({
    String? displayName,
    String? birthday,
    String? pronouns,
    String? countryCode,
    String? city,
    double? lat,
    double? lng,
    int? genderIdentityId,
    int? sexualityId,
    int? romanceTypeId,
  }) async {
    try {
      final body = <String, dynamic>{};

      // Add only provided fields
      if (displayName != null) body['displayName'] = displayName;
      if (birthday != null) body['birthday'] = birthday;
      if (pronouns != null) body['pronouns'] = pronouns;
      if (countryCode != null) body['countryCode'] = countryCode;
      if (city != null) body['city'] = city;
      if (lat != null) body['lat'] = lat;
      if (lng != null) body['lng'] = lng;
      if (genderIdentityId != null) body['genderIdentityId'] = genderIdentityId;
      if (sexualityId != null) body['sexualityId'] = sexualityId;
      if (romanceTypeId != null) body['romanceTypeId'] = romanceTypeId;

      final response = await _makePutRequest(
        endpoint: 'UpdateMyProfileBasic',
        body: body,
      );

      return ApiResponse.fromJson(
        response,
        (data) => UserProfile.fromJson(data),
      );
    } catch (e) {
      return ApiResponse(status: false, message: e.toString());
    }
  }

  /// PUT: Update profile bio
  Future<ApiResponse<UserProfile>> updateProfileBio(String bio) async {
    try {
      final response = await _makePutRequest(
        endpoint: 'UpdateMyProfileBio',
        body: {'bio': bio},
      );

      return ApiResponse.fromJson(
        response,
        (data) => UserProfile.fromJson(data),
      );
    } catch (e) {
      return ApiResponse(status: false, message: e.toString());
    }
  }

  /// PUT: Update location
  Future<ApiResponse<UserProfile>> updateLocation({
    required String city,
    required String countryCode,
    required double lat,
    required double lng,
  }) async {
    try {
      final response = await _makePutRequest(
        endpoint: 'UpdateMyLocation',
        body: {
          'city': city,
          'countryCode': countryCode,
          'lat': lat,
          'lng': lng,
        },
      );

      return ApiResponse.fromJson(
        response,
        (data) => UserProfile.fromJson(data),
      );
    } catch (e) {
      return ApiResponse(status: false, message: e.toString());
    }
  }

  /// PUT: Update interests
  Future<ApiResponse<List<Interest>>> updateInterests(
    List<int> interestIds,
  ) async {
    try {
      final interestItems = interestIds
          .map((id) => {'interestId': id})
          .toList();

      final response = await _makePutRequest(
        endpoint: 'SetMyInterests',
        body: {'interests': interestItems},
      );

      return ApiResponse.fromJson(
        response,
        (data) =>
            (data as List).map((item) => Interest.fromJson(item)).toList(),
      );
    } catch (e) {
      return ApiResponse(status: false, message: e.toString());
    }
  }

  /// PUT: Update looking for
  Future<ApiResponse<List<LookingFor>>> updateLookingFor(
    List<int> lookingForIds,
  ) async {
    try {
      final lookupItems = lookingForIds.map((id) => {'lookupId': id}).toList();

      final response = await _makePutRequest(
        endpoint: 'SetMyLookingFor',
        body: {'lookingFor': lookupItems},
      );

      return ApiResponse.fromJson(
        response,
        (data) =>
            (data as List).map((item) => LookingFor.fromJson(item)).toList(),
      );
    } catch (e) {
      return ApiResponse(status: false, message: e.toString());
    }
  }

  /// PUT: Update vibes
  Future<ApiResponse<List<Vibe>>> updateVibes(List<int> vibeIds) async {
    try {
      final vibeItems = vibeIds.map((id) => {'lookupId': id}).toList();

      final response = await _makePutRequest(
        endpoint: 'SetMyVibes',
        body: {'vibes': vibeItems},
      );

      return ApiResponse.fromJson(
        response,
        (data) => (data as List).map((item) => Vibe.fromJson(item)).toList(),
      );
    } catch (e) {
      return ApiResponse(status: false, message: e.toString());
    }
  }

  /// PUT: Update privacy settings

  // Test authentication
  Future<bool> testAuthentication() async {
    try {
      final response = await getMyProfile();
      return response.status;
    } catch (e) {
      return false;
    }
  }
}
