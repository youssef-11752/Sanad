import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sanad/features/provider/provider_matching_request/presentation/cubit/matching_request_cubit.dart';
import 'package:sanad/features/provider/provider_home/presentation/cubit/home_cubit.dart';
import 'package:sanad/features/provider/provider_jobs/presentation/cubit/jobs_cubit.dart';
import 'package:sanad/core/widgets/app_state_views.dart';
import 'package:sanad/core/utils/formatters.dart';
import 'package:sanad/core/constants/colors.dart';
import 'package:sanad/features/provider/provider_matching_request/presentation/widgets/Accept_Button.dart';

import 'package:sanad/features/provider/provider_matching_request/presentation/widgets/Client_Info.dart';
import 'package:sanad/features/provider/provider_matching_request/presentation/widgets/Price_info.dart';
import 'package:sanad/features/provider/provider_matching_request/presentation/widgets/Problem_Info.dart';
import 'package:sanad/features/provider/provider_matching_request/presentation/widgets/Reject_Button.dart';
import 'package:sanad/features/provider/provider_matching_request/presentation/widgets/Schedule_Info.dart';
import 'package:sanad/features/provider/provider_matching_request/presentation/widgets/Warning_Notice.dart';
import 'package:sanad/l10n/app_localizations.dart';

class ProviderMatchingRequest extends StatelessWidget {
  const ProviderMatchingRequest({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<MatchingRequestCubit, MatchingRequestState>(
      listener: (context, state) {
        final localizations = AppLocalizations.of(context);
        if (state is MatchingRequestDone) {
          final messenger = ScaffoldMessenger.of(context);
          final successMessage = state.accepted
              ? localizations!.requestAcceptedSuccess
              : localizations!.requestRejectedSuccess;
          context.read<HomeCubit>().load();
          context.read<JobsCubit>().load();
          Navigator.pop(context);
          showAppSnackBar(context, successMessage, messenger: messenger);
        } else if (state is MatchingRequestLoaded &&
            state.actionError != null) {
          showAppSnackBar(
            context,
            state.actionError == MatchingRequestActionError.accept
                ? localizations!.acceptRequestFailed
                : localizations!.rejectRequestFailed,
          );
        }
      },
      builder: (context, state) {
        if (state is MatchingRequestLoading || state is MatchingRequestDone) {
          return const AppLoadingView();
        }
        if (state is MatchingRequestError) {
          return AppErrorView(
            message: state.message,
            onRetry: () => context.read<MatchingRequestCubit>().load(),
          );
        }
        return _buildContent(context, state as MatchingRequestLoaded);
      },
    );
  }

  Widget _buildContent(BuildContext context, MatchingRequestLoaded data) {
    final localizations = AppLocalizations.of(context);
    final customerFirstName = firstNameOrFallback(
      data.request.customerName,
      fallback: localizations!.customerFallback,
    );
    return Scaffold(
      backgroundColor: context.appPalette.cream,

      appBar: PreferredSize(
        preferredSize: Size.fromHeight(60),

        child: AppBar(
          backgroundColor: context.appPalette.cream,

          actionsPadding: EdgeInsetsDirectional.only(start: 95),

          actions: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  localizations.matchingRequestTitle,

                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontWeight: FontWeight.w700,
                    fontSize: 25,
                    color: context.appPalette.darkTeal,
                    shadows: [
                      Shadow(
                        color: context.appPalette.boxshadowcolor,
                        offset: Offset(5, 5),
                        blurRadius: 9,
                      ),
                    ],
                  ),
                ),

                Text(
                  localizations.requestReceivedAt(
                    data.request.code,
                    formatReceived(
                      data.request.createdAt,
                      locale: localizations.localeName,
                    ),
                  ),

                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontWeight: FontWeight.w400,
                    fontSize: 13,
                    color: context.appPalette.dimGray,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 25, vertical: 25),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 105,
                      height: 22,

                      decoration: BoxDecoration(
                        color: context.appPalette.stoneWhite,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: context.appPalette.boxshadowcolor,
                            offset: Offset(5, 5),
                            blurRadius: 5,
                          ),
                        ],
                      ),

                      child: Center(
                        child: Text(
                          localizations.matchedToSpecialty,

                          style: TextStyle(
                            shadows: [
                              Shadow(
                                color: context.appPalette.boxshadowcolor,
                                offset: Offset(5, 5),
                                blurRadius: 9,
                              ),
                            ],
                            color: context.appPalette.darkTeal,
                            fontSize: 11,
                            fontFamily: "Cairo",
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),

                    Container(
                      width: 80,
                      height: 22,

                      decoration: BoxDecoration(
                        color: context.appPalette.ivory,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: context.appPalette.boxshadowcolor,
                            offset: Offset(5, 5),
                            blurRadius: 5,
                          ),
                        ],
                      ),

                      child: Center(
                        child: Text(
                          localizations.waitingForReply,

                          style: TextStyle(
                            shadows: [
                              Shadow(
                                color: context.appPalette.boxshadowcolor,
                                offset: Offset(5, 5),
                                blurRadius: 9,
                              ),
                            ],
                            color: context.appPalette.rust,
                            fontSize: 11,
                            fontFamily: "Cairo",
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 25),

                ProblemInfo(request: data.request),

                SizedBox(height: 25),

                ClientInfo(request: data.request),

                SizedBox(height: 25),

                ScheduleInfo(request: data.request),

                SizedBox(height: 25),

                PriceInfo(
                  fee: data.profile.price,
                  customerName: customerFirstName,
                ),

                SizedBox(height: 25),

                WarningNotice(assignedDate: data.request.assignedDate),

                SizedBox(height: 25),

                AcceptButton(
                  onPressed: data.isSubmitting
                      ? null
                      : () => context.read<MatchingRequestCubit>().accept(),
                ),

                SizedBox(height: 25),

                RejectButton(
                  onPressed: data.isSubmitting
                      ? null
                      : () => context.read<MatchingRequestCubit>().reject(),
                ),

                SizedBox(height: 25),

                Text(
                  localizations.rejectionFooter,

                  style: TextStyle(
                    color: context.appPalette.dimGray,
                    fontSize: 11,
                    fontFamily: "Cairo",
                    fontWeight: FontWeight.w400,
                    shadows: [
                      Shadow(
                        color: context.appPalette.boxshadowcolor,
                        offset: Offset(5, 5),
                        blurRadius: 9,
                      ),
                    ],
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
