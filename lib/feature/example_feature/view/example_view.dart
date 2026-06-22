import 'package:base_flutter_layout/feature/example_feature/state/example_bloc.dart';
import 'package:base_flutter_layout/shared/core/base/status_bloc_builder.dart';
import 'package:flutter/material.dart';

class ExampleView extends StatelessWidget {
  const ExampleView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StatusBlocBuilder<ExampleBloc, ExampleState>(
        builder: (context, state) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Spacer(),
              Center(
                child: Text('Label: ${state.exampleText}'),
              ),
              ElevatedButton(onPressed: () {}, child: Text("Change Label")),
              Spacer(),
            ],
          );
        }
      ),
    );
  }
}
