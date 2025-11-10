// lib/model/interests_model.dart
class Interest {
  final int id;
  final String name;
  final String? code;
  final int? categoryId;
  final int? sortOrder;

  Interest({
    required this.id,
    required this.name,
    this.code,
    this.categoryId,
    this.sortOrder,
  });

  factory Interest.fromJson(Map<String, dynamic> json) {
    return Interest(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      code: json['code'],
      categoryId: json['categoryId'],
      sortOrder: json['sortOrder'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'code': code,
      'categoryId': categoryId,
      'sortOrder': sortOrder,
    };
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Interest && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}

class InterestCategory {
  final int id;
  final String code;
  final String name;
  final int sortOrder;

  InterestCategory({
    required this.id,
    required this.code,
    required this.name,
    required this.sortOrder,
  });

  factory InterestCategory.fromJson(Map<String, dynamic> json) {
    return InterestCategory(
      id: json['id'] ?? 0,
      code: json['code'] ?? '',
      name: json['name'] ?? '',
      sortOrder: json['sortOrder'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'code': code, 'name': name, 'sortOrder': sortOrder};
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is InterestCategory &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
