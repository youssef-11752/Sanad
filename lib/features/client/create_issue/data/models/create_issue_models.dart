import 'dart:typed_data';

/// The provider (technician) the client picked on the technicians screen.
/// Build it from a row of `public.providers`.
class SelectedProvider {
  const SelectedProvider({
    required this.id,
    required this.name,
    required this.specialty,
    this.rating,
    this.ratingsCount,
    this.distanceKm,
    this.visitFee = 150,
    this.isVerified = false,
    this.availableTomorrow = false,
  });

  final String id; // providers.id (uuid)
  final String name;
  final String specialty; // e.g. "متخصص غسالات وثلاجات"
  final double? rating;
  final int? ratingsCount;
  final double? distanceKm;
  final double visitFee;
  final bool isVerified;
  final bool availableTomorrow;

  // first letters of the first two words, used in the avatar box
  String get initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return '?';
    if (parts.length == 1) return parts.first[0];
    return '${parts[0][0]} ${parts[1][0]}';
  }

  // used in texts like "before sending to <name>"
  String get firstName => name.trim().split(RegExp(r'\s+')).first;

  /// [row] = a map from `from('providers').select()`.
  /// `price` is a text column in your table, so we pull the first number out of it.
  factory SelectedProvider.fromRow(
    Map<String, dynamic> row, {
    String specialty = '',
    int? ratingsCount,
    double? distanceKm,
    bool availableTomorrow = false,
  }) {
    final priceText = (row['price'] ?? '').toString();
    final match = RegExp(r'\d+(\.\d+)?').firstMatch(priceText);
    return SelectedProvider(
      id: row['id'] as String,
      name: (row['name'] ?? '') as String,
      specialty: specialty,
      rating: (row['rating'] as num?)?.toDouble(),
      ratingsCount: ratingsCount,
      distanceKm: distanceKm,
      // default fee is 150 when price has no number
      visitFee: match == null ? 150 : double.parse(match.group(0)!),
      isVerified: (row['is_verified'] as bool?) ?? false,
      availableTomorrow: availableTomorrow,
    );
  }
}

/// Everything the create-issue flow needs from the previous screens.
class CreateIssueArgs {
  const CreateIssueArgs({
    required this.provider,
    required this.categoryId,
    required this.serviceName,
    required this.categoryLabel,
    this.cityId,
  });

  final SelectedProvider provider;
  final int categoryId; // categories.id of the chosen problem/service
  final String serviceName; // "إصلاح غسالة أوتوماتيك"
  final String categoryLabel; // "الأجهزة المنزلية • غسالات"
  final int? cityId; // null → falls back to the provider's city in the DB
}

// visit time slot: label for the UI, startHour to build scheduled_at
class TimeSlot {
  const TimeSlot(this.label, this.startHour);
  final String label;
  final int startHour; // 24h, used for orders.scheduled_at

  static const all = [
    TimeSlot('٩–١١ صباحًا', 9),
    TimeSlot('١١–١ ظهرًا', 11),
    TimeSlot('٢–٤ مساءً', 14),
    TimeSlot('٤–٦ مساءً', 16),
    TimeSlot('٦–٨ مساءً', 18),
  ];
}

// a picked photo, kept in memory as bytes until it is uploaded
class PickedPhoto {
  const PickedPhoto(this.bytes);
  final Uint8List bytes;
}

// small copy of the client's row in users (name, phone, area)
class ClientProfile {
  const ClientProfile({required this.fullName, this.phone, this.city, this.region});
  final String fullName;
  final String? phone;
  final String? city;
  final String? region;
}

// what create_service_request gives back after the insert
class CreatedRequest {
  const CreatedRequest({
    required this.issueId,
    required this.orderId,
    required this.requestCode,
  });
  final String issueId;
  final String orderId;
  final String requestCode; // "SN-2048"
}
