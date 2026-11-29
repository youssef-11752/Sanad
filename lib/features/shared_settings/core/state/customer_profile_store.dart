import 'package:flutter/foundation.dart';

import '../models/profile_data.dart';

/// In-app source of truth for customer profile data.
///
/// Screens listen to this notifier so a saved profile is reflected throughout
/// the customer flow. Provider profile data is intentionally kept read-only.
class CustomerProfileStore {
  CustomerProfileStore._();

  static final ValueNotifier<ProfileData> current = ValueNotifier<ProfileData>(
    ProfileData.sample,
  );
  static bool _isInitialized = false;

  /// Uses account data from the sign-in flow once, without overwriting later edits.
  static void initializeIfNeeded(ProfileData profile) {
    if (_isInitialized) return;
    current.value = profile;
    _isInitialized = true;
  }

  static void save(ProfileData profile) {
    current.value = profile;
    _isInitialized = true;
  }
}
