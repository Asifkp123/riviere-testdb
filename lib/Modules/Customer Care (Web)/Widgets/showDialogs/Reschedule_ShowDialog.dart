import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../Controllers/CustomerCareWebMainProvider.dart';

class RescheduleShowDialog extends StatelessWidget {
  const RescheduleShowDialog({super.key});

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<CustomerCareWebMainProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return AlertDialog(
      backgroundColor: whiteF7F7,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text_Widget(
            text: "Reschedule",
            fontSize: font12,
            fontweight: wt600,
            color: black1111,
          ),
          sizedBoxHT10,
          Padding(
            padding: EdgeInsets.only(right: 205),
            child: Text_Widget(
              text: "Reschedule Date",
              fontSize: font10,
              fontweight: wt400,
              color: grey5454,
            ),
          ),
          sizedBoxHT10,

          /// **Reschedule Date Left-Aligned**
          Padding(
            padding: const EdgeInsets.only(left: 5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start, // Left alignment
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  height: 40,
                  width: 260,
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  alignment: Alignment.centerLeft, // Left-align text
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                    child: Text_Widget(
                      text: provider.selectedRescheduleDate != null
                          ? DateFormat("dd-MM-yyyy").format(provider.selectedRescheduleDate!)
                          : "Select Reschedule Date",
                      fontSize: font10,
                      fontweight: wt400,
                      color: grey5454,
                    ),
                  ),
                ),
                sizedBoxWT5,
                GestureDetector(
                  onTap: () => provider.selectRescheduleDate(context),
                  child: Container(
                    height: 40,
                    width: width / 35,
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.calendar_month,
                      size: 16,
                    ),
                  ),
                ),
              ],
            ),
          ),
          sizedBoxHT10,

          /// **Reschedule Message Left-Aligned**
          Container(
            height: 50,
            width: width / 5,
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(10),
            ),
            alignment: Alignment.centerLeft, // Left-align text inside
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
              child: TextField(
                controller: provider.rescheduleMessageController,
                decoration: InputDecoration(
                  hintText: "Reschedule Message",
                  hintStyle: TextStyle(fontSize: font10, color: grey5454),
                  border: InputBorder.none,
                ),
                style: TextStyle(fontSize: font10, color: grey5454),
                textAlign: TextAlign.left,
              ),
            ),
          ),
          sizedBoxHT20,

          /// **Close & Submit Buttons**
          Row(
            children: [
              InkWell(
                onTap: () {
                  back(context);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  width: width / 10,
                  height: height / 25,
                  decoration: BoxDecoration(
                      border: Border.all(color: blue3F9D),
                      borderRadius: BorderRadius.circular(15)),
                  child: Center(
                    child: Text_Widget(
                      text: "Close",
                      fontSize: font12,
                      fontweight: wt500,
                      color: blue3F9D,
                    ),
                  ),
                ),
              ),
              sizedBoxWT10,
              InkWell(
                onTap: () {
                  back(context);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  width: width / 10,
                  height: height / 25,
                  decoration: BoxDecoration(
                      border: Border.all(color: blue3F9D),
                      borderRadius: BorderRadius.circular(15),
                      color: blue3F9D),
                  child: Center(
                    child: Text_Widget(
                      text: "Submit",
                      fontSize: font12,
                      fontweight: wt500,
                      color: whiteFFFF,
                    ),
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
