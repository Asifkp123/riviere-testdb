import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/assignto_chckbox.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class raise_a_ticket extends StatelessWidget {
 String id;
   String customerMessage;
   String issue;
   String briefComplaint;
   String assignedTo;

 raise_a_ticket({
    super.key,
    required this.id,
    required this.customerMessage,
    required this.issue,
    required this.briefComplaint,
    required this.assignedTo,
  });

  final List<String> options = [
    "Quality",
    "Service",
    "Leaking",
    "Cooler",
    "Replacement"
  ];

  int selectedValue = 1;


 @override
  Widget build(BuildContext context) {
   TextEditingController messageController = TextEditingController(text:customerMessage );
   TextEditingController complaintController = TextEditingController(text:customerMessage );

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
            text: "Raise a Ticket",
            fontSize: font12,
            fontweight: wt600,
            color: black1111,
          ),
          sizedBoxHT10,
          Container(
            height: height / 8,
            width: width / 2.55,
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 10, top: 7),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text_Widget(
                    text: "Customer Message",
                    fontSize: font11,
                    fontweight: wt400,
                    color: black1111,
                  ),
                  TextField(
                    controller: messageController,
                    decoration: InputDecoration(
                      hintText: "Customer Message",
                      border: InputBorder.none,
                    ),
                    maxLines: 2,
                  ),
                ],
              ),
            ),
          ),

          sizedBoxHT5,
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 5),
                height: height / 25,
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Text_Widget(
                      text: "Quality",
                      fontSize: font12,
                      fontweight: wt400,
                      color: black1111,
                    ),
                    Transform.scale(
                      scale: .8,
                      child: Radio<int>(
                        value: 1,
                        groupValue: selectedValue,
                        activeColor: blue3F9D,
                        onChanged: (value) {
                          // setState(() {
                          //   selectedValue = value!;
                          // });
                        },
                      ),
                    ),
                  ],
                ),
              ),
              sizedBoxWT5,
              Container(
                padding: EdgeInsets.symmetric(horizontal: 5),
                height: height / 25,
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Text_Widget(
                      text: "Service",
                      fontSize: font12,
                      fontweight: wt400,
                      color: black1111,
                    ),
                    Transform.scale(
                      scale: .8,
                      child: Radio<int>(
                        value: 2,
                        groupValue: selectedValue,
                        activeColor: blue3F9D,
                        onChanged: (value) {
                          // setState(() {
                          //   selectedValue = value!;
                          // });
                        },
                      ),
                    ),
                  ],
                ),
              ),
              sizedBoxWT5,
              Container(
                padding: EdgeInsets.symmetric(horizontal: 5),
                height: height / 25,
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Text_Widget(
                      text: "Leaking",
                      fontSize: font12,
                      fontweight: wt400,
                      color: black1111,
                    ),
                    Transform.scale(
                      scale: .8,
                      child: Radio<int>(
                        value: 3,
                        groupValue: selectedValue,
                        activeColor: blue3F9D,
                        onChanged: (value) {
                          // setState(() {
                          //   selectedValue = value!;
                          // });
                        },
                      ),
                    ),
                  ],
                ),
              ),
              sizedBoxWT5,
              Container(
                padding: EdgeInsets.symmetric(horizontal: 5),
                height: height / 25,
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Text_Widget(
                      text: "Cooler",
                      fontSize: font12,
                      fontweight: wt400,
                      color: black1111,
                    ),
                    Transform.scale(
                      scale: .8,
                      child: Radio<int>(
                        value: 4,
                        groupValue: selectedValue,
                        activeColor: blue3F9D,
                        onChanged: (value) {
                          // setState(() {
                          //   selectedValue = value!;
                          // });
                        },
                      ),
                    ),
                  ],
                ),
              ),
              sizedBoxWT5,
              Container(
                padding: EdgeInsets.symmetric(horizontal: 5),
                height: height / 25,
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Text_Widget(
                      text: "Replacement",
                      fontSize: font12,
                      fontweight: wt400,
                      color: black1111,
                    ),
                    Transform.scale(
                      scale: .8,
                      child: Radio<int>(
                        value: 5,
                        groupValue: selectedValue,
                        activeColor: blue3F9D,
                        onChanged: (value) {
                          // setState(() {
                          //   selectedValue = value!;
                          // });
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          sizedBoxHT10,

          Container(
            padding: EdgeInsets.symmetric(horizontal: 10),
            height: height / 23,
            width: width / 2.55,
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
          sizedBoxHT10,
          Container(
            height: height /8,
            width: width / 2.55,
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 10, top: 7),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text_Widget(
                    text: "Brief the Complaint",
                    fontSize: font11,
                    fontweight: wt400,
                    color: grey5454,
                  ),
                  TextField(
                    controller: complaintController,
                    decoration: InputDecoration(
                      hintText: "Brief the Complaint",
                      border: InputBorder.none,

                    ),
                    maxLines: 2,
                  ),
                ],
              ),
            ),
          ),


          sizedBoxHT10,
          Row(
            children: [
              Text_Widget(
                text: "Assign to",
                fontSize: font10,
                fontweight: wt400,
                color: grey9B9B,
              ),
            ],
          ),
          //checkbox
          AssignToCheckbox(),
          sizedBoxHT15,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                onTap: () {
                  back(context);
                },
                child: Container(
                  height: height / 23,
                  width: width / 5.2,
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
              ),
              Container(
                height: height / 23,
                width: width / 5.2,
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
