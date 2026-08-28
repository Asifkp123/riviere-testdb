// import 'dart:io';

// import 'package:connectivity_plus/connectivity_plus.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:riviere/Constants/myColors.dart';

// import 'navigator_key.dart';

// class ConnectivityService {
//   ConnectivityService._internal();
//   static final ConnectivityService _instance = ConnectivityService._internal();
//   factory ConnectivityService() => _instance;

//   static final Connectivity _connectivity = Connectivity();
//   bool _isOffline = false;

//   void listen() {
//     _connectivity.onConnectivityChanged
//         .listen((List<ConnectivityResult> results) {
//       final bool isOfflineNow = results.every((result) {
//         return result == ConnectivityResult.none;
//       });

//       if (isOfflineNow) {
//         if (!_isOffline) {
//           _isOffline = true;

//           HoverSnackbar.show(
//             "You’re offline",
//             "Please check your internet connection.",
//             icon: Icons.wifi_off_rounded,
//             backgroundColor: clr818181,
//             duration: null,
//           );
//         }
//       } else {
//         if (_isOffline) {
//           HoverSnackbar.hide();

//           HoverSnackbar.show(
//             "Back online",
//             "Your internet connection has been restored.",
//             icon: Icons.wifi_rounded,
//             backgroundColor: Colors.green.shade600,
//             duration: const Duration(seconds: 3),
//           );
//         }

//         _isOffline = false;

//         _checkInternetSpeed();
//       }
//     });
//   }
// }

// class HoverSnackbar {
//   static OverlayEntry? _overlayEntry;

//   static void show(
//     String message,
//     String message2, {
//     required IconData icon,
//     required Color backgroundColor,
//     Duration? duration,
//   }) {
//     _overlayEntry?.remove();
//     _overlayEntry = null;

//     final overlay = navigatorKey.currentState?.overlay;
//     if (overlay == null) return;

//     _overlayEntry = OverlayEntry(
//       builder: (context) {
//         final topPadding = MediaQuery.of(context).padding.top + 30;

//         return Positioned(
//           top: topPadding,
//           left: 16,
//           right: 16,
//           child: Material(
//             color: Colors.transparent,
//             child: Container(
//               padding: const EdgeInsets.all(14),
//               decoration: BoxDecoration(
//                 color: backgroundColor,
//                 borderRadius: BorderRadius.circular(14),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.25),
//                     blurRadius: 12,
//                     offset: const Offset(0, 6),
//                   ),
//                 ],
//               ),
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Icon bubble
//                   Container(
//                     padding: const EdgeInsets.all(8),
//                     decoration: BoxDecoration(
//                       color: Colors.white.withOpacity(0.2),
//                       shape: BoxShape.circle,
//                     ),
//                     child: Icon(icon, color: Colors.white, size: 22),
//                   ),

//                   const SizedBox(width: 12),

