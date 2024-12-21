import 'package:flutter/material.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class TotalAmountCardForHeadCashier extends StatelessWidget {
  final String title;
  final String amount;
  final Color amountColor;

  TotalAmountCardForHeadCashier(
      {required this.title, required this.amount, required this.amountColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        image: DecorationImage(
            image: AssetImage(
              'assets/icons/FrameBg1.png',
            ),
            fit: BoxFit.cover),
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            spreadRadius: 1,
            blurRadius: 7,
            offset: Offset(0, 1), // changes position of shadow
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text_Widget(
              text: "$amount AED",
              fontSize: 32,
              color: amountColor,
              fontweight: FontWeight.w800),
          Text(title,
              style: TextStyle(
                  fontSize: 12, fontWeight: FontWeight.w500, color: grey5454)),
        ],
      ),
    );
  }
}