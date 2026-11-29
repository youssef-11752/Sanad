import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:sanad/core/constants/colors.dart';

import 'package:sanad/core/utils/arabic_format.dart';
import 'package:sanad/features/client/track_request/presentation/screens/track_request_screen.dart';

import '../manager/create_issue_provider.dart';
import '../widgets/issue_widgets.dart';

import 'package:sanad/core/l10n/l10n_helper.dart';

/// Step 3: "راجع طلب الزيارة"
/// Pushed from DescribeIssueScreen with the same CreateIssueProvider.
class ReviewRequestScreen extends StatelessWidget {
  const ReviewRequestScreen({super.key});

  Future<void> _submit(BuildContext context) async {
    final p = context.read<CreateIssueProvider>();
    // submit returns null when something failed, the text is in p.error
    final created = await p.submit();
    // the screen may be closed while we wait for the network
    if (!context.mounted) return;

    if (created == null) {
      // show the error message from the provider
      await showDialog<void>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(context.l10n.issueSubmitFailedTitle),
          content: Text(p.error ?? context.l10n.issueGenericProblem),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(context.l10n.okayButton),
            ),
          ],
        ),
      );
      return;
    }

    // success: go straight to the tracking screen of the new order.
    // pushReplacement removes the review screen so back doesn't return to the form.
    Navigator.of(context).pushReplacement(
      TrackRequestScreen.route(created.orderId, goToRequestsOnBack: true),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<CreateIssueProvider>();
    final args = p.args;
    final prov = args.provider;
    final client = p.profile;

    return Scaffold(
      backgroundColor: context.appPalette.cream,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(24.w, 16.h, 24.w, 16.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    IssueHeader(
                      title: context.l10n.reviewVisitTitle,
                      subtitle: context.l10n.reviewStepsSubtitle(
                        ar(3),
                        ar(3),
                        prov.firstName,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: TagChip(
                        context.l10n.draftRequestChip,
                        bg: context.appPalette.stoneWhite,
                        fg: context.appPalette.darkTeal,
                      ),
                    ),
                    SizedBox(height: 16.h),

                    // ---- service + description ----
                    SectionCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            args.serviceName,
                            style: txt(18, weight: FontWeight.w800),
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            p.description.trim(),
                            style: txt(
                              13,
                              color: context.appPalette.dimGray,
                              height: 1.6,
                            ),
                          ),
                          if (client != null) ...[
                            SizedBox(height: 8.h),
                            Text(
                              [
                                client.fullName,
                                if (client.phone != null) ar(client.phone!),
                              ].join(' • '),
                              style: txt(
                                12.5,
                                color: context.appPalette.dimGray,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    SizedBox(height: 12.h),

                    // ---- provider ----
                    SectionCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 56.w,
                                height: 56.w,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: context.appPalette.stoneWhite,
                                  borderRadius: BorderRadius.circular(16.r),
                                ),
                                child: Text(
                                  prov.initials,
                                  style: txt(20, weight: FontWeight.w800),
                                ),
                              ),
                              SizedBox(width: 12.w),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      prov.name,
                                      style: txt(16, weight: FontWeight.w800),
                                    ),
                                    if (prov.specialty.isNotEmpty)
                                      Text(
                                        prov.specialty,
                                        style: txt(
                                          12.5,
                                          color: context.appPalette.dimGray,
                                        ),
                                      ),
                                    if (prov.rating != null)
                                      Text(
                                        // rating, count and distance are optional, so the text is built piece by piece
                                        '★ ${formatRating(prov.rating!)}'
                                        '${prov.ratingsCount != null ? ' (${context.l10n.reviewsCountSuffix.replaceAll('{count}', ar(prov.ratingsCount!))})' : ''}'
                                        '${prov.distanceKm != null ? ' • ${context.l10n.distanceAwayKm(ar(prov.distanceKm!.toStringAsFixed(prov.distanceKm! % 1 == 0 ? 0 : 1)))}' : ''}',
                                        style: txt(
                                          12,
                                          color: context.appPalette.dimGray,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 12.h),
                          Row(
                            children: [
                              Text(
                                context.l10n.visitFeeShort(
                                  formatMoney(prov.visitFee),
                                ),
                                style: txt(
                                  12.5,
                                  color: context.appPalette.dimGray,
                                ),
                              ),
                              const Spacer(),
                              if (prov.isVerified)
                                TagChip(
                                  prov.availableTomorrow
                                      ? context.l10n.verifiedAvailableTomorrow
                                      : context.l10n.verifiedBadge,
                                  bg: context.appPalette.stoneWhite,
                                  fg: context.appPalette.darkTeal,
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 12.h),

                    // ---- visit details ----
                    SectionCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            context.l10n.visitDetailsTitle,
                            style: txt(16, weight: FontWeight.w800),
                          ),
                          SizedBox(height: 10.h),
                          Text(
                            // ! is safe here, the review button needs a date and a slot
                            '${formatDateWithDay(p.visitDate!)} • ${p.slot!.label}',
                            style: txt(13.5),
                          ),
                          SizedBox(height: 6.h),
                          Text(p.address.trim(), style: txt(13.5)),
                          if (p.addressDetails.trim().isNotEmpty ||
                              (client?.fullName.isNotEmpty ?? false)) ...[
                            SizedBox(height: 6.h),
                            Text(
                              [
                                if (p.addressDetails.trim().isNotEmpty)
                                  p.addressDetails.trim(),
                                if (client?.fullName.isNotEmpty ?? false)
                                  client!.fullName,
                              ].join(' • '),
                              style: txt(
                                12.5,
                                color: context.appPalette.dimGray,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    SizedBox(height: 12.h),

                    // ---- cost ----
                    SectionCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            context.l10n.clearCostTitle,
                            style: txt(16, weight: FontWeight.w800),
                          ),
                          SizedBox(height: 10.h),
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  context.l10n.visitAndDiagnosisFee,
                                  style: txt(13.5),
                                ),
                              ),
                              Text(
                                formatMoney(prov.visitFee),
                                style: txt(18, weight: FontWeight.w800),
                              ),
                            ],
                          ),
                          SizedBox(height: 10.h),
                          Text(
                            context.l10n.visitFeeNote1,
                            style: txt(
                              12,
                              color: context.appPalette.dimGray,
                              height: 1.6,
                            ),
                          ),
                          SizedBox(height: 6.h),
                          Text(
                            context.l10n.visitFeeNote2,
                            style: txt(
                              12,
                              color: context.appPalette.dimGray,
                              height: 1.6,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 12.h),
                    InfoBanner(context.l10n.cancellationPolicyNote),
                    SizedBox(height: 14.h),

                    // ---- terms ----
                    GestureDetector(
                      // custom checkbox, toggles the terms flag
                      onTap: () => p.setTerms(!p.termsAccepted),
                      behavior: HitTestBehavior.opaque,
                      child: Row(
                        children: [
                          Container(
                            width: 22.w,
                            height: 22.w,
                            decoration: BoxDecoration(
                              color: p.termsAccepted
                                  ? context.appPalette.darkTeal
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(6.r),
                              border: Border.all(
                                color: context.appPalette.darkTeal,
                                width: 1.4,
                              ),
                            ),
                            child: p.termsAccepted
                                ? Icon(
                                    Icons.check,
                                    size: 15.sp,
                                    color: Colors.white,
                                  )
                                : null,
                          ),
                          SizedBox(width: 10.w),
                          Expanded(
                            child: Text(
                              context.l10n.agreeVisitFeePolicy,
                              style: txt(
                                12.5,
                                color: context.appPalette.dimGray,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(24.w, 4.h, 24.w, 12.h),
              child: Column(
                children: [
                  PrimaryButton(
                    label: context.l10n.confirmAndSendVisit,
                    // spinner inside the button while sending
                    loading: p.submitting,
                    // disabled until the terms are accepted
                    onPressed: p.canSubmit ? () => _submit(context) : null,
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    context.l10n.afterAcceptNote,
                    style: txt(11.5, color: context.appPalette.dimGray),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
