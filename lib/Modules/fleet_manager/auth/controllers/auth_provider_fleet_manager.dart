import 'dart:async';
import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/fleet_manager/auth/models/fleet_manager_user_model.dart';
import 'package:riviere/Modules/fleet_manager/auth/services/fleet_manager_auth_service.dart';
import 'package:riviere/Modules/fleet_manager/auth/views/login_screen_fleet_manager.dart';
import 'package:riviere/Modules/fleet_manager/checklist/controllers/fleet_manager_checklist_provider.dart';
import 'package:riviere/Modules/fleet_manager/dashboard/controllers/fleet_manager_dashboard_provider.dart';
import 'package:riviere/Modules/fleet_manager/dashboard/views/fleet_manager_main_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Provider controller managing OTP authentication state, countdown timers,

class AuthProviderFleetManager with ChangeNotifier {
  final FleetManagerAuthService _authService;
  // Initializes the Fleet Manager authentication service,
  // configures OTP checking, and restores the previous login session
  AuthProviderFleetManager({FleetManagerAuthService? authService})
      : _authService = authService ?? FleetManagerAuthService() {
    fixedOtpChecking();
    loadSessionFromPrefs();
  }

  final TextEditingController mobileController = TextEditingController();
  final TextEditingController otpController = TextEditingController();

  bool isOtpSent = false;
  String _mobileNumber = '';
  String _otp = '';
  int _otpValidity = 30; // OTP expiry in seconds
  Timer? _timer;
  StreamSubscription? _fixedOtpSubscription;

  bool _canResendOtp = true;
  bool _isLoading = false;

  bool get canResendOtp => _canResendOtp;
  bool get isLoading => _isLoading;
  String get mobileNumber => _mobileNumber;
  String get formattedTime => _otpValidity.toString();

  FleetManagerUserModel? fleetManagerDetails;
  List<String> fixedOtpList = [];

  void updateMobileNumber(String number) {
    final trimmed = number.trim();
    if (trimmed != _mobileNumber && isOtpSent) {
      isOtpSent = false;
      _otp = '';
      _timer?.cancel();
      _timer = null;
      _canResendOtp = true;
      _otpValidity = 30;
      otpController.clear();
    }
    _mobileNumber = trimmed;
    notifyListeners();
  }

  void updateOTP(String otpValue) {
    otpController.text = otpValue;
    notifyListeners();
  }

  void notifyOtpSendValue(bool value) {
    isOtpSent = value;
    _isLoading = false;
    notifyListeners();
  }

