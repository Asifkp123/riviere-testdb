import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/fleet_manager/dashboard/views/fleet_manager_main_screen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class LoginScreenFleetManager extends StatefulWidget {
  const LoginScreenFleetManager({super.key});

  @override
  State<LoginScreenFleetManager> createState() =>
      _LoginScreenFleetManagerState();
}

/// Alias for flexible naming
typedef LoginScreenFleetmanager = LoginScreenFleetManager;

class _LoginScreenFleetManagerState extends State<LoginScreenFleetManager> {
  // Controllers for user text inputs
  late final TextEditingController _phoneController;
  late final TextEditingController _otpController;

  // Controls UI state: toggles OTP fields visibility and button loading state
  bool _showOtpField = false;
  bool _isLoading = false;

  /// Initializes text editing controllers when the screen is inserted into the tree.
  @override
  void initState() {
    super.initState();
    _phoneController = TextEditingController();
    _otpController = TextEditingController();
  }

  /// Cleans up and disposes text editing controllers to release memory and prevent memory leaks.
  @override
  void dispose() {
    _phoneController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  /// Displays floating feedback notifications (SnackBars).
  /// Why use this:
  /// - Automatically places the notification at the bottom-right corner on Web desktop.
  /// - Adapts gracefully on smaller screens with balanced padding.
  /// - Standardizes colors: red for validation errors and green for successes.
  void _showAppSnackBar(String message, {bool isError = true}) {
    if (!mounted) return;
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
                left: (screenWidth - 360).clamp(24.0, double.infinity),
              )
            : const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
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

  /// Handles the "Send OTP" button action.
 
  void _handleSendOtp() {
    final phone = _phoneController.text.trim();
    if (phone.isEmpty || phone.length < 9) {
      _showAppSnackBar("Please enter a valid mobile number", isError: true);
      return;
    }

    setState(() {
      _isLoading = true;
    });

    // Simulate OTP dispatch
    Future.delayed(const Duration(milliseconds: 500), () {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _showOtpField = true;
      });
    });
  }

  /// Handles the "Log In" button action and OTP verification.
  
  void _handleLogin() {
    final otp = _otpController.text.trim();
    if (otp.length < 6) {
      _showAppSnackBar("Please enter the 6-digit OTP", isError: true);
      return;
    }

    _showAppSnackBar("Logging in...", isError: false);

    Future.delayed(const Duration(milliseconds: 500), () {
      if (!mounted) return;
      callNextReplacement(const FleetManagerMainScreen(), context);
    });
  }

  /// Handles resending a new OTP to the mobile number.
  /// Why use this:
  /// - Clears previous OTP text field inputs.
  /// - Provides confirmation feedback to the user that a new OTP was dispatched.
  void _resendOtp() {
    _otpController.clear();
    _showAppSnackBar("OTP Resent successfully", isError: false);
  }

  /// Builds the overall page structure with a centered row layout:
  /// - Right side: Floating card containing the authentication form.`
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF7F7,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 150),
        child: Center(
          child: SingleChildScrollView(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Center(
                    child: SizedBox(
                      width: 365,
                      height: 206.3,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Image.asset(
                              'assets/images/agthia.png',
                              fit: BoxFit.contain,
                            ),
                          ),
                          const SizedBox(height: 14),
                          Expanded(
                            child: Image.asset(
                              'assets/rivier_new.png',
                              fit: BoxFit.contain,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                _buildLoginForm(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Constructs the right-hand authentication card with welcome messages,
  /// the mobile number input container, the OTP section, and the action button.
  Widget _buildLoginForm() {
    return Container(
      width: 480,
      margin: const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
      padding: const EdgeInsets.symmetric(horizontal: 46, vertical: 40),
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: black0000.withValues(alpha: 0.06),
            blurRadius: 20,
            spreadRadius: 2,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text_Widget(
            text: "Welcome !",
            fontSize: font39,
            fontweight: wt300,
            color: black0000,
          ),
          const SizedBox(height: 6),
          Text_Widget(
            text: "Log in with your mobile number and OTP",
            fontSize: font12,
            fontweight: wt400,
            color: grey7070,
          ),
          const SizedBox(height: 28),

          // Mobile Number Box
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: greyF4F5,
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 8,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text_Widget(
                  text: "Mobile Number",
                  fontSize: font11,
                  fontweight: wt500,
                  color: grey7070,
                ),
                const SizedBox(height: 2),
                SizedBox(
                  height: 36,
                  child: TextFormField(
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    style: TextStyle(
                      fontSize: font15,
                      fontWeight: wt500,
                      color: black1111,
                    ),
                    decoration: InputDecoration(
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                      hintText: "Enter Your Mobile Number",
                      hintStyle: TextStyle(
                        color: grey8080,
                        fontSize: font14,
                      ),
                      border: InputBorder.none,
                    ),
                    onFieldSubmitted: (_) {
                      if (!_showOtpField) {
                        _handleSendOtp();
                      }
                    },
                  ),
                ),
              ],
            ),
          ),

          // OTP Section (Only shown after "Send OTP" is clicked)
          if (_showOtpField) ...[
            const SizedBox(height: 24),

            Text_Widget(
              text: "OTP",
              fontSize: font15,
              fontweight: wt500,
              color: black0000,
            ),
            const SizedBox(height: 4),
            // Displays static validity text matching the UI specification
            Text_Widget(
              text: "Validity  seconds",
              fontSize: font11,
              fontweight: wt400,
              color: grey7070,
            ),
            const SizedBox(height: 16),

            _buildOtpFields(),

            const SizedBox(height: 14),

            // Resend OTP Link
            InkWell(
              onTap: _resendOtp,
              child: Text_Widget(
                text: "Resend OTP",
                fontSize: font12,
                fontweight: wt500,
                color: blue8ED0,
              ),
            ),
          ],

          const SizedBox(height: 26),

          // Action Button: "Send OTP" initially, then "Log In"
          _buildActionButton(),
        ],
      ),
    );
  }

  /// Builds the 6 individual OTP digit input boxes using [Pinput].
  /// Why use this:
  /// - Configures custom rounded-corner theme and active border highlight.
  /// - Triggers automatic submission via [_handleLogin] when all 6 digits are entered.
  Widget _buildOtpFields() {
    final defaultPinTheme = PinTheme(
      width: 48,
      height: 48,
      textStyle: TextStyle(
        fontSize: font18,
        fontWeight: wt600,
        color: black1111,
      ),
      decoration: BoxDecoration(
        color: greyF4F5,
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
            color: blue2C3F,
            width: 1.5,
          ),
        ),
      ),
      separatorBuilder: (index) => const SizedBox(width: 8),
      onCompleted: (pin) {
        _handleLogin();
      },
    );
  }

  /// Constructs the primary action pill button.
  /// Why use this:
  /// - Dynamically toggles between "Send OTP" and "Log In" depending on [_showOtpField].
  /// - Displays an embedded progress indicator when [_isLoading] is true.
  Widget _buildActionButton() {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        onPressed: _isLoading
            ? null
            : (_showOtpField ? _handleLogin : _handleSendOtp),
        style: ElevatedButton.styleFrom(
          backgroundColor: blue2C3F,
          disabledBackgroundColor: blue2C3F.withValues(alpha: 0.6),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
        ),
        child: _isLoading
            ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: whiteFFFF,
                ),
              )
            : Text(
                _showOtpField ? "Log In" : "Send OTP",
                style: TextStyle(
                  fontSize: font16,
                  fontWeight: wt600,
                  color: whiteFFFF,
                ),
              ),
      ),
    );
  }
}
