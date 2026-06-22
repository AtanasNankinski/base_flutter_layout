import 'package:flutter/material.dart';

import 'package:base_flutter_layout/shared/routing/router.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Flutter Template App',
      routerConfig: router,
    );
  }
}