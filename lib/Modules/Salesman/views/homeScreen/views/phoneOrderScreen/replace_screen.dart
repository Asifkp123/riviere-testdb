import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Constants/my_functions.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../Service Technician/Widgets/serviceTech_Alertwidget_Screen.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/phoneOrderScreen.dart';

import '../../../../controllers/salesmanHomeScreenController.dart';
import '../../../serviceAgreementScreen/views/otp page For ServiceAgreement.dart';
import '../../../serviceAgreementScreen/views/otpPageStandBySecond.dart';

class ReplaceScreen extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String requestId;
   ReplaceScreen({super.key,required this.addedById,required this.addedByName,required this.addedByPhone,required this.requestId});

  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(seconds: 2), () {
      alertReplaceScanQr(context,addedById,addedByName,addedByPhone,requestId);
    });
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const Appbar_Widget(
        title: "Replace",
        fontSize: 16,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              sizedBoxHT20,
              CircleAvatar(
                radius: 40,
                backgroundColor: Colors.white,
                child: Image.asset(
                  'assets/images/personwithsearch.png',
                  scale: 4,
                ),
              ),
              sizedBoxHT10,
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'Scan the QR Code\n',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: wt500,
                        color: grey5454,
                      ),
                    ),
                    TextSpan(
                      text: 'on the product Customer holding',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: wt500,
                        color: black0000,
                      ),
                    ),
                  ],
                ),
              ),
              sizedBoxHT20,
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 2,
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    'assets/images/pickupscaner.png',
                    scale: 4.5,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void alertReplaceScanQr(BuildContext context,String addedById,String addedByName,String addedByPhone,String requestId) {
    showDialog(
      context: context,
      builder: (context) {
        var height = MediaQuery.of(context).size.height;
        var width = MediaQuery.of(context).size.width;

        return AlertDialog(
          backgroundColor: greyF3F3,
          insetPadding: const EdgeInsets.symmetric(horizontal: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text_Widget(
                text: "Product Serial Number",
                fontSize: 12,
                fontweight: FontWeight.w400,
                color: grey5454,
              ),
              Text_Widget(
                text: requestId,
                fontSize: 16,
                fontweight: FontWeight.w500,
                color: black1111,
              ),
              sizedBoxHT16,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.of(context).pop(); // Close this dialog
                    },
                    child: Container(
                      width: width / 2.55,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: whiteF4F4,
                        border: Border.all(color: blue2C3F, width: 1),
                      ),
                      child: Center(
                        child: Text_Widget(
                          text: 'Cancel',
                          fontSize: font14,
                          color: blue2C3F,
                          fontweight: wt600,
                        ),
                      ),
                    ),
                  ),
                  sizedBoxWT8,
                  InkWell(
                    onTap: () {
                      Navigator.of(context).pop();
                      // callNextReplacement(const Replace2Screen(), context);
                      callNextReplacement(
                           ServiceAgreementForStandBy(
                            addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,requestId:requestId
                          ), context);
                    },
                    child: Container(
                      width: width / 2.55,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: blue2C3F,
                      ),
                      child: Center(
                        child: Text_Widget(
                          text: 'Continue',
                          fontSize: font14,
                          color: whiteFFFF,
                          fontweight: wt600,
                        ),
                      ),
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
}

class Replace2Screen extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String requestId;
   Replace2Screen({super.key,required this.addedById,required this.addedByName,required this.addedByPhone,required this.requestId});

  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(seconds: 2), () {
      alertReplace2ScanQr(context,addedById,addedByName,addedByPhone);
    });
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const Appbar_Widget(
        title: "Replace",
        fontSize: 16,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              sizedBoxHT20,
              CircleAvatar(
                radius: 40,
                backgroundColor: Colors.white,
                child: Image.asset(
                  'assets/images/usertruck.png',
                  scale: 4,
                ),
              ),
              sizedBoxHT10,
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'Scan the QR Code\n',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: wt500,
                        color: grey5454,
                      ),
                    ),
                    TextSpan(
                      text: 'of the standby or product',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: wt500,
                        color: black0000,
                      ),
                    ),
                  ],
                ),
              ),
              sizedBoxHT20,
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 2,
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    'assets/images/pickupscaner.png',
                    scale: 4.5,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void alertReplace2ScanQr(BuildContext context,String addedById,String addedByName,String addedByPhone) {
    showDialog(
      context: context,
      builder: (context) {
        var height = MediaQuery.of(context).size.height;
        var width = MediaQuery.of(context).size.width;

        return AlertDialog(
          backgroundColor: greyF3F3,
          insetPadding: const EdgeInsets.symmetric(horizontal: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text_Widget(
                text: "Product Serial Number",
                fontSize: 12,
                fontweight: FontWeight.w400,
                color: grey5454,
              ),
              Text_Widget(
                text: "RD987456321359",
                fontSize: 16,
                fontweight: FontWeight.w500,
                color: black1111,
              ),
              sizedBoxHT16,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.of(context).pop(); // Close this dialog
                    },
                    child: Container(
                      width: width / 2.55,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: whiteF4F4,
                        border: Border.all(color: blue2C3F, width: 1),
                      ),
                      child: Center(
                        child: Text_Widget(
                          text: 'Cancel',
                          fontSize: font14,
                          color: blue2C3F,
                          fontweight: wt600,
                        ),
                      ),
                    ),
                  ),
                  sizedBoxWT8,
                  InkWell(
                    onTap: () {
                      Navigator.of(context).pop();
                      alertReplace3ScanQr(context,addedById,addedByName,addedByPhone);
                    },
                    child: Container(
                      width: width / 2.55,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: blue2C3F,
                      ),
                      child: Center(
                        child: Text_Widget(
                          text: 'Continue',
                          fontSize: font14,
                          color: whiteFFFF,
                          fontweight: wt600,
                        ),
                      ),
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

  void alertReplace3ScanQr(BuildContext context,addedById,addedByName,addedByPhone) {
    showDialog(
      context: context,
      builder: (context) {
        var height = MediaQuery.of(context).size.height;
        var width = MediaQuery.of(context).size.width;

        return AlertDialog(
          backgroundColor: greyF3F3,
          insetPadding: const EdgeInsets.symmetric(horizontal: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text_Widget(
                text: "Customer Product",
                fontSize: 16,
                fontweight: FontWeight.w500,
                color: black0000,
              ),
              sizedBoxHT5,
              Row(
                children: [
                  Text_Widget(
                    text: "Product Serial Number  -   ",
                    fontSize: 12,
                    fontweight: FontWeight.w400,
                    color: grey5454,
                  ),
                  Text_Widget(
                    text: "RD987456321254",
                    fontSize: 16,
                    fontweight: FontWeight.w500,
                    color: black1111,
                  ),
                ],
              ),
              sizedBoxHT10,
              Text_Widget(
                text: "Standby Product",
                fontSize: 16,
                fontweight: FontWeight.w500,
                color: black0000,
              ),
              Row(
                children: [
                  Text_Widget(
                    text: "Product Serial Number  -   ",
                    fontSize: 12,
                    fontweight: FontWeight.w400,
                    color: grey5454,
                  ),
                  Text_Widget(
                    text: "RD987456321254",
                    fontSize: 16,
                    fontweight: FontWeight.w500,
                    color: black1111,
                  ),
                ],
              ),
              sizedBoxHT16,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.of(context).pop(); // Close this dialog
                    },
                    child: Container(
                      width: width / 2.55,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: whiteF4F4,
                        border: Border.all(color: blue2C3F, width: 1),
                      ),
                      child: Center(
                        child: Text_Widget(
                          text: 'Cancel',
                          fontSize: font14,
                          color: blue2C3F,
                          fontweight: wt600,
                        ),
                      ),
                    ),
                  ),
                  sizedBoxWT8,
                  InkWell(
                    onTap: () {
                      Navigator.of(context).pop();
                      callNext(ServiceAgreementForStandBySecond(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,requestId: requestId,), context);
                    },
                    child: Container(
                      width: width / 2.55,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: blue2C3F,
                      ),
                      child: Center(
                        child: Text_Widget(
                          text: 'Confirm',
                          fontSize: font14,
                          color: whiteFFFF,
                          fontweight: wt600,
                        ),
                      ),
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

  void replaceSuccessAlertDialog(BuildContext context,String addedById,String addedByName,String addedByPhone) {
    showDialog(
      context: context,
      builder: (context) {
        Future.delayed(const Duration(seconds: 3), () {
          Navigator.of(context).pop();
          callNextReplacement( PhoneOrderScreen(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName, userRouteNumber: '', fromWhere: '', userDesignation: '',), context);
        });

        return AlertDialog(
          backgroundColor: greyF3F3,
          insetPadding: const EdgeInsets.symmetric(horizontal: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ClipOval(
                child: Image.asset(
                  "assets/images/Right gif.gif",
                  width: 56,
                  height: 56,
                  fit: BoxFit.cover,
                ),
              ),
              sizedBoxHT5,
              const Text_Widget(
                text: "Product Successfully Replaced",
                fontSize: 12,
                fontweight: FontWeight.w400,
                color: grey5454,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        );
      },
    );
  }
}

class ServiceAgreementForStandBy extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String requestId;
   ServiceAgreementForStandBy({super.key,required this.addedById,required this.addedByName,required this.addedByPhone,required this.requestId});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: AppBar(
        backgroundColor: whiteFFFF,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.keyboard_arrow_left, color: Colors.black),
        ),
        title: const Text(
          "Service Agreement",
          style: TextStyle(
            color: Colors.black,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: Consumer<SalesmenHomescreenProvider>(
        builder: (context, provider, child) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            child: Column(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    children: [
                      sizedBoxHT10,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: 'Hot & Cool Dispenser',
                            fontSize: font16,
                            fontweight: wt500,
                            color: blue3F9D,
                          ),
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 6),
                                decoration: BoxDecoration(
                                  color: greyF4F5,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Text_Widget(
                                  text: 'Sale 0',
                                  fontSize: font12,
                                  color: Colors.black,
                                ),
                              ),
                              sizedBoxWT8,
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 6),
                                decoration: BoxDecoration(
                                  color: greyF4F5,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Text_Widget(
                                  text: 'Facility 1',
                                  fontSize: font12,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      sizedBoxHT10,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: "Serial Number",
                            fontSize: font13,
                            color: Colors.black,
                            fontweight: wt400,
                          ),
                          Text_Widget(
                            text: requestId,
                            fontSize: font12,
                            color: Colors.black,
                            fontweight: wt400,
                          ),
                        ],
                      ),
                      sizedBoxHT20,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            width: width / 3.7,
                            child: Row(
                              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Image.asset("assets/assignment_returned.png",
                                    scale: 4),
                                SizedBox(
                                  width: width / 17.56,
                                ),
                                Text_Widget(
                                  text: 'Return',
                                  fontSize: font14,
                                  fontweight: wt600,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            width: width / 3.4,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text_Widget(
                                  text: '1',
                                  fontSize: font22,
                                  fontweight: wt500,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      sizedBoxHT20,
                      // Row(
                      //   mainAxisAlignment: MainAxisAlignment.end,
                      //   children: [
                      //     // Sale Radio Button
                      //     Transform.scale(
                      //       scale: 1.2,
                      //       child: Radio<String>(
                      //         value: "Sale",
                      //         groupValue: provider.selectedType,
                      //         onChanged: (value) {
                      //           provider.selectType(value!);
                      //         },
                      //         activeColor: provider.selectedType == "Sale" ? Color(0xFF2C3F9D) : Colors.black,
                      //       ),
                      //     ),
                      //     Text_Widget(
                      //       text: 'Sale',
                      //       fontSize: font12,
                      //       color: Colors.black,
                      //       fontweight: wt600,
                      //     ),
                      //     sizedBoxWT10,
                      //
                      //     // Facility Radio Button
                      //     Transform.scale(
                      //       scale: 1.2,
                      //       child: Radio<String>(
                      //         value: "Facility",
                      //         groupValue: provider.selectedType,
                      //         onChanged: (value) {
                      //           provider.selectType(value!);
                      //         },
                      //         activeColor: provider.selectedType == "Facility" ? Color(0xFF2C3F9D) : Colors.black,
                      //       ),
                      //     ),
                      //     Text_Widget(
                      //       text: 'Facility',
                      //       fontSize: font12,
                      //       color: Colors.black,
                      //       fontweight: wt600,
                      //     ),
                      //   ],
                      // ),

                      const Divider(
                        color: grey9B9B,
                        thickness: 0.45,
                      ),
                      sizedBoxHT5,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: 'Total Price',
                            fontSize: font14,
                            fontweight: wt600,
                          ),
                          Text_Widget(
                              text: '0 AED',
                              fontSize: font14,
                              fontweight: wt600,
                              color: Colors.black),
                        ],
                      ),
                    ],
                  ),
                ),
                sizedBoxHT10,
                Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 13),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      children: [
                        sizedBoxHT5,
                        Row(
                          children: [
                            Text_Widget(
                              text: 'Summary',
                              fontSize: font14,
                              fontweight: wt500,
                            ),
                          ],
                        ),
                        sizedBoxHT10,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(
                              text: "Hot & Cool Dispenser",
                              fontSize: font13,
                              color: Colors.black,
                              fontweight: wt400,
                            ),
                            Text_Widget(
                              text: ' 0 AED',
                              fontSize: font12,
                              color: Colors.black,
                              fontweight: wt400,
                            ),
                          ],
                        ),
                        sizedBoxHT5,
                        const Divider(
                          color: grey9B9B,
                          thickness: 0.45,
                        ),
                        sizedBoxHT5,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(
                              text: 'Total Return Amount ',
                              fontSize: font12,
                              fontweight: wt600,
                            ),
                            Text_Widget(
                              text: '0 AED',
                              fontSize: font12,
                              fontweight: wt600,
                            ),
                          ],
                        ),
                      ],
                    )),
                Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: SecondaryButton_Widget(
                        text: "Cancel",
                        onPressed: () {
                          back(context);
                        },
                      ),
                    ),
                    sizedBoxWT10,
                    Expanded(
                      child: PrimaryButton_Widget(
                        text: "Submit",
                        onPressed: () {
                          callNext(
                              OtpPageServiceAgreementForStandBy(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,requestId:requestId), context);
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class OtpPageServiceAgreementForStandBy extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String requestId;
  OtpPageServiceAgreementForStandBy({super.key,required this.addedById,required this.addedByName,required this.addedByPhone,required this.requestId});

  final TextEditingController otpController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: const TextStyle(fontSize: 14, color: Colors.black),
      decoration: BoxDecoration(
        border: Border.all(color: const Color.fromRGBO(234, 239, 243, 1)),
        borderRadius: BorderRadius.circular(20),
      ),
    );

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: AppBar(
        backgroundColor: whiteFFFF,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.keyboard_arrow_left, color: Colors.black),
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
              const SizedBox(height: 35),
              Container(
                padding: EdgeInsets.symmetric(horizontal: width / 30),
                child: Column(
                  children: const [
                    Text(
                      "Detecting OTP (29 s)",
                      style:
                          TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                    ),
                    SizedBox(height: 25),
                    Text(
                      'We have sent a 6-digit password on your mobile number',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12),
                    ),
                    SizedBox(height: 8),
                    Text(
                      '+91 98765 43210',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12),
                    ),
                    SizedBox(height: 25),
                  ],
                ),
              ),
              Pinput(
                controller: otpController,
                length: 6,
                defaultPinTheme: defaultPinTheme.copyWith(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(50),
                  ),
                ),
                focusedPinTheme: defaultPinTheme.copyWith(
                    decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: whiteFFFF,
                )),
                pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
                showCursor: true,
              ),
              const SizedBox(height: 25),
              TextButton(
                onPressed: () {},
                child: Text(
                  'Resend OTP',
                  style: GoogleFonts.poppins(
                    textStyle: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.blue,
                      decoration: TextDecoration.underline,
                      decorationColor: Colors.blue,
                      decorationThickness: 2,
                      decorationStyle: TextDecorationStyle.solid,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(vertical: 33, horizontal: 20),
        child: SizedBox(
          height: 52,
          child: ElevatedButton(
            onPressed: () {
              callNextReplacement( Replace2Screen(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,requestId:requestId), context);
            },
            style: ElevatedButton.styleFrom(
              elevation: 0,
              backgroundColor: Color(0xff2C3F9D),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(34),
              ),
            ),
            child: const Text(
              "Verify",
              style: TextStyle(fontSize: 16, color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}

void _showCustomBottomSheetAndNavigate(BuildContext context) {
  String gifImage = getGifForCategory();

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext dialogContext) {
      return Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipOval(
                child: Image.asset(
                  gifImage,
                  width: 56,
                  height: 56,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 20),
              Text_Widget(
                text: "Product Successfully Picked up",
                fontSize: 13,
                fontweight: wt500,
                color: black0000,
              ),
            ],
          ),
        ),
      );
    },
  );

  Future.delayed(const Duration(seconds: 3), () {
    Navigator.pop(context);
    // callNext(InvoiceForServiceAgreementRetrun(), context);
  });
}

