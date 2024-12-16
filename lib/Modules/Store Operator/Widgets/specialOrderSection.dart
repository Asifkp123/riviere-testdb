import 'package:flutter/material.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';

class SpecialOrderRequestForStoreOperator extends StatelessWidget {
  const SpecialOrderRequestForStoreOperator(
      {super.key, this.backgroundColor, this.itemBackgroundColor});
  final Color? backgroundColor;
  final Color? itemBackgroundColor;
  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> items = [
      {
        "icons": "assets/miniwaterdispenser.png",
        "label": "Mini Water Dispenser",
        "count": 3
      },
      {"icons": "assets/bottleRak.png", "label": "Bottle Rak", "count": 1},
      {
        "icons": "assets/petBottles/petBottle.png",
        "label": "330 ml x 24 Pcs",
        "count": 5
      },
    ];
    return Column(
      children: [
        Row(
          children: [
            Image.asset(
              'assets/icons/specialOrderRequestIcon2.png',
              scale: 4,
            ),
            sizedBoxWT3,
            Text_Widget(
              text: "Special Order Request",
              fontSize: 14,
              fontweight: wt600,
            )
          ],
        ),
        //sizedBoxHT10,
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          margin: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: backgroundColor ?? greenFFBA,
          ),
          child: Wrap(
            spacing: 6.5,
            children: items.map((item) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 5),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                  decoration: BoxDecoration(
                    color: itemBackgroundColor ?? whiteFFFF,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        item["icons"],
                        scale: 6,
                      ),
                      Text_Widget(
                        fontSize: font14,
                        text: '  ${item["label"]} : ${item["count"]}',
                        fontweight: wt500,
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
