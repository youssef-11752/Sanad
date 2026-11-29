import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../data/issue_service.dart';
import '../../data/models/create_issue_models.dart';
import 'package:sanad/core/l10n/l10n_helper.dart';

class CreateIssueProvider extends ChangeNotifier {
  CreateIssueProvider(this.args, {IssueService? service})
    : _service = service ?? IssueService() {
    // load the client's profile right away, it is used to prefill the address
    _loadProfile();
  }

  static const maxPhotos = 3;

  final CreateIssueArgs args;
  final IssueService _service;
  final ImagePicker _picker = ImagePicker();

  // ---- form state ----
  String description = '';
  String address = '';
  String addressDetails = '';
  DateTime? visitDate;
  TimeSlot? slot;
  final List<PickedPhoto> photos = [];
  bool termsAccepted = false;

  // ---- async state ----
  ClientProfile? profile;
  bool submitting = false;
  String? error;

  bool _disposed = false;

  // the review button is enabled only when all the required fields are filled
  bool get canReview =>
      description.trim().length >= 5 &&
      address.trim().isNotEmpty &&
      visitDate != null &&
      slot != null;

  // sending also needs the terms checkbox and no request already running
  bool get canSubmit => canReview && termsAccepted && !submitting;

  Future<void> _loadProfile() async {
    try {
      profile = await _service.fetchMyProfile();
      // Pre-fill the address with the client's area if they haven't typed one.
      if (address.isEmpty && profile != null) {
        final parts = [
          profile!.region,
          profile!.city,
        ].whereType<String>().where((s) => s.trim().isNotEmpty);
        if (parts.isNotEmpty) address = parts.join('، ');
      }
    } catch (e) {
      debugPrint('create_issue: profile load failed: $e');
    }
    _notify();
  }

  // ---- setters used by the UI ----
  void setDescription(String v) {
    description = v;
    _notify();
  }

  void setAddress(String v) {
    address = v;
    _notify();
  }

  void setAddressDetails(String v) {
    addressDetails = v;
    _notify();
  }

  void setDate(DateTime v) {
    visitDate = v;
    _notify();
  }

  void setSlot(TimeSlot v) {
    slot = v;
    _notify();
  }

  void setTerms(bool v) {
    termsAccepted = v;
    _notify();
  }

  Future<void> addPhoto(ImageSource source) async {
    if (photos.length >= maxPhotos) return;
    try {
      // quality and width make the photo smaller before upload
      final file = await _picker.pickImage(
        source: source,
        imageQuality: 70,
        maxWidth: 1600,
      );
      if (file == null) return;
      // keep the bytes in memory, they are uploaded when the client submits
      photos.add(PickedPhoto(await file.readAsBytes()));
      _notify();
    } catch (e) {
      error = appL10n.issuePhotoPickFailed;
      _notify();
    }
  }

  void removePhoto(int index) {
    photos.removeAt(index);
    _notify();
  }

  /// Returns the created request, or null on failure (see [error]).
  Future<CreatedRequest?> submit() async {
    // stops double taps and invalid forms
    if (!canSubmit) return null;
    submitting = true;
    error = null;
    _notify();
    try {
      // 1) upload the photos if any, 2) create the request with their urls
      final urls = photos.isEmpty
          ? <String>[]
          : await _service.uploadPhotos(photos.map((p) => p.bytes).toList());
      final created = await _service.createRequest(
        args: args,
        description: description.trim(),
        imageUrls: urls,
        address: address.trim(),
        addressDetails: addressDetails.trim(),
        visitDate: visitDate!,
        slot: slot!,
      );
      return created;
    } catch (e) {
      debugPrint('create_issue: submit failed: $e');
      // turn each error type into a message the client can understand
      if (e is AuthException) {
        error = appL10n.issueSessionExpired;
      } else if (e is PostgrestException) {
        final details = e.message.trim();
        error = details.isNotEmpty
            ? appL10n.issueSubmitFailedDetails(details)
            : appL10n.issueSubmitFailedRetry;
      } else if (e is StorageException) {
        error = e.message.isNotEmpty
            ? appL10n.issueUploadFailedDetails(e.message)
            : appL10n.issueUploadFailedRetry;
      } else {
        error = appL10n.issueSubmitFailedConnection;
      }
      return null;
    } finally {
      submitting = false;
      _notify();
    }
  }

  void clearError() {
    error = null;
  }

  // don't notify after dispose, async calls can finish late
  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
