import 'dart:async';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/fleet_manager/auth/views/login_screen_fleet_manager.dart';
import 'package:riviere/Services/firestore_logger.dart';

class SplashScreenFleetManager extends StatefulWidget {
  const SplashScreenFleetManager({super.key});

  @override
  State<SplashScreenFleetManager> createState() =>
      _SplashScreenFleetManagerState();
}

/// Alias for flexible naming
typedef SplashScreenFleetmanager = SplashScreenFleetManager;

class _SplashScreenFleetManagerState extends State<SplashScreenFleetManager>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;
  Timer? _navigationTimer;

  @override
  void initState() {
    super.initState();

    FirestoreLogger.I.setLocalContext(
      moduleName: 'FleetManager',
      screenName: 'Fleet Manager Splash Screen',
    );

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _scaleAnimation = Tween<double>(begin: 0.82, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeOutCubic,
      ),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeIn,
      ),
    );

    // Start animation
    _animationController.forward();

    // Navigate to LoginScreenFleetManager after splash delay
    _navigationTimer = Timer(const Duration(seconds: 2), () {
      if (mounted) {
        callNextReplacement(const LoginScreenFleetManager(), context);
      }
    });
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Center(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: SizedBox(
              width: 618.83,
              height: 94.0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Image.asset(
                      'assets/images/agthia.png',
                      height: 94.0,
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(width: 30),
                  Expanded(
                    child: Image.asset(
                      'assets/rivier_new.png',
                      height: 94.0,
                      fit: BoxFit.contain,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
