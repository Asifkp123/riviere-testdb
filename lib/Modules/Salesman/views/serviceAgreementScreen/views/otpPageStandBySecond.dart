import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Service%20Technician/controllers/serviceTech_Provider.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../controllers/ServiceRequestControllers.dart';
import 'invoiceServiseAgreement.dart';
import 'invoiveStandBySecond.dart';

class OtpPageStandBySecond extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String requestId;
  OtpPageStandBySecond({super.key,required this.addedById,required this.addedByName,required this.addedByPhone,required this.requestId});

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
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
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
              // TextButton(
              //   onPressed: () {
              //
              //   },
              //   child: Text(
              //     'Resend OTP',
              //     style: GoogleFonts.poppins(
              //       textStyle: const TextStyle(
              //         fontSize: 14,
              //         fontWeight: FontWeight.w500,
              //         color: Colors.blue,
              //         decoration: TextDecoration.underline,
              //         decorationColor: Colors.blue,
              //         decorationThickness: 2,
              //         decorationStyle: TextDecorationStyle.solid,
              //       ),
              //     ),
              //   ),
              // ),
            ],
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(vertical: 33,horizontal: 20),
        child: Consumer2<Servicerequestcontrollers,ServiceTechProvider>(
            builder: (context, controller,serTec, child) {
            return SizedBox(
              height: 52,
              child: ElevatedButton(
                onPressed: () {
                  final dateStr = serTec.selectedDateController.text.trim();
                  final timeStr = serTec.selectedTimeController.text.trim();


                  if (dateStr.isEmpty || timeStr.isEmpty  ) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text('Please select date, time, and reason')),
                    );
                    return;
                  }

                  DateTime eta;
                  try {
                    eta = DateFormat('dd/MM/yyyy hh:mm a').parse(
                      "$dateStr $timeStr",
                    );
                  } on FormatException {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Invalid date/time format')),
                    );
                    return;
                  }
                   controller.completedRequest(requestId,eta);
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
            );
          }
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
    callNextReplacement(InvoiceForServiceAgreementStadBy(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,), context);
  });
}


String getGifForCategory() {
  return 'assets/gif/serviveRight.gif';
}
