import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/myColors.dart';

import 'navigator_key.dart';

class ConnectivityService {
  ConnectivityService._internal();
  static final ConnectivityService _instance = ConnectivityService._internal();
  factory ConnectivityService() => _instance;

  static final Connectivity _connectivity = Connectivity();
  bool _isOffline = false;

  void listen() {
    _connectivity.onConnectivityChanged
        .listen((List<ConnectivityResult> results) {
      final bool isOfflineNow = results.every((result) {
        return result == ConnectivityResult.none;
      });

      if (isOfflineNow) {
        if (!_isOffline) {
          _isOffline = true;

          HoverSnackbar.show(
            "You’re offline",
            "Please check your internet connection.",
            icon: Icons.wifi_off_rounded,
            backgroundColor: clr818181,
            duration: null,
          );
        }
      } else {
        if (_isOffline) {
          HoverSnackbar.hide();

          HoverSnackbar.show(
            "Back online",
            "Your internet connection has been restored.",
            icon: Icons.wifi_rounded,
            backgroundColor: Colors.green.shade600,
            duration: const Duration(seconds: 3),
          );
        }

        _isOffline = false;
      }
    });
  }
}

class HoverSnackbar {
  static OverlayEntry? _overlayEntry;

  static void show(
    String message,
    String message2, {
    required IconData icon,
    required Color backgroundColor,
    Duration? duration,
  }) {
    _overlayEntry?.remove();
    _overlayEntry = null;

    final overlay = navigatorKey.currentState?.overlay;
    if (overlay == null) return;

    _overlayEntry = OverlayEntry(
      builder: (context) {
        final topPadding = MediaQuery.of(context).padding.top + 30;

        return Positioned(
          top: topPadding,
          left: 16,
          right: 16,
          child: Material(
            color: Colors.transparent,
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.25),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Icon bubble
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(icon, color: Colors.white, size: 22),
                  ),

                  const SizedBox(width: 12),

                  // ✅ Text section (NO Expanded inside Column)
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          message,
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          message2,
                          style: GoogleFonts.poppins(
                            color: Colors.white70,
                            fontSize: 11,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Close button
                  const InkWell(
                    onTap: hide,
                    child: Padding(
                      padding: EdgeInsets.all(4),
                      child: Icon(
                        Icons.close,
                        color: Colors.white70,
                        size: 18,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );

    overlay.insert(_overlayEntry!);

    if (duration != null) {
      Future.delayed(duration, hide);
    }
  }

  static void hide() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }
}
