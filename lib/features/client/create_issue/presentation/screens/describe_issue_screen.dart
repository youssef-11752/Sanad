import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:sanad/core/constants/colors.dart';

import 'package:sanad/core/utils/arabic_format.dart';

import '../../data/models/create_issue_models.dart';
import '../manager/create_issue_provider.dart';
import '../widgets/issue_widgets.dart';
import 'review_request_screen.dart';

import 'package:sanad/core/l10n/l10n_helper.dart';
import 'package:sanad/core/l10n/data_translator.dart';

/// Step 1: "احكي لنا عن العطل"
/// Must be built under a `ChangeNotifierProvider<CreateIssueProvider>`.
class DescribeIssueScreen extends StatefulWidget {
  const DescribeIssueScreen({super.key});

  @override
  State<DescribeIssueScreen> createState() => _DescribeIssueScreenState();
}

class _DescribeIssueScreenState extends State<DescribeIssueScreen> {
  final _description = TextEditingController();
  final _address = TextEditingController();
  final _details = TextEditingController();
  // one provider instance, also passed to the review screen
  late final CreateIssueProvider _p;

  @override
  void initState() {
    super.initState();
    // read, not watch, because we are inside initState
    _p = context.read<CreateIssueProvider>();
    // restore the text when the client comes back from the review screen
    _description.text = _p.description;
    _address.text = _p.address;
    _details.text = _p.addressDetails;
    _p.addListener(_syncPrefilledAddress);
  }

  // The profile loads async and pre-fills the address once.
  void _syncPrefilledAddress() {
    if (_address.text.isEmpty && _p.address.isNotEmpty) {
      _address.text = _p.address;
    }
  }

  @override
  void dispose() {
    // the provider lives longer than this screen, so remove the listener
    _p.removeListener(_syncPrefilledAddress);
    _description.dispose();
    _address.dispose();
    _details.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    // from today up to 30 days ahead
    final picked = await showDatePicker(
      context: context,
      initialDate: _p.visitDate ?? now.add(const Duration(days: 1)),
      firstDate: now,
      lastDate: now.add(const Duration(days: 30)),
    );
    if (picked != null) _p.setDate(picked);
  }

