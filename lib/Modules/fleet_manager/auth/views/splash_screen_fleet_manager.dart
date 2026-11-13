import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/fleet_manager/auth/controllers/auth_provider_fleet_manager.dart';
import 'package:riviere/Modules/fleet_manager/auth/views/login_screen_fleet_manager.dart';
import 'package:riviere/Services/firestore_logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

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

    // Check existing Fleet Manager session or navigate to login
    _navigationTimer = Timer(const Duration(seconds: 2), () async {
      if (!mounted) return;
      final authProvider =
          Provider.of<AuthProviderFleetManager>(context, listen: false);
      authProvider.fixedOtpChecking();

      try {
        final prefs = await SharedPreferences.getInstance();
        final user = prefs.getString("phoneNumber");
        final loginType = prefs.getString("loginType");

        if (user == null || user.isEmpty || loginType != 'FleetManager') {
          if (mounted) {
            callNextReplacement(const LoginScreenFleetManager(), context);
          }
        } else {
          FirestoreLogger.I.setGlobalContext(
            userId: prefs.getString('userId') ?? user,
            userName: prefs.getString('userName'),
            userRole: 'Fleet Manager',
            jobRole: prefs.getString('job_role'),
            region: prefs.getString('region'),
            deviceInfo: kIsWeb ? 'Web Browser' : 'Android App',
          );
          if (mounted) {
            await authProvider.userAuthorizedForFleetManager(user, context);
          }
        }
      } catch (e) {
        debugPrint("Splash initialization error: $e");
        if (mounted) {
          callNextReplacement(const LoginScreenFleetManager(), context);
        }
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
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: ScaleTransition(
              scale: _scaleAnimation,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 618.83),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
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
          ),
        ),
      ),
    );
  }
}
