import 'package:flutter/material.dart';

import 'package:go_router/go_router.dart';

import 'package:base_flutter_layout/feature/example_feature/example_page.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();

final router = GoRouter(
  initialLocation: Routes.example.path,
  navigatorKey: _rootNavigatorKey,
  routes: [
    GoRoute(
      path: Routes.example.path,
      name: Routes.example.name,
      pageBuilder: (context, state) => const NoTransitionPage(
        child: ExamplePage(),
      ),
    ),
  ],
);

enum Routes {
  example('/example', 'example');

  final String path;
  final String name;

  const Routes(this.path, this.name);

  Future<T?> push<T>(BuildContext context, {extra}) => context.push<T>(path, extra: extra);

  /// Navigates by route name, resolving the full path automatically.
  /// Use this for child routes with path parameters.
  Future<T?> pushNamed<T>(BuildContext context, {Map<String, String> pathParameters = const {}, extra}) => context.pushNamed<T>(name, pathParameters: pathParameters, extra: extra);

  /// Navigates by route name using `go` (replaces the current route stack).
  /// Updates the browser URL so the route survives page refresh.
  void goNamed(BuildContext context, {Map<String, String> pathParameters = const {}, extra}) => context.goNamed(name, pathParameters: pathParameters, extra: extra);

  void go(BuildContext context, {extra}) => context.go(path, extra: extra);

  void replace(BuildContext context, {extra}) => context.replace(path, extra: extra);

  Uri get uri {
    return Uri.parse(path);
  }

  Uri params(Map<String, String> params) {
    return uri.replace(
      pathSegments: uri.pathSegments.map((key) {
        return key.startsWith(":") ? params[key.substring(1)]! : key;
      }),
    );
  }
}

extension UriExtension on Uri {
  Future<T?> push<T>(BuildContext context, {extra}) {
    return context.push<T>(path, extra: extra);
  }
}