import 'dart:async';
import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:pinput/pinput.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/controllers/authProviderForSalesManager.dart';
import 'package:riviere/Modules/Sales Manager (web)/views/HomeScreen/homeScreenForSMWeb.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Services/firestore_logger.dart';

class LoginScreenForSalesManagerWeb extends StatefulWidget {
  const LoginScreenForSalesManagerWeb({super.key});

  @override
  State<LoginScreenForSalesManagerWeb> createState() =>
      _LoginScreenForSalesManagerWebState();
}

class _LoginScreenForSalesManagerWebState
    extends State<LoginScreenForSalesManagerWeb> {
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _otpController = TextEditingController();
  bool _isOtpSent = false;
  bool _isLoading = false;
  String _generatedOtp = '';
  List<String> _fixedOtpList = [];

  final DatabaseReference _mRoot = FirebaseDatabase.instance.ref();
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  @override
  void initState() {
    super.initState();
    FirestoreLogger.I.setLocalContext(
      moduleName: 'SalesManagerWeb',
      screenName: 'Sales Manager Web Login Screen',
    );
    _fetchFixedOtps();
    _checkExistingSession();
  }

  Future<void> _checkExistingSession() async {
    final prefs = await SharedPreferences.getInstance();
    final String? userId = prefs.getString('userId');
    final String? jobRole = prefs.getString('job_role');
    final String? userName = prefs.getString('userName');
    final String? userPhone = prefs.getString('phoneNumber');
    final String? region = prefs.getString('region');
    final String? regionId = prefs.getString('regionId');

    if (userId != null &&
        jobRole == 'Sales Manager' &&
        userName != null &&
        userPhone != null &&
        region != null &&
        regionId != null) {
      if (mounted) {
        FirestoreLogger.I.setGlobalContext(
          userId: userId,
          userName: userName,
          userRole: 'Sales Manager',
          jobRole: jobRole,
          region: region,
          deviceInfo: 'Web Browser',
        );
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => HomeScreenForSalesManagerWeb(
              addedById: userId,
              addedByName: userName,
              addedByPhone: userPhone,
              addedRegion: region,
              regionId: regionId,
            ),
          ),
        );
      }
    }
  }

  void _fetchFixedOtps() {
    _mRoot.child("FIXED_OTP").onValue.listen((event) {
      if (event.snapshot.exists) {
        final Map<dynamic, dynamic> map = event.snapshot.value as Map;
        setState(() {
          _fixedOtpList = map.keys.map((k) => k.toString()).toList();
        });
      }
    });
  }

  String _generate6DigitOtp() {
    final random = Random();
    return (100000 + random.nextInt(900000)).toString();
  }

  Future<void> _sendOtp() async {
    final phoneNumber = _phoneController.text.trim();
    if (phoneNumber.isEmpty) {
      _showSnackbar("Please enter your mobile number", Colors.red);
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      // 1. Verify that the staff member is active and is a Sales Manager
      final snapshot = await _db
          .collection('STAFF_DETAILS')
          .where('STAFF_PHONE_NUMBER', isEqualTo: phoneNumber)
          .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Manager')
          .limit(1)
          .get();

      if (snapshot.docs.isEmpty) {
        _showSnackbar("Mobile number not found or You are not a Sales Manager",
            Colors.red);
        setState(() {
          _isLoading = false;
        });
        return;
      }

      final staffData = snapshot.docs.first.data();
      if (staffData["STATUS"] == "INACTIVE" ||
          staffData["ACTIVE_CUSTOMER"] == "NO" ||
          staffData["IS_DEACTIVATED"] == true) {
        _showSnackbar("Your account has been deactivated. Please contact administrator.",
            Colors.red);
        setState(() {
          _isLoading = false;
        });
        return;
      }

      // Check for fixed OTP
      if (_fixedOtpList.contains(phoneNumber)) {
        _showSnackbar("OTP Sent (Fixed OTP Mode)", Colors.green);
        setState(() {
          _isOtpSent = true;
          _isLoading = false;
        });
        return;
      }

      // Generate & Send OTP via SMS
      final otp = _generate6DigitOtp();
      _generatedOtp = otp;

      final template =
          "OTP+for+your+mobile+number+verification+is+$otp.Spinecodes";
      final uri = Uri.parse('https://m1.sarv.com/api/v2.0/sms_campaign.php'
          '?token=140634824266559c35cb5aa4.81948085'
          '&user_id=76595417'
          '&route=TR'
          '&template_id=13908'
          '&sender_id=SPINEO'
          '&language=EN'
          '&template=$template'
          '&contact_numbers=$phoneNumber');

      final response = await http.get(uri);
      if (response.statusCode == 200) {
        final staffId = snapshot.docs.first.id;
        await _db.collection("LOGINS").doc(staffId).set({
          'MOBILE': phoneNumber,
          'OTP': otp,
          'DESIGNATION': 'Sales Manager',
          'LOGIN_TIMESTAMP': FieldValue.serverTimestamp(),
        });

        _showSnackbar("OTP sent successfully to $phoneNumber", Colors.green);
        setState(() {
          _isOtpSent = true;
        });
      } else {
        throw Exception("Sarv SMS Campaign Error: ${response.statusCode}");
      }
    } catch (e) {
      _showSnackbar("Error sending OTP: $e", Colors.red);
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _verifyOtpAndLogin() async {
    final phoneNumber = _phoneController.text.trim();
    final enteredOtp = _otpController.text.trim();

    if (enteredOtp.length < 6) {
      _showSnackbar("Please enter a valid 6-digit OTP", Colors.red);
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      bool isVerified = false;

      if (_fixedOtpList.contains(phoneNumber)) {
        // Verify Fixed OTP
        final event = await _mRoot.child("FIXED_OTP").once();
        if (event.snapshot.exists) {
          final Map<dynamic, dynamic> map = event.snapshot.value as Map;
          if (map[phoneNumber]?.toString() == enteredOtp) {
            isVerified = true;
          }
        }
      } else {
        // Verify SMS OTP
        if (enteredOtp == _generatedOtp) {
          isVerified = true;
        }
      }

      if (isVerified) {
        _showSnackbar("Login successful!", Colors.green);
        final salesManagerAuthPro =
            Provider.of<AuthProviderForSalesManager>(context, listen: false);

        // Log authorized login
        final snapshot = await _db
            .collection('STAFF_DETAILS')
            .where('STAFF_PHONE_NUMBER', isEqualTo: phoneNumber)
            .limit(1)
            .get();

        if (snapshot.docs.isNotEmpty) {
          final staffId = snapshot.docs.first.id;
          await _db.collection("LOGINS").doc(staffId).set({
            'MOBILE': phoneNumber,
            'OTP': enteredOtp,
            'DESIGNATION': 'Sales Manager',
            'LOGIN_TIMESTAMP': FieldValue.serverTimestamp(),
          }, SetOptions(merge: true));
        }

        // Trigger original authorization & navigate directly to Dashboard!
        await salesManagerAuthPro.userAuthorizedForSalesManager(
            phoneNumber, context);
      } else {
        _showSnackbar("Invalid OTP code. Please try again.", Colors.red);
      }
    } catch (e) {
      _showSnackbar("Authentication Error: $e", Colors.red);
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _showSnackbar(String msg, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
          content: Text(msg),
          backgroundColor: color,
          duration: const Duration(seconds: 3)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isDesktop = width > 800;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: Center(
        child: Container(
          width: isDesktop ? 960 : double.infinity,
          height: isDesktop ? 600 : double.infinity,
          margin: EdgeInsets.all(isDesktop ? 32 : 0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(isDesktop ? 24 : 0),
            boxShadow: isDesktop
                ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.06),
                      blurRadius: 24,
                      spreadRadius: 4,
                      offset: const Offset(0, 8),
                    )
                  ]
                : null,
          ),
          child: Row(
            children: [
              // Logo/Branding Side (Desktop Only)
              if (isDesktop)
                Expanded(
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Color(0xFF2C4BA6),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(24),
                        bottomLeft: Radius.circular(24),
                      ),
                    ),
                    padding: const EdgeInsets.all(48),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.water_drop,
                            size: 64, color: Colors.white),
                        const SizedBox(height: 24),
                        Text(
                          "Riviere Portal",
                          style: GoogleFonts.poppins(
                            fontSize: 32,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Direct Sales Manager Administration View. Manage, review and complete approvals instantly.",
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: Colors.white,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

              // Login Input Side
              Expanded(
                child: Padding(
                  padding: EdgeInsets.all(isDesktop ? 48.0 : 24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header
                      Center(
                        child: Image.asset(
                          'assets/riviere.png',
                          height: 50,
                          errorBuilder: (_, __, ___) => const Icon(
                              Icons.water_drop,
                              color: Color(0xFF2C4BA6),
                              size: 40),
                        ),
                      ),
                      const SizedBox(height: 40),
                      Text(
                        _isOtpSent ? "Verify OTP" : "Manager Login",
                        style: GoogleFonts.poppins(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF1E293B),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _isOtpSent
                            ? "Enter the 6-digit verification code sent to your phone."
                            : "Provide your Sales Manager phone number to receive a verification OTP.",
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          color: const Color(0xFF64748B),
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 32),

                      // Step 1: Phone input
                      if (!_isOtpSent) ...[
                        Text(
                          "Mobile Number",
                          style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF475569)),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF1F5F9),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: TextField(
                            controller: _phoneController,
                            keyboardType: TextInputType.phone,
                            style: GoogleFonts.poppins(
                                fontSize: 14, fontWeight: FontWeight.w500),
                            decoration: const InputDecoration(
                              hintText: "Enter Mobile Number",
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                        const SizedBox(height: 32),
                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF2C4BA6),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12)),
                            ),
                            onPressed: _isLoading ? null : _sendOtp,
                            child: _isLoading
                                ? const CircularProgressIndicator(
                                    color: Colors.white)
                                : Text("Send Verification OTP",
                                    style: GoogleFonts.poppins(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600)),
                          ),
                        ),
                      ]
                      // Step 2: OTP pin inputs
                      else ...[
                        Text(
                          "Enter 6-Digit Code",
                          style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF475569)),
                        ),
                        const SizedBox(height: 12),
                        Center(
                          child: Pinput(
                            length: 6,
                            controller: _otpController,
                            defaultPinTheme: PinTheme(
                              width: 48,
                              height: 48,
                              textStyle: GoogleFonts.poppins(
                                  fontSize: 18, fontWeight: FontWeight.w700),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF1F5F9),
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            onCompleted: (pin) => _verifyOtpAndLogin(),
                          ),
                        ),
                        const SizedBox(height: 32),
                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF10B981),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12)),
                            ),
                            onPressed: _isLoading ? null : _verifyOtpAndLogin,
                            child: _isLoading
                                ? const CircularProgressIndicator(
                                    color: Colors.white)
                                : Text("Verify & Access Dashboard",
                                    style: GoogleFonts.poppins(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600)),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Center(
                          child: TextButton(
                            onPressed: () {
                              setState(() {
                                _isOtpSent = false;
                                _otpController.clear();
                              });
                            },
                            child: Text("Change Phone Number",
                                style: GoogleFonts.poppins(
                                    color: const Color(0xFF2C4BA6),
                                    fontWeight: FontWeight.w600)),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
