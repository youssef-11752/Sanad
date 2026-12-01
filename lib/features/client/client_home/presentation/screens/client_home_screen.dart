import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:sanad/features/client/client_home/presentation/manager/client_home_provider.dart';
import 'package:sanad/features/client/client_home/presentation/widgets/home_header.dart';
import 'package:sanad/features/client/client_home/presentation/widgets/order_card.dart';
import 'package:sanad/features/client/client_home/presentation/widgets/provider_card.dart';
import 'package:sanad/features/client/client_home/presentation/widgets/service_card.dart';
import 'package:sanad/features/client/client_home/data/model/service_model.dart';
import 'package:sanad/features/client/divisions/data/model/model.dart';
import 'package:sanad/features/client/divisions/presentation/screens/category_details_screen.dart';
import 'package:sanad/l10n/app_localizations.dart';

import '../../../../../core/constants/colors.dart';

import 'package:sanad/core/l10n/data_translator.dart';

class ClientHomeScreen extends StatefulWidget {
  const ClientHomeScreen({super.key, required this.onBrowseCategories});

  final VoidCallback onBrowseCategories;

  @override
  State<ClientHomeScreen> createState() => _ClientHomeScreenState();
}

class _ClientHomeScreenState extends State<ClientHomeScreen> {
  String _serviceQuery = '';

  List<ServiceModel> _filterServices(List<ServiceModel> services) {
    final query = _serviceQuery.trim().toLowerCase();
    if (query.isEmpty) return services;

    return services.where((service) {
      final searchableText = [
        service.title,
        DataTranslator.name(service.title),
        service.iconKey,
        ...service.divisionsArr.map((division) => division.name),
        ...service.divisionsArr.map(
          (division) => DataTranslator.name(division.name),
        ),
      ].join(' ').toLowerCase();
      return searchableText.contains(query);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    // get data from the clienthomeprovider
    final homeProvider = context.watch<ClientHomeProvider>();
    final visibleServices = _filterServices(homeProvider.services);
    final l10n = AppLocalizations.of(context)!;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: context.appPalette.cream,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                HomeHeader(
                  onNotificationsTap: () => context.push('/notifications'),
                  onAssistantTap: () => context.push(
                    '/sanadAssistant',
                    extra: 'customer',
                  ),
                  onSearchChanged: (value) {
                    setState(() => _serviceQuery = value);
                  },
                ),
                SizedBox(height: 17),
                Container(
                  padding: const EdgeInsets.all(17),
                  decoration: BoxDecoration(
                    color: context.appPalette.darkTeal,
                    borderRadius: BorderRadius.circular(17),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Align(
                            alignment: Alignment.topRight,
                            child: Text(
                              l10n.homeBannerEyebrow,
                              style: TextStyle(
                                color: context.appPalette.seaShell,
                                fontSize: 14,
                              ),
                            ),
                          ),
                          Spacer(),
                          Align(
                            alignment: Alignment.topLeft,
                            child: Icon(
                              Icons.home_repair_service_outlined,
                              color: context.appPalette.seaShell,
                              size: 30,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 5),
                      Align(
                        alignment: Alignment.topRight,
                        child: Column(
                          children: [
                            Text(
                              l10n.homeBannerTitle,
                              textAlign: TextAlign.start,
                              style: TextStyle(
                                color: context.appPalette.seaShell,
                                fontSize: 19,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 7),
                            Text(
                              l10n.homeBannerDescription,
                              textAlign: TextAlign.start,
                              style: TextStyle(
                                color: context.appPalette.seaShell,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 13),
                      SizedBox(
                        height: 43,
                        child: ElevatedButton(
                          onPressed: widget.onBrowseCategories,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: context.appPalette.rust,
                            foregroundColor: context.appPalette.seaShell,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(9),
                            ),
                          ),
                          child: Text(
                            l10n.homeRequestServiceButton,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),

                Row(
                  children: [
                    Text(
                      l10n.homeServicePrompt,
                      style: TextStyle(
                        color: context.appPalette.rust,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    InkWell(
                      onTap: widget.onBrowseCategories,
                      child: Text(
                        l10n.allServices,
                        style: TextStyle(
                          color: context.appPalette.rust,
                          fontSize: 10,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),
                if (_serviceQuery.trim().isNotEmpty && visibleServices.isEmpty)
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Center(
                      child: Text(
                        l10n.noMatchingServices,
                        style: TextStyle(color: context.appPalette.dimGray),
                      ),
                    ),
                  )
                else
                  ServiceCards(
                    services: visibleServices,
                    onServiceTap: (serviceId) {
                      final service = homeProvider.services.firstWhere(
                        (item) => item.id == serviceId,
                      );
                      final iconKey = categoryIconGroup(
                        service.iconKey,
                        title: service.title,
                      );
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CategoryDetailsScreen(
                            categoryId: service.id,
                            categoryTitle: service.title,
                            categoryIconKey: iconKey,
                            categoryIcon:
                                kIcons[iconKey] ?? Icons.build_outlined,
                            divisionsArr: service.divisionsArr,
                          ),
                        ),
                      );
                    },
                  ),
                const SizedBox(height: 22),

                Row(
                  children: [
                    Text(
                      l10n.currentOrdersSection,
                      style: TextStyle(
                        color: context.appPalette.rust,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      l10n.trackRequest,
                      style: TextStyle(
                        color: context.appPalette.rust,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                if (homeProvider.isLoadingOrders)
                  Center(
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: CircularProgressIndicator(
                        color: context.appPalette.rust,
                      ),
                    ),
                  )
                else if (homeProvider.ordersError != null)
                  Center(
                    child: Column(
                      children: [
                        Text(
                          l10n.ordersLoadError,
                          style: TextStyle(color: context.appPalette.dimGray),
                        ),
                        TextButton(
                          onPressed: homeProvider.loadHomeData,
                          child: Text(l10n.retryButton),
                        ),
                      ],
                    ),
                  )
                else
                  OrderCards(orders: homeProvider.orders),
                const SizedBox(height: 22),

                Row(
                  children: [
                    Text(
                      l10n.homeRecommendedProviders,
                      style: TextStyle(
                        color: context.appPalette.rust,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      l10n.viewAll,
                      style: TextStyle(
                        color: context.appPalette.rust,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),
                if (homeProvider.isLoadingProviders)
                  Center(
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: CircularProgressIndicator(
                        color: context.appPalette.rust,
                      ),
                    ),
                  )
                else if (homeProvider.providersError != null)
                  Center(
                    child: Column(
                      children: [
                        Text(
                          l10n.couldNotLoadProviders,
                          style: TextStyle(color: context.appPalette.dimGray),
                        ),
                        TextButton(
                          onPressed: homeProvider.loadHomeData,
                          child: Text(l10n.retryButton),
                        ),
                      ],
                    ),
                  )
                else if (homeProvider.providers.isEmpty)
                  Center(
                    child: Text(
                      l10n.noProvidersAvailable,
                      style: TextStyle(color: context.appPalette.dimGray),
                    ),
                  )
                else
                  ProviderCards(providers: homeProvider.providers),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
