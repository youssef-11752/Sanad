import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../data/model/order_model.dart';
import '../../data/model/provider_model.dart';
import '../../data/model/service_model.dart';
import '../../../divisions/data/model/model.dart';
import 'package:sanad/features/session_security/data/session_security_controller.dart';

class ClientHomeProvider extends ChangeNotifier {
  static const _activeOrderStatuses = ['pending', 'accepted', 'in_progress'];

  final SupabaseClient _supabase = Supabase.instance.client;
  final List<ServiceModel> _services = [];
  final List<OrderModel> _orders = [];
  final List<ProviderModel> _providers = [];
  late final StreamSubscription<AuthState> _authSubscription;
  final SessionSecurityController _sessionSecurity =
      SessionSecurityController.instance;
  bool _isLoadingOrders = false;
  Object? _ordersError;
  bool _isLoadingProviders = false;
  Object? _providersError;
  bool? _supportsDivisionFiltering;
  bool _wasSessionApproved = false;
  int _loadGeneration = 0;

  ClientHomeProvider() {
    _sessionSecurity.addListener(_onSessionApprovalChanged);
    _authSubscription = _supabase.auth.onAuthStateChange.listen((state) {
      if (state.event == AuthChangeEvent.initialSession ||
          state.event == AuthChangeEvent.signedIn) {
        loadHomeData();
      } else if (state.event == AuthChangeEvent.signedOut) {
        _clearLoadedData();
      }
    });
    loadHomeData();
  }

  @override
  void dispose() {
    _authSubscription.cancel();
    _sessionSecurity.removeListener(_onSessionApprovalChanged);
    super.dispose();
  }

  void _onSessionApprovalChanged() {
    final isApproved = _sessionSecurity.isCurrentSessionApproved;
    if (isApproved && !_wasSessionApproved) {
      loadHomeData();
    } else if (!isApproved && _wasSessionApproved) {
      _clearLoadedData();
    }
    _wasSessionApproved = isApproved;
  }

  void _clearLoadedData() {
    _loadGeneration++;
    _services.clear();
    _orders.clear();
    _providers.clear();
    _isLoadingOrders = false;
    _ordersError = null;
    _isLoadingProviders = false;
    _providersError = null;
    notifyListeners();
  }

  Future<void> loadHomeData() async {
    if (!_sessionSecurity.isCurrentSessionApproved) {
      _wasSessionApproved = false;
      _clearLoadedData();
      return;
    }
    _wasSessionApproved = true;
    final generation = ++_loadGeneration;
    // services first, because orders use them to find the category name
    await _loadServices(generation);
    if (!_isCurrentLoad(generation)) return;
    await Future.wait([
      _loadOrders(generation: generation),
      _loadProviders(generation: generation),
    ]);
  }

  bool _isCurrentLoad(int generation) =>
      generation == _loadGeneration &&
      _sessionSecurity.isCurrentSessionApproved;

  Future<void> _loadServices(int generation) async {
    if (!_isCurrentLoad(generation)) return;
    final rows = await _tryReadTables([
      'categories',
      'services',
      'service_categories',
    ]);
    if (!_isCurrentLoad(generation) || rows.isEmpty) return;

    _services
      ..clear()
      ..addAll(
        rows
            .map((row) {
              final id = _readText(row, ['id', 'category_id', 'service_id']);
              final title = _readText(row, [
                'name',
                'title',
                'service_name',
                'category_name',
              ]);
              final iconKey = _readText(row, ['icon', 'icon_key', 'iconName']);
              final divisions =
                  row['divisionArr'] ??
                  row['division_arr'] ??
                  row['divisionsArr'] ??
                  row['divisions_arr'] ??
                  row['divisions'];
              return ServiceModel(
                id: id,
                title: title,
                icon: _serviceIcon(iconKey),
                iconKey: iconKey,
                divisionsArr: _readDivisions(divisions),
              );
            })
            .where((service) => service.title.isNotEmpty),
      );
    notifyListeners();
  }

  Future<void> _loadOrders({required int generation}) async {
    if (!_isCurrentLoad(generation)) {
      _orders.clear();
      _isLoadingOrders = false;
      _ordersError = null;
      notifyListeners();
      return;
    }
    final currentUserId = _supabase.auth.currentUser?.id;
    if (currentUserId == null) {
      _orders.clear();
      _isLoadingOrders = false;
      _ordersError = null;
      notifyListeners();
      return;
    }

    _isLoadingOrders = true;
    _ordersError = null;
    notifyListeners();
    try {
      // plain select, no join, so it doesn't depend on a foreign key
      final rows = await _supabase
          .from('orders')
          .select('id, category_id, notes, status, address')
          .eq('user_id', currentUserId)
          .inFilter('status', _activeOrderStatuses)
          .order('created_at', ascending: false);

      debugPrint('orders fetched: ${rows.length}');
      if (!_isCurrentLoad(generation)) return;

      _orders
        ..clear()
        ..addAll(
          rows.map((value) {
            final row = Map<String, dynamic>.from(value);
            final categoryId = _readText(row, ['category_id']);

            // find the service name using the category id
            var title = '';
            for (final service in _services) {
              if (service.id == categoryId) {
                title = service.title;
                break;
              }
            }
            if (title.isEmpty) title = 'Service request';

            final notes = _readText(row, ['notes']);

            return OrderModel(
              id: _readText(row, ['id']),
              title: title,
              status: _readText(row, ['status']),
              notes: notes.isEmpty ? title : notes,
            );
          }),
        );
    } catch (error) {
      if (!_isCurrentLoad(generation)) return;
      debugPrint('orders error: $error');
      _orders.clear();
      _ordersError = error;
    } finally {
      if (_isCurrentLoad(generation)) {
        _isLoadingOrders = false;
        notifyListeners();
      }
    }
  }

