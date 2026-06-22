import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:base_flutter_layout/shared/core/base/base_bloc.dart';
import 'package:base_flutter_layout/shared/core/base/base_state_mixin.dart';

class StatusBlocBuilder<B extends BaseBloc<S>, S extends BaseStateMixin<S>> extends StatelessWidget {
  final Widget Function(BuildContext context, S state) builder;

  const StatusBlocBuilder({super.key, required this.builder});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<B, S>(
      listenWhen: (previous, current) => previous.error != current.error && current.error != null,
      listener: (context, state) {
        showDialog(
          context: context,
          builder: (dialogContext) => AlertDialog.adaptive(
            title: Text(state.error!.title),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(state.error!.description),
                if(state.error!.errorMessage != null) ...[Text(state.error!.errorMessage!)],
              ],
            ),
            actions: [
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(dialogContext);

                  context.read<B>().add(ClearErrorEvent());
                },
                child: Text("OK"),
              ),
            ],
          ),
        );
      },
      builder: (context, state) {
        if(state.isLoading) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircularProgressIndicator(),
                for(final action in state.loadingActions) ...[
                  const SizedBox(height: 8),
                  Text(action.loadingLabel),
                ],
              ],
            ),
          );
        }

        return builder(context, state);
      },
    );
  }
}
