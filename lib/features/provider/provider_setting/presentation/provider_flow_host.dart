import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sanad/features/notifications/data/model/app_notification.dart';
import 'package:sanad/features/notifications/presentation/manager/notifications_controller.dart';
import 'package:sanad/features/provider/data/repositories/provider_repository.dart';
import 'package:sanad/features/provider/provider_home/presentation/cubit/home_cubit.dart';
import 'package:sanad/features/provider/provider_jobs/presentation/cubit/jobs_cubit.dart';
import 'package:sanad/features/provider/provider_matching_request/presentation/cubit/matching_request_cubit.dart';
import 'package:sanad/features/provider/provider_matching_request/presentation/screens/provider_matching_request.dart';
import 'package:sanad/features/provider/provider_setting/presentation/provider_main_shell.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Glue only: this file does not change any provider screen, cubit or
/// repository. It gives the provider screens the three things they expect
/// from the app around them:
///   1. HomeCubit and JobsCubit above them (BlocProvider),
///   2. the named route '/MatchingRequest' that the "view request" button
///      pushes with Navigator.pushNamed(arguments: issueId),
///   3. a refresh when a new notification arrives (new order, client cancel),
///      so a request from a client shows up without pressing "refresh".
class ProviderFlowHost extends StatefulWidget {
  const ProviderFlowHost({super.key});

  @override
  State<ProviderFlowHost> createState() => _ProviderFlowHostState();
}

class _ProviderFlowHostState extends State<ProviderFlowHost> {
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();
  late final ProviderRepository _repository;
  late final HomeCubit _homeCubit;
  late final JobsCubit _jobsCubit;
  StreamSubscription<AppNotification>? _notificationsSub;

  @override
  void initState() {
    super.initState();
    _repository = ProviderRepository(Supabase.instance.client);
    _homeCubit = HomeCubit(_repository)..load();
    _jobsCubit = JobsCubit(_repository)..load();
    _notificationsSub = NotificationsController.instance.incoming.listen((_) {
      if (_homeCubit.isClosed || _jobsCubit.isClosed) return;
      _homeCubit.load();
      _jobsCubit.load();
    });
  }

  @override
  void dispose() {
    _notificationsSub?.cancel();
    _homeCubit.close();
    _jobsCubit.close();
    super.dispose();
  }

  Route<void> _onGenerateRoute(RouteSettings settings) {
    if (settings.name == '/MatchingRequest') {
      final issueId = settings.arguments as String;
      return MaterialPageRoute<void>(
        settings: settings,
        builder: (_) => BlocProvider<MatchingRequestCubit>(
          create: (_) => MatchingRequestCubit(_repository, issueId)..load(),
          child: const ProviderMatchingRequest(),
        ),
      );
    }
    return MaterialPageRoute<void>(
      settings: settings,
      builder: (_) => const ProviderMainShell(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<HomeCubit>.value(value: _homeCubit),
        BlocProvider<JobsCubit>.value(value: _jobsCubit),
      ],
      // the system back button closes the request screen first, and only
      // then leaves the provider area
      child: NavigatorPopHandler(
        onPopWithResult: (_) => _navigatorKey.currentState?.maybePop(),
        child: Navigator(
          key: _navigatorKey,
          initialRoute: '/',
          onGenerateRoute: _onGenerateRoute,
        ),
      ),
    );
  }
}
