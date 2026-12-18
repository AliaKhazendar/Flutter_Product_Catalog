import 'package:flutter/material.dart';

class NavigationService {
  late GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  showScreen(Widget screen) {
    return navigatorKey.currentState?.push(
      MaterialPageRoute(builder: (_) => screen),
    );
  }

  replaceScreen(Widget screen) {
    return navigatorKey.currentState?.pushReplacement(
      MaterialPageRoute(builder: (_) => screen),
    );
  }

  void showSnackbar(String message) {
    final context = navigatorKey.currentContext;
    if (context == null) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}
