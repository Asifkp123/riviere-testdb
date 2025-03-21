import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../Controllers/CustomerCareWebMainProvider.dart';

class PaymentType_Widget extends StatelessWidget {
  const PaymentType_Widget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CustomerCareWebMainProvider>(
      builder: (context, provider, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text_Widget(
                  text: "Payment Type",
                  fontSize: font12,
                  fontweight: wt500,
                  color: black1111,
                ),
              ],
            ),
            sizedBoxHT10,
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                _buildRadioOption(context, provider, 1, "Cash"),
                sizedBoxWT25,
                _buildRadioOption(context, provider, 2, "Card"),
                sizedBoxWT25,
                _buildRadioOption(context, provider, 3, "Coupon"),
                sizedBoxWT25,
                _buildRadioOption(context, provider, 4, "Bank Transfer"),
              ],
            ),
            SizedBox(height: 20),
          ],
        );
      },
    );
  }

  Widget _buildRadioOption(BuildContext context, CustomerCareWebMainProvider provider, int value, String text) {
    return Row(
      children: [
        Transform.scale(
          scale: 1,
          child: Radio<int>(
            value: value,
            visualDensity: VisualDensity(horizontal: -4, vertical: -4), // Makes the ring thinner
            groupValue: provider.radioSelected,
            activeColor: blue8ED0,
            onChanged: (int? newValue) {
              provider.setRadioSelection(newValue!, text);
            },
          ),
        ),
        Text_Widget(
          text: text,
          fontSize: font12,
          fontweight: wt500,
          color: black1111,
        ),
      ],
    );
  }
}
