import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/resultContainer.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class resultsadvancedSearch_transparent extends StatelessWidget {
  const resultsadvancedSearch_transparent({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return AlertDialog(
      backgroundColor: black1111.withOpacity(.2),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text_Widget(
                text: "Search Result",
                fontSize: font14,
                fontweight: wt600,
                color: whiteFFFF,
              ),
              CircleAvatar(
                backgroundColor: grey5454,
                radius: 12,
                child: Icon(
                  Icons.close,
                  color: whiteFFFF,
                  size: 12,
                ),
              )
            ],
          ),
          sizedBoxHT15,
          Column(
            children: [
              resultContainerWidget(
                name: 'Muhammed Faris kk',
              ),
              sizedBoxHT8,
              // resultContainerWidget(
              //   name: 'Sabir Ali MN',
              // ),
            ],
          )
        ],
      ),
    );
  }
}
