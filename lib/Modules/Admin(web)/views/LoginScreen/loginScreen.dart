import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/authProvider.dart';
import 'package:riviere/Modules/Customer%20App/views/LoginCustomer/Views/LoginCustomerController/LogInController.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class LoginScreenAdmin extends StatelessWidget{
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
  @override
  Widget build(BuildContext context) {
    //_mobileController.text = '';
    return Consumer<AuthProviderForAdmin>(
      builder: (context43, authProvider, child) {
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
                child: Consumer<LoginProvider>(
                  builder: (context45,v,child) {
                    return Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 8.0, left: 10),
                          child: _buildLabel("Mobile Number"),
                        ),
                        _buildTextField(context,
                          onSubmitted: (value) {
                            authProvider.sendOTP(context);
                          },
                          controller: v.loginPhoneController,
                          hintText: "Enter Your Mobile Number",
                          maxLength: 13,
                          keyboardType: TextInputType.phone,
                          onChanged: (value) {
                            authProvider.updateMobileNumber(value);
                          },
                        ),
                      ],
                    );
                  }
                ),
              ),
              const SizedBox(height: 20),
              ///dont remove
              // _buildLabel2("OTP"),
              // if (authProvider.isOtpSent)
              //   Text_Widget(
              //     text: "Resend OTP in ${authProvider.formattedTime}",
              //     fontSize: 11,
              //     fontweight: wt400,
              //   ),
              // const SizedBox(height: 20),
              Consumer<LoginProvider>(
                builder: (context45,logPro,child) {
                  return  logPro.showOtpWidForAdmin?_buildOtpFields(logPro, context):SizedBox();
                }
              ),
              const SizedBox(height: 20),
              // GestureDetector(
              //   onTap: authProvider.canResendOtp
              //       ? () {
              //           authProvider.sendOTP(context);
              //         }
              //       : null,
              //   child: Text(
              //     "Resend OTP",
              //     style: GoogleFonts.poppins(
              //       textStyle: TextStyle(
              //         fontSize: font14,
              //         fontWeight: wt500,
              //         color: authProvider.canResendOtp ? blue8ED0 : Colors.grey,
              //         decoration: TextDecoration.underline,
              //         decorationColor:
              //             authProvider.canResendOtp ? blue8ED0 : Colors.grey,
              //         decorationThickness: 2,
              //         decorationStyle: TextDecorationStyle.solid,
              //       ),
              //     ),
              //   ),
              // ),
              // const SizedBox(height: 30),
              _buildLoginButton( context),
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

  Widget _buildTextField(BuildContext context,{
    required TextEditingController controller,
    required String hintText,
    required TextInputType keyboardType,
    required ValueChanged<String> onChanged,
    required ValueChanged<String> onSubmitted,
    int? maxLength,
  }) {
    return SizedBox(
      height: 45,
      child: Consumer2<LoginProvider,AdminProvider>(
        builder: (context6,v,value,child) {
          return TextFormField(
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
            // onFieldSubmitted: (number) async {
            //   v.otpController.clear();
            //   if (v.loginPhoneController.text.isEmpty) {
            //     // Show an alert if the mobile number is not entered
            //     ScaffoldMessenger.of(context).showSnackBar(
            //       SnackBar(
            //         content: Text(
            //           "Please enter mobile number",
            //           style: TextStyle(fontSize: 15),
            //         ),
            //         duration: Duration(seconds: 5),
            //         backgroundColor: Colors.red,
            //       ),
            //     );
            //     v.showOtpWidForAdmin = false;
            //     v.notifyListeners();
            //     return; // Exit the function if the number is empty
            //   }
            //   if (
            //   v.loginPhoneController.text.trim().length< 10) {
            //     ScaffoldMessenger.of(context).showSnackBar(
            //       SnackBar(
            //         content: Text(
            //           "Enter correct mobile number",
            //           style: TextStyle(fontSize: 15),
            //         ),
            //         duration: Duration(seconds: 5),
            //         backgroundColor: Colors.red,
            //       ),
            //     );
            //     v.showOtpWidForAdmin = false;
            //     v.notifyListeners();
            //     return;
            //   }
            //   bool numberExist = await value.checkadminExist(
            //     v.loginPhoneController.text.trim(),
            //   );
            //
            //   if (!numberExist) {
            //     ScaffoldMessenger.of(context).showSnackBar(
            //       SnackBar(
            //         content: Text(
            //           "Number does not exist!",
            //           style: TextStyle(fontSize: 15),
            //         ),
            //         duration: Duration(seconds: 5),
            //         backgroundColor: Colors.red,
            //       ),
            //     );
            //     v.showOtpWidForAdmin = false;
            //     v.notifyListeners();
            //     return;
            //   }
            //   if (v.fixedOtpList.contains(
            //     v.loginPhoneController.text,
            //   )) {
            //     print("im here ");
            //     v.showOtpWidForAdmin = true;
            //     v.notifyListeners();
            //     // callNextReplacement(
            //     //   OtpPage(phonenumber: value.Loginphnnumber.text,),
            //     //   context,
            //     // );
            //   }
            //   // else if (v.firbaseOtp != 'FIREBASE') {
            //   //   print("jnvjknbgb");
            //   //   v.getOtpApi(
            //   //       v.loginPhoneController.text,
            //   //       '',
            //   //       '',
            //   //       context,
            //   //       false,false
            //   //       ,'+91');
            //   // }
            //   else {
            //     print("jnvjknbgbghhhh");
            //   }
            // },
            onChanged: onChanged,
          );
        }
      ),
    );
  }

  // Widget _buildOtpFields(
  //     AuthProviderForAdmin authProvider, BuildContext context) {
  //   final defaultPinTheme = PinTheme(
  //     width: 55,
  //     height: 55,
  //     textStyle: const TextStyle(
  //       fontSize: 20,
  //       fontWeight: FontWeight.bold,
  //     ),
  //     decoration: BoxDecoration(
  //       color: const Color(0xFFF0F2F5),
  //       borderRadius: BorderRadius.circular(8),
  //     ),
  //   );
  //
  //   return Pinput(
  //     length: 6,
  //     defaultPinTheme: defaultPinTheme,
  //     focusedPinTheme: defaultPinTheme.copyWith(
  //       decoration: defaultPinTheme.decoration?.copyWith(
  //         border: Border.all(color: blue8ED0),
  //       ),
  //     ),
  //     controller: authProvider.otpController,
  //     onCompleted: (value) {
  //       // Handle OTP completion if needed
  //       authProvider.updateOTP(value);
  //     },
  //     onChanged: (value) {
  //       authProvider.updateOTP(value);
  //     },
  //     crossAxisAlignment: CrossAxisAlignment.center,
  //     mainAxisAlignment: MainAxisAlignment.center,
  //   );
  // }



  Widget _buildOtpFields(LoginProvider authProvider, BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 55,
      height: 55,
      textStyle: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F2F5),
        borderRadius: BorderRadius.circular(8),
      ),
    );

    return Pinput(
      length: 6,
      defaultPinTheme: defaultPinTheme,
      focusedPinTheme: defaultPinTheme.copyWith(
        decoration: defaultPinTheme.decoration?.copyWith(
          border: Border.all(color: blue8ED0),
        ),
      ),
      controller: authProvider.otpController,
      // onCompleted: (pin) {
      //   if (authProvider.fixedOtpList.contains(authProvider.mobileNumber)) {
      //     authProvider.checkValueForKey(authProvider.mobileNumber, pin, context);
      //   } else {
      //     authProvider.login(context);
      //   }
      // },
      onChanged: (pin) {
        if (pin != null && pin.length == 6) {
          submitOtp(pin, context);
        }
        },

      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
    );
  }
  submitOtp(String pin, BuildContext context) {
    LoginProvider val = Provider.of<LoginProvider>(context, listen: false);
    val.otpLoader = true;
    val.notifyListeners();
    if (val.fixedOtpList.contains(val.loginPhoneController.text)) {
      val.checkValueForKeyForAdmin(
        val.loginPhoneController.text.toString(),
        val.otpController.text,
        context,

      );
    }
    // else {
    //   print("SDFSGFDGSGFSGFD");
    //   val.verifyApi(value2.otpController.text,val.hashedOtp!, context, false, false);
    // }
  }

  Widget _buildLoginButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: Consumer2<LoginProvider,AdminProvider>(
          builder: (context35,v,value,child) {
            return ElevatedButton(
              onPressed: () async {
                v.otpController.clear();
                if (v.loginPhoneController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        "Please enter mobile number",
                        style: TextStyle(fontSize: 15),
                      ),
                      duration: Duration(seconds: 5),
                      backgroundColor: Colors.red,
                    ),
                  );
                  v.showOtpWidForAdmin = false;
                  v.notifyListeners();
                  return;
                }
                if (
                v.loginPhoneController.text.trim().length< 10) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        "Enter correct mobile number",
                        style: TextStyle(fontSize: 15),
                      ),
                      duration: Duration(seconds: 5),
                      backgroundColor: Colors.red,
                    ),
                  );
                  v.showOtpWidForAdmin = false;
                  v.notifyListeners();
                  return;
                }
                bool numberExist = await value.checkadminExist(
                  v.loginPhoneController.text.trim(),
                );

                if (!numberExist) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        "Number does not exist!",
                        style: TextStyle(fontSize: 15),
                      ),
                      duration: Duration(seconds: 5),
                      backgroundColor: Colors.red,
                    ),
                  );
                  v.showOtpWidForAdmin = false;
                  v.notifyListeners();
                  return;
                }
                if (v.fixedOtpList.contains(
                  v.loginPhoneController.text,
                )) {
                  print("im here ");
                  v.showOtpWidForAdmin = true;
                  v.notifyListeners();
                  // callNextReplacement(
                  //   OtpPage(phonenumber: value.Loginphnnumber.text,),
                  //   context,
                  // );
                }
                // else if (v.firbaseOtp != 'FIREBASE') {
                //   print("jnvjknbgb");
                //   v.getOtpApi(
                //       v.loginPhoneController.text,
                //       '',
                //       '',
                //       context,
                //       false,false
                //       ,'+91');
                // }
                else {
                  print("jnvjknbgbghhhh");
                }

              //   if(!authProvider.isOtpSent){
              //     if (authProvider.fixedOtpList.contains(authProvider.mobileNumber)){
              //       authProvider.notifyOtpSendValue(true);
              //     }
              //     else{
              //       authProvider.sendOTP(context);
              //     }
              //   }else{
              //     authProvider.login(context);
              //   }
              },

              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2C4BA6),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child:v.otpLoader?const SizedBox(
                  height: 18,
                  width: 18,
                  child: CircularProgressIndicator(color: Colors.white,))
                  :Text(!v.otpLoader ? "Send OTP":"Log In",
                  style: const TextStyle(fontSize: 18, color: Colors.white)),
            );
          }
      ),
    );
  }
}
