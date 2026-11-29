import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sanad/features/provider/provider_jobs/presentation/cubit/jobs_cubit.dart';
import 'package:sanad/core/widgets/app_state_views.dart';
import 'package:sanad/core/utils/formatters.dart';
import 'package:sanad/core/constants/colors.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sanad/l10n/app_localizations.dart';
import 'package:sanad/features/provider/provider_jobs/presentation/widgets/Latest_Completed_Work.dart';
import 'package:sanad/features/provider/provider_jobs/presentation/widgets/Next_Jop.dart';
import 'package:sanad/features/provider/provider_jobs/presentation/widgets/Orders_Info.dart';
import 'package:sanad/features/provider/provider_jobs/presentation/widgets/Schedule_an_Appointment.dart';

class ProviderJobs extends StatelessWidget {
  const ProviderJobs({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<JobsCubit, JobsState>(
      listenWhen: (previous, current) =>
          current is JobsLoaded && current.actionError != null,
      listener: (context, state) {
        if (state is JobsLoaded && state.actionError != null) {
          final localizations = AppLocalizations.of(context);
          String message = localizations!.startInspectionFailed;
          if (state.actionError == JobsActionError.confirmAppointment) {
            message = localizations.confirmAppointmentFailed;
          }
          showAppSnackBar(context, message);
        }
      },
      builder: (context, state) {
        if (state is JobsLoading) {
          return const AppLoadingView();
        }
        if (state is JobsError) {
          return AppErrorView(
            message: state.message,
            onRetry: () => context.read<JobsCubit>().load(),
          );
        }
        return _buildContent(context, state as JobsLoaded);
      },
    );
  }

  Widget _buildContent(BuildContext context, JobsLoaded data) {
    final localizations = AppLocalizations.of(context);
    final rejectedRequest = data.latestRejected;
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: context.appPalette.cream,

        appBar: PreferredSize(
          preferredSize: Size.fromHeight(75),

          child: AppBar(
            backgroundColor: context.appPalette.cream,

            actionsPadding: EdgeInsetsDirectional.only(start: 155),

            actions: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Row(
                    spacing: 10,

                    children: [
                      Container(
                        width: 25,
                        height: 25,

                        alignment: Alignment.center,

                        child: GestureDetector(
                          onTap: onBack,

                          child: SvgPicture.asset(
                            'assets/icons/arrow-right.svg',

                            height: 25,
                          ),
                        ),
                      ),

                      Text(
                        localizations!.jobsTitle,

                        style: TextStyle(
                          fontFamily: 'Cairo',
                          fontWeight: FontWeight.w700,
                          fontSize: 25,
                          color: context.appPalette.darkTeal,
                        ),
                      ),
                    ],
                  ),

                  Text(
                    localizations.jobsSubtitle,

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
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 15,
                children: [
                  OrdersInfo(
                    scheduled: data.upcoming.length,
                    accepted: data.awaiting.length,
                    completed: data.completedCount,
                  ),

                  SizedBox(height: 3),

                  if (data.upcoming.isNotEmpty) ...[
                    Text(
                      localizations.upcomingVisits,

                      style: TextStyle(
                        fontSize: 19,
                        fontFamily: "Cairo",
                        fontWeight: FontWeight.w700,
                        color: context.appPalette.darkTeal,
                      ),
                    ),
                    for (final visit in data.upcoming) NextJop(visit: visit),
                  ],

                  if (data.awaiting.isNotEmpty) ...[
                    Text(
                      localizations.acceptedAwaitingSchedule,

                      style: TextStyle(
                        fontSize: 19,
                        fontFamily: "Cairo",
                        fontWeight: FontWeight.w700,
                        color: context.appPalette.darkTeal,
                      ),
                    ),
                    for (final visit in data.awaiting)
                      ScheduleAnAppointment(visit: visit),
                  ],

                  if (data.latestCompleted != null) ...[
                    Text(
                      localizations.latestCompleted,

                      style: TextStyle(
                        fontSize: 19,
                        fontFamily: "Cairo",
                        fontWeight: FontWeight.w700,
                        color: context.appPalette.darkTeal,
                      ),
                    ),
                    LatestCompletedWork(visit: data.latestCompleted!),
                  ],

                  if (rejectedRequest != null)
                    Container(
                      width: double.infinity,
                      height: 58,

                      padding: EdgeInsetsDirectional.only(end: 20, top: 10),

                      decoration: BoxDecoration(
                        color: context.appPalette.stoneWhite,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          width: 1.3,
                          color: context.appPalette.cream,
                        ),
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

                        children: [
                          SvgPicture.asset(
                            'assets/icons/shield-check.svg',
                            color: context.appPalette.darkTeal,
                          ),

                          SizedBox(width: 10),

                          SizedBox(
                            width: 250,

                            child: Text(
                              localizations.rejectedRequestNote(
                                rejectedRequest.code,
                                rejectedRequest.categoryName ?? '',
                                formatDayMonth(
                                  rejectedRequest.createdAt,
                                  locale: localizations.localeName,
                                ),
                              ),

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
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
