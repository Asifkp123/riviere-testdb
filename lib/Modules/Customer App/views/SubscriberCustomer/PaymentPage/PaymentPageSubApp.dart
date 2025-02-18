import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../../../../../../Constants/myColors.dart';
import '../Cart/paymentSuccessfullSC.dart';
import 'Widget/PaymentRadioButtonSubApp.dart';


class PaymentPageSubApp extends StatelessWidget {
  const PaymentPageSubApp({super.key});

  @override
  Widget build(BuildContext context) {

    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            AppBar(
              scrolledUnderElevation: 0,
              leading: IconButton(
                onPressed: () {
                  back(context);
                },
                icon: Icon(
                  Icons.arrow_back_ios,
                  size: 18,
                ),
              ),
              centerTitle: true,
              title: Text(
                'Payment',
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontWeight: wt500,
                  fontSize: width / 22.83,
                ),
              ),
              backgroundColor:Colors.grey.withOpacity(0.10),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 17),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      sizedBoxHT15,
                      Text_Widget(
                        text: "Payment Method",
                        fontSize: width / 24.30,
                        fontweight: wt500,
                      ),
                      sizedBoxHT20,
                      PaymentRadioButtonWidgetSubApp(context),
                      sizedBoxHT10,
                      PayMentDetailsContainerSubApp(context),
                      sizedBoxHT10
                    ],
                  ),
                ),
              ),
            ),

          ],
        ),
      ),
      bottomNavigationBar: Container(
        color: Colors.white,
        padding: EdgeInsets.symmetric(vertical: 15,horizontal: 13),
        child: ElevatedButton(
          onPressed: () {
            // showDialog(
            //   context: context,
            //   builder: (BuildContext context) {
            //     return DeliveryTimeDialogSubApp();
            //   },
            // );
            callNext(PaymentSuccessfullSC(), context);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: blue2C3F,
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            padding: EdgeInsets.symmetric(vertical: 15, ),
          ),
          child: Text(
            'Proceed',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: width / 24,
            ),
          ),
        ),
      ),
    );
  }
}
