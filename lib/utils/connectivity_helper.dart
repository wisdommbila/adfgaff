import 'package:flutter/material.dart';
import '../screens/intro/no_internet_screen.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

/// A reusable connectivity checker that can redirect to the NoInternetScreen.
///
/// - [context] : BuildContext to access Navigator.
/// - [onRetry] : Function to call when internet is restored or Retry is pressed.
/// - [keepExistingStack] : If true, will push the NoInternetScreen instead of replacing everything.
///
/// Returns `true` if internet is available, `false` otherwise.
Future<bool> checkInternetOrRedirect({
  required BuildContext context,
  required Future<void> Function() onRetry,
  bool popOnRestore = false,
  Widget? replacementScreen,
}) async {
  final hasConnection = await InternetConnectionChecker.instance.hasConnection;

  if (!hasConnection) {
    if (!context.mounted) return false;

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => NoInternetScreen(
          onRetry: onRetry,
          popOnRestore: popOnRestore,
          replacementScreen: replacementScreen,
        ),
      ),
    );
    return false;
  }

  return true;
}
