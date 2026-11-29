import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sanad/features/provider/data/models/provider_model.dart';
import 'package:sanad/features/provider/data/models/request_model.dart';
import 'package:sanad/features/provider/data/repositories/provider_repository.dart';

sealed class MatchingRequestState {
  const MatchingRequestState();
}

class MatchingRequestLoading extends MatchingRequestState {
  const MatchingRequestLoading();
}

enum MatchingRequestActionError { accept, reject }

class MatchingRequestLoaded extends MatchingRequestState {
  const MatchingRequestLoaded({
    required this.request,
    required this.profile,
    this.isSubmitting = false,
    this.actionError,
  });

  final RequestModel request;
  final ProviderModel profile;

  final bool isSubmitting;
  final MatchingRequestActionError? actionError;

  MatchingRequestLoaded copyWith({
    bool? isSubmitting,
    MatchingRequestActionError? actionError,
  }) => MatchingRequestLoaded(
    request: request,
    profile: profile,
    isSubmitting: isSubmitting ?? this.isSubmitting,
    actionError: actionError,
  );
}

class MatchingRequestError extends MatchingRequestState {
  const MatchingRequestError(this.message);
  final String message;
}

class MatchingRequestDone extends MatchingRequestState {
  const MatchingRequestDone({required this.accepted});
  final bool accepted;
}

class MatchingRequestCubit extends Cubit<MatchingRequestState> {
  MatchingRequestCubit(this._repository, this._issueId)
    : super(const MatchingRequestLoading());

  final ProviderRepository _repository;
  final String _issueId;

  Future<void> load() async {
    emit(const MatchingRequestLoading());
    try {
      final request = await _repository.getRequestById(_issueId);
      final profile = await _repository.getProfile();
      emit(MatchingRequestLoaded(request: request, profile: profile));
    } catch (error) {
      emit(MatchingRequestError(error.toString()));
    }
  }

  Future<void> accept() => _submit(accepted: true);

  Future<void> reject() => _submit(accepted: false);

  Future<void> _submit({required bool accepted}) async {
    final current = state;
    if (current is! MatchingRequestLoaded || current.isSubmitting) return;

    emit(current.copyWith(isSubmitting: true));
    try {
      if (accepted) {
        await _repository.acceptRequest(current.request, current.profile);
      } else {
        await _repository.rejectRequest(current.request.id);
      }
      if (!isClosed) emit(MatchingRequestDone(accepted: accepted));
    } catch (_) {
      emit(
        current.copyWith(
          isSubmitting: false,
          actionError: accepted
              ? MatchingRequestActionError.accept
              : MatchingRequestActionError.reject,
        ),
      );
    }
  }
}
