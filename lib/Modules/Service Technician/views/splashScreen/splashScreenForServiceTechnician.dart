import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Service%20Technician/controllers/authProviderForServiceTechnician.dart';
import 'package:riviere/Modules/Service%20Technician/views/homeScreen/index.dart';
import 'package:riviere/Modules/Service%20Technician/views/loginScreen/loginScreenForServiceTechnician.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../Salesman/controllers/ServiceRequestControllers.dart';

class SplashScreenForServiceTechnician extends StatefulWidget {
  @override
  _SplashScreenForServiceTechnicianState createState() =>
      _SplashScreenForServiceTechnicianState();
}

class _SplashScreenForServiceTechnicianState
    extends State<SplashScreenForServiceTechnician> {
  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      bool splashShown = prefs.getBool('splashShown') ?? false;
      bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
      final phone = prefs.getString('staff_phone');
      final userimage = prefs.getString('userimage');
      final username = prefs.getString('userName');
      final userid = prefs.getString('staff_phone');
      final userempid = prefs.getString('serviceTechnicianEmployeeId');

      AuthProviderForServiceTechnician authProvider =
      Provider.of<AuthProviderForServiceTechnician>(context, listen: false);

      // Check OTP setup
      authProvider.fixedOtpChecking();

      // Delay for splash duration
      await Future.delayed(Duration(seconds: 2));

      await prefs.setBool('splashShown', true);

      if (!mounted) return;

      _navigateToNextScreen(isLoggedIn, phone);
    } catch (e) {
      print("Error in splash screen: $e");

      if (mounted) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (context) => LoginScreenForServiceTechnician(addedByName: '',addedById: '',addedByPhone: '',),
          ),
              (route) => false,
        );
      }
    }
  }

  Future<void> _navigateToNextScreen(bool isLoggedIn, String? phone) async {
    if (isLoggedIn && phone != null) {
      Servicerequestcontrollers serReq  =
      Provider.of<Servicerequestcontrollers>(context, listen: false);
      final prefs = await SharedPreferences.getInstance();

      // Retrieve user data with null checks and defaults
      final userPhone = prefs.getString('staff_phone') ?? phone;
      final userImage = prefs.getString('userimage') ?? '';
      final userName = prefs.getString('userName') ?? '';
      final userId = prefs.getString('userId') ?? '';
      final userEmpId = prefs.getString('serviceTechnicianEmployeeId') ?? '';
      // Add other fields as needed with appropriate defaults
      final userRouteNumber = prefs.getString('route') ?? ''; // Replace with actual data if available
      const userDesignation = ''; // Replace with actual data if available
      final userRegion = prefs.getString('region') ?? '';// Replace with actual data if available
      const userRegionId = ''; // Replace with actual data if available
      serReq.fetchServiceRequestCount(userRouteNumber,userRegion);
      serReq.fetchAndSetNotifications(userRouteNumber,userRegion);
      // Navigate to ServiceTechnicianHomeScreen
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(
          builder: (context) => ServiceTechnicianHomeScreen(
            userRouteNumber: userRouteNumber,
            userName: userName,
            userId: userId,
            userPhone: userPhone,
            userDesignation: userDesignation,
            userRegion: userRegion,
            userRegionId: userRegionId,
            userPhoto: userImage,
          ),
        ),
            (route) => false,
      );
    } else {
      // Navigate to LoginScreenForServiceTechnician
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => LoginScreenForServiceTechnician(
            addedById: '', // Replace with actual data if available
            addedByPhone: '', // Replace with actual data if available
            addedByName: '', // Replace with actual data if available
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/splash.gif'),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
