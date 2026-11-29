import 'package:flutter/material.dart';
import 'package:sanad/core/constants/colors.dart';
import 'package:sanad/features/client/create_issue/data/models/create_issue_models.dart';
import 'package:sanad/features/client/create_issue/presentation/manager/create_issue_provider.dart';
import 'package:sanad/features/client/create_issue/presentation/screens/describe_issue_screen.dart';
import 'package:sanad/features/client/provider_profile/data/model/provider_profile.dart';
import 'package:provider/provider.dart';
import 'package:sanad/core/l10n/l10n_helper.dart';
import 'package:sanad/core/l10n/data_translator.dart';

class Profile extends StatefulWidget {
  final String providerId;
  final String? selectedDivisionName;
  final String? categoryId;
  final String? categoryTitle;

  const Profile({
    super.key,
    required this.providerId,
    this.selectedDivisionName,
    this.categoryId,
    this.categoryTitle,
  });

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  late Future<ProviderProfile> _future;

  @override
  void initState() {
    super.initState();
    _future = ProviderProfile.fetch(widget.providerId);
  }

  void _retry() {
    setState(() => _future = ProviderProfile.fetch(widget.providerId));
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: Directionality.of(context),
      child: Scaffold(
        backgroundColor: context.appPalette.cream,
        body: SafeArea(
          child: Column(
            children: [
              // Top bar
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
                child: Row(
                  children: [
                    InkWell(
                      onTap: () => Navigator.maybePop(context),
                      child: Icon(
                        Directionality.of(context) == TextDirection.rtl
                            ? Icons.arrow_forward
                            : Icons.arrow_back,
                        color: context.appPalette.darkTeal,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      context.l10n.providerProfileTitle,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: context.appPalette.darkTeal,
                      ),
                    ),
                  ],
                ),
              ),

              // Loading / error / data
              Expanded(
                child: FutureBuilder<ProviderProfile>(
                  future: _future,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState != ConnectionState.done) {
                      return Center(
                        child: CircularProgressIndicator(
                          color: context.appPalette.darkTeal,
                        ),
                      );
                    }
                    if (snapshot.hasError) {
                      return Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              context.l10n.dataLoadError,
                              style: TextStyle(
                                color: context.appPalette.splashText,
                              ),
                            ),
                            const SizedBox(height: 12),
                            TextButton(
                              onPressed: _retry,
                              child: Text(
                                context.l10n.tryAgainButton,
                                style: TextStyle(
                                  color: context.appPalette.rust,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }
                    return _body(snapshot.data!);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _body(ProviderProfile p) {
    final categoryTitle = widget.categoryTitle ?? p.category;
    final badge = [
      if (p.isVerified) context.l10n.verifiedIdentity,
      context.l10n.yearsOfExperienceShort(ar(p.experienceYears)),
    ].join(' • ');

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  decoration: BoxDecoration(
                    color: context.appPalette.darkTeal,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      Container(
                        width: 72,
                        height: 72,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: context.appPalette.champagane,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          _initials(p.name),
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w800,
                            color: context.appPalette.darkTeal,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        p.name,
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w800,
                          color: context.appPalette.seaShell,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        context.l10n.specialistOf(
                          DataTranslator.name(p.category),
                        ),
                        style: TextStyle(
                          fontSize: 14,
                          color: context.appPalette.stoneWhite,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: context.appPalette.champagane,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          badge,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: context.appPalette.darkTeal,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Stats
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _Stat(
                      value: ar(p.completedVisits),
                      label: context.l10n.completedVisits,
                    ),
                    _Stat(
                      value: ar(p.experienceYears),
                      label: context.l10n.yearsOfExperienceLabel,
                    ),
                    _Stat(
                      value: ar(p.rating.toStringAsFixed(1)),
                      label: context.l10n.ratingLabel,
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // About
                _SectionTitle(context.l10n.aboutName(_firstName(p.name))),
                const SizedBox(height: 8),
                Text(
                  p.bio,
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.7,
                    color: context.appPalette.splashText,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _Chip(
                      context.l10n.checkedCategory(
                        DataTranslator.name(p.category),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // Coverage card
                _Card(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.l10n.coverageAndHours,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: context.appPalette.darkTeal,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        p.city,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: context.appPalette.splashText,
                        ),
                      ),
                      const SizedBox(height: 6),
                      // Not in the database yet, so this stays fixed for now
                      Text(
                        context.l10n.workingHoursLine,
                        style: TextStyle(
                          fontSize: 12,
                          color: context.appPalette.dimGray,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Visit fee card
                _Card(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.l10n.visitFeeColonAmount(ar(p.price)),
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: context.appPalette.darkTeal,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        context.l10n.diagnosisOnlyNote,
                        style: TextStyle(
                          fontSize: 12,
                          color: context.appPalette.dimGray,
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
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
          child: SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: () {
                final categoryId = widget.categoryId;
                if (categoryId == null) {
                  throw StateError(
                    'A category ID is required to create an issue.',
                  );
                }
                final providerPrice = double.tryParse(p.price) ?? 0;
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ChangeNotifierProvider(
                      create: (_) => CreateIssueProvider(
                        CreateIssueArgs(
                          provider: SelectedProvider(
                            id: p.id,
                            name: p.name,
                            specialty: context.l10n.specialistOf(
                              DataTranslator.name(categoryTitle),
                            ),
                            rating: p.rating,
                            visitFee: providerPrice > 0 ? providerPrice : 150,
                          ),
                          categoryId: int.parse(categoryId),
                          serviceName:
                              widget.selectedDivisionName ?? categoryTitle,
                          categoryLabel: widget.selectedDivisionName == null
                              ? categoryTitle
                              : '$categoryTitle • ${widget.selectedDivisionName}',
                        ),
                      ),
                      child: const DescribeIssueScreen(),
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: context.appPalette.rust,
                foregroundColor: context.appPalette.seaShell,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                context.l10n.requestVisitFrom(_firstName(p.name)),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ---------- helpers ----------

String ar(Object value) {
  if (!isArabicNow) return value.toString();
  const western = '0123456789';
  const arabic = '٠١٢٣٤٥٦٧٨٩';
  var s = value.toString().replaceAll('.', '٫');
  for (var i = 0; i < 10; i++) {
    s = s.replaceAll(western[i], arabic[i]);
  }
  return s;
}

String _firstName(String name) {
  final parts = name.trim().split(RegExp(r'\s+'));
  return parts.first;
}

String _initials(String name) {
  final parts = name.trim().split(RegExp(r'\s+'));
  if (parts.first.isEmpty) return isArabicNow ? '؟' : '?';
  return parts.take(2).map((p) => p[0]).join(' ');
}

// ---------- small widgets ----------

class _Stat extends StatelessWidget {
  final String value;
  final String label;
  const _Stat({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: context.appPalette.darkTeal,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(fontSize: 12, color: context.appPalette.dimGray),
        ),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w800,
        color: context.appPalette.darkTeal,
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String text;
  const _Chip(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: context.appPalette.stoneWhite,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: 12, color: context.appPalette.darkTeal),
      ),
    );
  }
}

class _Card extends StatelessWidget {
  final Widget child;
  const _Card({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.appPalette.seaShell,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.appPalette.beige),
      ),
      child: child,
    );
  }
}
