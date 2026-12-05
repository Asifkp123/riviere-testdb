import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales Executive/models/customerDetailsModel.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/cancelAndLostInvoice_Screen.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/sales_details_screen.dart';
import 'package:riviere/Modules/Salesman/views/navBarScreen/navBarScreen.dart';
import 'package:riviere/Modules/Salesman/views/serviceAgreementScreen/widget/cancelOrderCompleted_SalesDetails.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Models/productModel.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../controllers/authProviderForSalesMan.dart';
import '../../controllers/serviceAgreementController.dart';
import 'package:riviere/Modules/Salesman/models/ticketPendingModel.dart';

class AgreementOtpVerificationSalesManScreen extends StatelessWidget {
  CustomerDetailsModel customerDetailsModel;
  final String category;
  final String phoneNumber;
  final String fromWhere;
  final String phoneOrderId;
  final String fromShiftLocation;
  AgreementOtpVerificationSalesManScreen(
      {super.key,
      required this.category,
      required this.phoneNumber,
      required this.customerDetailsModel,
      required this.fromWhere,
      required this.phoneOrderId,
      required this.fromShiftLocation});

  @override
  Widget build(BuildContext context) {
    print("ffffffffffffffffffffffffffffffffffffff");
    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle:
          TextStyle(fontSize: font16, color: black0000, fontWeight: wt400),
      decoration: BoxDecoration(
        border: Border.all(color: const Color.fromRGBO(234, 239, 243, 1)),
        borderRadius: BorderRadius.circular(20),
      ),
    );

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return WillPopScope(
      onWillPop: () async {
        final salesmanPro = Provider.of<SalesManProvider>(context, listen: false);
        salesmanPro.clearLostControllers();
        salesmanPro.clearReturnControllers();
        salesmanPro.clearExtraAgreementControllers();
        salesmanPro.clearCancelAgreement();
        return true;
      },
      child: Scaffold(
        backgroundColor: whiteF7F7,
        appBar: AppBar(
          backgroundColor: whiteFFFF,
          leading: Consumer<SalesManProvider>(
            builder: (context,salesmanPro,child) {
              return IconButton(
                onPressed: () {
                  salesmanPro.clearLostControllers();
                  salesmanPro.clearReturnControllers();
                  salesmanPro.clearExtraAgreementControllers();
                  salesmanPro.clearCancelAgreement();
  
                  // finish(context);
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.keyboard_arrow_left, color: Colors.black),
              );
            }
          ),
          title: const Text(
            "OTP Verification",
            style: TextStyle(
              color: Colors.black,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
          centerTitle: true,
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ListView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                sizedBoxHT35,
                Container(
                  // color: Colors.red,
                  padding: EdgeInsets.symmetric(horizontal: width / 30),
                  child: Column(
                    children: [
                      Consumer<SalesManProvider>(
                          builder: (context51, salesmanPro, child) {
                        return Text_Widget(
                          text: "Detecting OTP (${salesmanPro.otpValidity} s)",
                          fontSize: font14,
                          fontweight: wt500,
                        );
                      }),
                      sizedBoxHT25,
                      Text_Widget(
                        text:
                            'We have sent a 6-digit password on your mobile number',
                        fontSize: font12,
                        textAlign: TextAlign.center,
                      ),
                      sizedBoxHT8,
                      Text_Widget(
                        text: customerDetailsModel.customerPhone,
                        fontSize: font12,
                        textAlign: TextAlign.center,
                      ),
                      sizedBoxHT25,
                    ],
                  ),
                ),
                Consumer2<SalesManProvider, AuthProviderForSalesMan>(
                    builder: (context21, salesmanPro, authProvider, child) {
                  return Pinput(
                    length: 6,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(6)
                    ],
                    defaultPinTheme: defaultPinTheme.copyWith(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(50),
                      ),
                    ),
                    focusedPinTheme: defaultPinTheme.copyWith(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          color: whiteFFFF,
                        )),
                    pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
                    showCursor: true,
                    onChanged: (String pin) async {
                      if (pin.length == 6) {
                        // final agreementId = salesmanPro.generateAgreementId(customerDetailsModel.customerId);
                        if (fromWhere == "RETURN_PRODUCT") {
                          print("entered to return product otp : ");
                          salesmanPro.setReturnProductTotal();
                          final billId =
                              DateTime.now().microsecondsSinceEpoch.toString();
                          final userData = await salesmanPro.getUserData();
                          salesmanPro.productReturnAgreement(
                              customerDetailsModel,
                              billId,
                              phoneOrderId,
                              "RETURN_PRODUCT",
                              "RETURN",
                              ServiceProductModel.empty());
                          salesmanPro.notifyAgreementPdf(true);
                          ServiceAgreementProviderForSalesMan agreementPro =
                              Provider.of<ServiceAgreementProviderForSalesMan>(
                                  context,
                                  listen: false);
                          agreementPro.onCategorySelected('Return');
                          salesmanPro.productReturnSuccessAlert(
                              context,
                              customerDetailsModel,
                              billId,
                              userData["phoneNumber"] ?? "",
                              userData["job_role"] ?? "");
                        } else {
                          if (authProvider.fixedOtpList.contains("8590022047")) {
                            // salesmanPro.setSalesAndReturnCount(customerDetailsModel.dsrBottles);
                            print("entered to fixed otp : ");
                            String agreementText =
                                getAgreementTextForCategory(category);
                            _showCustomBottomSheetAndNavigate(
                                context, agreementText);
                            salesmanPro.verifyAgreementFixedOtp(
                                context,
                                category,
                                customerDetailsModel,
                                fromWhere,
                                phoneOrderId,
                                phoneNumber,
                                fromShiftLocation,'');
                            salesmanPro
                                .salesDetailsGrandTotalSum(customerDetailsModel);
                          } else {
                            print("entered to fixed otp else : ");
                            // salesmanPro.setSalesAndReturnCount(customerDetailsModel.dsrBottles);
                            String agreementText = getAgreementTextForCategory(category);
                            _showCustomBottomSheetAndNavigate(
                                context, agreementText);
                            salesmanPro.verifyAgreementOtp(
                                context,
                                pin,
                                category,
                                phoneNumber,
                                customerDetailsModel,
                                fromWhere,
                                phoneOrderId,
                                fromShiftLocation, "task.callType",);
                            salesmanPro
                                .salesDetailsGrandTotalSum(customerDetailsModel);
                          }
                        }
                      }
                    },
                  );
                }),
                sizedBoxHT25,
                // Consumer<SalesManProvider>(
                //     builder: (context21, salesmanPro, child) {
                //   return TextButton(
                //     onPressed: !salesmanPro.canResendOtp
                //         ? () => salesmanPro.sendOTPForAgreement(
                //             context,
                //             phoneNumber,
                //             'ResendOtp',
                //             customerDetailsModel,
                //             fromWhere,
                //             phoneOrderId,
                //             fromShiftLocation)
                //         : null,
                //     child: Text(
                //       'Resend OTP',
                //       style: GoogleFonts.poppins(
                //         textStyle: TextStyle(
                //           fontSize: font14,
                //           fontWeight: wt500,
                //           color: blue8ED0,
                //           decoration: TextDecoration.underline,
                //           decorationColor: blue8ED0,
                //           decorationThickness: 2,
                //           decorationStyle: TextDecorationStyle.solid,
                //         ),
                //       ),
                //     ),
                //   );
                // }),
              ],
            ),
          ],
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 43.0, left: 25, right: 25),
            child: Row(
              children: [
              category=="Extra"?SizedBox.shrink():  Expanded(
                  child: Consumer<SalesManProvider>(
                      builder: (context43, salesmanPro, child) {
                    return SecondaryButton_Widget(
                      text: "Skip",
                      fontSize: 16,
                      width: width / 1.15,
                      height: height / 17,
                      onPressed: () {
                        print("sdssdsdssss");
                        String agreementText =
                            getAgreementTextForCategory(category);
                        _showCustomBottomSheetAndNavigate(context, agreementText);
                        salesmanPro.skipButtonFunction(
                            context,
                            category,
                            phoneNumber,
                            customerDetailsModel,
                            fromWhere,
                            phoneOrderId,
                          fromShiftLocation ,"task.callType",);
          
                        salesmanPro.salesDetailsGrandTotalSum(customerDetailsModel);
                        // String agreementText = getAgreementTextForCategory(category);
                        // _showCustomBottomSheetAndNavigate(context, agreementText);
                      },
                    );
                  }),
                ),
                category=="Extra"?SizedBox.shrink(): SizedBox(
                  width: 20,
                ),
                Expanded(
                  child: PrimaryButton_Widget(
                    text: "Verify",
                    fontSize: 16,
                    width: width / 1.15,
                    height: height / 17,
                    onPressed: () {
                      // String agreementText = getAgreementTextForCategory(category);
                      // _showCustomBottomSheetAndNavigate(context, agreementText);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showCustomBottomSheetAndNavigate(
      BuildContext context, String agreementText) {
    String gifImage = getGifForCategory(category);

    showModalBottomSheet(
      backgroundColor: Colors.white,
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      isDismissible: true,
      enableDrag: false,
      builder: (BuildContext bottomSheetContext) {
        return SafeArea(
          child: WillPopScope(
            onWillPop: () async => false,
            child: Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      ClipOval(
                        child: Image.asset(
                          gifImage,
                          width: 56,
                          height: 56,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 20),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(
                            text: 'Agreement Updated!',
                            fontSize: 13,
                            fontweight: wt500,
                            color: black0000,
                          ),
                          Text_Widget(
                            text: agreementText,
                            fontSize: 11,
                            fontweight: wt400,
                            color: grey5454,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  String getAgreementTextForCategory(String category) {
    switch (category) {
      case "Extra":
        return "This agreement has been upgraded";
      case "Return":
        return "Return agreement Downgraded";
      case "Lost":
        return "Lost Agreement has been Verified";
      case "Cancel":
        return "The customer has been Deactivated";
      default:
        return "This agreement has been upgraded.";
    }
  }

  String getGifForCategory(String category) {
    switch (category) {
      case "Cancel":
        return 'assets/images/cancelgif.png';
      default:
        return 'assets/images/Right gif.gif';
    }
  }
}



class AgreementOtpVerificationSalesManLostAd extends StatelessWidget {
  CustomerDetailsModel customerDetailsModel;
  final String category;
  final String phoneNumber;
  final String fromWhere;
  final String phoneOrderId;
  final String fromShiftLocation;
  final String? docId;
  final TicketModelSm task;
  final TextEditingController _pinController = TextEditingController();
  AgreementOtpVerificationSalesManLostAd(
      {super.key,
      required this.category,
      required this.phoneNumber,
      required this.customerDetailsModel,
      required this.fromWhere,
      required this.phoneOrderId,
      required this.fromShiftLocation,this.docId,required this.task,});

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle:
          TextStyle(fontSize: font16, color: black0000, fontWeight: wt400),
      decoration: BoxDecoration(
        border: Border.all(color: const Color.fromRGBO(234, 239, 243, 1)),
        borderRadius: BorderRadius.circular(20),
      ),
    );

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return WillPopScope(
      onWillPop: () async {
        final salesmanPro = Provider.of<SalesManProvider>(context, listen: false);
        salesmanPro.clearLostControllers();
        salesmanPro.clearReturnControllers();
        salesmanPro.clearExtraAgreementControllers();
        salesmanPro.clearCancelAgreement();
        return true;
      },
      child: Scaffold(
        backgroundColor: whiteF7F7,
        appBar: AppBar(
          backgroundColor: whiteFFFF,
          leading: Consumer<SalesManProvider>(
            builder: (context, salesmanPro, child) {
              return IconButton(
                onPressed: () {
                  salesmanPro.clearLostControllers();
                  salesmanPro.clearReturnControllers();
                  salesmanPro.clearExtraAgreementControllers();
                  salesmanPro.clearCancelAgreement();
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.keyboard_arrow_left, color: Colors.black),
              );
            }
          ),
          title: const Text(
            "OTP Verification",
            style: TextStyle(
              color: Colors.black,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
          centerTitle: true,
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ListView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                sizedBoxHT35,
                Container(
                  // color: Colors.red,
                  padding: EdgeInsets.symmetric(horizontal: width / 30),
                  child: Column(
                    children: [
                      Consumer<SalesManProvider>(
                          builder: (context51, salesmanPro, child) {
                        return Text_Widget(
                          text: "Detecting OTP (${salesmanPro.otpValidity} s)",
                          fontSize: font14,
                          fontweight: wt500,
                        );
                      }),
                      sizedBoxHT25,
                      Text_Widget(
                        text:
                            'We have sent a 6-digit password on your mobile number',
                        fontSize: font12,
                        textAlign: TextAlign.center,
                      ),
                      sizedBoxHT8,
                      Text_Widget(
                        text: phoneNumber,
                        fontSize: font12,
                        textAlign: TextAlign.center,
                      ),
                      sizedBoxHT25,
                    ],
                  ),
                ),
                Consumer2<SalesManProvider, AuthProviderForSalesMan>(
                    builder: (context21, salesmanPro, authProvider, child) {
                  return Pinput(
                    controller: _pinController,
                    length: 6,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(6)
                    ],
                    defaultPinTheme: defaultPinTheme.copyWith(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(50),
                      ),
                    ),
                    focusedPinTheme: defaultPinTheme.copyWith(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          color: whiteFFFF,
                        )),
                    pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
                    showCursor: true,
                    onChanged: (String pin) async {
                      if (pin.length == 6) {
                        await _handleOtpVerify(
                            context, salesmanPro, authProvider, pin);
                      }
                    },
                  );
                }),
                sizedBoxHT25,
                // Consumer<SalesManProvider>(
                //     builder: (context21, salesmanPro, child) {
                //   return TextButton(
                //     onPressed: !salesmanPro.canResendOtp
                //         ? () => salesmanPro.sendOTPForAgreement(
                //             context,
                //             phoneNumber,
                //             'ResendOtp',
                //             customerDetailsModel,
                //             fromWhere,
                //             phoneOrderId,
                //             fromShiftLocation)
                //         : null,
                //     child: Text(
                //       'Resend OTP',
                //       style: GoogleFonts.poppins(
                //         textStyle: TextStyle(
                //           fontSize: font14,
                //           fontWeight: wt500,
                //           color: blue8ED0,
                //           decoration: TextDecoration.underline,
                //           decorationColor: blue8ED0,
                //           decorationThickness: 2,
                //           decorationStyle: TextDecorationStyle.solid,
                //         ),
                //       ),
                //     ),
                //   );
                // }),
              ],
            ),
          ],
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.only(bottom: 43.0, left: 25, right: 25),
          child: Row(
            children: [
            category=="Extra"?SizedBox.shrink():  Expanded(
                child: Consumer<SalesManProvider>(
                    builder: (context43, salesmanPro, child) {
                  return SecondaryButton_Widget(
                    text: "Skip",
                    fontSize: 16,
                    width: width / 1.15,
                    height: height / 17,
                    onPressed: () {
                      final bool isLostTask =
                          task.callType == "LostAgreement" ||
                              task.callType == "LostAdjustment";
                      final String effectiveCategory =
                          isLostTask ? "Lost" : category;
                      print(
                          "🔍 [LOST OTP - SKIP] task.callType=${task.callType}, rawCategory=$category, effectiveCategory=$effectiveCategory, navigateToSalesDetails=$isLostTask");
                      if (!isLostTask) {
                        salesmanPro.updateLostAdjustmentStatus(
                            agreementId: docId ?? '');
                      }
                      if (isLostTask &&
                          (salesmanPro.fiveGallonCancelQuantity > 0 ||
                              salesmanPro.cancelledAccessoriesList
                                  .any((e) => e.salesCount > 0))) {
                        salesmanPro.notifyCancelAgreement();
                        salesmanPro.cancelGrandTotal(customerDetailsModel);
                      }
                      String agreementText =
                          getAgreementTextForCategory(effectiveCategory);
                      _showCustomBottomSheetAndNavigate(context, agreementText);
                      salesmanPro.skipButtonFunction(
                          context,
                          effectiveCategory,
                          phoneNumber,
                          customerDetailsModel,
                          fromWhere,
                          phoneOrderId,
                          fromShiftLocation,
                          task.callType,
                          navigateToSalesDetails: isLostTask,
                          ticketData: task);

                      salesmanPro
                          .salesDetailsGrandTotalSum(customerDetailsModel);
                    },
                  );
                }),
              ),
              category=="Extra"?SizedBox.shrink(): SizedBox(
                width: 20,
              ),
              Expanded(
                child: Consumer2<SalesManProvider, AuthProviderForSalesMan>(
                    builder: (context44, salesmanPro, authProvider, child) {
                  return PrimaryButton_Widget(
                    text: "Verify",
                    fontSize: 16,
                    width: width / 1.15,
                    height: height / 17,
                    onPressed: () async {
                      final pin = _pinController.text.trim();
                      if (pin.length != 6) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text("Please enter 6-digit OTP")),
                        );
                        return;
                      }
                      await _handleOtpVerify(
                          context, salesmanPro, authProvider, pin);
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _handleOtpVerify(
    BuildContext context,
    SalesManProvider salesmanPro,
    AuthProviderForSalesMan authProvider,
    String pin,
  ) async {
    final bool isLostTask =
        task.callType == "LostAgreement" || task.callType == "LostAdjustment";
    final String effectiveCategory = isLostTask ? "Lost" : category;
    print(
        "🔍 [LOST OTP - VERIFY] task.callType=${task.callType}, rawCategory=$category, effectiveCategory=$effectiveCategory, navigateToSalesDetails=$isLostTask");

    if (!isLostTask) {
      salesmanPro.updateLostAdjustmentStatus(agreementId: docId ?? '');
    }
    if (isLostTask &&
        (salesmanPro.fiveGallonCancelQuantity > 0 ||
            salesmanPro.cancelledAccessoriesList
                .any((e) => e.salesCount > 0))) {
      salesmanPro.notifyCancelAgreement();
      salesmanPro.cancelGrandTotal(customerDetailsModel);
    }
    if (fromWhere == "RETURN_PRODUCT") {
      salesmanPro.setReturnProductTotal();
      final billId = DateTime.now().microsecondsSinceEpoch.toString();
      final userData = await salesmanPro.getUserData();
      salesmanPro.productReturnAgreement(customerDetailsModel, billId,
          phoneOrderId, "RETURN_PRODUCT", "RETURN", ServiceProductModel.empty());
      salesmanPro.notifyAgreementPdf(true);
      ServiceAgreementProviderForSalesMan agreementPro =
          Provider.of<ServiceAgreementProviderForSalesMan>(context,
              listen: false);
      agreementPro.onCategorySelected('Return');
      salesmanPro.productReturnSuccessAlert(
          context,
          customerDetailsModel,
          billId,
          userData["phoneNumber"] ?? "",
          userData["job_role"] ?? "");
    } else if (authProvider.fixedOtpList.contains("8590022047")) {
      print("entered to fixed otp : ");
      String agreementText = getAgreementTextForCategory(effectiveCategory);
      _showCustomBottomSheetAndNavigate(context, agreementText);
      salesmanPro.verifyAgreementFixedOtp(
          context,
          effectiveCategory,
          customerDetailsModel,
          fromWhere,
          phoneOrderId,
          phoneNumber,
          fromShiftLocation,
          task.callType,
          navigateToSalesDetails: isLostTask,
          ticketData: task);
      salesmanPro.salesDetailsGrandTotalSum(customerDetailsModel);
    } else {
      print("entered to fixed otp else : ");
      String agreementText = getAgreementTextForCategory(effectiveCategory);
      _showCustomBottomSheetAndNavigate(context, agreementText);
      salesmanPro.verifyAgreementOtp(
          context,
          pin,
          effectiveCategory,
          phoneNumber,
          customerDetailsModel,
          fromWhere,
          phoneOrderId,
          fromShiftLocation,
          task.callType,
          navigateToSalesDetails: isLostTask,
          ticketData: task);
      salesmanPro.salesDetailsGrandTotalSum(customerDetailsModel);
    }
  }

  void _showCustomBottomSheetAndNavigate(
      BuildContext context, String agreementText) {
    String gifImage = getGifForCategory(category);

    showModalBottomSheet(
      backgroundColor: Colors.white,
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      isDismissible: true,
      builder: (BuildContext bottomSheetContext) {
        return WillPopScope(
          onWillPop: () async => false,
          child: Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    ClipOval(
                      child: Image.asset(
                        gifImage,
                        width: 56,
                        height: 56,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 20),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text_Widget(
                          text: 'Agreement Updated!',
                          fontSize: 13,
                          fontweight: wt500,
                          color: black0000,
                        ),
                        Text_Widget(
                          text: agreementText,
                          fontSize: 11,
                          fontweight: wt400,
                          color: grey5454,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  String getAgreementTextForCategory(String category) {
    switch (category) {
      case "Extra":
        return "This agreement has been upgraded";
      case "Return":
        return "Return agreement Downgraded";
      case "Lost":
        return "Lost Agreement has been Verified";
      case "Cancel":
        return "The customer has been Deactivated";
      default:
        return "This agreement has been upgraded.";
    }
  }

  String getGifForCategory(String category) {
    switch (category) {
      case "Cancel":
        return 'assets/images/cancelgif.png';
      default:
        return 'assets/images/Right gif.gif';
    }
  }
}
