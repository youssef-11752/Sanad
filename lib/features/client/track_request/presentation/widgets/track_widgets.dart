import 'dart:ui' show PathMetric;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sanad/core/constants/colors.dart';
import 'package:sanad/features/client/client_requests/presentation/widgets/request_widgets.dart'
    show arNum, currentDateLine;
import 'package:sanad/core/l10n/data_translator.dart';
import 'package:sanad/core/utils/arabic_format.dart'
    show monthName, weekdayName;

import '../../data/model/tracked_request.dart';

import 'package:sanad/core/l10n/l10n_helper.dart';

// Cairo comes from the app ThemeData, here we only set size, weight and color.
TextStyle _txt(
  double size, {
  FontWeight weight = FontWeight.w500,
  Color? color,
  double? height,
}) => TextStyle(
  fontSize: size.sp,
  fontWeight: weight,
  color: color,
  height: height,
);

// ---------------------------------------------------------------- formatters

// "7 November • 10:30 AM" used under the timeline steps
String dayAndTime(DateTime d) {
  final hour12 = d.hour % 12 == 0 ? 12 : d.hour % 12;
  final minute = d.minute.toString().padLeft(2, '0');
  final period = d.hour < 12 ? appL10n.periodMorning : appL10n.periodEvening;
  return '${arNum(d.day)} ${monthName(d.month)} • ${arNum('$hour12:$minute')} $period';
}

// slot label -> "from 4 to 6 PM" for the sentence in the green card
String _slotSentence(String label) => DataTranslator.timeSlotSentence(label);

// ------------------------------------------------------------------ timeline

enum StepState { done, current, upcoming, cancelled }

class TrackStep {
  const TrackStep(this.title, this.subtitle, this.state);
  final String title;
  final String subtitle;
  final StepState state;
}

// Builds the "how is the order going" list from the order status.
// There is no accepted_at column, so the accept time is only shown while
// the order is still in the accepted status (then updated_at is that time).
List<TrackStep> buildTrackSteps(TrackedRequest t) {
  final r = t.request;
  final name = t.providerFirstName;
  final created = r.createdAt?.toLocal();
  final sentSub = created == null ? '' : dayAndTime(created);

  if (r.isCancelled) {
    final cancelledAt = t.updatedAt;
    return [
      TrackStep(appL10n.trackStepSent, sentSub, StepState.done),
      TrackStep(
        appL10n.requestCancelledOk,
        cancelledAt == null ? '' : dayAndTime(cancelledAt),
        StepState.cancelled,
      ),
    ];
  }

  final accepted =
      r.status == 'accepted' ||
      r.status == 'in_progress' ||
      r.status == 'completed';
  final inProgress = r.status == 'in_progress';
  final completed = r.isCompleted;

  String acceptSub;
  if (!accepted) {
    acceptSub = appL10n.trackAwaitingReply(name);
  } else if (r.status == 'accepted' && t.updatedAt != null) {
    acceptSub = dayAndTime(t.updatedAt!);
  } else {
    acceptSub = appL10n.trackAccepted;
  }

  return [
    TrackStep(appL10n.trackStepSent, sentSub, StepState.done),
    TrackStep(
      appL10n.trackProviderAccepted(name),
      acceptSub,
      accepted ? StepState.done : StepState.current,
    ),
    TrackStep(
      appL10n.trackVisitScheduled,
      accepted
          ? currentDateLine(r)
          : appL10n.trackRequestedDate(currentDateLine(r)),
      accepted ? StepState.done : StepState.upcoming,
    ),
    TrackStep(
      appL10n.trackInspectionRepair,
      inProgress
          ? appL10n.trackVisitUnderwaySub
          : completed
          ? appL10n.trackInspectionDone
          : appL10n.trackAwaitingVisit,
      completed
          ? StepState.done
          : inProgress
          ? StepState.current
          : StepState.upcoming,
    ),
    TrackStep(
      appL10n.trackRequestCompleted,
      completed && t.completedAt != null
          ? dayAndTime(t.completedAt!)
          : appL10n.trackAfterServiceDone,
      completed ? StepState.done : StepState.upcoming,
    ),
  ];
}

// ------------------------------------------------------------------- header

class TrackHeader extends StatelessWidget {
  const TrackHeader({super.key, required this.subtitle, this.onBack});
  final String subtitle;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            // in RTL the first child is on the right, next to the title
            InkWell(
              onTap: onBack,
              borderRadius: BorderRadius.circular(20.r),
              child: Padding(
                padding: EdgeInsets.all(4.w),
                child: Icon(
                  Directionality.of(context) == TextDirection.rtl
                      ? Icons.arrow_forward
                      : Icons.arrow_back,
                  color: context.appPalette.darkTeal,
                  size: 22.sp,
                ),
              ),
            ),
            SizedBox(width: 10.w),
            Text(
              context.l10n.trackYourRequest,
              style: _txt(30, weight: FontWeight.w800),
            ),
          ],
        ),
        SizedBox(height: 4.h),
        Text(subtitle, style: _txt(13, color: context.appPalette.dimGray)),
      ],
    );
  }
}

