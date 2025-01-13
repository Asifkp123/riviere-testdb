import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../../../../../Constants/fontWeights.dart';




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

class DeliveryTimeDialog extends StatelessWidget {
  const DeliveryTimeDialog({super.key});

  Widget _buildDeliveryOption(BuildContext context, String text, bool isSelected) {
    return Container(
      margin: EdgeInsets.only(bottom: 15),
      child: Row(
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected ? Colors.green : Colors.grey,
                width: 2,
              ),
            ),
            child: isSelected
                ? Center(
              child: Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.green,
                ),
              ),
            )
                : null,
          ),
          SizedBox(width: 12),
          Text(
            text,
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Container(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Choose your Delivery Time',
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 20),
            _buildDeliveryOption(
              context,
              'Urgent, needed right now.',
              true,
            ),
            _buildDeliveryOption(
              context,
              'This Afternoon',
              false,
            ),
            _buildDeliveryOption(
              context,
              'This Evening',
              false,
            ),
            _buildDeliveryOption(
              context,
              'Other',
              false,
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: Text(
                    'Cancel',
                    style: TextStyle(
                      color: Colors.blue,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    // Add your submit logic here
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF2C3F9F),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 10,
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
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}