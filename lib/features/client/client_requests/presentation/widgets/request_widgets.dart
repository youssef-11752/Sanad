import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sanad/core/constants/colors.dart';
import 'package:sanad/core/l10n/data_translator.dart';
import 'package:sanad/core/l10n/l10n_helper.dart';
import 'package:sanad/core/utils/arabic_format.dart';

import '../../data/model/client_request.dart';

/// Cairo comes from the app ThemeData, here we only set size, weight and color.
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

/// Converts the digits inside the text to the digits of the selected language
/// (Arabic digits in Arabic, normal digits in English).
String arNum(Object value) => ar(value);

// db status -> text shown in the chip (translated)
String requestStatusLabel(ClientRequest r) =>
    r.status.isEmpty ||
        const [
          'pending',
          'accepted',
          'in_progress',
          'completed',
          'cancelled',
        ].contains(r.status)
    ? DataTranslator.status(r.status)
    : r.status;

/// Date line for current requests: weekday, day, month and time slot.
String currentDateLine(ClientRequest r) {
  final d = r.visitDate ?? r.createdAt;
  if (d == null) return appL10n.dateNotSet;
  final day = '${weekdayName(d.weekday)} ${arNum(d.day)} ${monthName(d.month)}';
  return r.timeSlot == null
      ? day
      : '$day • ${DataTranslator.timeSlot(r.timeSlot)}';
}

/// Date line for past requests: day, month and year.
String pastDateLine(ClientRequest r) {
  final d = r.visitDate ?? r.createdAt;
  if (d == null) return '';
  return '${arNum(d.day)} ${monthName(d.month)} ${arNum(d.year)}';
}

// "provider • category" line, skips whatever is missing
String? _subLine(ClientRequest r) {
  final parts = [
    r.providerName,
    r.categoryName == null ? null : DataTranslator.name(r.categoryName),
  ].whereType<String>().where((s) => s.isNotEmpty);
  return parts.isEmpty ? null : parts.join(' • ');
}

// ------------------------------------------------------------------- header

class RequestsHeader extends StatelessWidget {
  const RequestsHeader({super.key, this.onBack});
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            // in RTL the first child is on the right, so the arrow sits next to the title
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
              context.l10n.requestsTitle,
              style: _txt(30, weight: FontWeight.w800),
            ),
          ],
        ),
        SizedBox(height: 4.h),
        Text(
          context.l10n.requestsSubtitle,
          style: _txt(13, color: context.appPalette.dimGray),
        ),
      ],
    );
  }
}

// --------------------------------------------------------------------- tabs

class RequestsTabs extends StatelessWidget {
  const RequestsTabs({
    super.key,
    required this.currentCount,
    required this.pastCount,
    required this.currentSelected,
    required this.onCurrent,
    required this.onPast,
  });

  final int currentCount;
  final int pastCount;
  final bool currentSelected;
  final VoidCallback onCurrent;
  final VoidCallback onPast;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _TabButton(
            // the counts come from the provider lists
            label: context.l10n.currentRequestsTab(currentCount),
            selected: currentSelected,
            onTap: onCurrent,
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: _TabButton(
            label: context.l10n.pastRequestsTab(pastCount),
            selected: !currentSelected,
            onTap: onPast,
          ),
        ),
      ],
    );
  }
}

class _TabButton extends StatelessWidget {
  const _TabButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 52.h,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          // selected tab is filled red, the other one only has a border
          color: selected
              ? context.appPalette.rust
              : context.appPalette.seaShell,
          borderRadius: BorderRadius.circular(12.r),
          border: selected
              ? null
              : Border.all(color: context.appPalette.champagane),
        ),
        child: Text(
          label,
          style: _txt(
            15,
            weight: FontWeight.w800,
            color: selected ? Colors.white : context.appPalette.darkTeal,
          ),
        ),
      ),
    );
  }
}

// ------------------------------------------------------------------ section

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) =>
      Text(text, style: _txt(20, weight: FontWeight.w800));
}

// -------------------------------------------------------------------- cards

