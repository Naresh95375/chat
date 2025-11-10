// lib/model/lookup_model.dart
class LookupItem {
  final int id;
  final String type;
  final String code;
  final String name;
  final int? sortOrder;

  LookupItem({
    required this.id,
    required this.type,
    required this.code,
    required this.name,
    this.sortOrder,
  });

  factory LookupItem.fromJson(Map<String, dynamic> json) {
    return LookupItem(
      id: json['id'] ?? 0,
      type: json['type'] ?? '',
      code: json['code'] ?? '',
      name: json['name'] ?? '',
      sortOrder: json['sortOrder'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'code': code,
      'name': name,
      'sortOrder': sortOrder,
    };
  }

  @override
  String toString() => name;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LookupItem && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
