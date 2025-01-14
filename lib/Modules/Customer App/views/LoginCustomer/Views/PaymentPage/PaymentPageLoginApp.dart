import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../../../../../../Constants/myColors.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../SubscriberCustomer/PaymentPage/Widget/PaymentRadioButtonSubApp.dart';
import 'Widget/PaymentRadioButtonWidgetLoginApp.dart';


class PaymentPageLogInApp extends StatelessWidget {
  const PaymentPageLogInApp({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    // Define the selectedValue here at the top level
    ValueNotifier<int> selectedValue = ValueNotifier<int>(-1);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Payment',
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: wt500,
            fontSize: width / 22.83,
          ),
        ),
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: Colors.black,
            size: 18,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 17),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              sizedBoxHT5,
              Text_Widget(
                text: "Payment Method",
                fontSize: width / 23.30,
                fontweight: wt500,
              ),
              sizedBoxHT20,
              // Pass the selectedValue down to the widget
              PaymentRadioButtonWidgetLogInApp(selectedValue, context),
              sizedBoxHT10,
              PayMentDetailsContainerLogInApp(context),
              sizedBoxHT35,

            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(8.0),
        child: ValueListenableBuilder<int>(
          valueListenable: selectedValue,
          builder: (context, value, child) {
            return ElevatedButton(
              onPressed: value != -1
                  ? () {
                // Perform proceed action
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return DeliveryTimeDialogLoginApp();
                  },
                );
              }
                  : null, // Disable button when no payment method is selected
              style: ElevatedButton.styleFrom(
                backgroundColor: blue2C3F,
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                padding: EdgeInsets.symmetric(vertical: 15, horizontal: width / 2.7),
              ),
              child: Text(
                'Proceed',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: font16,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}



/*
class PaymentPageLogInApp extends StatelessWidget {
  const PaymentPageLogInApp({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Payment',
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: wt500,
            fontSize: width / 22.83,
          ),
        ),
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: Colors.black,
            size: 18,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 17),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              sizedBoxHT5,
              Text_Widget(
                text: "Payment Method",
                fontSize: width / 23.30,
                fontweight: wt500,
              ),
              sizedBoxHT20,
              PaymentRadioButtonWidgetLogInApp(context),
              sizedBoxHT10,
              PayMentDetailsContainerLogInApp(context),
              Align(
                alignment: Alignment.bottomCenter,
                child: ElevatedButton(
                  onPressed: () {




                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return DeliveryTimeDialogLoginApp();
                      },
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: blue2C3F,
                    elevation: 5,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 15, horizontal: width/2.7),
                  ),
                  child: Text(
                    'Proceed',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: font16,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );

  }
}
*/
