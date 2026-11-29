import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:sanad/core/constants/colors.dart';
import 'package:sanad/core/utils/arabic_format.dart';
import 'package:sanad/features/client/client_home/presentation/manager/client_home_provider.dart';
import 'package:sanad/features/client/create_issue/data/models/create_issue_models.dart';
import 'package:sanad/features/client/track_request/presentation/screens/track_request_screen.dart';

import '../../data/model/client_request.dart';
import '../manager/client_requests_provider.dart';
import '../widgets/request_widgets.dart';

import 'package:sanad/core/l10n/l10n_helper.dart';
import 'package:sanad/core/l10n/data_translator.dart';

/// My Requests screen: current and past requests of the client, loaded from Supabase (orders + issues).
class ClientRequestsScreen extends StatefulWidget {
  final VoidCallback? onBackToHome;

  /// Called when the client taps the track button (SN-xxxx). If it is null
  /// the tracking screen opens instead.
  final void Function(String orderId)? onTrackRequest;

  /// Called on the new service button. Default: go back to the home screen.
  final VoidCallback? onNewRequest;

  const ClientRequestsScreen({
    super.key,
    this.onBackToHome,
    this.onTrackRequest,
    this.onNewRequest,
  });

  @override
  State<ClientRequestsScreen> createState() => _ClientRequestsScreenState();
}