  Future<void> _pickSlot() async {
    // the sheet gives back the chosen slot through Navigator.pop
    final picked = await showModalBottomSheet<TimeSlot>(
      context: context,
      backgroundColor: context.appPalette.cream,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (_) => SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.l10n.issuePickTimeTitle,
                style: txt(16, weight: FontWeight.w800),
              ),
              SizedBox(height: 12.h),
              for (final s in TimeSlot.all)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(DataTranslator.timeSlot(s.label), style: txt(14)),
                  // check icon on the selected slot
                  trailing: _p.slot == s
                      ? Icon(Icons.check_circle, color: context.appPalette.rust)
                      : null,
                  onTap: () => Navigator.pop(context, s),
                ),
            ],
          ),
        ),
      ),
    );
    if (picked != null) _p.setSlot(picked);
  }

  void _addPhoto() {
    // max 3 photos
    if (_p.photos.length >= CreateIssueProvider.maxPhotos) return;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: context.appPalette.cream,
      builder: (_) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(
                Icons.photo_camera_outlined,
                color: context.appPalette.darkTeal,
              ),
              title: Text(context.l10n.camera, style: txt(14)),
              onTap: () {
                Navigator.pop(context);
                _p.addPhoto(ImageSource.camera);
              },
            ),
            ListTile(
              leading: Icon(
                Icons.photo_library_outlined,
                color: context.appPalette.darkTeal,
              ),
              title: Text(context.l10n.gallery, style: txt(14)),
              onTap: () {
                Navigator.pop(context);
                _p.addPhoto(ImageSource.gallery);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _goReview() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        // .value reuses the same provider so the form data is kept on the next screen
        builder: (_) => ChangeNotifierProvider<CreateIssueProvider>.value(
          value: _p,
          child: const ReviewRequestScreen(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // watch = the screen rebuilds when the form state changes
    final p = context.watch<CreateIssueProvider>();
    final args = p.args;

    return Scaffold(
      backgroundColor: context.appPalette.cream,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(24.w, 16.h, 24.w, 16.h),
                // hide the keyboard when the user scrolls
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    IssueHeader(
                      title: context.l10n.issueHeaderTitle,
                      subtitle: context.l10n.issueStepsSubtitle,
                    ),
                    SizedBox(height: 18.h),
                    Row(
                      children: [
                        TagChip(DataTranslator.joined(args.categoryLabel)),
                        const Spacer(),
                        GestureDetector(
                          // change service = just go back
                          onTap: () => Navigator.of(context).maybePop(),
                          child: TagChip(
                            context.l10n.changeService,
                            bg: context.appPalette.stoneWhite,
                            fg: context.appPalette.darkTeal,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 18.h),
                    FieldLabel(context.l10n.serviceTypeLabel),
                    FieldBox(
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              DataTranslator.name(args.serviceName),
                              style: txt(14),
                            ),
                          ),
                          Icon(
                            Icons.local_laundry_service_outlined,
                            color: context.appPalette.darkTeal,
                            size: 20.sp,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 18.h),
                    FieldLabel(context.l10n.problemDescriptionLabel),
                    FieldBox(
                      minHeight: 110,
                      child: BareTextField(
                        controller: _description,
                        hint: context.l10n.issueDescriptionHint,
                        // every change goes straight to the provider
                        onChanged: p.setDescription,
                        minLines: 4,
                        maxLines: 6,
                      ),
                    ),
                    SizedBox(height: 18.h),
                    FieldLabel(context.l10n.issuePhotosLabel),
                    Row(
                      children: [
                        Expanded(
                          child: DashedTile(
                            label: context.l10n.devicePhoto,
                            onTap: _addPhoto,
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: DashedTile(
                            label: context.l10n.faultCodePhoto,
                            onTap: _addPhoto,
                          ),
                        ),
                      ],
                    ),
                    // small previews of the picked photos, each with a remove button
                    if (p.photos.isNotEmpty) ...[
                      SizedBox(height: 10.h),
                      SizedBox(
                        height: 64.h,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: p.photos.length,
                          separatorBuilder: (_, _) => SizedBox(width: 8.w),
                          itemBuilder: (_, i) => Stack(
                            clipBehavior: Clip.none,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10.r),
                                child: Image.memory(
                                  p.photos[i].bytes,
                                  width: 64.h,
                                  height: 64.h,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              // directional so the x button follows RTL
                              PositionedDirectional(
                                top: -6,
                                end: -6,
                                child: GestureDetector(
                                  onTap: () => p.removePhoto(i),
                                  child: Container(
                                    padding: const EdgeInsets.all(2),
                                    decoration: BoxDecoration(
                                      color: context.appPalette.rust,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      Icons.close,
                                      size: 12.sp,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                    SizedBox(height: 8.h),
                    Text(
                      context.l10n.issuePhotosHint(
                        ar(CreateIssueProvider.maxPhotos),
                      ),
                      style: txt(11.5, color: context.appPalette.dimGray),
                    ),
                    SizedBox(height: 18.h),
                    FieldLabel(context.l10n.visitAddressLabel),
                    FieldBox(
                      child: Row(
                        children: [
                          Expanded(
                            child: BareTextField(
                              controller: _address,
                              hint: context.l10n.addressHint,
                              onChanged: p.setAddress,
                            ),
                          ),
                          Icon(
                            Icons.location_on_outlined,
                            color: context.appPalette.darkTeal,
                            size: 20.sp,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 18.h),
                    FieldLabel(context.l10n.addressDetailsLabel),
                    FieldBox(
                      child: BareTextField(
                        controller: _details,
                        hint: context.l10n.addressDetailsHint,
                        onChanged: p.setAddressDetails,
                      ),
                    ),
                    SizedBox(height: 18.h),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              FieldLabel(context.l10n.visitDayLabel),
                              FieldBox(
                                onTap: _pickDate,
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        // show a hint until a date is picked
                                        p.visitDate == null
                                            ? context.l10n.chooseDay
                                            : formatDate(p.visitDate!),
                                        style: txt(
                                          13.5,
                                          color: p.visitDate == null
                                              ? context.appPalette.dimGray
                                              : context.appPalette.darkTeal,
                                        ),
                                      ),
                                    ),
                                    Icon(
                                      Icons.calendar_today_outlined,
                                      color: context.appPalette.darkTeal,
                                      size: 18.sp,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              FieldLabel(context.l10n.suitableTimeLabel),
                              FieldBox(
                                onTap: _pickSlot,
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        p.slot == null
                                            ? context.l10n.chooseTime
                                            : DataTranslator.timeSlot(
                                                p.slot!.label,
                                              ),
                                        style: txt(
                                          13.5,
                                          color: p.slot == null
                                              ? context.appPalette.dimGray
                                              : context.appPalette.darkTeal,
                                        ),
                                      ),
                                    ),
                                    Icon(
                                      Icons.access_time,
                                      color: context.appPalette.darkTeal,
                                      size: 18.sp,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 18.h),
                    InfoBanner(
                      context.l10n.issueWillSendTo(args.provider.name),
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
                    label: context.l10n.reviewRequestButton,
                    // null = disabled until the form is valid
                    onPressed: p.canReview ? _goReview : null,
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    context.l10n.issueNoBookingYet,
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
