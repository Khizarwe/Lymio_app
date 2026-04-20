import 'package:flutter/material.dart';

/// Centralised navigation service.
///
/// Register this as a singleton in your DI container and pass
/// [navigatorKey] to [MaterialApp.navigatorKey] so every layer of the app
/// can trigger navigation without a [BuildContext].
class AppNavigator {
  AppNavigator() : navigatorKey = GlobalKey<NavigatorState>();

  final GlobalKey<NavigatorState> navigatorKey;

  NavigatorState? get _navigator => navigatorKey.currentState;

  /// Pushes [routeName] and removes every route below it from the stack.
  ///
  /// Equivalent to `pushNamedAndRemoveUntil(routeName, (_) => false)`.
  Future<T?> replaceAll<T extends Object?>(
    String routeName, {
    Object? arguments,
  }) =>
      _navigator!.pushNamedAndRemoveUntil<T>(
        routeName,
        (_) => false,
        arguments: arguments,
      );

  /// Pushes [routeName] on top of the current route, replacing it.
  Future<T?> replace<T extends Object?, TO extends Object?>(
    String routeName, {
    Object? arguments,
  }) =>
      _navigator!.pushReplacementNamed<T, TO>(
        routeName,
        arguments: arguments,
      );

  /// Pushes [routeName] on top of the current stack.
  Future<T?> push<T extends Object?>(String routeName, {Object? arguments}) =>
      _navigator!.pushNamed<T>(routeName, arguments: arguments);

  /// Pops the top-most route off the navigator.
  void pop<T extends Object?>([T? result]) => _navigator?.pop<T>(result);
}
