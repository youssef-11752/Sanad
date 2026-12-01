import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:sanad/core/constants/colors.dart';
import 'package:sanad/core/widgets/custom_text.dart';
import 'package:sanad/features/client/client_home/presentation/manager/client_home_provider.dart';
import 'package:sanad/features/client/client_home/presentation/widgets/provider_card.dart';
import 'package:sanad/features/client/divisions/data/model/model.dart';
import 'package:sanad/core/l10n/l10n_helper.dart';
import 'package:sanad/core/l10n/data_translator.dart';

class CategoryDetailsScreen extends StatefulWidget {
  final String categoryId;
  final String categoryTitle;
  final String categoryIconKey;
  final IconData categoryIcon;
  final List<DivisionModel> divisionsArr;

  const CategoryDetailsScreen({
    super.key,
    required this.categoryId,
    required this.categoryTitle,
    required this.categoryIconKey,
    required this.categoryIcon,
    required this.divisionsArr,
  });

  @override
  State<CategoryDetailsScreen> createState() => _CategoryDetailsScreenState();
}

class _CategoryDetailsScreenState extends State<CategoryDetailsScreen> {
  String? _selectedDivisionName;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ClientHomeProvider>();
    // Always show all providers of this category (no division filtering).
    final categoryProviders = provider.providersForCategory(widget.categoryId);

    return Scaffold(
      backgroundColor: context.appPalette.cream,
      body: SafeArea(
        child: RefreshIndicator(
          color: context.appPalette.rust,
          onRefresh: provider.loadHomeData,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            children: [
              Directionality(
                textDirection: Directionality.of(context),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Icon(
                        Directionality.of(context) == TextDirection.rtl
                            ? Icons.arrow_forward
                            : Icons.arrow_back,
                        color: context.appPalette.darkTeal,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        DataTranslator.name(widget.categoryTitle),
                        textAlign: TextAlign.start,
                        style: GoogleFonts.cairo(
                          color: context.appPalette.darkTeal,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Icon(
                      widget.categoryIcon,
                      color: context.appPalette.rust,
                      size: 28,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),
              AppText(context.l10n.categoryTagline),
              const SizedBox(height: 20),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 28, // Left and right
                  vertical: 18, // Top and bottom
                ),
                decoration: BoxDecoration(
                  color: context.appPalette.darkTeal,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: context.appPalette.darkTeal.withOpacity(0.12),
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x12000000),
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Icon at the top left
                    Align(
                      alignment: Alignment.topLeft,
                      child: Container(
                        width: 52,
                        height: 52,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: context.appPalette.cream.withOpacity(0.10),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(
                          kIcons[widget.categoryIconKey] ??
                              Icons.build_outlined,
                          color: context.appPalette.cream,
                          size: 30,
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // First text (bigger)
                    AppText(
                      context.l10n.categoryBannerTitle,
                      style: GoogleFonts.cairo(
                        color: context.appPalette.cream,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 6),

                    // Second text
                    AppText(
                      context.l10n.categoryBannerSubtitle,
                      style: GoogleFonts.cairo(
                        color: context.appPalette.cream,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),
              _SectionTitle(title: context.l10n.whatNeedsMaintenance),
              const SizedBox(height: 10),
              if (widget.divisionsArr.isEmpty)
                Text(
                  context.l10n.noSubcategories,
                  textAlign: TextAlign.start,
                  style: GoogleFonts.cairo(
                    color: context.appPalette.dimGray,
                    fontSize: 13,
                  ),
                )
              else
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: widget.divisionsArr.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 1,
                  ),
                  itemBuilder: (context, index) {
                    final division = widget.divisionsArr[index];
                    final isSelected = division.name == _selectedDivisionName;
                    return Material(
                      color: isSelected
                          ? context.appPalette.cream
                          : context.appPalette.seaShell,
                      borderRadius: BorderRadius.circular(16),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: () {
                          setState(() => _selectedDivisionName = division.name);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: isSelected
                                  ? context.appPalette.rust
                                  : context.appPalette.darkTeal.withOpacity(
                                      0.12,
                                    ),
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                division.iconDataFor(widget.categoryIconKey),
                                color: context.appPalette.darkTeal,
                                size: 26,
                              ),
                              const SizedBox(height: 8),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                ),
                                child: Text(
                                  DataTranslator.name(division.name),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.cairo(
                                    color: context.appPalette.darkTeal,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              const SizedBox(height: 24),
              _SectionTitle(title: context.l10n.specialistsInYourArea),
              const SizedBox(height: 10),
              if (provider.isLoadingProviders)
                Center(
                  child: Padding(
                    padding: EdgeInsets.all(20),
                    child: CircularProgressIndicator(
                      color: context.appPalette.rust,
                    ),
                  ),
                )
              else if (provider.providersError != null)
                Center(
                  child: Column(
                    children: [
                      Text(
                        context.l10n.couldNotLoadProviders,
                        style: GoogleFonts.cairo(
                          color: context.appPalette.dimGray,
                        ),
                      ),
                      TextButton(
                        onPressed: provider.loadHomeData,
                        child: Text(
                          context.l10n.retryButton,
                          style: GoogleFonts.cairo(
                            color: context.appPalette.rust,
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              else if (categoryProviders.isEmpty)
                Text(
                  context.l10n.noProvidersForCategory,
                  textAlign: TextAlign.start,
                  style: GoogleFonts.cairo(
                    color: context.appPalette.dimGray,
                    fontSize: 13,
                  ),
                )
              else
                ProviderCards(
                  providers: categoryProviders,
                  selectedDivisionName: _selectedDivisionName,
                  categoryId: widget.categoryId,
                  categoryTitle: widget.categoryTitle,
                ),

              Center(
                child: Container(
                  width: 160,
                  height: 54,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Center(
                    child: Text(
                      context.l10n.tapProviderToView,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      textAlign: TextAlign.start,
      style: GoogleFonts.cairo(
        color: context.appPalette.darkTeal,
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