class _ClientRequestsScreenState extends State<ClientRequestsScreen> {
  @override
  void initState() {
    super.initState();
    // wait for the first frame so we don't call notifyListeners while building
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<ClientRequestsProvider>().loadRequests();
    });
  }

  // use the callback from the parent if there is one, otherwise go home
  void _newRequest() {
    if (widget.onNewRequest != null) {
      widget.onNewRequest!();
    } else {
      context.go('/clientHome');
    }
  }

  // opens the edit dialog, then sends the new values to Supabase
  Future<void> _editRequest(ClientRequest request) async {
    final values = await showDialog<_RequestEditValues>(
      context: context,
      builder: (_) => _EditRequestDialog(request: request),
    );
    // dialog was closed without saving
    if (values == null || !mounted) return;

    // take the providers now, we use them after the awaits
    final requestsProvider = context.read<ClientRequestsProvider>();
    final homeProvider = context.read<ClientHomeProvider>();
    try {
      await requestsProvider.updatePendingRequest(
        orderId: request.id,
        address: values.address,
        description: values.description,
        visitDate: values.visitDate,
        timeSlot: values.timeSlot.label,
        scheduledAt: values.scheduledAt,
      );
      // reload this list and the home screen orders at the same time
      await Future.wait([
        requestsProvider.loadRequests(),
        homeProvider.refreshOrders(),
      ]);
      if (!mounted) return;
      // the update worked, only warn if the refresh failed
      final message = requestsProvider.error == null
          ? context.l10n.requestUpdatedOk
          : context.l10n.requestUpdatedRefreshFailed;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(message)));
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.l10n.requestUpdateFailed(error.toString())),
        ),
      );
    }
  }

  // asks for confirmation first, then cancels the pending order
  Future<void> _cancelRequest(ClientRequest request) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.l10n.cancelRequestQuestion),
        content: Text(
          request.requestCode == null
              ? context.l10n.cancelRequestBody
              : context.l10n.cancelRequestBodyWithCode(
                  request.requestCode.toString(),
                ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(context.l10n.backNavigation),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: context.appPalette.rust,
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(context.l10n.confirmCancellation),
          ),
        ],
      ),
    );
    // user pressed back, do nothing
    if (confirmed != true || !mounted) return;

    final requestsProvider = context.read<ClientRequestsProvider>();
    final homeProvider = context.read<ClientHomeProvider>();
    try {
      await requestsProvider.cancelPendingRequest(request.id);
      await Future.wait([
        requestsProvider.loadRequests(),
        homeProvider.refreshOrders(),
      ]);
      if (!mounted) return;
      final message = requestsProvider.error == null
          ? context.l10n.requestCancelledOk
          : context.l10n.requestCancelledRefreshFailed;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(message)));
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.l10n.requestCancelFailed(error.toString())),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // watch = rebuild the screen whenever the provider changes
    final provider = context.watch<ClientRequestsProvider>();

    return Directionality(
      // direction follows the selected language
      textDirection: Directionality.of(context),
      child: Scaffold(
        backgroundColor: context.appPalette.cream,
        body: SafeArea(
          child: RefreshIndicator(
            color: context.appPalette.darkTeal,
            // pull down to reload from Supabase
            onRefresh: provider.loadRequests,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.fromLTRB(24.w, 20.h, 24.w, 28.h),
              children: [
                RequestsHeader(onBack: widget.onBackToHome),
                SizedBox(height: 22.h),
                ..._body(context, provider),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // decides what to show: login message, loader, error, or the lists
  List<Widget> _body(BuildContext context, ClientRequestsProvider p) {
    if (p.requiresLogin) {
      return [
        RequestsMessage(
          icon: Icons.person_outline,
          message: context.l10n.requestsLoginRequired,
        ),
      ];
    }

    // big loader only on the first load, a refresh keeps the old list
    if (p.isLoading && p.requests.isEmpty) {
      return [
        Padding(
          padding: EdgeInsets.only(top: 80.h),
          child: Center(
            child: CircularProgressIndicator(
              color: context.appPalette.darkTeal,
            ),
          ),
        ),
      ];
    }

    // the retry button calls loadRequests again
    if (p.error != null) {
      return [
        RequestsMessage(
          icon: Icons.cloud_off_outlined,
          message: context.l10n.requestsLoadFailedTitle,
          description: context.l10n.checkConnectionTryAgain,
          actionLabel: context.l10n.retryButton,
          onAction: p.loadRequests,
        ),
      ];
    }

    // normal state: tabs, then the list of the selected tab
    final current = p.currentRequests;
    final past = p.pastRequests;
    final showCurrent = p.tab == RequestsTab.current;

    return [
      RequestsTabs(
        currentCount: current.length,
        pastCount: past.length,
        currentSelected: showCurrent,
        onCurrent: () => p.setTab(RequestsTab.current),
        onPast: () => p.setTab(RequestsTab.past),
      ),
      SizedBox(height: 22.h),
      if (showCurrent)
        ..._currentSection(context, current, past, p)
      else
        ..._pastSection(context, past),
    ];
  }

  // current tab: active requests first, then the past ones below
  List<Widget> _currentSection(
    BuildContext context,
    List<ClientRequest> current,
    List<ClientRequest> past,
    ClientRequestsProvider provider,
  ) {
    return [
      SectionTitle(context.l10n.ongoingRequestsSection),
      SizedBox(height: 14.h),
      if (current.isEmpty)
        RequestsMessage(
          icon: Icons.assignment_outlined,
          message: context.l10n.noOngoingRequests,
          description: context.l10n.noOngoingRequestsHint,
        )
      else
        for (final r in current)
          CurrentRequestCard(
            request: r,
            onTap: () => showRequestDetails(context, r),
            onTrack: () {
              if (widget.onTrackRequest != null) {
                widget.onTrackRequest!(r.id);
              } else {
                // no custom callback: open the tracking screen of this order
                Navigator.of(context).push(TrackRequestScreen.route(r.id));
              }
            },
            // null disables the buttons while another action is running
            onEdit: provider.mutatingRequestId == null
                ? () => _editRequest(r)
                : null,
            onCancel: provider.mutatingRequestId == null
                ? () => _cancelRequest(r)
                : null,
          ),
      if (past.isNotEmpty) ...[
        SizedBox(height: 10.h),
        SectionTitle(context.l10n.pastVisitsSection),
        SizedBox(height: 14.h),
        for (final r in past)
          PastRequestCard(
            request: r,
            onTap: () => showRequestDetails(context, r),
          ),
      ],
      NewServiceButton(onPressed: _newRequest),
    ];
  }

  List<Widget> _pastSection(BuildContext context, List<ClientRequest> past) {
    return [
      SectionTitle(context.l10n.pastVisitsSection),
      SizedBox(height: 14.h),
      if (past.isEmpty)
        RequestsMessage(icon: Icons.history, message: context.l10n.noPastVisits)
      else
        for (final r in past)
          PastRequestCard(
            request: r,
            onTap: () => showRequestDetails(context, r),
          ),
      NewServiceButton(onPressed: _newRequest),
    ];
  }
}

// the values the edit dialog gives back
class _RequestEditValues {
  const _RequestEditValues({
    required this.address,
    required this.description,
    required this.visitDate,
    required this.timeSlot,
    required this.scheduledAt,
  });

  final String address;
  final String description;
  final DateTime visitDate;
  final TimeSlot timeSlot;
  final DateTime scheduledAt;
}

// dialog to change address, description, date and time of a pending request
class _EditRequestDialog extends StatefulWidget {
  const _EditRequestDialog({required this.request});

  final ClientRequest request;

  @override
  State<_EditRequestDialog> createState() => _EditRequestDialogState();
}

class _EditRequestDialogState extends State<_EditRequestDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _addressController;
  late final TextEditingController _descriptionController;
  late DateTime _visitDate;
  late TimeSlot _timeSlot;

  @override
  void initState() {
    super.initState();
    // fill the form with the current request data
    _addressController = TextEditingController(
      text: widget.request.address ?? '',
    );
    _descriptionController = TextEditingController(
      text: widget.request.description ?? '',
    );
    final requestedDate = widget.request.visitDate ?? DateTime.now();
    _visitDate = DateUtils.dateOnly(requestedDate.toLocal());
    // slot is matched by its label, first slot if nothing matches
    _timeSlot = TimeSlot.all.firstWhere(
      (slot) => slot.label == widget.request.timeSlot,
      orElse: () => TimeSlot.all.first,
    );
  }

  @override
  void dispose() {
    _addressController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final today = DateUtils.dateOnly(DateTime.now());
    // the picker is limited to one year from today
    final latestDate = today.add(const Duration(days: 365));
    // initialDate can't be before firstDate or the picker throws, so clamp it
    final initialDate = _visitDate.isBefore(today) ? today : _visitDate;
    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate.isAfter(latestDate) ? latestDate : initialDate,
      firstDate: today,
      lastDate: latestDate,
    );
    if (picked != null) {
      setState(() => _visitDate = DateUtils.dateOnly(picked));
    }
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final visitDate = DateUtils.dateOnly(_visitDate);
    // same rule as create issue: start hour of the slot, saved as UTC
    final scheduledAt = DateTime(
      visitDate.year,
      visitDate.month,
      visitDate.day,
      _timeSlot.startHour,
    ).toUtc();
    // send the values back to whoever opened the dialog
    Navigator.of(context).pop(
      _RequestEditValues(
        address: _addressController.text.trim(),
        description: _descriptionController.text.trim(),
        visitDate: visitDate,
        timeSlot: _timeSlot,
        scheduledAt: scheduledAt,
      ),
    );
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(context.l10n.editRequestTitle),
    content: SizedBox(
      width: 420.w,
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _addressController,
                decoration: InputDecoration(
                  labelText: context.l10n.visitAddressLabel,
                ),
                // address can't be empty
                validator: (value) => value == null || value.trim().isEmpty
                    ? context.l10n.enterVisitAddress
                    : null,
              ),
              SizedBox(height: 12.h),
              TextFormField(
                controller: _descriptionController,
                minLines: 3,
                maxLines: 5,
                decoration: InputDecoration(
                  labelText: context.l10n.problemDetailsLabel,
                ),
                // same 5 characters minimum as create issue
                validator: (value) => value == null || value.trim().length < 5
                    ? context.l10n.enterMoreProblemDetails
                    : null,
              ),
              SizedBox(height: 12.h),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(context.l10n.visitDateLabel),
                subtitle: Text(formatDateWithDay(_visitDate)),
                trailing: const Icon(Icons.calendar_today_outlined),
                onTap: _pickDate,
              ),
              DropdownButtonFormField<TimeSlot>(
                initialValue: _timeSlot,
                decoration: InputDecoration(labelText: context.l10n.timeLabel),
                items: [
                  for (final slot in TimeSlot.all)
                    DropdownMenuItem(
                      value: slot,
                      child: Text(DataTranslator.timeSlot(slot.label)),
                    ),
                ],
                onChanged: (slot) {
                  if (slot != null) setState(() => _timeSlot = slot);
                },
              ),
            ],
          ),
        ),
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.of(context).pop(),
        child: Text(context.l10n.cancelButton),
      ),
      FilledButton(onPressed: _save, child: Text(context.l10n.saveEdit)),
    ],
  );
}
