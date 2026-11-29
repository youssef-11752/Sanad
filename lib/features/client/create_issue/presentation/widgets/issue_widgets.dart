import 'dart:ui' show PathMetric;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sanad/core/constants/colors.dart';

/// Cairo comes from the app ThemeData, so we only set size/weight/color here.
TextStyle txt(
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

class IssueHeader extends StatelessWidget {
  const IssueHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.onBack,
  });

  final String title;
  final String subtitle;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            // In RTL the first child sits on the right, where the back arrow is.
            GestureDetector(
              onTap: onBack ?? () => Navigator.of(context).maybePop(),
              behavior: HitTestBehavior.opaque,
              child: Padding(
                padding: EdgeInsets.all(4.w),
                child: Icon(
                  Directionality.of(context) == TextDirection.rtl
                      ? Icons.arrow_forward_rounded
                      : Icons.arrow_back_rounded,
                  color: context.appPalette.darkTeal,
                  size: 22.sp,
                ),
              ),
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: Text(title, style: txt(24, weight: FontWeight.w800)),
            ),
          ],
        ),
        SizedBox(height: 6.h),
        Text(subtitle, style: txt(12.5, color: context.appPalette.dimGray)),
      ],
    );
  }
}

class FieldLabel extends StatelessWidget {
  const FieldLabel(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(bottom: 8.h),
    child: Text(
      text,
      style: txt(
        14,
        weight: FontWeight.w800,
        color: context.appPalette.darkTeal,
      ),
    ),
  );
}

/// Rounded cream input container used by every field.
class FieldBox extends StatelessWidget {
  const FieldBox({
    super.key,
    required this.child,
    this.onTap,
    this.minHeight = 50,
  });

  final Widget child;
  final VoidCallback? onTap;
  final double minHeight;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        constraints: BoxConstraints(minHeight: minHeight.h),
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 4.h),
        decoration: BoxDecoration(
          color: context.appPalette.seaShell,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: context.appPalette.champagane),
        ),
        // aligned to the start of the text direction (right in Arabic, left in English)
        alignment: AlignmentDirectional.centerStart,
        child: child,
      ),
    );
  }
}

/// A plain text input styled to sit inside [FieldBox].
class BareTextField extends StatelessWidget {
  const BareTextField({
    super.key,
    required this.controller,
    required this.hint,
    required this.onChanged,
    this.maxLines = 1,
    this.minLines,
  });

  final TextEditingController controller;
  final String hint;
  final ValueChanged<String> onChanged;
  final int maxLines;
  final int? minLines;

  @override
  Widget build(BuildContext context) => TextField(
    controller: controller,
    onChanged: onChanged,
    maxLines: maxLines,
    minLines: minLines,
    style: txt(14, color: context.appPalette.darkTeal),
    decoration: InputDecoration(
      hintText: hint,
      hintStyle: txt(14, color: context.appPalette.dimGray),
      // no border here, FieldBox draws it
      border: InputBorder.none,
      isDense: true,
      contentPadding: EdgeInsets.symmetric(vertical: 10.h),
    ),
  );
}

class TagChip extends StatelessWidget {
  const TagChip(this.text, {super.key, this.bg, this.fg});
  final String text;
  final Color? bg;
  final Color? fg;

  @override
  Widget build(BuildContext context) {
    final palette = context.appPalette;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: bg ?? palette.ivory,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Text(
        text,
        style: txt(12, weight: FontWeight.w800, color: fg ?? palette.rust),
      ),
    );
  }
}

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.loading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    // ignore taps while loading or disabled
    final enabled = onPressed != null && !loading;
    return GestureDetector(
      onTap: enabled ? onPressed : null,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 150),
        // faded look when disabled
        opacity: onPressed == null ? 0.5 : 1,
        child: Container(
          height: 54.h,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: context.appPalette.rust,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: loading
              ? SizedBox(
                  width: 22.w,
                  height: 22.w,
                  child: const CircularProgressIndicator(
                    strokeWidth: 2.4,
                    color: Colors.white,
                  ),
                )
              : Text(
                  label,
                  style: txt(15, weight: FontWeight.w800, color: Colors.white),
                ),
        ),
      ),
    );
  }
}

class InfoBanner extends StatelessWidget {
  const InfoBanner(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.all(14.w),
    decoration: BoxDecoration(
      color: context.appPalette.stoneWhite,
      borderRadius: BorderRadius.circular(12.r),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          Icons.verified_user_outlined,
          color: context.appPalette.darkTeal,
          size: 20.sp,
        ),
        SizedBox(width: 10.w),
        Expanded(
          child: Text(
            text,
            style: txt(12.5, color: context.appPalette.darkTeal, height: 1.6),
          ),
        ),
      ],
    ),
  );
}

/// White-ish rounded card used on the review screen.
class SectionCard extends StatelessWidget {
  const SectionCard({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: EdgeInsets.all(16.w),
    decoration: BoxDecoration(
      color: context.appPalette.seaShell,
      borderRadius: BorderRadius.circular(16.r),
      border: Border.all(color: context.appPalette.champagane),
    ),
    child: child,
  );
}

/// Dashed-border "add photo" tile.
class DashedTile extends StatelessWidget {
  const DashedTile({super.key, required this.label, required this.onTap});
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: CustomPaint(
        // Flutter has no dashed border, so we paint it ourselves
        painter: _DashedRRectPainter(
          color: context.appPalette.champagane,
          radius: 12.r,
        ),
        child: Container(
          height: 88.h,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: context.appPalette.seaShell,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.photo_camera_outlined,
                color: context.appPalette.darkTeal,
                size: 22.sp,
              ),
              SizedBox(height: 6.h),
              Text(label, style: txt(12, color: context.appPalette.dimGray)),
            ],
          ),
        ),
      ),
    );
  }
}

class _DashedRRectPainter extends CustomPainter {
  _DashedRRectPainter({required this.color, required this.radius});
  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(radius)),
      );
    // walk along the border: 5px dash then 4px gap
    for (final PathMetric m in path.computeMetrics()) {
      double d = 0;
      while (d < m.length) {
        canvas.drawPath(m.extractPath(d, d + 5), paint);
        d += 9;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedRRectPainter old) =>
      old.color != color || old.radius != radius;
}
