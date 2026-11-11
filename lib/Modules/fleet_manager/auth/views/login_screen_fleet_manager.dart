
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class LoginScreenFleetManager extends StatefulWidget {
  const LoginScreenFleetManager({super.key});

  @override
  State<LoginScreenFleetManager> createState() =>
      _LoginScreenFleetManagerState();
}

class _LoginScreenFleetManagerState extends State<LoginScreenFleetManager> {
  late final TextEditingController _phoneController;
  late final TextEditingController _otpController;

  @override
  void initState() {
    super.initState();
    _phoneController = TextEditingController();
    _otpController = TextEditingController();
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),
      body: Center(
        child: SingleChildScrollView(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Center(
                  child: Image.asset(
                    'assets/rivier_new.png',
                    scale: 3,
                  ),
                ),
              ),
              _buildLoginForm(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLoginForm() {
    return Container(
      width: 480,
      margin: const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
      padding: const EdgeInsets.symmetric(horizontal: 46, vertical: 40),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0F000000),
            blurRadius: 20,
            spreadRadius: 2,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text_Widget(
            text: "Welcome !",
            fontSize: 36,
            fontweight: FontWeight.w300,
          ),
          const SizedBox(height: 6),
          const Text_Widget(
            text: "Log in with your mobile number and OTP",
            fontSize: 12,
            fontweight: FontWeight.w400,
            color: Color(0xFF6B7280),
          ),
          const SizedBox(height: 28),

          // Mobile Number
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFFF0F2F5),
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 8,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text_Widget(
                  text: "Mobile Number",
                  fontSize: 11,
                  fontweight: FontWeight.w500,
                  color: Color(0xFF6B7280),
                ),
                const SizedBox(height: 2),
                SizedBox(
                  height: 36,
                  child: TextFormField(
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                    decoration: const InputDecoration(
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                      hintText: "Enter Your Mobile Number",
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // OTP Section
          const Text_Widget(
            text: "OTP",
            fontSize: 15,
            fontweight: FontWeight.w500,
          ),
          const SizedBox(height: 4),
          const Text_Widget(
            text: "Validity 03:45 seconds",
            fontSize: 11,
            fontweight: FontWeight.w400,
            color: Color(0xFF6B7280),
          ),
          const SizedBox(height: 16),

          _buildOtpFields(),

          const SizedBox(height: 14),

          // Resend OTP
          InkWell(
            onTap: _resendOtp,
            child: const Text_Widget(
              text: "Resend OTP",
              fontSize: 12,
              fontweight: FontWeight.w500,
              color: Color(0xFF2979FF),
            ),
          ),

          const SizedBox(height: 26),

          _buildLoginButton(),
        ],
      ),
    );
  }

  Widget _buildOtpFields() {
    final defaultPinTheme = PinTheme(
      width: 48,
      height: 48,
      textStyle: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: Color(0xFF1E293B),
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F2F5),
        borderRadius: BorderRadius.circular(8),
      ),
    );

    return Pinput(
      length: 6,
      controller: _otpController,
      defaultPinTheme: defaultPinTheme,
      focusedPinTheme: defaultPinTheme.copyWith(
        decoration: defaultPinTheme.decoration?.copyWith(
          border: Border.all(
            color: const Color(0xFF253B80),
            width: 1.5,
          ),
        ),
      ),
      separatorBuilder: (index) => const SizedBox(width: 8),
      onCompleted: (pin) {},
    );
  }

  void _resendOtp() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("OTP Resent successfully"),
        duration: Duration(seconds: 2),
      ),
    );
  }

  Widget _buildLoginButton() {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF253B80),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
        ),
        child: const Text(
          "Log In",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
