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
import '../../../controllers/salesmanHomeScreenController.dart';
import 'InvoiceForRetrun.dart';
import 'invoiveStandBySecond.dart';
import 'otpPageStandBySecond.dart';

// second screen areement
class ServiceAgreementForStandBySecond extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;

   ServiceAgreementForStandBySecond({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});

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
                          callNext(OtpPageForRetrun(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,), context);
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

class OtpPageForRetrun extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  OtpPageForRetrun({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});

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
              _showCustomBottomSheetAndNavigate(context,addedById,addedByName,addedByPhone);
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

void _showCustomBottomSheetAndNavigate(BuildContext context,String addedById,String addedByName,String addedByPhone) {
  String gifImage = getGifForCategory();

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext dialogContext) {
      return Dialog(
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
    callNextReplacement(InvoiceFor_Retrun(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,), context);
  });
}
