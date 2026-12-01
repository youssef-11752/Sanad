import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:sanad/features/provider/provider_home/presentation/cubit/home_cubit.dart';
import 'package:sanad/core/widgets/app_state_views.dart';
import 'package:sanad/core/constants/colors.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sanad/l10n/app_localizations.dart';
import 'package:sanad/features/provider/provider_botton_navigation_bar/presentation/widgets/Navigation_Controller.dart';
import 'package:sanad/features/provider/provider_home/presentation/widgets/AppBarActions.dart';
import 'package:sanad/features/provider/provider_home/presentation/widgets/CurrentlyOrders.dart';
import 'package:sanad/features/provider/provider_home/presentation/widgets/Dashboard.dart';
import 'package:sanad/features/provider/provider_home/presentation/widgets/NewOrder.dart';
import 'package:sanad/features/provider/provider_home/presentation/widgets/NotificationButton.dart';
import 'package:sanad/features/provider/provider_home/presentation/widgets/ProviderInfo.dart';

class ProviderHomePage extends StatelessWidget {
  const ProviderHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        if (state is HomeLoading) {
          return const AppLoadingView();
        }
        if (state is HomeError) {
          return AppErrorView(
            message: state.message,
            onRetry: () => context.read<HomeCubit>().load(),
          );
        }
        return _buildContent(context, state as HomeLoaded);
      },
    );
  }

  Widget _buildContent(BuildContext context, HomeLoaded data) {
    final localizations = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: context.appPalette.cream,

      appBar: PreferredSize(
        preferredSize: Size.fromHeight(75),

        child: AppBar(
          backgroundColor: context.appPalette.cream,

          leadingWidth: 110,
          leading: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const NotificationButton(),
              GestureDetector(
                onTap: () => context.push(
                  '/sanadAssistant',
                  extra: 'provider',
                ),
                child: Container(
                  height: 50,
                  width: 40,
                  alignment: Alignment.center,
                  child: Icon(
                    Icons.smart_toy_outlined,
                    color: context.appPalette.darkTeal,
                    size: 26,
                  ),
                ),
              ),
            ],
          ),

          actionsPadding: EdgeInsetsDirectional.only(end: 15, top: 3),
          actions: [AppBarActions(name: data.profile.firstName)],
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 25, vertical: 25),

            child: Column(
              spacing: 15,
              children: [
                Providerinfo(profile: data.profile),

                Dashboard(
                  rating: data.profile.rating,
                  weeklyVisits: data.weeklyVisits,
                  matchingCount: data.requests.length,
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    Text(
                      localizations!.matchingRequests(data.requests.length),

                      style: TextStyle(
                        shadows: [
                          Shadow(
                            color: context.appPalette.boxshadowcolor,
                            offset: Offset(5, 5),
                            blurRadius: 9,
                          ),
                        ],
                        fontSize: 19,
                        fontFamily: "Cairo",
                        fontWeight: FontWeight.w700,
                        color: context.appPalette.dimGray,
                      ),
                    ),

                    GestureDetector(
                      onTap: () => context.read<HomeCubit>().load(),

                      child: Text(
                        localizations.refresh,

                        style: TextStyle(
                          fontSize: 12,
                          fontFamily: "Cairo",
                          fontWeight: FontWeight.w600,
                          color: context.appPalette.rust,
                        ),
                      ),
                    ),
                  ],
                ),

                Container(
                  width: double.infinity,
                  height: 58,

                  padding: EdgeInsetsDirectional.only(start: 20, top: 10),

                  decoration: BoxDecoration(
                    color: context.appPalette.stoneWhite,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(width: 1.3, color: context.appPalette.cream),
                    boxShadow: [
                      BoxShadow(
                        color: context.appPalette.boxshadowcolor,
                        offset: Offset(5, 5),
                        blurRadius: 9,
                      ),
                    ],
                  ),

                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 10,
                    children: [
                      SvgPicture.asset(
                        'assets/icons/shield-check.svg',
                        color: context.appPalette.darkTeal,
                      ),

                      SizedBox(
                        width: 250,

                        child: Text(
                          localizations.matchingNotice,
                          maxLines: 2,

                          style: TextStyle(
                            fontSize: 12,
                            fontFamily: "Cairo",
                            fontWeight: FontWeight.w400,
                            color: context.appPalette.darkTeal,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                for (final request in data.requests) ...[
                  Neworder(request: request),
                  SizedBox(height: 15),
                ],

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    Text(
                      localizations.currentOrders,

                      style: TextStyle(
                        shadows: [
                          Shadow(
                            color: context.appPalette.boxshadowcolor,
                            offset: Offset(5, 5),
                            blurRadius: 9,
                          ),
                        ],
                        fontSize: 19,
                        fontFamily: "Cairo",
                        fontWeight: FontWeight.w700,
                        color: context.appPalette.dimGray,
                      ),
                    ),

                    GestureDetector(
                      onTap: () => bottomNavIndex.value = 1,

                      child: Text(
                        localizations.viewAll,

                        style: TextStyle(
                          fontSize: 12,
                          fontFamily: "Cairo",
                          fontWeight: FontWeight.w600,
                          color: context.appPalette.rust,
                        ),
                      ),
                    ),
                  ],
                ),

                for (final order in data.currentOrders) ...[
                  Currentlyorders(order: order),
                  SizedBox(height: 20),
                ],

                Text(
                  localizations.homeTagline,

                  style: TextStyle(
                    shadows: [
                      Shadow(
                        color: context.appPalette.boxshadowcolor,
                        offset: Offset(5, 5),
                        blurRadius: 7,
                      ),
                    ],
                    color: context.appPalette.darkTeal,
                    fontSize: 11,
                    fontFamily: "Cairo",
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
