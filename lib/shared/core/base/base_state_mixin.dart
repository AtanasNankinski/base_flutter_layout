import 'package:base_flutter_layout/shared/core/error/error.dart';

mixin BaseStateMixin<T extends BaseStateMixin<T>> {
  AppError? get error;
  List<LoadingAction> get loadingActions;

  bool get isLoading => loadingActions.isNotEmpty;
  bool get isFailure => error != null;

  T copyWith({AppError? error, bool clearError, List<LoadingAction>? loadingActions});

  T addLoading(LoadingAction action) =>
      copyWith(loadingActions: [...loadingActions, action]);

  T removeLoading(String loadingId) => copyWith(
        loadingActions: loadingActions.where((a) => a.loadingId != loadingId).toList(),
      );

  T addError(AppError error) => copyWith(error: error);
}

final class LoadingAction {
  const LoadingAction({required this.loadingId, required this.loadingLabel});

  final String loadingId;
  final String loadingLabel;
}
