import 'package:flutter/material.dart';

class SnackBarService {
  /// Attach this key to MaterialApp
  static final GlobalKey<ScaffoldMessengerState> messengerKey =
      GlobalKey<ScaffoldMessengerState>();

  /// Base method
  static void show({
    required String message,
    required Color backgroundColor,
    Duration duration = const Duration(seconds: 3),
    bool showDismiss = true,
  }) {
    final messenger = messengerKey.currentState;

    if (messenger == null) return;

    // Prevent stacking
    messenger.hideCurrentSnackBar();

    messenger.showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: backgroundColor,
        duration: duration,
        content: Text(
          message,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
        action: showDismiss
            ? SnackBarAction(
                label: 'Dismiss',
                textColor: Colors.white,
                onPressed: () {
                  messenger.hideCurrentSnackBar();
                },
              )
            : null,
      ),
    );
  }
}
