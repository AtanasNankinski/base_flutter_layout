import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'package:base_flutter_layout/shared/core/base/base_bloc.dart';
import 'package:base_flutter_layout/shared/core/base/base_state_mixin.dart';
import 'package:base_flutter_layout/shared/core/error/error.dart';

part 'example_event.dart';
part 'example_state.dart';

@injectable
class ExampleBloc extends BaseBloc<ExampleState> {
  ExampleBloc() : super(ExampleState.initial()) {
    on<ChangeLabelEvent>(_changeLabel);
  }

  Future<void> _changeLabel(ChangeLabelEvent event, Emitter<ExampleState> emit) {
    return run(
      emit: emit,
      loadingAction: LoadingAction(loadingId: "example_action", loadingLabel: "Example loading"),
      action: () async {
        await Future.delayed(Duration(seconds: 2));

        return state.copyWith(exampleText: "Example text set!");
      },
    );
  }
}