String getGifForCategory() {
  return 'assets/gif/serviveRight.gif';
}

// second screen areement
class ServiceAgreementForStandBySecond extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String requestId;
   ServiceAgreementForStandBySecond({super.key,required this.addedById,required this.addedByName,required this.addedByPhone,required this.requestId});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: AppBar(
        backgroundColor: whiteFFFF,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.keyboard_arrow_left, color: Colors.black),
        ),
        title: const Text(
          "Service Agreement",
          style: TextStyle(
            color: Colors.black,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: Consumer<SalesmenHomescreenProvider>(
        builder: (context, provider, child) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            child: Column(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    children: [
                      sizedBoxHT10,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: 'Hot & Cool Dispenser',
                            fontSize: font16,
                            fontweight: wt500,
                            color: blue3F9D,
                          ),
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 6),
                                decoration: BoxDecoration(
                                  color: greyF4F5,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Text_Widget(
                                  text: 'Sale 0',
                                  fontSize: font12,
                                  color: Colors.black,
                                ),
                              ),
                              sizedBoxWT8,
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 6),
                                decoration: BoxDecoration(
                                  color: greyF4F5,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Text_Widget(
                                  text: 'Facility 1',
                                  fontSize: font12,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      sizedBoxHT10,
                      // Row(
                      //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      //   children: [
                      //     Text_Widget(
                      //       text: "Serial Number",
                      //       fontSize: font13,
                      //       color: Colors.black,
                      //       fontweight: wt400,
                      //
                      //     ),
                      //     Text_Widget(
                      //       text: 'RD987456321359',
                      //       fontSize: font12,
                      //       color: Colors.black,
                      //       fontweight: wt400,
                      //     ),
                      //   ],
                      // ),
                      sizedBoxHT10,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            width: width / 3.7,
                            child: Row(
                              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Image.asset("assets/tag.png", scale: 4),
                                SizedBox(
                                  width: width / 17.56,
                                ),
                                Text_Widget(
                                  text: 'Facility',
                                  fontSize: font14,
                                  fontweight: wt600,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            width: width / 3.4,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                // InkWell(
                                //   onTap: provider.removeOrder,
                                //   child: const CircleAvatar(
                                //     radius: 15,
                                //     backgroundColor: blueF3FF,
                                //     child: Icon(
                                //       CupertinoIcons.minus,
                                //       color: blue3F9D,
                                //       size: 18,
                                //     ),
                                //   ),
                                // ),
                                Text_Widget(
                                  text: "1",
                                  fontSize: font22,
                                  fontweight: wt500,
                                ),
                                // InkWell(
                                //   onTap: provider.addOrder,
                                //   child: const CircleAvatar(
                                //     radius: 15,
                                //     backgroundColor: blueF3FF,
                                //     child: Icon(
                                //       CupertinoIcons.plus,
                                //       color: blue3F9D,
                                //       size: 18,
                                //     ),
                                //   ),
                                // ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      sizedBoxHT20,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          // Sale Radio Button
                          Transform.scale(
                            scale: 1.2,
                            child: Radio<String>(
                              value: "Sale",
                              groupValue: provider.selectedType,
                              onChanged: (value) {
                                provider.selectType(value!);
                              },
                              activeColor: provider.selectedType == "Sale"
                                  ? Color(0xFF2C3F9D)
                                  : Colors.black,
                            ),
                          ),
                          Text_Widget(
                            text: 'Sale',
                            fontSize: font12,
                            color: Colors.black,
                            fontweight: wt600,
                          ),
                          sizedBoxWT10,

                          // Facility Radio Button
                          Transform.scale(
                            scale: 1.2,
                            child: Radio<String>(
                              value: "Facility",
                              groupValue: provider.selectedType,
                              onChanged: (value) {
                                provider.selectType(value!);
                              },
                              activeColor: provider.selectedType == "Facility"
                                  ? Color(0xFF2C3F9D)
                                  : Colors.black,
                            ),
                          ),
                          Text_Widget(
                            text: 'Facility',
                            fontSize: font12,
                            color: Colors.black,
                            fontweight: wt600,
                          ),
                        ],
                      ),

                      const Divider(
                        color: grey9B9B,
                        thickness: 0.45,
                      ),
                      sizedBoxHT5,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: 'Total Price',
                            fontSize: font14,
                            fontweight: wt600,
                          ),
                          Text_Widget(
                              text: '0 AED',
                              fontSize: font14,
                              fontweight: wt600,
                              color: Colors.black),
                        ],
                      ),
                    ],
                  ),
                ),
                sizedBoxHT10,
                Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 13),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      children: [
                        sizedBoxHT5,
                        Row(
                          children: [
                            Text_Widget(
                              text: 'Summary',
                              fontSize: font14,
                              fontweight: wt500,
                            ),
                          ],
                        ),
                        sizedBoxHT10,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(
                              text: "Hot & Cool Dispenser",
                              fontSize: font13,
                              color: Colors.black,
                              fontweight: wt400,
                            ),
                            Text_Widget(
                              text: ' 0 AED',
                              fontSize: font12,
                              color: Colors.black,
                              fontweight: wt400,
                            ),
                          ],
                        ),
                        sizedBoxHT5,
                        const Divider(
                          color: grey9B9B,
                          thickness: 0.45,
                        ),
                        sizedBoxHT5,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(
                              text: 'Total Return Amount ',
                              fontSize: font12,
                              fontweight: wt600,
                            ),
                            Text_Widget(
                              text: '0 AED',
                              fontSize: font12,
                              fontweight: wt600,
                            ),
                          ],
                        ),
                      ],
                    )),
                Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: SecondaryButton_Widget(
                        text: "Cancel",
                        onPressed: () {
                          back(context);
                        },
                      ),
                    ),
                    sizedBoxWT10,
                    Expanded(
                      child: PrimaryButton_Widget(
                        text: "Submit",
                        onPressed: () {
                          callNext(OtpPageStandBySecond(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,requestId: requestId,), context);
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