class _StatusChip extends StatelessWidget {
  const _StatusChip(this.text, {required this.bg, required this.fg});
  final String text;
  final Color bg;
  final Color fg;

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(10.r),
    ),
    child: Text(
      text,
      style: _txt(12, weight: FontWeight.w800, color: fg),
    ),
  );
}

class _CardShell extends StatelessWidget {
  const _CardShell({required this.child, this.onTap});
  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    // Material is needed so the InkWell ripple shows over the card color
    return Material(
      color: context.appPalette.seaShell,
      borderRadius: BorderRadius.circular(18.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18.r),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18.r),
            border: Border.all(color: context.appPalette.champagane),
          ),
          child: child,
        ),
      ),
    );
  }
}

// request code on one side, status chip on the other (Spacer in between)
Widget _topRow(BuildContext context, ClientRequest r, Widget chip) => Row(
  children: [
    if (r.requestCode != null)
      Text(
        r.requestCode!,
        style: _txt(12.5, color: context.appPalette.dimGray),
      ),
    const Spacer(),
    chip,
  ],
);

/// Card for a current request, with the red track button under it.
class CurrentRequestCard extends StatelessWidget {
  const CurrentRequestCard({
    super.key,
    required this.request,
    required this.onTrack,
    required this.onTap,
    required this.onEdit,
    required this.onCancel,
  });

  final ClientRequest request;
  final VoidCallback onTrack;
  final VoidCallback onTap;
  final VoidCallback? onEdit;
  final VoidCallback? onCancel;

  @override
  Widget build(BuildContext context) {
    final sub = _subLine(request);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _CardShell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _topRow(
                context,
                request,
                _StatusChip(
                  requestStatusLabel(request),
                  bg: context.appPalette.stoneWhite,
                  fg: context.appPalette.darkTeal,
                ),
              ),
              SizedBox(height: 12.h),
              Text(
                DataTranslator.name(request.title),
                style: _txt(19, weight: FontWeight.w800),
              ),
              if (sub != null) ...[
                SizedBox(height: 8.h),
                Text(sub, style: _txt(13, color: context.appPalette.dimGray)),
              ],
              SizedBox(height: 8.h),
              Text(
                currentDateLine(request),
                style: _txt(13.5, weight: FontWeight.w600),
              ),
            ],
          ),
        ),
        // edit and cancel only make sense before the provider accepts
        if (request.status == 'pending') ...[
          SizedBox(height: 8.h),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  // onEdit is null when another action is running, which disables the button
                  onPressed: onEdit,
                  icon: const Icon(Icons.edit_outlined),
                  label: Text(context.l10n.editButton),
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onCancel,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: context.appPalette.rust,
                    side: BorderSide(color: context.appPalette.rust),
                  ),
                  icon: const Icon(Icons.delete_outline),
                  label: Text(context.l10n.cancelRequestButton),
                ),
              ),
            ],
          ),
        ],
        SizedBox(height: 14.h),
        GestureDetector(
          // main action of the card
          onTap: onTrack,
          child: Container(
            height: 54.h,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: context.appPalette.rust,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Text(
              // old orders have no code
              request.requestCode == null
                  ? context.l10n.trackRequestButton
                  : context.l10n.trackRequestCode(
                      request.requestCode.toString(),
                    ),
              style: _txt(15, weight: FontWeight.w800, color: Colors.white),
            ),
          ),
        ),
        SizedBox(height: 14.h),
      ],
    );
  }
}

/// Card for a past visit (completed or cancelled).
class PastRequestCard extends StatelessWidget {
  const PastRequestCard({
    super.key,
    required this.request,
    required this.onTap,
  });

  final ClientRequest request;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cancelled = request.isCancelled;
    final sub = _subLine(request);
    final date = pastDateLine(request);

