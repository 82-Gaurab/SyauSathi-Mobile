import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import 'app_router.dart';

class AppNavigator {
  AppNavigator._();

  static GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();

  // Initialize with the router's navigator key.
  static void init(GlobalKey<NavigatorState> navKey) {
    _navigatorKey = navKey;
  }

  static GlobalKey<NavigatorState> get navigationKey => _navigatorKey;

  // Access global navigation context.
  static BuildContext get context {
    final overlay = _navigatorKey.currentState?.overlay;

    if (overlay == null) {
      throw StateError('Navigator is not ready yet');
    }

    return overlay.context;
  }

  // ---- Basic Navigation ----

  static Future<T?> push<T extends Object?>(PageRouteInfo route) {
    return context.router.push<T>(route);
  }

  static Future<T?> replace<T extends Object?>(PageRouteInfo route) {
    return context.router.replace<T>(route);
  }

  static Future<void> replaceAll(List<PageRouteInfo> routes) {
    return context.router.replaceAll(routes);
  }

  // ---- Pop Navigation ----

  static Future<bool> pop<T extends Object?>([T? result]) {
    return context.router.maybePop<T>(result);
  }

  static bool canPop() {
    return context.router.canPop();
  }

  static void popUntilRoot() {
    context.router.popUntilRoot();
  }

  // ---- Named Route Helpers ----

  static Future<void> toSplash() => replace(const SplashRoute());
  static Future<void> toLanguageSelector() =>
      replace(const LanguageSelectionRoute());
  static Future<void> toOnboarding() => replace(OnboardingRoute());

  static Future<void> toMobileNumber() => push(const MobileNumberRoute());

  static Future<void> toOTPVerification() =>
      replace(const OtpVerificationRoute());

  static Future<void> toOrchardProfile() =>
      replace(const OrchardProfileRoute());

  // ---- Dialog ----

  static Future<T?> showDialogBox<T>({
    required WidgetBuilder builder,
    bool barrierDismissible = true,
  }) {
    return showDialog<T>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: builder,
    );
  }

  // ---- Bottom Sheet ----

  static Future<T?> showBottomSheet<T>({
    required WidgetBuilder builder,
    bool isDismissible = true,
    bool enableDrag = true,
    bool isScrollControlled = false,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      isScrollControlled: isScrollControlled,
      builder: builder,
    );
  }
}
