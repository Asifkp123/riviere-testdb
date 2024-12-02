import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class PaymentType_Widget extends StatefulWidget {
  const PaymentType_Widget({super.key});

  @override
  State<PaymentType_Widget> createState() => _PaymentType_WidgetState();
}

class _PaymentType_WidgetState extends State<PaymentType_Widget> {
  int _radioSelected = 1; // Default selected radio button
  String _radioVal = 'Cash'; // Default radio value

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text_Widget(
              text: "Payment Type",
              fontSize: font10,
              fontweight: wt500,
              color: black1111,
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              children: [
                Transform.scale(
                  scale: 0.7,
                  child: Radio<int>(
                    value: 1,
                    groupValue: _radioSelected,
                    activeColor: blue8ED0,
                    onChanged: (int? value) {
                      setState(() {
                        _radioSelected = value!;
                        _radioVal = 'Cash';
                      });
                    },
                  ),
                ),
                Text_Widget(
                  text: "Cash",
                  fontSize: font8,
                  fontweight: wt500,
                  color: black1111,
                ),
              ],
            ),
            sizedBoxWT25,
            Row(
              children: [
                Transform.scale(
                  scale: 0.7,
                  child: Radio<int>(
                    value: 2,
                    groupValue: _radioSelected,
                    activeColor: blue8ED0,
                    onChanged: (int? value) {
                      setState(() {
                        _radioSelected = value!;
                        _radioVal = 'Card';
                      });
                    },
                  ),
                ),
                Text_Widget(
                  text: "Card",
                  fontSize: font8,
                  fontweight: wt500,
                  color: black1111,
                ),
              ],
            ),
            sizedBoxWT25,
            Row(
              children: [
                Transform.scale(
                  scale: 0.7,
                  child: Radio<int>(
                    value: 3,
                    groupValue: _radioSelected,
                    activeColor: blue8ED0,
                    onChanged: (int? value) {
                      setState(() {
                        _radioSelected = value!;
                        _radioVal = 'Coupon';
                      });
                    },
                  ),
                ),
                Text_Widget(
                  text: "Coupon",
                  fontSize: font8,
                  fontweight: wt500,
                  color: black1111,
                ),
              ],
            ),
            sizedBoxWT25,
            Row(
              children: [
                Transform.scale(
                  scale: 0.7,
                  child: Radio<int>(
                    value: 4,
                    groupValue: _radioSelected,
                    activeColor: blue8ED0,
                    onChanged: (int? value) {
                      setState(() {
                        _radioSelected = value!;
                        _radioVal = 'Bank Transfer';
                      });
                    },
                  ),
                ),
                Text_Widget(
                  text: "Bank Transfer",
                  fontSize: font8,
                  fontweight: wt500,
                  color: black1111,
                ),
              ],
            ),
          ],
        ),
        SizedBox(height: 20),
      ],
    );
  }
}
