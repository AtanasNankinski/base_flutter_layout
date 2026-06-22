import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

class StateObserver extends BlocObserver {
  @override
  void onChange(BlocBase bloc, Change change) {
    super.onChange(bloc, change);

    final String loggedString = '-----------------------------------------STATE CHANGE-----------------------------------------\n'
        'Bloc Changed: ${bloc.runtimeType} \nCurrent State: ${change.currentState} \nNext State: ${change.nextState}';

    debugPrint(loggedString);
  }
}