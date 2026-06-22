import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:base_flutter_layout/app.dart';
import 'package:base_flutter_layout/shared/di/di_config.dart';
import 'package:base_flutter_layout/state_observer.dart';

void main() async {
  Bloc.observer = StateObserver();

  await configureDependencies();

  runApp(const App());
}