import 'package:sanad/core/l10n/l10n_helper.dart';
import 'package:sanad/features/client/client_requests/data/model/client_request.dart';

/// One order with everything the tracking screen shows.
/// It wraps ClientRequest (same orders + issues join) and adds a few extra fields.
class TrackedRequest {
  final ClientRequest request;

  /// Street / area typed by the client (issues.address), without the details.
  final String? address;

  /// Floor, apartment, landmark (issues.address_details).
  final String? addressDetails;

  final String? clientName;

  /// Provider phone, null when the provider has no number or the contact function is missing.
  final String? providerPhone;

  final DateTime? updatedAt;
  final DateTime? completedAt;

  const TrackedRequest({
    required this.request,
    this.address,
    this.addressDetails,
    this.clientName,
    this.providerPhone,
    this.updatedAt,
    this.completedAt,
  });

  // shortcuts so the screen doesn't write request.xxx everywhere
  String get orderId => request.id;
  String get status => request.status;
  bool get isPending => request.status == 'pending';
  bool get hasPhone => providerPhone != null && providerPhone!.isNotEmpty;

  /// "Ahmed" from "Ahmed Samir", used in texts like "Ahmed accepted your request".
  String get providerFirstName {
    final name = request.providerName?.trim() ?? '';
    return name.isEmpty ? appL10n.specialistLabel : name.split(RegExp(r'\s+')).first;
  }

  /// [row] = orders row joined with issue / provider / category (same select as the list).
  factory TrackedRequest.fromMap(
    Map<String, dynamic> row, {
    String? clientName,
    String? providerPhone,
  }) {
    final issue = row['issue'];
    final issueMap = issue is Map
        ? Map<String, dynamic>.from(issue)
        : (issue is List && issue.isNotEmpty && issue.first is Map)
        ? Map<String, dynamic>.from(issue.first as Map)
        : <String, dynamic>{};

    final request = ClientRequest.fromMap(row);

    return TrackedRequest(
      request: request,
      // prefer the issue address, the order address has the details glued to it
      address: _text(issueMap['address']) ?? request.address,
      addressDetails: _text(issueMap['address_details']),
      clientName: _text(clientName),
      providerPhone: _text(providerPhone),
      updatedAt: _date(row['updated_at']),
      completedAt: _date(row['completed_at']),
    );
  }

  static String? _text(dynamic v) {
    final s = v?.toString().trim();
    return (s == null || s.isEmpty) ? null : s;
  }

  static DateTime? _date(dynamic v) =>
      v == null ? null : DateTime.tryParse(v.toString())?.toLocal();
}
