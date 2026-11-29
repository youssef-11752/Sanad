class ProviderModel {
  const ProviderModel({
    required this.id,
    required this.name,
    required this.rating,
    required this.experienceYears,
    required this.isVerified,
    this.categoryId,
    this.cityId,
    this.categoryName,
    this.cityName,
    this.price,
  });

  final String id;
  final String name;
  final double rating;
  final int experienceYears;
  final bool isVerified;
  final int? categoryId;
  final int? cityId;
  final String? categoryName;
  final String? cityName;

  final String? price;

  static const select =
      '*, category:categories!category_id(name), city:cities!city_id(name)';

  factory ProviderModel.fromMap(Map<String, dynamic> map) {
    final category = map['category'] as Map<String, dynamic>?;
    final city = map['city'] as Map<String, dynamic>?;
    return ProviderModel(
      id: map['id'] as String,
      name: (map['name'] as String?) ?? '',
      rating: (map['rating'] as num?)?.toDouble() ?? 0,
      experienceYears: (map['experience_years'] as num?)?.toInt() ?? 0,
      isVerified: (map['is_verified'] as bool?) ?? false,
      categoryId: map['category_id'] as int?,
      cityId: map['city_id'] as int?,
      categoryName: category?['name'] as String?,
      cityName: city?['name'] as String?,
      price: map['price']?.toString(),
    );
  }

  String get firstName {
    final trimmed = name.trim();
    return trimmed.isEmpty ? '' : trimmed.split(' ').first;
  }
}
