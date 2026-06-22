import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:base_flutter_layout/shared/core/base/base_state_mixin.dart';
import 'package:base_flutter_layout/shared/core/error/error.dart';

abstract class BaseBloc<S extends BaseStateMixin<S>> extends Bloc<BaseEvent, S> {
  BaseBloc(super.initialState) {
    on<ClearErrorEvent>((event, emit) => emit(state.copyWith(clearError: true)));
  }

  Future<void> run({
    required Emitter<S> emit,
    required LoadingAction loadingAction,
    required Future<S> Function() action,
  }) async {
    emit(state.addLoading(loadingAction));
    try {
      final result = await action();
      emit(result.removeLoading(loadingAction.loadingId));
    } catch (e) {
      emit(state.removeLoading(loadingAction.loadingId).addError(AppError.fromException(e)));
    }
  }
}

abstract class BaseEvent {}

class ClearErrorEvent extends BaseEvent {}