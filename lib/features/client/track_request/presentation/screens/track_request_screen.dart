import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:sanad/core/constants/colors.dart';
import 'package:sanad/core/utils/arabic_format.dart';
import 'package:sanad/features/client/create_issue/data/models/create_issue_models.dart';

import '../manager/track_request_provider.dart';
import '../widgets/track_widgets.dart';

import 'package:sanad/core/l10n/l10n_helper.dart';
import 'package:sanad/core/l10n/data_translator.dart';

/// "متابعة طلبك": follows one order (status, timeline, visit details, provider call).
/// Opened with [TrackRequestScreen.route] so it always gets its own provider.
class TrackRequestScreen extends StatelessWidget {
  const TrackRequestScreen({super.key, this.goToRequestsOnBack = false});

  /// True when we come from the create-issue flow: back should land on the
  /// requests tab, not on the half finished form screens under us.
  final bool goToRequestsOnBack;

  /// Builds the route with its own TrackRequestProvider and starts the first load.
  static Route<void> route(String orderId, {bool goToRequestsOnBack = false}) {
    return MaterialPageRoute<void>(
      builder: (_) => ChangeNotifierProvider<TrackRequestProvider>(
        create: (_) => TrackRequestProvider(orderId: orderId)..load(),
        child: TrackRequestScreen(goToRequestsOnBack: goToRequestsOnBack),
      ),
    );
  }

  void _goBack(BuildContext context) {
    if (goToRequestsOnBack) {
      // clear the create-issue screens, then open home on the requests tab
      final router = GoRouter.of(context);
      Navigator.of(context, rootNavigator: true).popUntil((r) => r.isFirst);
      router.go('/clientHome?tab=requests');
    } else {
      Navigator.of(context).maybePop();
    }
  }

