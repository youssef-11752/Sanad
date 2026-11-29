import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sanad/features/provider/data/models/provider_model.dart';
import 'package:sanad/features/provider/data/models/request_model.dart';
import 'package:sanad/features/provider/data/models/visit_model.dart';
import 'package:sanad/features/provider/data/repositories/provider_repository.dart';

sealed class HomeState {
  const HomeState();
}

class HomeLoading extends HomeState {
  const HomeLoading();
}

class HomeLoaded extends HomeState {
  const HomeLoaded({
    required this.profile,
    required this.requests,
    required this.currentOrders,
    required this.weeklyVisits,
  });

  final ProviderModel profile;
  final List<RequestModel> requests;
  final List<VisitModel> currentOrders;
  final int weeklyVisits;
}

class HomeError extends HomeState {
  const HomeError(this.message);
  final String message;
}

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._repository) : super(const HomeLoading());

  final ProviderRepository _repository;

  Future<void> load() async {
    if (state is! HomeLoaded) {
      emit(const HomeLoading());
    }

    try {
      final profile = await _repository.getProfile();
      final requests = await _repository.getPendingRequests();
      final currentOrders = await _repository.getActiveOrders();
      final weeklyVisits = await _repository.getWeeklyVisitsCount();

      emit(
        HomeLoaded(
          profile: profile,
          requests: requests,
          currentOrders: currentOrders.take(3).toList(),
          weeklyVisits: weeklyVisits,
        ),
      );
    } catch (error) {
      emit(HomeError(error.toString()));
    }
  }
}
