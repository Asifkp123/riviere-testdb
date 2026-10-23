import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Service%20Technician/controllers/authProviderForServiceTechnician.dart';
import 'package:riviere/Modules/Service%20Technician/views/homeScreen/index.dart';
import 'package:riviere/Modules/Service%20Technician/views/loginScreen/loginScreenForServiceTechnician.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../Constants/my_functions.dart';
import '../../../Sales Executive/controller/authProviderForSE.dart';
import '../../../Salesman/controllers/ServiceRequestControllers.dart';
import 'package:riviere/Services/firestore_logger.dart';

class SplashScreenForServiceTechnician extends StatefulWidget {
  const SplashScreenForServiceTechnician({super.key});

  @override
  _SplashScreenForServiceTechnicianState createState() =>
      _SplashScreenForServiceTechnicianState();
}

class _SplashScreenForServiceTechnicianState
    extends State<SplashScreenForServiceTechnician> {
  @override
  void initState() {
    super.initState();
    FirestoreLogger.I.setLocalContext(
      moduleName: 'ServiceTechnician',
      screenName: 'Service Technician Splash Screen',
    );
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final phone = prefs.getString('staff_phone');

      AuthProviderForServiceTechnician authProvider =
      Provider.of<AuthProviderForServiceTechnician>(context, listen: false);
      // Check OTP setup
      authProvider.fixedOtpChecking();
      AuthProviderForSE authProviderForSE=Provider.of<AuthProviderForSE>(context,listen: false);
      authProviderForSE.lockAppServiceTech();
      authProviderForSE.getAppVersion();

      // Delay for splash duration
      await Future.delayed(const Duration(seconds: 2));
      Timer(const Duration(seconds: 2), ()  {
        if (phone == null) {
          callNextReplacement(LoginScreenForServiceTechnician(addedByName: '',addedById: '',addedByPhone: '',), context);
        } else {
          FirestoreLogger.I.setGlobalContext(
            userId: prefs.getString('userId') ?? phone,
            userName: prefs.getString('userName'),
            userRole: 'Service Technician',
            route: prefs.getString('route'),
            jobRole: prefs.getString('job_role'),
            region: prefs.getString('region'),
            deviceInfo: 'Mobile',
          );
           authProvider.userAuthorizedForServiceTechnician(phone, context);
        }
      }
      );

      // _navigateToNextScreen(isLoggedIn, phone);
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
      // serReq.fetchServiceRequestCount(userRouteNumber,userRegion);
      // serReq.fetchAndSetNotifications(userRouteNumber,userRegion);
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
            image: AssetImage('assets/splashScreenRiviera.webp'),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