// ---------------------------------------------------------------- status card

// The big dark green card at the top. Text depends on the order status.
class StatusHero extends StatelessWidget {
  const StatusHero({super.key, required this.tracked});
  final TrackedRequest tracked;

  ({String title, String message, IconData icon}) _content() {
    final r = tracked.request;
    final name = tracked.providerFirstName;
    switch (r.status) {
      case 'accepted':
        final slot = r.timeSlot == null ? '' : ' ${_slotSentence(r.timeSlot!)}';
        final day = r.visitDate == null ? '' : _dayOnly(r.visitDate!);
        return (
          title: appL10n.trackHeroConfirmedTitle,
          message: appL10n.trackHeroConfirmedMsg(name, day, slot),
          icon: Icons.event_available_outlined,
        );
      case 'in_progress':
        return (
          title: appL10n.trackHeroUnderwayTitle,
          message: appL10n.trackHeroUnderwayMsg(name),
          icon: Icons.handyman_outlined,
        );
      case 'completed':
        return (
          title: appL10n.trackHeroCompletedTitle,
          message: appL10n.trackHeroCompletedMsg,
          icon: Icons.task_alt_outlined,
        );
      case 'cancelled':
        return (
          title: appL10n.trackHeroCancelledTitle,
          message: appL10n.trackHeroCancelledMsg,
          icon: Icons.event_busy_outlined,
        );
      default:
        return (
          title: appL10n.trackHeroSentTitle,
          message: appL10n.trackHeroSentMsg(name),
          icon: Icons.hourglass_top_outlined,
        );
    }
  }

  // "Sunday 8 November" without the time slot
  String _dayOnly(DateTime d) {
    return '${weekdayName(d.weekday)} ${arNum(d.day)} ${monthName(d.month)}';
  }

  @override
  Widget build(BuildContext context) {
    final c = _content();
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 22.h),
      decoration: BoxDecoration(
        color: context.appPalette.darkTeal,
        borderRadius: BorderRadius.circular(28.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(c.icon, color: context.appPalette.cream, size: 34.sp),
          SizedBox(height: 22.h),
          Text(
            c.title,
            style: _txt(
              28,
              weight: FontWeight.w800,
              color: context.appPalette.cream,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            c.message,
            style: _txt(14.5, color: context.appPalette.cream, height: 1.6),
          ),
        ],
      ),
    );
  }
}

// ----------------------------------------------------------------- card shell

class TrackCard extends StatelessWidget {
  const TrackCard({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: EdgeInsets.all(18.w),
    decoration: BoxDecoration(
      color: context.appPalette.seaShell,
      borderRadius: BorderRadius.circular(22.r),
      border: Border.all(color: context.appPalette.champagane),
    ),
    child: child,
  );
}

// ------------------------------------------------------------------- timeline

class TrackTimeline extends StatelessWidget {
  const TrackTimeline({super.key, required this.steps});
  final List<TrackStep> steps;

  @override
  Widget build(BuildContext context) {
    return TrackCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l10n.trackHowIsItGoing,
            style: _txt(20, weight: FontWeight.w800),
          ),
          SizedBox(height: 14.h),
          for (final s in steps) _StepRow(step: s),
        ],
      ),
    );
  }
}

class _StepRow extends StatelessWidget {
  const _StepRow({required this.step});
  final TrackStep step;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 14.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // first child = right side in RTL, so the circle is on the right
          _StepDot(state: step.state),
          SizedBox(width: 14.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  step.title,
                  style: _txt(
                    15.5,
                    weight: FontWeight.w800,
                    color: step.state == StepState.cancelled
                        ? context.appPalette.rust
                        : context.appPalette.darkTeal,
                  ),
                ),
                if (step.subtitle.isNotEmpty) ...[
                  SizedBox(height: 2.h),
                  Text(
                    step.subtitle,
                    style: _txt(12.5, color: context.appPalette.dimGray),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StepDot extends StatelessWidget {
  const _StepDot({required this.state});
  final StepState state;

  @override
  Widget build(BuildContext context) {
    final size = 30.w;
    switch (state) {
      case StepState.done:
        return Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: context.appPalette.darkTeal, width: 1.4),
          ),
          child: Icon(
            Icons.check,
            color: context.appPalette.darkTeal,
            size: 16.sp,
          ),
        );
      case StepState.current:
        // the step that is happening now: red ring with a filled dot
        return Container(
          width: size,
          height: size,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: context.appPalette.rust, width: 1.6),
          ),
          child: Container(
            width: 12.w,
            height: 12.w,
            decoration: BoxDecoration(
              color: context.appPalette.rust,
              shape: BoxShape.circle,
            ),
          ),
        );
      case StepState.cancelled:
        return Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: context.appPalette.rust,
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.close, color: Colors.white, size: 16.sp),
        );
      case StepState.upcoming:
        // Flutter has no dashed border, so we paint the circle ourselves
        return CustomPaint(
          size: Size(size, size),
          painter: _DashedCirclePainter(color: context.appPalette.champagane),
        );
    }
  }
}

