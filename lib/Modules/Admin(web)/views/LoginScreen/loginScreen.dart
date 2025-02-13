import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/Admin(web)/controllers/authProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class LoginScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),
      body: Center(
        child: Row(
          children: [
            Expanded(child: Image.asset('assets/rivier_new.png')),
            _LoginForm(),
          ],
        ),
      ),
    );
  }
}

class _LoginForm extends StatelessWidget {
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _otpController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    _mobileController.text = '+91';
    return Consumer<AuthProvider>(
      builder: (context, authProvider, child) {
        return Container(
          height: 550,
          width: 494,
          padding: const EdgeInsets.all(50),
          margin: const EdgeInsets.symmetric(horizontal: 30),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(color: Colors.black12, blurRadius: 10, spreadRadius: 1),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text_Widget(
                text: "Welcome !",
                fontSize: 41,
                fontweight: FontWeight.w300,
              ),
              const SizedBox(height: 5),
              const Text_Widget(
                text: "Log in with your mobile number and OTP",
                fontSize: 11,
                fontweight: FontWeight.w400,
              ),
              const SizedBox(height: 20),
              Container(
                decoration: BoxDecoration(
                    color: Color(0xFFF0F2F5),
                    borderRadius: BorderRadius.circular(10)),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 8.0, left: 10),
                      child: _buildLabel("Mobile Number"),
                    ),
                    _buildTextField(
                      onSubmitted: (value) {
                        authProvider.sendOTP(context);
                      },
                      controller: _mobileController,
                      hintText: "+971-xxxxxxxx",
                      maxLength: 13,
                      keyboardType: TextInputType.phone,
                      onChanged: (value) {
                        authProvider.updateMobileNumber(value);
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              _buildLabel2("OTP"),
              Text_Widget(
                text: "Validity ${authProvider.formattedTime} seconds",
                fontSize: 11,
                fontweight: wt400,
              ),
              const SizedBox(height: 20),
              _buildOtpFields(authProvider, context),
              const SizedBox(height: 20),
              GestureDetector(
                onTap: () => authProvider.sendOTP(context),
                child: const Text(
                  "Resend OTP",
                  style: TextStyle(
                      color: Color(0xFF2C4BA6),
                      fontSize: 14,
                      fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 30),
              _buildLoginButton(authProvider, context),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLabel(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text_Widget(
        text: text,
        fontSize: 12,
        fontweight: wt500,
      ),
    );
  }

  Widget _buildLabel2(String text) {
    return Align(
      alignment: Alignment.center,
      child: Text_Widget(
        text: text,
        fontSize: 19,
        fontweight: wt400,
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    required TextInputType keyboardType,
    required ValueChanged<String> onChanged,
    required ValueChanged<String> onSubmitted,
    int? maxLength,
  }) {
    return SizedBox(
      height: 45,
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        maxLength: maxLength,
        style: const TextStyle(
            fontSize: 16, fontWeight: FontWeight.w400, color: Colors.black87),
        decoration: InputDecoration(
          counterText: "",
          hintText: hintText,
          hintStyle: const TextStyle(color: Colors.black45),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
        ),
        onSubmitted: onSubmitted,
        onChanged: onChanged,
      ),
    );
  }

  Widget _buildOtpFields(AuthProvider authProvider, BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        6,
        (index) => Container(
          margin: const EdgeInsets.symmetric(horizontal: 5),
          height: 55,
          width: 55,
          child: TextField(
            controller: authProvider.otpControllers[index],
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            maxLength: 1,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            decoration: InputDecoration(
              counterText: "",
              contentPadding: EdgeInsets.zero,
              filled: true,
              fillColor: const Color(0xFFF0F2F5),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
            ),
            onChanged: (value) {
              if (value.length == 1 && index < 5) {
                FocusScope.of(context).nextFocus();
              }
              if (value.isEmpty && index > 0) {
                FocusScope.of(context).previousFocus();
              }

              // 🔹 Update OTP dynamically
              String enteredOTP = authProvider.otpControllers
                  .map((controller) => controller.text)
                  .join();
              authProvider.updateOTP(enteredOTP);
            },
          ),
        ),
      ),
    );
  }

  Widget _buildLoginButton(AuthProvider authProvider, BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: () => authProvider.login(context), // Pass context
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF2C4BA6),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
        child: const Text("Log In",
            style: TextStyle(fontSize: 18, color: Colors.white)),
      ),
    );
  }
}
