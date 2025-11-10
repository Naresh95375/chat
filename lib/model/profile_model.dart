import 'package:get/get.dart';

class UserProfile {
  final int userId;
  final String displayName;
  final String birthday;
  final String pronouns;
  final String countryCode;
  final String city;
  final double lat;
  final double lng;
  final int genderIdentityId;
  final int sexualityId;
  final int romanceTypeId;
  final String bio;
  final bool isVerified;
  final String? verifiedAt;
  final int? mainMediaId;
  final PrivacySettings privacy;
  final List<LookingFor> lookingFor;
  final List<Interest> interests;
  final List<Vibe> vibes;

  UserProfile({
    required this.userId,
    required this.displayName,
    required this.birthday,
    required this.pronouns,
    required this.countryCode,
    required this.city,
    required this.lat,
    required this.lng,
    required this.genderIdentityId,
    required this.sexualityId,
    required this.romanceTypeId,
    required this.bio,
    required this.isVerified,
    this.verifiedAt,
    this.mainMediaId,
    required this.privacy,
    required this.lookingFor,
    required this.interests,
    required this.vibes,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      userId: json['userId'] ?? 0,
      displayName: json['displayName'] ?? '',
      birthday: json['birthday'] ?? '',
      pronouns: json['pronouns'] ?? '',
      countryCode: json['countryCode'] ?? '',
      city: json['city'] ?? '',
      lat: json['lat']?.toDouble() ?? 0.0,
      lng: json['lng']?.toDouble() ?? 0.0,
      genderIdentityId: json['genderIdentityId'] ?? 0,
      sexualityId: json['sexualityId'] ?? 0,
      romanceTypeId: json['romanceTypeId'] ?? 0,
      bio: json['bio'] ?? '',
      isVerified: json['isVerified'] ?? false,
      verifiedAt: json['verifiedAt'],
      mainMediaId: json['mainMediaId'],
      privacy: PrivacySettings.fromJson(json['privacy'] ?? {}),
      lookingFor: (json['lookingFor'] as List? ?? [])
          .map((item) => LookingFor.fromJson(item))
          .toList(),
      interests: (json['interests'] as List? ?? [])
          .map((item) => Interest.fromJson(item))
          .toList(),
      vibes: (json['vibes'] as List? ?? [])
          .map((item) => Vibe.fromJson(item))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'displayName': displayName,
      'birthday': birthday,
      'pronouns': pronouns,
      'countryCode': countryCode,
      'city': city,
      'lat': lat,
      'lng': lng,
      'genderIdentityId': genderIdentityId,
      'sexualityId': sexualityId,
      'romanceTypeId': romanceTypeId,
    };
  }
}

class PrivacySettings {
  final bool incognitoMode;
  final bool allowSensitiveContent;
  final bool requireMediaApproval;
  final bool hideGender;
  final bool hideAge;
  final bool hideLocation;
  final bool hideSexuality;
  final bool showOnlineStatus;
  final bool allowPrivateAlbumRequests;

  PrivacySettings({
    required this.incognitoMode,
    required this.allowSensitiveContent,
    required this.requireMediaApproval,
    required this.hideGender,
    required this.hideAge,
    required this.hideLocation,
    required this.hideSexuality,
    required this.showOnlineStatus,
    required this.allowPrivateAlbumRequests,
  });

  factory PrivacySettings.fromJson(Map<String, dynamic> json) {
    return PrivacySettings(
      incognitoMode: json['incognitoMode'] ?? false,
      allowSensitiveContent: json['allowSensitiveContent'] ?? false,
      requireMediaApproval: json['requireMediaApproval'] ?? false,
      hideGender: json['hideGender'] ?? false,
      hideAge: json['hideAge'] ?? false,
      hideLocation: json['hideLocation'] ?? false,
      hideSexuality: json['hideSexuality'] ?? false,
      showOnlineStatus: json['showOnlineStatus'] ?? true,
      allowPrivateAlbumRequests: json['allowPrivateAlbumRequests'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'incognitoMode': incognitoMode,
      'allowSensitiveContent': allowSensitiveContent,
      'requireMediaApproval': requireMediaApproval,
      'hideGender': hideGender,
      'hideAge': hideAge,
      'hideLocation': hideLocation,
      'hideSexuality': hideSexuality,
      'showOnlineStatus': showOnlineStatus,
      'allowPrivateAlbumRequests': allowPrivateAlbumRequests,
    };
  }
}

class LookingFor {
  final int id;
  final String code;
  final String name;

  LookingFor({
    required this.id,
    required this.code,
    required this.name,
  });

  factory LookingFor.fromJson(Map<String, dynamic> json) {
    return LookingFor(
      id: json['id'] ?? 0,
      code: json['code'] ?? '',
      name: json['name'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'code': code,
      'name': name,
    };
  }
}

class Interest {
  final int id;
  final String code;
  final String name;
  final String categoryCode;
  final String categoryName;

  Interest({
    required this.id,
    required this.code,
    required this.name,
    required this.categoryCode,
    required this.categoryName,
  });

  factory Interest.fromJson(Map<String, dynamic> json) {
    return Interest(
      id: json['id'] ?? 0,
      code: json['code'] ?? '',
      name: json['name'] ?? '',
      categoryCode: json['categoryCode'] ?? '',
      categoryName: json['categoryName'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'code': code,
      'name': name,
      'categoryCode': categoryCode,
      'categoryName': categoryName,
    };
  }
}

class Vibe {
  final int id;
  final String code;
  final String name;
  final String expiresAt;

  Vibe({
    required this.id,
    required this.code,
    required this.name,
    required this.expiresAt,
  });

  factory Vibe.fromJson(Map<String, dynamic> json) {
    return Vibe(
      id: json['id'] ?? 0,
      code: json['code'] ?? '',
      name: json['name'] ?? '',
      expiresAt: json['expiresAt'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'code': code,
      'name': name,
      'expiresAt': expiresAt,
    };
  }
}

class ApiResponse<T> {
  final bool status;
  final T? data;
  final String message;

  ApiResponse({
    required this.status,
    this.data,
    required this.message,
  });

  factory ApiResponse.fromJson(
      Map<String, dynamic> json,
      T Function(dynamic data) fromJsonT,
      ) {
    return ApiResponse(
      status: json['status'] ?? false,
      data: json['data'] != null ? fromJsonT(json['data']) : null,
      message: json['msg'] ?? '',
    );
  }
}