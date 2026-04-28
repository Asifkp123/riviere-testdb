import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20App/views/LoginCustomer/Views/Cart/paymentSuccessLC.dart';

import '../../../../../../../../../../Constants/fontWeights.dart';
import '../../../../../../../Constants/SizedBox.dart';
import '../../../../../../../Constants/myColors.dart';
import '../../../../../../../Widgets/textWidget/texts_Widget.dart';


Widget PaymentRadioButtonWidgetLogInApp(ValueNotifier<int> selectedValue, BuildContext context) {
  double width = MediaQuery.of(context).size.width;
  double height = MediaQuery.of(context).size.height;

  return ValueListenableBuilder<int>(
    valueListenable: selectedValue,
    builder: (context, value, child) {
      final List<Map<String, dynamic>> paymentMethods = [
        {
          'name': 'Apple Pay',
          'image': 'assets/icons/ApplePay.png',
        },
        {
          'name': 'Samsung Pay',
          'image': 'assets/icons/samsungPay.png',
        },
        {
          'name': 'Master Card',
          'image': 'assets/icons/mastercard.png',
        },
        {
          'name': 'Visa',
          'image': 'assets/icons/visacard.png',
        },
        {
          'name': 'Debit Card',
          'image': 'assets/icons/debitCard.png',
        },
        {
          'name': 'Credit Card',
          'image': 'assets/icons/creditCard.png',
        },
      ];

      return Column(
        children: List.generate(
          paymentMethods.length,
              (index) => GestureDetector(
            onTap: () {
              selectedValue.value = index;
            },
            child: Container(
              margin: EdgeInsets.only(bottom: height / 44),
              padding: EdgeInsets.all(height / 44),
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    spreadRadius: 1,
                    blurRadius: 5,
                    offset: Offset(2, 3),
                  ),
                ],
                borderRadius: BorderRadius.circular(20),
                color: Colors.white,
              ),
              child: Row(
                children: [
                  // Left-side image
                  Image.asset(
                    paymentMethods[index]['image'],
                    height: height / 22,
                    width: width / 9.8,
                    fit: BoxFit.contain,
                  ),
                  SizedBox(width: width / 34),
                  // Payment Method Name
                  Text(
                    paymentMethods[index]['name'],
                    style: GoogleFonts.poppins(
                      fontSize: width / 28.56,
                      fontWeight: wt400,
                      color: Colors.black,
                    ),
                  ),
                  const Spacer(),
                  // Tick mark container with border and green circle when selected
                  Container(
                    height: height / 33,
                    width: height / 33,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: value == index ? Colors.green : Colors.transparent,
                      border: Border.all(
                        color: value == index ? Colors.green : Colors.grey.withOpacity(0.34),
                        width: 1,
                      ),
                    ),
                    child: value == index
                        ? Icon(
                      Icons.check,
                      color: Colors.white,
                      size: height / 62,
                    )
                        : null,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}


/*
Widget PaymentRadioButtonWidgetLogInApp(BuildContext context) {
  double width = MediaQuery.of(context).size.width;
  double height = MediaQuery.of(context).size.height;

  return StatefulBuilder(
    builder: (context, setState) {
      ValueNotifier<int> selectedValue = ValueNotifier(-1);

      final List<Map<String, dynamic>> paymentMethods = [
        {
          'name': 'Apple Pay',
          'image': 'assets/icons/ApplePay.png',
        },
        {
          'name': 'Samsung Pay',
          'image': 'assets/icons/samsungPay.png',
        },
        {
          'name': 'Master Card',
          'image': 'assets/icons/mastercard.png',
        },
        {
          'name': 'Visa',
          'image': 'assets/icons/visacard.png',
        },
        {
          'name': 'Debit Card',
          'image': 'assets/icons/debitCard.png',
        },
        {
          'name': 'Credit Card',
          'image': 'assets/icons/creditCard.png',
        },
      ];

      return ValueListenableBuilder<int>(
        valueListenable: selectedValue,
        builder: (context, value, child) {
          return Column(
            children: List.generate(
              paymentMethods.length,
                  (index) => GestureDetector(
                onTap: () {
                  selectedValue.value = index;
                },
                child: Container(
                  margin: EdgeInsets.only(bottom: height / 44),
                  padding: EdgeInsets.all(height / 44),
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        spreadRadius: 1,
                        blurRadius: 5,
                        offset: Offset(2, 3),
                      ),
                    ],
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.white,
                  ),
                  child: Row(
                    children: [
                      // Left-side image
                      Image.asset(
                        paymentMethods[index]['image'],
                        height: height / 22,
                        width: width / 9.8,
                        fit: BoxFit.contain,
                      ),
                      SizedBox(width: width / 34),
                      // Payment Method Name
                      Text(
                        paymentMethods[index]['name'],
                        style: GoogleFonts.poppins(
                          fontSize: width / 28.56,
                          fontWeight: wt400,
                          color: Colors.black,
                        ),
                      ),
                      const Spacer(),
                      // Tick mark container with border and green circle when selected
                      Container(
                        height: height / 33,
                        width: height / 33,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: value == index ? Colors.green : Colors.transparent,
                          border: Border.all(
                            color: value == index ? Colors.green : Colors.grey.withOpacity(0.34),
                            width: 1,
                          ),
                        ),
                        child: value == index
                            ? Icon(
                          Icons.check,
                          color: Colors.white,
                          size: height / 62,
                        )
                            : null,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      );
    },
  );
}
*/




class DeliveryTimeDialogLoginApp extends StatelessWidget {
  const DeliveryTimeDialogLoginApp({super.key});

  @override
  Widget build(BuildContext context) {
    ValueNotifier<int> selectedValue2 = ValueNotifier<int>(-1);

    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Container(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'Choose your Delivery Time',
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 20),
            // Pass selectedValue2 to the widget
            showDialogContainerWidgetLoginApp(selectedValue2, context),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    // Add your submit logic here
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: 50,
                      vertical: 15,
                    ),
                  ),
                  child: Text(
                    'Cancel',
                    style: TextStyle(
                      color:  Color(0xFF2C3F9F),
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),

                // Use the same selectedValue2 here
                ValueListenableBuilder<int>(
                    valueListenable: selectedValue2,
                    builder: (context, value, child) {
                      return ElevatedButton(
                        onPressed: value != -1
                            ? () {
                          callNext(PaymentSuccessLC(), context);
                          // Add your submit logic here
                        }
                            : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF2C3F9F),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          padding: EdgeInsets.symmetric(
                            horizontal: 50,
                            vertical: 15,
                          ),
                        ),
                        child: Text(
                          'Submit',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      );
                    }
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}


Widget showDialogContainerWidgetLoginApp(ValueNotifier<int> selectedValue2, BuildContext context) {
  double width = MediaQuery.of(context).size.width;
  double height = MediaQuery.of(context).size.height;

  return StatefulBuilder(
    builder: (context, setState) {
      final List<Map<String, dynamic>> paymentMethods = [
        {'name': 'Urgent, needed right now.'},
        {'name': 'This Afternoon'},
        {'name': 'This Evening'},
        {'name': 'Other'},
      ];

      return ValueListenableBuilder<int>(
        valueListenable: selectedValue2, // Use selectedValue2 here
        builder: (context, value, child) {
          return Column(
            children: List.generate(
              paymentMethods.length,
                  (index) => GestureDetector(
                onTap: () {
                  selectedValue2.value = index; // Use selectedValue2 here
                },
                child: Container(
                  margin: EdgeInsets.only(bottom: height / 44),
                  padding: EdgeInsets.all(height / 55),
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.10),
                        spreadRadius: 1,
                        blurRadius: 5,
                        offset: Offset(2, 3),
                      ),
                    ],
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.white,
                  ),
                  child: Row(
                    children: [
                      SizedBox(width: width / 34),
                      Text(
                        paymentMethods[index]['name'],
                        style: GoogleFonts.poppins(
                          fontSize: width / 29.35,
                          fontWeight: FontWeight.w400,
                          color: Colors.black,
                        ),
                      ),
                      const Spacer(),
                      Container(
                        height: height / 37,
                        width: height / 37,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: value == index ? Colors.green : Colors.transparent,
                          border: Border.all(
                            color: value == index ? Colors.green : Colors.grey.withOpacity(0.34),
                            width: 1,
                          ),
                        ),
                        child: value == index
                            ? Icon(
                          Icons.check,
                          color: Colors.white,
                          size: height / 62,
                        )
                            : null,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      );
    },
  );
}

Widget PayMentDetailsContainerLogInApp(BuildContext context) {
  double width = MediaQuery.of(context).size.width;
  double height = MediaQuery.of(context).size.height;

  return Container(
    padding: EdgeInsets.all(16),
    decoration: BoxDecoration(
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          spreadRadius: 1,
          blurRadius: 5,
          offset: Offset(2, 3),
        ),
      ],
      borderRadius: BorderRadius.circular(20),
      color: Colors.white,
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text_Widget(
          text: "Payment details",
          color: Colors.black,
          fontweight: wt400,
          fontSize: width/23.56,
        ),
        sizedBoxHT10,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text_Widget(
              text: "Price",
              color: grey9B9B,
              fontweight: wt400,
              fontSize: width/26.56,
            ),
            Text_Widget(
              text: "11 AED",
              color: Colors.black,
              fontweight: wt400,
              fontSize: width/26.56,
            ),
          ],
        ),
        SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text_Widget(
              text: "Discount",
              color: grey9B9B,
              fontweight: wt400,
              fontSize: width/26.56,
            ),
            Text_Widget(
              text: "- 10% AED",
              color: greenE100,
              fontweight: wt500,
              fontSize: width/26.56,
            ),
          ],
        ),
        SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text_Widget(
              text: "Delivery charge",
              color: grey9B9B,
              fontweight: wt400,
              fontSize: width/26.56,
            ),
            Text_Widget(
              text: "Free",
              color: greenE100,
              fontweight: wt500,
              fontSize: width/26.56,
            ),
          ],
        ),
        SizedBox(height: 8),
        Container(
          width: width/1.17,
          height: 1,
          decoration: BoxDecoration(
            color: grey9B9B.withOpacity(0.20),
          ),
        ),
        SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text_Widget(
              text: "Total amount",
              color: Colors.black,
              fontweight: wt400,
              fontSize: width/23.56,
            ),
            Text_Widget(
              text: "10 AED",
              color: Colors.black,
              fontweight: wt400,
              fontSize: width/23.56,
            ),
          ],
        ),
      ],
    ),
  );
}
