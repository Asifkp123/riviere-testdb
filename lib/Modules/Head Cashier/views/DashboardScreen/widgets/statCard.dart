import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';

class StatCardForHeadCashier extends StatelessWidget {
  final String title;
  final String? count;
  final String? amount;
  final String value;
  final Color? color;
  final String icon;
  final String? subTitle2;
  final bool? notShowAED;
  // final Color iconColor;
  final Color themeColor;

  StatCardForHeadCashier({
    required this.title,
    this.count,
    this.amount,
    this.value = '',
    this.color,
    required this.icon,
    //required this.iconColor,
    required this.themeColor,
    this.subTitle2,
    this.notShowAED = false,
  });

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
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            spreadRadius: 1,
            blurRadius: 7,
            offset: Offset(0, 1), // changes position of shadow
          ),
        ],
        color: color ?? Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Flexible(
            child: Container(
              decoration: BoxDecoration(
                  color: whiteEBEB, borderRadius: BorderRadius.circular(30)),
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 3),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    scale: 4,
                    icon,
                    color: themeColor,
                  ),
                  sizedBoxWT10,
                  Flexible( // wrap Text in Flexible to allow wrapping
                    child: Text(
                      title,
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                      overflow: TextOverflow.ellipsis, // prevent overflow
                    ),
                  ),
                ],
              ),
            ),
          ),

          Spacer(),
          if (value.isNotEmpty)
            Text(value,
                style: TextStyle(fontSize: 16, color: color ?? Colors.black)),
          if (count != null && amount != null)
            Row(
              children: [
                Column(
                  children: [
                    Text('$count',
                        style: TextStyle(
                            fontSize: 24,
                            color: themeColor,
                            fontWeight: wt600)),
                    Text('Count',
                        style: TextStyle(
                            fontSize: 12, color: grey5454, fontWeight: wt500)),
                  ],
                ),
                Spacer(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text('$amount',
                            style: TextStyle(
                                fontSize: 24,
                                color: themeColor,
                                fontWeight: wt600)),
                        notShowAED == false
                            ? Text(' AED',
                                style: TextStyle(
                                    fontSize: 17,
                                    color: grey5454,
                                    fontWeight: wt600))
                            : SizedBox(),
                      ],
                    ),
                    Text(subTitle2 ?? 'Amount',
                        style: TextStyle(
                            fontSize: 12, color: grey5454, fontWeight: wt500)),
                  ],
                ),
              ],
            ),
        ],
      ),
    );
  }
}