  Future<void> refreshOrders() =>
      _loadOrders(generation: _loadGeneration);

  Future<void> _loadProviders({required int generation}) async {
    if (!_isCurrentLoad(generation)) {
      _providers.clear();
      _isLoadingProviders = false;
      _providersError = null;
      notifyListeners();
      return;
    }
    _isLoadingProviders = true;
    _providersError = null;
    _supportsDivisionFiltering = null;
    notifyListeners();
    try {
      List<dynamic> rows;
      try {
        rows = await _supabase
            .from('providers')
            .select(
              'id, category_id, division_key, name, rating, experience_years, price',
            )
            .limit(30);
        _supportsDivisionFiltering = true;
      } on PostgrestException catch (error) {
        if (!error.message.toLowerCase().contains('division_key')) rethrow;
        debugPrint(
          'providers table has no division_key column; loading category providers only',
        );
        rows = await _supabase
            .from('providers')
            .select('id, category_id, name, rating, experience_years, price')
            .limit(30);
        _supportsDivisionFiltering = false;
      }

      debugPrint('providers fetched: ${rows.length}');
      if (!_isCurrentLoad(generation)) return;

      _providers
        ..clear()
        ..addAll(
          rows
              .map((row) {
                final providerRow = Map<String, dynamic>.from(row);
                return ProviderModel(
                  id: _readText(providerRow, ['id']),
                  categoryId: _readText(providerRow, ['category_id']),
                  divisionKey: _readText(providerRow, [
                    'division_key',
                  ]).toLowerCase(),
                  name: _readText(providerRow, ['name']),
                  rating: _readText(providerRow, ['rating']),
                  experience: _readText(providerRow, ['experience_years']),
                  price: _readInt(providerRow['price']),
                );
              })
              .where((provider) => provider.name.isNotEmpty),
        );
    } catch (error) {
      if (!_isCurrentLoad(generation)) return;
      debugPrint('providers error: $error');
      _providers.clear();
      _providersError = error;
    } finally {
      if (_isCurrentLoad(generation)) {
        _isLoadingProviders = false;
        notifyListeners();
      }
    }
  }

  Future<List<Map<String, dynamic>>> _tryReadTables(
    List<String> tableNames, {
    String columns = '*',
  }) async {
    for (final tableName in tableNames) {
      try {
        final rows = await _supabase.from(tableName).select(columns).limit(30);
        if (rows.isNotEmpty) {
          return rows.map((row) => Map<String, dynamic>.from(row)).toList();
        }
      } catch (_) {
        continue;
      }
    }
    return [];
  }

  String _readText(Map<String, dynamic> row, List<String> keys) {
    for (final key in keys) {
      final value = row[key];
      if (value != null && value.toString().trim().isNotEmpty) {
        return value.toString();
      }
    }
    return '';
  }

  List<DivisionModel> _readDivisions(dynamic value) {
    if (value is! List) return const [];
    return value
        .map(DivisionModel.fromValue)
        .where((division) => division.name.isNotEmpty)
        .toList();
  }

  // price is "text" in the providers table, so parse it as a number first
  int _readInt(dynamic value) {
    if (value is num) return value.round();
    return num.tryParse(value?.toString() ?? '')?.round() ?? 0;
  }

  String _serviceIcon(String iconKey) {
    const icons = {
      'painting': 'assets/icons/paint-roller.svg',
      'paint': 'assets/icons/paint-roller.svg',
      'appliances': 'assets/icons/washing-machine.svg',
      'plumbing': 'assets/icons/hammer.svg',
      'carpentry': 'assets/icons/hammer.svg',
      'electric': 'assets/icons/plug-zap.svg',
      'electrical': 'assets/icons/plug-zap.svg',
      'car': 'assets/icons/car-front.svg',
    };
    final key = iconKey.toLowerCase();
    if (key.startsWith('assets/')) return key;
    return icons[key] ?? 'assets/icons/hammer.svg';
  }

  // storing id of selected service
  String? _selectedServiceId;

  // getters to access private data
  List<ServiceModel> get services => _services;
  List<OrderModel> get orders => _orders;
  List<ProviderModel> get providers => _providers;
  bool get isLoadingOrders => _isLoadingOrders;
  Object? get ordersError => _ordersError;
  bool get isLoadingProviders => _isLoadingProviders;
  Object? get providersError => _providersError;
  bool get supportsDivisionFiltering => _supportsDivisionFiltering ?? false;

  // called when the client chooses a service
  void selectService(String serviceId) {
    _selectedServiceId = serviceId;
    notifyListeners();
  }

  List<ProviderModel> providersForCategory(String categoryId) {
    return _providers
        .where((provider) => provider.categoryId == categoryId)
        .toList();
  }

  List<ProviderModel> providersForDivision(
    String categoryId,
    String divisionKey,
  ) {
    return _providers
        .where(
          (provider) =>
              provider.categoryId == categoryId &&
              provider.divisionKey == divisionKey,
        )
        .toList();
  }

  // providers filtered by the selected service
  List<ProviderModel> get filteredProviders {
    if (_selectedServiceId == null) {
      return _providers;
    }
    return _providers.where((provider) {
      return provider.categoryId == _selectedServiceId;
    }).toList();
  }
}
