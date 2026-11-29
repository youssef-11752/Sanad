import 'package:sanad/core/utils/formatters.dart';

class RequestModel {
  const RequestModel({
    required this.id,
    required this.userId,
    required this.categoryId,
    required this.title,
    required this.status,
    required this.createdAt,
    required this.customerName,
    this.cityId,
    this.description,
    this.address,
    this.imageUrl,
    this.assignedDate,
    this.cityName,
    this.categoryName,
  });

  final String id;
  final String userId;
  final int categoryId;
  final int? cityId;
  final String title;
  final String? description;
  final String? address;
  final String? imageUrl;
  final String status;
  final DateTime? assignedDate;
  final DateTime createdAt;
  final String customerName;
  final String? cityName;
  final String? categoryName;

  static const select =
      '*, customer:users!user_id(full_name), city:cities!city_id(name), category:categories!category_id(name)';

  factory RequestModel.fromMap(Map<String, dynamic> map) {
    final customer = map['customer'] as Map<String, dynamic>?;
    final city = map['city'] as Map<String, dynamic>?;
    final category = map['category'] as Map<String, dynamic>?;
    return RequestModel(
      id: map['id'] as String,
      userId: map['user_id'] as String,
      categoryId: map['category_id'] as int,
      cityId: map['city_id'] as int?,
      title: (map['title'] as String?) ?? '',
      description: map['description'] as String?,
      address: map['address'] as String?,
      imageUrl: map['image_url'] as String?,
      status: (map['status'] as String?) ?? '',
      assignedDate: parseDate(map['assigned_date']),
      createdAt: parseDate(map['created_at']) ?? DateTime.now(),
      customerName: (customer?['full_name'] as String?) ?? '',
      cityName: city?['name'] as String?,
      categoryName: category?['name'] as String?,
    );
  }

  String get code => shortCode(id);

  String get customerAndCity => '$customerName • ${cityName ?? ''}';
}
