import 'package:base_flutter_layout/feature/example_feature/state/example_bloc.dart';
import 'package:base_flutter_layout/feature/example_feature/view/example_view.dart';
import 'package:base_flutter_layout/shared/di/di_config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ExamplePage extends StatelessWidget {
  const ExamplePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ExampleBloc>(),
      child: ExampleView(),
    );
  }
}
