import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/assignto_chckbox.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class OtherCall_showDialog extends StatelessWidget {
  const OtherCall_showDialog({super.key});

  @override
  Widget build(BuildContext context) {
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
            text: "Other Call",
            fontSize: font12,
            fontweight: wt600,
            color: black1111,
          ),
          sizedBoxHT10,
          Row(
            children: [
              Text_Widget(
                text: "Order Date",
                fontSize: font10,
                fontweight: wt400,
                color: grey9B9B,
              ),
            ],
          ),
          sizedBoxHT5,
          Container(
            height: height / 14,
            width: width / 2.8,
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 10, top: 7),
              child: Text_Widget(
                text: "Customer Message",
                fontSize: font11,
                fontweight: wt400,
                color: black1111,
              ),
            ),
          ),
          sizedBoxHT10,
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10),
                height: height / 23,
                width: width / 5.3,
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text_Widget(
                      text: "Upload Photo",
                      fontSize: font11,
                      fontweight: wt400,
                      color: black1111,
                    ),
                    Icon(
                      Icons.add_photo_alternate_outlined,
                      color: blue3F9D,
                      size: 17,
                    )
                  ],
                ),
              ),
            ],
          ),

          sizedBoxHT10,
          Row(
            children: [
              Text_Widget(
                text: "Assign to",
                fontSize: font10,
                fontweight: wt400,
                color: grey5454,
              ),
            ],
          ),
          AssignToCheckbox(),
          sizedBoxHT10,
          Container(
            height: height / 20,
            width: width / 2.8,
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 10, top: 10),
              child: Text_Widget(
                text: "Remarks",
                fontSize: font11,
                fontweight: wt400,
                color: black1111,
              ),
            ),
          ),
          //checkbox
          sizedBoxHT15,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                height: height / 23,
                width: width / 5.7,
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(
                    color: black0000.withAlpha(20),
                  ),
                ),
                child: Center(
                    child: Text_Widget(
                  text: "Cancel",
                  fontSize: font11,
                  fontweight: wt600,
                  color: blue3F9D,
                )),
              ),
              Container(
                height: height / 23,
                width: width / 5.7,
                decoration: BoxDecoration(
                  color: blue3F9D,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Center(
                    child: Text_Widget(
                  text: "Submit",
                  fontSize: font11,
                  fontweight: wt600,
                  color: whiteFFFF,
                )),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