//                   // ✅ Text section (NO Expanded inside Column)
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         Text(
//                           message,
//                           style: GoogleFonts.poppins(
//                             color: Colors.white,
//                             fontSize: 14,
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                         const SizedBox(height: 4),
//                         Text(
//                           message2,
//                           style: GoogleFonts.poppins(
//                             color: Colors.white70,
//                             fontSize: 11,
//                             fontWeight: FontWeight.w400,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),

//                   // Close button
//                   const InkWell(
//                     onTap: hide,
//                     child: Padding(
//                       padding: EdgeInsets.all(4),
//                       child: Icon(
//                         Icons.close,
//                         color: Colors.white70,
//                         size: 18,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//     );

//     overlay.insert(_overlayEntry!);

//     if (duration != null) {
//       Future.delayed(duration, hide);
//     }
//   }

//   static void hide() {
//     _overlayEntry?.remove();
//     _overlayEntry = null;
//   }

//   bool _isCheckingSpeed = false;

// Future<void> _checkInternetSpeed() async {
//   if (_isCheckingSpeed) return;

//   _isCheckingSpeed = true;

//   try {
//     final stopwatch = Stopwatch()..start();

//     await InternetAddress.lookup('google.com');

//     stopwatch.stop();

//     final ping = stopwatch.elapsedMilliseconds;

//     print("PING ==> $ping ms");

//     // 🔥 LOW NETWORK CHECK
//     if (ping > 1500) {
//       HoverSnackbar.hide();

//       HoverSnackbar.show(
//         "Low Network",
//         "Internet connection is very slow.",
//         icon: Icons.network_check_rounded,
//         backgroundColor: Colors.orange,
//         duration: const Duration(seconds: 3),
//       );
//     }
//   } catch (e) {
//     print(e);
//   }

//   _isCheckingSpeed = false;
// }
// }

import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/myColors.dart';

import 'navigator_key.dart';

class ConnectivityService with WidgetsBindingObserver {
  ConnectivityService._internal();

  static final ConnectivityService _instance = ConnectivityService._internal();

  factory ConnectivityService() => _instance;

  static final Connectivity _connectivity = Connectivity();

  bool _isOffline = false;
  bool _isCheckingSpeed = false;
  Timer? _speedTimer;
  bool _initialized = false;
  bool _isInForeground = true;

  bool get isOffline => _isOffline;

  void listen() {
    if (!_initialized) {
      _initialized = true;
      WidgetsBinding.instance.addObserver(this);
    }

    if (!kIsWeb) {
      _checkInternetSpeed();
    }

    _connectivity.onConnectivityChanged
        .listen((List<ConnectivityResult> results) {
      final bool isOfflineNow = results.every((result) {
        return result == ConnectivityResult.none;
      });

      // ================= OFFLINE =================
      if (isOfflineNow) {
        if (!_isOffline) {
          _isOffline = true;
          _stopSpeedCheck();

          HoverSnackbar.show(
            "You're offline",
            "Please check your internet connection.",
            icon: Icons.wifi_off_rounded,
            backgroundColor: clr818181,
            duration: null,
          );
        }
      }

      // ================= ONLINE =================
      else {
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

        if (!kIsWeb) {
          _checkInternetSpeed();
        }
      }
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _isInForeground = state == AppLifecycleState.resumed;
    if (_isInForeground) {
      if (!_isOffline && !kIsWeb) {
        _checkInternetSpeed();
      }
    } else {
      _stopSpeedCheck();
    }
  }

  // ================= SMART TIMER =================

  void _scheduleNextCheck(Duration delay) {
    _speedTimer?.cancel();
    if (!_isInForeground) return;
    _speedTimer = Timer(delay, () {
      if (!_isOffline && !kIsWeb && _isInForeground) {
        _checkInternetSpeed();
      }
    });
  }

  void _stopSpeedCheck() {
    _speedTimer?.cancel();
    _speedTimer = null;
  }

  // ================= INTERNET SPEED CHECK =================

  Future<void> _checkInternetSpeed() async {
    if (kIsWeb) return;
    if (!_isInForeground) return;
    if (_isCheckingSpeed) return;

    _isCheckingSpeed = true;

    try {
      final stopwatch = Stopwatch()..start();

      final client = HttpClient();
      client.connectionTimeout = const Duration(seconds: 2);

      final request = await client.getUrl(
        Uri.parse('https://clients3.google.com/generate_204'),
      );

      final response = await request.close();

      await response.drain();

      client.close();

      stopwatch.stop();

      final ping = stopwatch.elapsedMilliseconds;

      print("🌐 CURRENT PING: $ping ms");

      if (ping > 1150) {
        print("⚠️ Slow Network");

        HoverSnackbar.hide();

        HoverSnackbar.show(
          "Low Network",
          "Internet connection is very slow.",
          icon: Icons.network_check_rounded,
          backgroundColor: Colors.orange,
          duration: const Duration(seconds: 10),
        );

        // Network slow, monitor moderately (1 minute interval)
        _scheduleNextCheck(
          const Duration(minutes: 1),
        );
      } else {
        print("✅ Network Good");

        // Internet good, check infrequently (5 minute interval)
        _scheduleNextCheck(
          const Duration(minutes: 5),
        );
      }
    } catch (e) {
      print("❌ Network Error: $e");

      HoverSnackbar.hide();

      HoverSnackbar.show(
        "Low Network",
        "Connection timed out. Please check your internet.",
        icon: Icons.network_check_rounded,
        backgroundColor: Colors.orange,
        duration: const Duration(seconds: 3),
      );

      // Retry in 1 minute
      _scheduleNextCheck(
        const Duration(minutes: 1),
      );
    } finally {
      _isCheckingSpeed = false;
    }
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
                    child: Icon(
                      icon,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),

                  const SizedBox(width: 12),

                  // Text section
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
Future<bool> checkNetworkBeforeAction(BuildContext context) async {
  final connectivityResult = await Connectivity().checkConnectivity();

  if (connectivityResult.every((result) => result == ConnectivityResult.none)) {
    HoverSnackbar.show(
      "No Internet",
      "Please check your connection and try again.",
      icon: Icons.wifi_off_rounded,
      backgroundColor: Colors.red.shade700,
      duration: const Duration(seconds: 4),
    );
    return false;
  }
  return true;
}