import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/controllers/authProviderForSalesMan.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/my_functions.dart';
import '../Controllers/authProviderForRiviere.dart';
import 'otpVerificationForRiviere.dart';

class LoginScreenForRiviere extends StatefulWidget {
  const LoginScreenForRiviere({super.key});

  @override
  State<LoginScreenForRiviere> createState() => _LoginScreenForRiviereState();
}

class _LoginScreenForRiviereState extends State<LoginScreenForRiviere> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final authProvider =
          Provider.of<AuthProviderForRiviere>(context, listen: false);
      authProvider.clearLoginControllers();
    });
  }

  @override
  Widget build(BuildContext context) {

    final authProvider = Provider.of<AuthProviderForRiviere>(context);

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
            // crossAxisAlignment: CrossAxisAlignment.center,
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
                // height: 60,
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
                    // LengthLimitingTextInputFormatter(10),
                  ],
                ),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
      bottomNavigationBar:SafeArea(
        child: Consumer<AuthProviderForRiviere>(
            builder: (context35,authProvider,child) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 25.0, left: 25, right: 25),
                child: PrimaryButton_Widget_AddProduct(
                  text: "Verify",
                  fontSize: 16,
                  width: double.infinity,
                  height: 50,
                  onPressed: authProvider.isLoading
                      ? null
                      : () async {
                    print("clickeddd");
                    authProvider.isLoadingLogin();

                    bool staffExists = false;

                    try {
                      print("asdadda");
                      print(authProvider.mobileController.text);
                      final QuerySnapshot adminSnapshot = await FirebaseFirestore.instance
                          .collection("STAFF_DETAILS")
                          .where("STAFF_PHONE_NUMBER", isEqualTo: authProvider.mobileController.text)
                          .limit(1)
                          .get();

                      if (adminSnapshot.docs.isEmpty) {
                        authProvider.dismissLoginBool();
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Mobile number not found or You are not a Staff"),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }

                      final staffData = adminSnapshot.docs.first.data() as Map<String, dynamic>;
                      if (staffData["STATUS"] == "INACTIVE" ||
                          staffData["ACTIVE_CUSTOMER"] == "NO" ||
                          staffData["IS_DEACTIVATED"] == true) {
                        authProvider.dismissLoginBool();
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Your account has been deactivated. Please contact administrator."),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }

                      staffExists = true;

                    } catch (e) {
                      authProvider.dismissLoginBool(); // 👈 dismiss on error too
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Database error: $e"),
                          backgroundColor: Colors.red,
                        ),
                      );
                      return;
                    }

                    // ✅ Reached here = staff found
                    authProvider.dismissLoginBool();

                    if (authProvider.fixedOtpList.contains(authProvider.mobileController.text)) {
                      print(authProvider.mobileController.text);
                      print(
                        "sjdjasdjadsj"
                      );
                      callNextReplacement(
                        OtpVerificationScreenRiviere(phone: authProvider.mobileController.text),
                        context,
                      );
                    } else {
                      authProvider.sendOTP(context, authProvider.mobileController.text);
                    }
                  },
                  // onPressed: authProvider.isLoading
                  //     ? null
                  //     : () async {
                  //   authProvider.isLoadingLogin(); // <-- immediately mark as loading
                  //
                  //   try {
                  //     final QuerySnapshot adminSnapshot = await FirebaseFirestore.instance
                  //         .collection("STAFF_DETAILS")
                  //         .where("STAFF_PHONE_NUMBER", isEqualTo: authProvider.mobileController.text)
                  //     // .where("STAFF_JOB_ROLE", isEqualTo: "Salesman")
                  //         .limit(1) // ✅ Faster: don’t fetch more than needed
                  //         .get();
                  //
                  //     if (adminSnapshot.docs.isEmpty) {
                  //       ScaffoldMessenger.of(context).showSnackBar(
                  //         const SnackBar(
                  //           content: Text("Mobile number not found or You are not a Staff"),
                  //           backgroundColor: Colors.red,
                  //         ),
                  //       );
                  //       return;
                  //     }
                  //   } catch (e) {
                  //     ScaffoldMessenger.of(context).showSnackBar(
                  //       SnackBar(
                  //         content: Text("Database error: $e"),
                  //         backgroundColor: Colors.red,
                  //       ),
                  //     );
                  //     return;
                  //   } finally {
                  //     authProvider.dismissLoginBool();
                  //   }
                  //
                  //   if (authProvider.fixedOtpList.contains(authProvider.mobileController.text)) {
                  //     callNextReplacement(
                  //       OtpVerificationScreenRiviere(phone: authProvider.mobileController.text),
                  //       context,
                  //     );
                  //
                  //   } else {
                  //     authProvider.sendOTP(context, authProvider.mobileController.text);
                  //   }
                  // },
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
              );
            }
        ),
      ),
    );
  }
}