    return Padding(
      padding: EdgeInsets.only(bottom: 14.h),
      child: _CardShell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _topRow(
              context,
              request,
              _StatusChip(
                requestStatusLabel(request),
                bg: cancelled
                    ? context.appPalette.cancelledBg
                    : context.appPalette.stoneWhite,
                fg: cancelled
                    ? context.appPalette.rust
                    : context.appPalette.darkTeal,
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              DataTranslator.name(request.title),
              style: _txt(17, weight: FontWeight.w800),
            ),
            if (sub != null) ...[
              SizedBox(height: 8.h),
              Text(sub, style: _txt(13, color: context.appPalette.dimGray)),
            ],
            if (date.isNotEmpty) ...[
              SizedBox(height: 6.h),
              Text(date, style: _txt(13, color: context.appPalette.dimGray)),
            ],
            SizedBox(height: 8.h),
            // cancelled shows a note, completed shows the details link
            if (cancelled)
              Text(
                context.l10n.requestCancelledDot,
                style: _txt(13, color: context.appPalette.darkTeal),
              )
            else
              Text(
                context.l10n.viewDetailsAndInvoice,
                style: _txt(
                  13,
                  weight: FontWeight.w700,
                  color: context.appPalette.rust,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// The light button at the end of the list (new service).
class NewServiceButton extends StatelessWidget {
  const NewServiceButton({super.key, required this.onPressed});
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onPressed,
    child: Container(
      height: 54.h,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: context.appPalette.seaShell,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: context.appPalette.champagane),
      ),
      child: Text(
        context.l10n.requestNewServiceButton,
        style: _txt(15, weight: FontWeight.w800),
      ),
    ),
  );
}

// -------------------------------------------------------------------- states

// one widget for the login / empty / error messages
class RequestsMessage extends StatelessWidget {
  const RequestsMessage({
    super.key,
    required this.icon,
    required this.message,
    this.description,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String message;
  final String? description;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 36.h, horizontal: 12.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: context.appPalette.dimGray, size: 48.sp),
          SizedBox(height: 14.h),
          Text(
            message,
            textAlign: TextAlign.center,
            style: _txt(16, weight: FontWeight.w800),
          ),
          if (description != null) ...[
            SizedBox(height: 8.h),
            Text(
              description!,
              textAlign: TextAlign.center,
              style: _txt(13, color: context.appPalette.dimGray, height: 1.6),
            ),
          ],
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
}

// ----------------------------------------------------------- details sheet

Future<void> showRequestDetails(BuildContext context, ClientRequest r) {
  // small helper: one label/value line, hidden when the value is empty
  Widget row(String label, String? value) {
    if (value == null || value.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: EdgeInsets.only(bottom: 14.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              label,
              style: _txt(13, color: context.appPalette.dimGray),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            flex: 2,
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: _txt(13.5, weight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }

  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: context.appPalette.seaShell,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(22.r)),
    ),
    builder: (ctx) => Directionality(
      textDirection: Directionality.of(context),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 24.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 42.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: context.appPalette.champagane,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                ),
              ),
              SizedBox(height: 18.h),
              Text(
                context.l10n.requestDetailsTitle,
                style: _txt(20, weight: FontWeight.w800),
              ),
              SizedBox(height: 18.h),
              row(context.l10n.requestNumberLabel, r.requestCode),
              row(context.l10n.serviceLabel, DataTranslator.name(r.title)),
              row(context.l10n.specialistLabel, r.providerName),
              row(context.l10n.requestStatusLabel, requestStatusLabel(r)),
              row(
                context.l10n.appointmentLabel,
                r.isCurrent ? currentDateLine(r) : pastDateLine(r),
              ),
              row(context.l10n.addressLabel, r.address),
              row(context.l10n.problemDescriptionLabel, r.description),
              row(
                context.l10n.visitFeeLabel,
                // price is a number in the db, shown as whole pounds
                r.price == null
                    ? null
                    : context.l10n.moneyAmount(
                        arNum(r.price!.toStringAsFixed(0)),
                      ),
              ),
              SizedBox(height: 6.h),
              GestureDetector(
                onTap: () => Navigator.pop(ctx),
                child: Container(
                  height: 50.h,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: context.appPalette.darkTeal,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Text(
                    context.l10n.closeButton,
                    style: _txt(
                      15,
                      weight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
