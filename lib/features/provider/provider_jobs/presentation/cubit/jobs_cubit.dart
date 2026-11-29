import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sanad/core/constants/app_status.dart';
import 'package:sanad/features/provider/data/models/request_model.dart';
import 'package:sanad/features/provider/data/models/visit_model.dart';
import 'package:sanad/features/provider/data/repositories/provider_repository.dart';

sealed class JobsState {
  const JobsState();
}

enum JobsActionError { confirmAppointment, startInspection }

class JobsLoading extends JobsState {
  const JobsLoading();
}

class JobsLoaded extends JobsState {
  const JobsLoaded({
    required this.upcoming,
    required this.awaiting,
    required this.completedCount,
    required this.latestCompleted,
    required this.latestRejected,
    this.actionError,
  });

  final List<VisitModel> upcoming;

  final List<VisitModel> awaiting;
  final int completedCount;
  final VisitModel? latestCompleted;
  final RequestModel? latestRejected;
  final JobsActionError? actionError;

  JobsLoaded copyWith({JobsActionError? actionError}) {
    return JobsLoaded(
      upcoming: upcoming,
      awaiting: awaiting,
      completedCount: completedCount,
      latestCompleted: latestCompleted,
      latestRejected: latestRejected,
      actionError: actionError,
    );
  }
}

class JobsError extends JobsState {
  const JobsError(this.message);
  final String message;
}

class JobsCubit extends Cubit<JobsState> {
  JobsCubit(this._repository) : super(const JobsLoading());

  final ProviderRepository _repository;

  Future<void> load() async {
    if (state is! JobsLoaded) {
      emit(const JobsLoading());
    }

    try {
      final active = await _repository.getActiveOrders();
      final completedCount = await _repository.getCompletedCount();
      final latestCompleted = await _repository.getLatestCompleted();
      final latestRejected = await _repository.getLatestRejected();

      emit(
        JobsLoaded(
          upcoming: active
              .where(
                (o) =>
                    o.status == OrderStatus.scheduled ||
                    o.status == OrderStatus.inProgress,
              )
              .toList(),
          awaiting: active
              .where((o) => o.status == OrderStatus.accepted)
              .toList(),
          completedCount: completedCount,
          latestCompleted: latestCompleted,
          latestRejected: latestRejected,
        ),
      );
    } catch (error) {
      emit(JobsError(error.toString()));
    }
  }

  Future<void> confirmAppointment(String orderId) => _runAction(
    () => _repository.confirmAppointment(orderId),
    JobsActionError.confirmAppointment,
  );

  Future<void> startInspection(String orderId) => _runAction(
    () => _repository.startInspection(orderId),
    JobsActionError.startInspection,
  );

  Future<void> _runAction(
    Future<void> Function() action,
    JobsActionError error,
  ) async {
    try {
      await action();
      await load();
    } catch (_) {
      if (state is JobsLoaded) {
        final current = state as JobsLoaded;
        emit(current.copyWith(actionError: error));
      }
    }
  }
}
