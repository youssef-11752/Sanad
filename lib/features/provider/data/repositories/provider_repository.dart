import 'package:sanad/core/config/app_session.dart';
import 'package:sanad/core/constants/app_status.dart';
import 'package:sanad/features/provider/data/models/provider_model.dart';
import 'package:sanad/features/provider/data/models/request_model.dart';
import 'package:sanad/features/provider/data/models/visit_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProviderRepository {
  ProviderRepository(this._client);

  final SupabaseClient _client;

  String get _providerId => currentProviderId;

  static const _activeStatuses = [
    OrderStatus.accepted,
    OrderStatus.scheduled,
    OrderStatus.inProgress,
  ];

  Future<ProviderModel> getProfile() async {
    final row = await _client
        .from('providers')
        .select(ProviderModel.select)
        .eq('id', _providerId)
        .single();
    return ProviderModel.fromMap(row);
  }

  Future<List<RequestModel>> getPendingRequests() async {
    final rows = await _client
        .from('issues')
        .select(RequestModel.select)
        .eq('provider_id', _providerId)
        .eq('status', IssueStatus.pending)
        .order('created_at', ascending: false);
    return rows.map(RequestModel.fromMap).toList();
  }

  Future<RequestModel> getRequestById(String issueId) async {
    final row = await _client
        .from('issues')
        .select(RequestModel.select)
        .eq('id', issueId)
        .single();
    return RequestModel.fromMap(row);
  }

  Future<List<VisitModel>> getActiveOrders() async {
    final rows = await _client
        .from('orders')
        .select(VisitModel.select)
        .eq('provider_id', _providerId)
        .inFilter('status', _activeStatuses)
        .order('scheduled_at', ascending: true);
    return rows.map(VisitModel.fromMap).toList();
  }

  Future<int> getWeeklyVisitsCount() async {
    final now = DateTime.now();
    final daysSinceSaturday = (now.weekday - DateTime.saturday) % 7;
    final start = DateTime(now.year, now.month, now.day - daysSinceSaturday);
    final end = start.add(const Duration(days: 7));

    final rows = await _client
        .from('orders')
        .select('id')
        .eq('provider_id', _providerId)
        .gte('scheduled_at', start.toUtc().toIso8601String())
        .lt('scheduled_at', end.toUtc().toIso8601String());
    return rows.length;
  }

  Future<int> getCompletedCount() async {
    final rows = await _client
        .from('orders')
        .select('id')
        .eq('provider_id', _providerId)
        .eq('status', OrderStatus.completed);
    return rows.length;
  }

  Future<VisitModel?> getLatestCompleted() async {
    final rows = await _client
        .from('orders')
        .select(VisitModel.select)
        .eq('provider_id', _providerId)
        .eq('status', OrderStatus.completed)
        .order('completed_at', ascending: false)
        .limit(1);
    return rows.isEmpty ? null : VisitModel.fromMap(rows.first);
  }

  Future<RequestModel?> getLatestRejected() async {
    final rows = await _client
        .from('issues')
        .select(RequestModel.select)
        .eq('provider_id', _providerId)
        .eq('status', IssueStatus.rejected)
        .order('updated_at', ascending: false)
        .limit(1);
    return rows.isEmpty ? null : RequestModel.fromMap(rows.first);
  }

  Future<void> acceptRequest(
    RequestModel request,
    ProviderModel profile,
  ) async {
    await _client.from('orders').insert({
      'issue_id': request.id,
      'user_id': request.userId,
      'provider_id': profile.id,
      'category_id': request.categoryId,
      'city_id': request.cityId ?? profile.cityId,
      'address': request.address ?? '',
      'price': num.tryParse(profile.price ?? ''),
      'status': OrderStatus.accepted,
      'scheduled_at': request.assignedDate?.toUtc().toIso8601String(),
    });

    await _client
        .from('issues')
        .update({'status': IssueStatus.accepted, 'provider_id': profile.id})
        .eq('id', request.id);
  }

  Future<void> rejectRequest(String issueId) async {
    await _client
        .from('issues')
        .update({'status': IssueStatus.rejected})
        .eq('id', issueId);
  }

  Future<void> confirmAppointment(String orderId) =>
      _setOrderStatus(orderId, OrderStatus.scheduled);

  Future<void> startInspection(String orderId) =>
      _setOrderStatus(orderId, OrderStatus.inProgress);

  Future<void> _setOrderStatus(String orderId, String status) async {
    await _client.from('orders').update({'status': status}).eq('id', orderId);
  }
}
