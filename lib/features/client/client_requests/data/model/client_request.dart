import 'package:sanad/core/l10n/l10n_helper.dart';
/// One client request = a row in `orders` plus its row in `issues` (if there is one),
/// both created together by create_service_request.
class ClientRequest {
  final String id;
  final String? issueId;

  /// Request code like SN-2048 (issues.request_code). Null for old orders.
  final String? requestCode;

  /// Service title shown on the card.
  final String title;

  /// pending | accepted | in_progress | completed | cancelled
  final String status;

  final String? providerName;
  final String? categoryName;
  final String? address;
  final String? description;
  final String? timeSlot;
  final double? price;
  final DateTime? visitDate;
  // exact start of the slot, as saved in the db
  final DateTime? scheduledAt;
  final DateTime? createdAt;

  const ClientRequest({
    required this.id,
    required this.title,
    required this.status,
    this.issueId,
    this.requestCode,
    this.providerName,
    this.categoryName,
    this.address,
    this.description,
    this.timeSlot,
    this.price,
    this.visitDate,
    this.scheduledAt,
    this.createdAt,
  });

  /// "current" = not finished and not cancelled yet.
  bool get isCurrent =>
      status == 'pending' || status == 'accepted' || status == 'in_progress';

  bool get isCompleted => status == 'completed';
  bool get isCancelled => status == 'cancelled';

  // Backwards-compatible names used by the original request-list tests/widgets.
  String get serviceType => title;

  /// [row] = an orders row joined with:
  ///   issue:issues(...), provider:providers(name), category:categories(name)
  factory ClientRequest.fromMap(Map<String, dynamic> row) {
    // joined tables come back as nested maps (or null)
    final issue = _asMap(row['issue']);
    final provider = _asMap(row['provider']);
    final category = _asMap(row['category']);

    final categoryName = _text(category?['name']);
    // title: issue title, then category name, then a default text
    final title = _text(issue?['title']) ?? categoryName ?? appL10n.serviceRequestDefault;

    // scheduled_at is saved in UTC (start hour of the slot), visit_date is just the day
    final scheduled = _date(row['scheduled_at']);
    final visit = scheduled?.toLocal() ?? _date(issue?['visit_date']);

    return ClientRequest(
      id: row['id']?.toString() ?? '',
      issueId: row['issue_id']?.toString(),
      requestCode: _text(issue?['request_code']),
      title: title,
      status: (row['status'] ?? '').toString(),
      providerName: _text(provider?['name']),
      categoryName: categoryName,
      address: _text(row['address']),
      description: _text(issue?['description']) ?? _text(row['notes']),
      timeSlot: _text(issue?['time_slot']),
      price: (row['price'] as num?)?.toDouble(),
      visitDate: visit,
      scheduledAt: scheduled,
      createdAt: _date(row['created_at']),
    );
  }

  // PostgREST gives a map or a list with one item, handle both
  static Map<String, dynamic>? _asMap(dynamic v) {
    if (v is Map) return Map<String, dynamic>.from(v);
    if (v is List && v.isNotEmpty && v.first is Map) {
      return Map<String, dynamic>.from(v.first as Map);
    }
    return null;
  }

  // trims the value, returns null if it is empty
  static String? _text(dynamic v) {
    final s = v?.toString().trim();
    return (s == null || s.isEmpty) ? null : s;
  }

  // safe parse, null instead of an exception
  static DateTime? _date(dynamic v) =>
      v == null ? null : DateTime.tryParse(v.toString());
}