  void _startTimer() {
    _otpValidity = 30;
    _canResendOtp = false;
    notifyListeners();

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_otpValidity > 0) {
        _otpValidity--;
        notifyListeners();
      } else {
        _canResendOtp = true;
        _otp = ''; // Invalidate expired OTP from memory
        timer.cancel();
        notifyListeners();
      }
    });
  }

  String _generateOTP() {
    final Random random = Random();
    return (100000 + random.nextInt(900000)).toString(); // 6-digit OTP
  }

  /// Listens to the Realtime Database FIXED_OTP node via the service.
  void fixedOtpChecking() {
    try {
      _fixedOtpSubscription?.cancel();
      fixedOtpList.clear();
      _fixedOtpSubscription = _authService.listenToFixedOtps(
        (otps) {
          fixedOtpList = otps;
          notifyListeners();
        },
        onError: (error) {
          debugPrint("Fixed OTP subscription error: $error");
        },
      );
    } catch (e) {
      debugPrint("Error initializing fixedOtpChecking: $e");
    }
  }

  /// Sends OTP to the entered mobile number after validating via [FleetManagerAuthService].
  /// Enforces: (STATUS == 'ACTIVE', ACTIVE_CUSTOMER != 'NO', IS_DEACTIVATED != true)
  Future<void> sendOTP(BuildContext context) async {
    if (_isLoading) return;

    _mobileNumber = mobileController.text.trim();

    if (_mobileNumber.isEmpty) {
      _showSnackBar(context, "Please enter your mobile number", isError: true);
      return;
    }

    if (!_canResendOtp) {
      _showSnackBar(
        context,
        "Please wait $_otpValidity seconds before requesting a new OTP",
        isError: true,
      );
      return;
    }

    _isLoading = true;
    notifyListeners();

    try {
      // 1. Fetch staff document from Firestore STAFF_DETAILS via service
      final Map<String, dynamic>? staffData =
          await _authService.getStaffDetails(_mobileNumber);

      if (staffData == null) {
        if (context.mounted) {
          _showSnackBar(
            context,
            "Mobile number not found or not a Fleet Manager",
            isError: true,
          );
        }
        _isLoading = false;
        notifyListeners();
        return;
      }

      // 2. Enforce active check: (STATUS == 'ACTIVE', ACTIVE_CUSTOMER != 'NO', IS_DEACTIVATED != true)
      if (!_authService.isStaffActive(staffData)) {
        if (context.mounted) {
          _showSnackBar(
            context,
            "Your account has been deactivated. Please contact admin.",
            isError: true,
          );
        }
        _isLoading = false;
        notifyListeners();
        return;
      }

      // 3. Clear previous OTP input
      otpController.clear();

      // 4. Handle fixed OTP numbers vs standard SMS dispatch
      bool isFixedOtp = fixedOtpList.contains(_mobileNumber);
      if (!isFixedOtp) {
        final String? fixedOtp =
            await _authService.getFixedOtpForNumber(_mobileNumber);
        if (fixedOtp != null && fixedOtp.isNotEmpty) {
          isFixedOtp = true;
          fixedOtpList.add(_mobileNumber);
        }
      }

      if (isFixedOtp) {
        _startTimer();
        if (context.mounted) {
          _showSnackBar(context, "OTP sent successfully!", isError: false);
        }
        isOtpSent = true;
        _isLoading = false;
        notifyListeners();
        return;
      }

      // 5. Generate random 6-digit OTP and send via SMS service
      final String generatedOTP = _generateOTP();
      _otp = generatedOTP;

      final bool success = await _authService.sendOtpSms(
        phoneNumber: _mobileNumber,
        otp: _otp,
      );

      if (success) {
        _startTimer();
        if (context.mounted) {
          _showSnackBar(context, "OTP sent successfully!", isError: false);
        }
        isOtpSent = true;
      } else {
        _otp = '';
        if (context.mounted) {
          _showSnackBar(context, "Failed to send OTP", isError: true);
        }
      }
    } catch (e) {
      _otp = '';
      if (context.mounted) {
        _showSnackBar(context, "Error sending OTP: $e", isError: true);
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Verifies entered OTP and authenticates the Fleet Manager.
  Future<void> login(BuildContext context) async {
    if (_isLoading) return;

    _mobileNumber = mobileController.text.trim();

    if (_mobileNumber.isEmpty) {
      _showSnackBar(context, "Please enter your mobile number", isError: true);
      return;
    }

    final String enteredOTP = otpController.text.trim();

    if (enteredOTP.length < 6) {
      _showSnackBar(
        context,
        "Please enter the full 6-digit OTP",
        isError: true,
      );
      return;
    }

    _isLoading = true;
    notifyListeners();

    try {
      bool isOtpValid = false;

      // Handle fixed OTP verification from Realtime Database
      if (fixedOtpList.contains(_mobileNumber)) {
        final String? correctFixedOtp =
            await _authService.getFixedOtpForNumber(_mobileNumber);
        isOtpValid = (correctFixedOtp != null && enteredOTP == correctFixedOtp);
      } else {
        // Handle generated OTP verification
        isOtpValid = (_otp.isNotEmpty && enteredOTP == _otp);
      }

      if (isOtpValid) {
        // Record login audit trail to Firestore LOGINS via service
        await _authService.recordLoginAudit(
          phoneNumber: _mobileNumber,
          otp: enteredOTP,
        );

        // Immediately purge in-memory OTP
        _otp = '';
        _timer?.cancel();
        _timer = null;
        _canResendOtp = true;
        _otpValidity = 30;
        isOtpSent = false;

        if (context.mounted) {
         // _showSnackBar(context, "Login successful!", isError: false);
          await userAuthorizedForFleetManager(_mobileNumber, context);
        }
      } else {
        if (context.mounted) {
          _showSnackBar(
            context,
            "Invalid OTP. Please check your entered code",
            isError: true,
          );
        }
        otpController.clear();
      }
    } catch (e) {
      if (context.mounted) {
        _showSnackBar(context, "Login error: $e", isError: true);
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Authorizes Fleet Manager against Firestore STAFF_DETAILS and persists session.
  /// Strictly checks: (STATUS == 'ACTIVE', ACTIVE_CUSTOMER != 'NO', IS_DEACTIVATED != true)
  Future<void> userAuthorizedForFleetManager(
    String? phoneNumber,
    BuildContext context,
  ) async {
    if (phoneNumber == null || phoneNumber.isEmpty) return;

    try {
      final Map<String, dynamic>? staffData =
          await _authService.getStaffDetails(phoneNumber);

      if (staffData != null) {
        // Strict active check: (STATUS == 'ACTIVE', ACTIVE_CUSTOMER != 'NO', IS_DEACTIVATED != true)
        if (!_authService.isStaffActive(staffData)) {
          if (context.mounted) {
            callNextReplacement(const LoginScreenFleetManager(), context);
            _showSnackBar(
              context,
              "Your account has been deactivated. Please contact admin.",
              isError: true,
            );
          }
          return;
        }

        final FleetManagerUserModel user =
            FleetManagerUserModel.fromMap(staffData);

        // Persist session to SharedPreferences via service
        await _authService.saveSession(user);

        // Set global logger context via service
        _authService.setGlobalContext(user);

        fleetManagerDetails = user;
        notifyListeners();

        if (context.mounted) {
          callNextReplacement(const FleetManagerMainScreen(), context);
        }
      } else {
        if (context.mounted) {
          _showSnackBar(
            context,
            "Unauthorized: Fleet Manager account not found or inactive",
            isError: true,
          );
          callNextReplacement(const LoginScreenFleetManager(), context);
        }
      }
    } catch (e) {
      debugPrint("Authorization error for Fleet Manager: $e");
      if (context.mounted) {
        _showSnackBar(context, "Authorization error: $e", isError: true);
      }
    }
  }

  /// Restores session from SharedPreferences on page reload or app restart via service.
  Future<void> loadSessionFromPrefs() async {
    try {
      final FleetManagerUserModel? savedUser =
          await _authService.getSavedSession();
      if (savedUser != null) {
        fleetManagerDetails = savedUser;
        _authService.setGlobalContext(savedUser);
        notifyListeners();
      }
    } catch (e) {
      debugPrint("Error loading Fleet Manager session: $e");
    }
  }

  /// Fetches latest Fleet Manager profile on-demand using Firestore document ID (doc id).
  /// Called only when the Profile Card is tapped.
  Future<FleetManagerUserModel?> fetchFleetManagerDetails({
    BuildContext? context,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String docId = prefs.getString('userId') ?? '';

      if (docId.isNotEmpty) {
        final Map<String, dynamic>? staffData =
            await _authService.getStaffDetailsById(docId);

        if (staffData != null) {
          final user = FleetManagerUserModel.fromMap(staffData);
          fleetManagerDetails = user;
          await _authService.saveSession(user);
          _authService.setGlobalContext(user);
          notifyListeners();
          return user;
        }
      }
    } catch (e) {
      debugPrint("Error fetching Fleet Manager details by doc id: $e");
    }
    return fleetManagerDetails;
  }

  /// Completely clears all previous user data, input controllers, cached sessions,
  /// and associated dashboard and checklist provider states.
  Future<void> clearAllUserDataAndStoredStates({BuildContext? context}) async {
    // 1. Cancel timers and active stream subscriptions
    _timer?.cancel();
    _timer = null;
    _fixedOtpSubscription?.cancel();
    _fixedOtpSubscription = null;

    // 2. Clear OTP, mobile, and input states
    _otp = '';
    _mobileNumber = '';
    isOtpSent = false;
    _isLoading = false;
    _canResendOtp = true;
    _otpValidity = 30;

    mobileController.clear();
    otpController.clear();
    fleetManagerDetails = null;

    // 5. Clear Dashboard provider stored states and cache
    if (context != null && context.mounted) {
      try {
        Provider.of<FleetManagerDashboardProvider>(context, listen: false)
            .clearData();
      } catch (e) {
        debugPrint("Error clearing FleetManagerDashboardProvider: $e");
      }

      // 6. Clear Checklist provider stored states and stream
      try {
        Provider.of<FleetManagerChecklistProvider>(context, listen: false)
            .clearData();
      } catch (e) {
        debugPrint("Error clearing FleetManagerChecklistProvider: $e");
      }
    }

    // 7. Clear all SharedPreferences and FirestoreLogger context
    await _authService.clearSession();

    notifyListeners();
  }

  /// Complete logout and session cleanup via service.
  Future<void> logout(BuildContext context) async {
    await clearAllUserDataAndStoredStates(context: context);

    if (context.mounted) {
      pushAndRemoveUntil(const LoginScreenFleetManager(), context);
    }
  }

  /// Displays the confirmation dialog before logging out.
  void logOutAlert(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          scrollable: true,
          title: const Text(
            "Do you want to Logout",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    height: 38,
                    width: 100,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black26),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: TextButton(
                      child: const Text('No', style: TextStyle(color: Colors.black)),
                      onPressed: () => Navigator.pop(dialogContext),
                    ),
                  ),
                  Container(
                    height: 38,
                    width: 100,
                    decoration: BoxDecoration(
                      color: blue2C3F,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: TextButton(
                      child: const Text('Yes', style: TextStyle(color: Colors.white)),
                      onPressed: () async {
                        Navigator.pop(dialogContext);
                        await logout(context);
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  void _showSnackBar(BuildContext context, String message, {bool isError = true}) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    final screenWidth = MediaQuery.of(context).size.width;
    final isWeb = kIsWeb || screenWidth > 600;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        elevation: 4,
        margin: isWeb
            ? EdgeInsets.only(
                bottom: 24,
                right: 24,
                left: (screenWidth - 380).clamp(24.0, double.infinity),
              )
            : const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        backgroundColor: isError ? red30000 : green00CF,
        content: Text(
          message,
          style: TextStyle(
            color: whiteFFFF,
            fontSize: font14,
            fontWeight: wt500,
          ),
        ),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _fixedOtpSubscription?.cancel();
    mobileController.dispose();
    otpController.dispose();
    super.dispose();
  }
}