class _DashedCirclePainter extends CustomPainter {
  _DashedCirclePainter({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.3;
    final path = Path()..addOval(Offset.zero & size);
    // 4px dash, 4px gap along the circle
    for (final PathMetric m in path.computeMetrics()) {
      double d = 0;
      while (d < m.length) {
        canvas.drawPath(m.extractPath(d, d + 4), paint);
        d += 8;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedCirclePainter old) => old.color != color;
}

// ---------------------------------------------------------------- visit details

class VisitDetailsCard extends StatelessWidget {
  const VisitDetailsCard({super.key, required this.tracked});
  final TrackedRequest tracked;

  @override
  Widget build(BuildContext context) {
    final r = tracked.request;
    // "floor 3, apartment 6 • client name"
    final extra = [
      if (tracked.addressDetails != null) tracked.addressDetails!,
      if (tracked.clientName != null) tracked.clientName!,
    ].join(' • ');

    return TrackCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l10n.visitDetailsTitle,
            style: _txt(18, weight: FontWeight.w800),
          ),
          SizedBox(height: 14.h),
          Text(currentDateLine(r), style: _txt(14.5, weight: FontWeight.w600)),
          if (tracked.address != null) ...[
            SizedBox(height: 10.h),
            Text(tracked.address!, style: _txt(14.5, weight: FontWeight.w600)),
          ],
          if (extra.isNotEmpty) ...[
            SizedBox(height: 10.h),
            Text(extra, style: _txt(13, color: context.appPalette.dimGray)),
          ],
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------- provider card

// Provider name, specialty + fee, and one single call button.
class ProviderCard extends StatelessWidget {
  const ProviderCard({super.key, required this.tracked, required this.onCall});
  final TrackedRequest tracked;
  final VoidCallback onCall;

  @override
  Widget build(BuildContext context) {
    final r = tracked.request;
    final fee = r.price == null
        ? null
        : context.l10n.visitFeeWithAmount(arNum(r.price!.toStringAsFixed(0)));
    final sub = [
      if (r.categoryName != null) DataTranslator.name(r.categoryName!),
      if (fee != null) fee,
    ].join(' • ');

    return TrackCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l10n.providerSpecialistLine(
              r.providerName ?? context.l10n.specialistLabel,
            ),
            style: _txt(18, weight: FontWeight.w800),
          ),
          if (sub.isNotEmpty) ...[
            SizedBox(height: 8.h),
            Text(sub, style: _txt(13, color: context.appPalette.dimGray)),
          ],
          SizedBox(height: 14.h),
          GestureDetector(
            onTap: onCall,
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 10.h),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: context.appPalette.rust,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.call, color: Colors.white, size: 20.sp),
                      SizedBox(width: 8.w),
                      Text(
                        context.l10n.callButton,
                        style: _txt(
                          15,
                          weight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  // like ride apps: the number is visible on the button
                  if (tracked.hasPhone)
                    Padding(
                      padding: EdgeInsets.only(top: 2.h),
                      child: Directionality(
                        textDirection: TextDirection.ltr,
                        child: Text(
                          arNum(tracked.providerPhone!),
                          style: _txt(12.5, color: Colors.white),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------- bottom buttons

class OutlineActionButton extends StatelessWidget {
  const OutlineActionButton({
    super.key,
    required this.label,
    required this.onPressed,
  });
  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onPressed,
    child: AnimatedOpacity(
      duration: const Duration(milliseconds: 150),
      // null onPressed = disabled, so it looks faded
      opacity: onPressed == null ? 0.45 : 1,
      child: Container(
        height: 54.h,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: context.appPalette.seaShell,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(color: context.appPalette.champagane),
        ),
        child: Text(label, style: _txt(15, weight: FontWeight.w800)),
      ),
    ),
  );
}

class TrackMessage extends StatelessWidget {
  const TrackMessage({
    super.key,
    required this.icon,
    required this.message,
    this.actionLabel,
    this.onAction,
  });
  final IconData icon;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.symmetric(vertical: 60.h, horizontal: 12.w),
    child: Column(
      children: [
        Icon(icon, color: context.appPalette.dimGray, size: 48.sp),
        SizedBox(height: 14.h),
        Text(
          message,
          textAlign: TextAlign.center,
          style: _txt(16, weight: FontWeight.w800),
        ),
        if (actionLabel != null && onAction != null) ...[
          SizedBox(height: 14.h),
          TextButton(
            onPressed: onAction,
            child: Text(
              actionLabel!,
              style: _txt(
                14,
                weight: FontWeight.w800,
                color: context.appPalette.rust,
              ),
            ),
          ),
        ],
      ],
    ),
  );
}