  void _snack(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _call(BuildContext context) async {
    final result = await context.read<TrackRequestProvider>().callProvider();
    if (!context.mounted) return;
    switch (result) {
      case CallResult.opened:
        break;
      case CallResult.noNumber:
        _snack(context, context.l10n.trackProviderPhoneUnavailable);
      case CallResult.failed:
        _snack(context, context.l10n.cannotOpenPhoneApp);
    }
  }

  Future<void> _reschedule(BuildContext context) async {
    final provider = context.read<TrackRequestProvider>();
    final current = provider.request;
    if (current == null) return;

    final values = await showDialog<_ScheduleValues>(
      context: context,
      builder: (_) => _RescheduleDialog(
        initialDate: current.request.visitDate,
        initialSlot: current.request.timeSlot,
      ),
    );
    if (values == null || !context.mounted) return;

    try {
      await provider.reschedule(
        visitDate: values.visitDate,
        timeSlot: values.slot.label,
        scheduledAt: values.scheduledAt,
      );
      if (context.mounted) _snack(context, context.l10n.appointmentUpdated);
    } catch (e) {
      if (context.mounted)
        _snack(context, context.l10n.appointmentUpdateFailed(e.toString()));
    }
  }

  Future<void> _cancel(BuildContext context) async {
    final provider = context.read<TrackRequestProvider>();
    final code = provider.request?.request.requestCode;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.l10n.cancelRequestQuestion),
        content: Text(
          code == null
              ? context.l10n.cancelRequestBody
              : context.l10n.cancelRequestBodyWithCode(code.toString()),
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
    if (confirmed != true || !context.mounted) return;

    try {
      await provider.cancel();
      if (context.mounted) _snack(context, context.l10n.requestCancelledOk);
    } catch (e) {
      if (context.mounted)
        _snack(context, context.l10n.requestCancelFailed(e.toString()));
    }
  }

  @override
  Widget build(BuildContext context) {
    // watch = the screen rebuilds on every provider change (polling too)
    final p = context.watch<TrackRequestProvider>();

    // system back button follows the same rule as the arrow
    return PopScope(
      canPop: !goToRequestsOnBack,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _goBack(context);
      },
      // direction follows the selected language
      child: Directionality(
        textDirection: Directionality.of(context),
        child: Scaffold(
          backgroundColor: context.appPalette.cream,
          body: SafeArea(
            child: RefreshIndicator(
              color: context.appPalette.darkTeal,
              onRefresh: () => p.load(silent: true),
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.fromLTRB(24.w, 20.h, 24.w, 28.h),
                children: [
                  TrackHeader(
                    subtitle: _subtitle(p),
                    onBack: () => _goBack(context),
                  ),
                  SizedBox(height: 22.h),
                  ..._body(context, p),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // "SN-2048 • service title"
  String _subtitle(TrackRequestProvider p) {
    final r = p.request?.request;
    if (r == null) return '';
    return [if (r.requestCode != null) r.requestCode!, r.title].join(' • ');
  }

  // decides what to show: loader, error, not found, or the full tracking page
  List<Widget> _body(BuildContext context, TrackRequestProvider p) {
    final t = p.request;

    // big loader only before the first data arrives
    if (p.isLoading && t == null) {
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
    if (p.error != null && t == null) {
      return [
        TrackMessage(
          icon: Icons.cloud_off_outlined,
          message: context.l10n.trackLoadFailed,
          actionLabel: context.l10n.retryButton,
          onAction: p.load,
        ),
      ];
    }
    if (t == null) {
      return [
        TrackMessage(
          icon: Icons.search_off,
          message: context.l10n.trackNotFound,
        ),
      ];
    }

    final canChange = t.request.isCurrent;
    return [
      StatusHero(tracked: t),
      SizedBox(height: 16.h),
      TrackTimeline(steps: buildTrackSteps(t)),
      SizedBox(height: 14.h),
      VisitDetailsCard(tracked: t),
      SizedBox(height: 14.h),
      ProviderCard(tracked: t, onCall: () => _call(context)),
      if (canChange) ...[
        SizedBox(height: 14.h),
        Row(
          children: [
            // edit and cancel only work while the order is pending (db rule),
            // null disables them after the provider accepts or while saving
            Expanded(
              child: OutlineActionButton(
                label: context.l10n.rescheduleTitle,
                onPressed: t.isPending && !p.mutating
                    ? () => _reschedule(context)
                    : null,
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: OutlineActionButton(
                label: context.l10n.cancelRequestButton,
                onPressed: t.isPending && !p.mutating
                    ? () => _cancel(context)
                    : null,
              ),
            ),
          ],
        ),
      ],
      SizedBox(height: 18.h),
      Text(
        context.l10n.trackNeedHelp,
        style: TextStyle(fontSize: 12.sp, color: context.appPalette.dimGray),
      ),
    ];
  }
}

// values the reschedule dialog gives back
class _ScheduleValues {
  const _ScheduleValues({
    required this.visitDate,
    required this.slot,
    required this.scheduledAt,
  });
  final DateTime visitDate;
  final TimeSlot slot;
  final DateTime scheduledAt;
}

// small dialog: new day + new time slot (address and description stay the same)
class _RescheduleDialog extends StatefulWidget {
  const _RescheduleDialog({this.initialDate, this.initialSlot});
  final DateTime? initialDate;
  final String? initialSlot;

  @override
  State<_RescheduleDialog> createState() => _RescheduleDialogState();
}

class _RescheduleDialogState extends State<_RescheduleDialog> {
  late DateTime _date;
  late TimeSlot _slot;

  @override
  void initState() {
    super.initState();
    final today = DateUtils.dateOnly(DateTime.now());
    final start = DateUtils.dateOnly(widget.initialDate ?? today);
    // the picker throws if initialDate is before firstDate, so clamp it
    _date = start.isBefore(today) ? today : start;
    // slot is matched by its label, first slot if nothing matches
    _slot = TimeSlot.all.firstWhere(
      (s) => s.label == widget.initialSlot,
      orElse: () => TimeSlot.all.first,
    );
  }

  Future<void> _pickDate() async {
    final today = DateUtils.dateOnly(DateTime.now());
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: today,
      // same 30 day limit as the create issue screen
      lastDate: today.add(const Duration(days: 30)),
    );
    if (picked != null) setState(() => _date = DateUtils.dateOnly(picked));
  }

  void _save() {
    // same rule as create issue: start hour of the slot, saved as UTC
    final scheduledAt = DateTime(
      _date.year,
      _date.month,
      _date.day,
      _slot.startHour,
    ).toUtc();
    Navigator.of(context).pop(
      _ScheduleValues(visitDate: _date, slot: _slot, scheduledAt: scheduledAt),
    );
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(context.l10n.rescheduleTitle),
    content: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(context.l10n.visitDateLabel),
          subtitle: Text(formatDateWithDay(_date)),
          trailing: const Icon(Icons.calendar_today_outlined),
          onTap: _pickDate,
        ),
        DropdownButtonFormField<TimeSlot>(
          initialValue: _slot,
          decoration: InputDecoration(labelText: context.l10n.timeLabel),
          items: [
            for (final s in TimeSlot.all)
              DropdownMenuItem(
                value: s,
                child: Text(DataTranslator.timeSlot(s.label)),
              ),
          ],
          onChanged: (s) {
            if (s != null) setState(() => _slot = s);
          },
        ),
      ],
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.of(context).pop(),
        child: Text(context.l10n.cancelButton),
      ),
      FilledButton(onPressed: _save, child: Text(context.l10n.saveButton)),
    ],
  );
}
