import 'package:sanad/core/utils/formatters.dart';

class VisitModel {
  const VisitModel({
    required this.id,
    required this.status,
    required this.createdAt,
    required this.title,
    required this.customerName,
    this.issueId,
    this.address,
    this.price,
    this.scheduledAt,
    this.completedAt,
    this.cityName,
    this.categoryName,
  });

  final String id;
  final String? issueId;
  final String status;
  final String? address;
  final num? price;
  final DateTime? scheduledAt;
  final DateTime? completedAt;
  final DateTime createdAt;
  final String title;
  final String customerName;
  final String? cityName;
  final String? categoryName;

  static const select =
      '*, issue:issues!issue_id(title), customer:users!user_id(full_name), city:cities!city_id(name), category:categories!category_id(name)';

  factory VisitModel.fromMap(Map<String, dynamic> map) {
    final issue = map['issue'] as Map<String, dynamic>?;
    final customer = map['customer'] as Map<String, dynamic>?;
    final city = map['city'] as Map<String, dynamic>?;
    final category = map['category'] as Map<String, dynamic>?;
    return VisitModel(
      id: map['id'] as String,
      issueId: map['issue_id'] as String?,
      status: (map['status'] as String?) ?? '',
      address: map['address'] as String?,
      price: map['price'] as num?,
      scheduledAt: parseDate(map['scheduled_at']),
      completedAt: parseDate(map['completed_at']),
      createdAt: parseDate(map['created_at']) ?? DateTime.now(),
      title:
          (issue?['title'] as String?) ?? (category?['name'] as String?) ?? '',
      customerName: (customer?['full_name'] as String?) ?? '',
      cityName: city?['name'] as String?,
      categoryName: category?['name'] as String?,
    );
  }

  String get code => shortCode(id);

  String get issueCode => shortCode(issueId ?? id);
}
