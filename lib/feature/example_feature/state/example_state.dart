part of 'example_bloc.dart';

class ExampleState extends Equatable with BaseStateMixin<ExampleState> {
  @override
  final AppError? error;
  @override
  final List<LoadingAction> loadingActions;
  final String exampleText;

  const ExampleState({
    this.error,
    required this.loadingActions,
    required this.exampleText,
  });

  const ExampleState.initial() : this(
    loadingActions: const [],
    exampleText: "",
  );

  @override
  ExampleState copyWith({
    AppError? error,
    bool clearError = false,
    List<LoadingAction>? loadingActions,
    String? exampleText,
  }) => ExampleState(
    error: clearError ? error : (error ?? this.error),
    loadingActions: loadingActions ?? this.loadingActions,
    exampleText: exampleText ?? this.exampleText,
  );

  @override
  List<Object?> get props => [error, loadingActions, exampleText];
}
