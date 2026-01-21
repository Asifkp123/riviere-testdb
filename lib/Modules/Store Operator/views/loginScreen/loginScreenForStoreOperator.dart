import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Store%20Operator/Provider/authProviderForStoreOperator.dart';
import 'package:riviere/Modules/Store%20Operator/views/loginScreen/otpVerification_Screen.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Provider/DbProviderForStoreOperator.dart';

class LoginScreenForStoreOperator extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  LoginScreenForStoreOperator({
    super.key,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
  });

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProviderForStoreOperator>(context);
    final value = Provider.of<DbProviderForStoreOperator>(context);

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteFFFF,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(50.0),
        child: AppBar(
          backgroundColor: whiteFFFF,
        ),
      ),
      body: SafeArea(
        child: Container(
          width: width,
          height: height,
          color: whiteFFFF,
          child: Column(
            children: [
              SizedBox(height: height / 23.63),
              Image(
                image: const AssetImage("assets/riviere.png"),
                height: height / 14.12,
              ),
              sizedBoxHT87,
              Text_Widget(
                text: "Login!",
                fontSize: font19,
                fontweight: wt500,
              ),
              sizedBoxHT5,
              Container(
                padding: EdgeInsets.symmetric(horizontal: width / 30),
                width: width / 1.5,
                child: Column(
                  children: [
                    Text_Widget(
                      text: "We Will Send You A One Time",
                      color: grey9F9F,
                      fontSize: font12,
                    ),
                    Text_Widget(
                      text: "Password To Your Phone Number",
                      color: grey9F9F,
                      fontSize: font12,
                    ),
                  ],
                ),
              ),
              sizedBoxHT26,
              Container(
                width: width / 1.15,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: grey.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 1,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                child: TextFormField(
                  controller: authProvider.mobileController,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    hintText: "Mobile Number",
                    hintStyle: GoogleFonts.poppins(
                      textStyle: TextStyle(
                        color: grey5A5A,
                        fontSize: font14,
                        fontWeight: wt400,
                      ),
                    ),
                    border: const OutlineInputBorder(
                      borderSide: BorderSide.none,
                    ),
                  ),
                  inputFormatters: [
                    LengthLimitingTextInputFormatter(10),
                  ],
                ),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 20),
          width: double.infinity,
          height: 50,
          child: PrimaryButton_Widget_AddProduct(
            text: "Send OTP",
            fontSize: 16,
            width: double.infinity,
            height: 50,
            onPressed: authProvider.isLoading
                ? null
                : () async {
                    // bool operatorExists =
                    //     await value.checkStoreOperatorExists(context);
        
                    if (authProvider.fixedOtpList
                        .contains(authProvider.mobileController.text)) {
                      authProvider
                          .updateMobileNumber(authProvider.mobileController.text);
                      callNext(
                          OtpVerificationScreenStoreOperator(
                            addedByPhone: addedByPhone,
                            addedById: addedById,
                            addedByName: addedByName,
                          ),
                          context);
                    } else {
                      await authProvider.sendOTP(
                          context, addedById, addedByName, addedByPhone);
                    }
        
                    // if (operatorExists) {
                    //   // Update mobile number
                    //   authProvider
                    //       .updateMobileNumber(authProvider.mobileController.text);
        
                    //   // Send OTP
                    //   await authProvider.sendOTP(
                    //       context, addedById, addedByName, addedByPhone);
        
                    //   // Save login status
                    // } else {
                    //   // Show error for invalid store operator
                    //   ScaffoldMessenger.of(context).showSnackBar(
                    //     SnackBar(
                    //       content: Text("Store Operator not found!"),
                    //       backgroundColor: redFF0000,
                    //     ),
                    //   );
                    // }
                  },
            child: authProvider.isLoading
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                : null,
          ),
        ),
      ),
    );
  }
}
