import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/fleet_manager/auth/controllers/auth_provider_fleet_manager.dart';
import 'package:riviere/Services/firestore_logger.dart';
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
  @override
  void initState() {
    super.initState();
    FirestoreLogger.I.setLocalContext(
      moduleName: 'FleetManager',
      screenName: 'Fleet Manager Login Screen',
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth >= 800;
    final isMobile = screenWidth < 600;

    return Scaffold(
      backgroundColor: whiteF7F7,
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: isDesktop ? 150 : (isMobile ? 12 : 20),
            vertical: isMobile ? 16 : 24,
          ),
          child: Consumer<AuthProviderFleetManager>(
            builder: (context, authProvider, child) {
              if (isDesktop) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Center(
                        child: _buildBrandLogos(),
                      ),
                    ),
                    _buildLoginForm(context, authProvider),
                  ],
                );
              } else {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    _buildBrandLogos(isMobile: isMobile),
                    SizedBox(height: isMobile ? 14 : 24),
                    _buildLoginForm(context, authProvider),
                  ],
                );
              }
            },
          ),
        ),
      ),
    );
  }

  /// Builds the left-side brand logos matching the existing UI.
  Widget _buildBrandLogos({double maxWidth = 365, bool isMobile = false}) {
    final double width = isMobile ? 180.0 : maxWidth;
    final double height = isMobile ? 85.0 : maxWidth * (206.3 / 365.0);

    return SizedBox(
      width: width,
      height: height,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: Image.asset(
              'assets/images/agthia.png',
              fit: BoxFit.contain,
            ),
          ),
          SizedBox(height: isMobile ? 8 : 14),
          Expanded(
            child: Image.asset(
              'assets/rivier_new.png',
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }

  /// Constructs the authentication card with welcome messages,
  /// mobile number input, OTP section, and dynamic action button.
  Widget _buildLoginForm(
    BuildContext context,
    AuthProviderFleetManager authProvider,
  ) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;

    return Container(
      width: 480,
      constraints: const BoxConstraints(maxWidth: 480),
      margin: EdgeInsets.symmetric(
        horizontal: isMobile ? 4 : 20,
        vertical: isMobile ? 12 : 24,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 46,
        vertical: isMobile ? 24 : 40,
      ),
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(isMobile ? 18 : 24),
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
            fontSize: isMobile ? font24 : font39,
            fontweight: wt300,
            color: black0000,
          ),
          const SizedBox(height: 4),
          Text_Widget(
            text: "Log in with your mobile number and OTP",
            fontSize: isMobile ? font11 : font12,
            fontweight: wt400,
            color: grey7070,
          ),
          SizedBox(height: isMobile ? 18 : 28),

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
                    controller: authProvider.mobileController,
                    keyboardType: TextInputType.phone,
                    maxLength: 13,
                    style: TextStyle(
                      fontSize: font15,
                      fontWeight: wt500,
                      color: black1111,
                    ),
                    decoration: InputDecoration(
                      counterText: "",
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                      hintText: "Enter Your Mobile Number",
                      hintStyle: TextStyle(
                        color: grey8080,
                        fontSize: font14,
                      ),
                      border: InputBorder.none,
                    ),
                    onChanged: (value) {
                      authProvider.updateMobileNumber(value);
                    },
                    onFieldSubmitted: (_) {
                      if (!authProvider.isOtpSent) {
                        authProvider.sendOTP(context);
                      }
                    },
                  ),
                ),
              ],
            ),
          ),

          // OTP Section (Only shown after "Send OTP" is successful)
          if (authProvider.isOtpSent) ...[
            const SizedBox(height: 24),

            Text_Widget(
              text: "OTP",
              fontSize: font15,
              fontweight: wt500,
              color: black0000,
            ),
            const SizedBox(height: 4),
            Text_Widget(
              text: authProvider.canResendOtp
                  ? "Validity expired"
                  : "Validity ${authProvider.formattedTime} seconds",
              fontSize: font11,
              fontweight: wt400,
              color: grey7070,
            ),
            const SizedBox(height: 16),

            _buildOtpFields(context, authProvider),

            const SizedBox(height: 14),

            // Resend OTP Link
            InkWell(
              onTap: authProvider.canResendOtp
                  ? () => authProvider.sendOTP(context)
                  : null,
              child: Text_Widget(
                text: "Resend OTP",
                fontSize: font12,
                fontweight: wt500,
                color: authProvider.canResendOtp ? blue8ED0 : grey8080,
              ),
            ),
          ],

          const SizedBox(height: 26),

          // Action Button: "Send OTP" initially, then "Log In"
          _buildActionButton(context, authProvider),
        ],
      ),
    );
  }

  /// Builds the 6 individual OTP digit input boxes using [Pinput].
  Widget _buildOtpFields(
    BuildContext context,
    AuthProviderFleetManager authProvider,
  ) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;
    final double pinWidth = isMobile ? 38.0 : 48.0;
    final double pinHeight = isMobile ? 42.0 : 48.0;
    final double pinSpacing = isMobile ? 5.0 : 8.0;

    final defaultPinTheme = PinTheme(
      width: pinWidth,
      height: pinHeight,
      textStyle: TextStyle(
        fontSize: isMobile ? font16 : font18,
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
      autofocus: true,
      controller: authProvider.otpController,
      defaultPinTheme: defaultPinTheme,
      focusedPinTheme: defaultPinTheme.copyWith(
        decoration: defaultPinTheme.decoration?.copyWith(
          border: Border.all(
            color: blue2C3F,
            width: 1.5,
          ),
        ),
      ),
      separatorBuilder: (index) => SizedBox(width: pinSpacing),
      onCompleted: (pin) {
        authProvider.login(context);
      },
      onChanged: (pin) {
        if (pin.length == 6) {
          authProvider.login(context);
        }
      },
    );
  }

  /// Constructs the primary action pill button.
  Widget _buildActionButton(
    BuildContext context,
    AuthProviderFleetManager authProvider,
  ) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;

    return SizedBox(
      width: double.infinity,
      height: isMobile ? 44 : 48,
      child: ElevatedButton(
        onPressed: authProvider.isLoading
            ? null
            : () {
                if (!authProvider.isOtpSent) {
                  authProvider.sendOTP(context);
                } else {
                  authProvider.login(context);
                }
              },
        style: ElevatedButton.styleFrom(
          backgroundColor: blue2C3F,
          disabledBackgroundColor: blue2C3F.withValues(alpha: 0.6),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
        ),
        child: authProvider.isLoading
            ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: whiteFFFF,
                ),
              )
            : Text(
                authProvider.isOtpSent ? "Log In" : "Send OTP",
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
