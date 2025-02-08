import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20App/Customer%20Controller/subscriberController.dart';
import 'package:riviere/Modules/Customer%20App/views/SubscriberCustomer/Profile/markVacationScreen.dart';
import 'package:riviere/Modules/Customer%20App/views/SubscriberCustomer/Profile/profilescreen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../Customer Controller/CustomerApp Controller.dart';
import '../../../widget/containerWidget.dart';

class YouAreOnVacationScreen extends StatelessWidget {
  const YouAreOnVacationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Scaffold(
        backgroundColor: whiteFFFF,
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: Container(
                height: height / 4,
                width: width / 1.2,
                decoration:
                    BoxDecoration(borderRadius: BorderRadius.circular(20)),
                child: Image.asset(
                  "assets/images/onvacation.png",
                  fit: BoxFit.fill,
                ),
              ),
            ),
            Text_Widget(
              text: "You are on vacation.",
              fontSize: 16,
              fontweight: FontWeight.w600,
              color: black1111,
            ),
            Text_Widget(
              text:
                  "You are still on leave. Click the Deactivate \nbutton to cancel the leave.",
              fontSize: 14,
              fontweight: FontWeight.w400,
              color: black1111,
              textAlign: TextAlign.center,
            ),
          ],
        ),
        bottomNavigationBar: BottomAppBar(
          color: whiteFFFF,
          elevation: 8,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Cancel Button
                Expanded(
                  child: RoundedWhiteButton(
                    width: MediaQuery.of(context).size.width / 2.5,
                    text: "On Vacation",
                    onPressed: () {
                      back(context);
                    },
                  ),
                ),
                SizedBox(width: 10), // Add space between buttons
                // Submit Button
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      showLocationWithDrawalAlert(context);
                    },
                    child: RoundedBlueButton(
                      width: MediaQuery.of(context).size.width / 2.1,
                      text: "I'm Back!",
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

void showLocationWithDrawalAlert(
  BuildContext context,
) {
  List<String> names = [
    "Urgent, needed right today.",
    "Tomorrow",
    "Service Day"
  ];
  var width = MediaQuery.of(context).size.width;
  var height = MediaQuery.of(context).size.height;

  showDialog(
    context: context,
    builder: (context) => Padding(
      padding: const EdgeInsets.all(5),
      child: AlertDialog(
        title: Text_Widget(
          textAlign: TextAlign.center,
          text: "Vacation Withdrawal Instructions",
          fontSize: 16,
          fontweight: FontWeight.w600,
          color: black1111,
        ),
        insetPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 0),
        contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        backgroundColor: whiteFFFF,
        content: Container(
          width: width,
          child: Consumer<CustomerProvider>(builder: (context, val, child) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: width / 0.5,
                  child: Text_Widget(
                    textAlign: TextAlign.center,
                    text:
                        "You have chosen to cancel your vacation plans. If you need water delivery, please select a preferred time or day from the options provided.",
                    fontSize: 14,
                    fontweight: FontWeight.w400,
                    color: black1111,
                  ),
                ),
                sizedBoxHT10,
                Text_Widget(
                  textAlign: TextAlign.center,
                  text: "Choose your choice",
                  fontSize: 16,
                  fontweight: FontWeight.w500,
                  color: black1111,
                ),
                sizedBoxHT10,
                ListView.builder(
                  shrinkWrap: true,
                  itemCount: names.length,
                  itemBuilder: (context, index) {
                    return Consumer<SubscriberProvider>(
                      builder: (context, val, child) {
                        return Container(
                          width: width,
                          margin: EdgeInsets.only(bottom: 10),
                          padding: EdgeInsets.symmetric(vertical: 5),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Colors
                                .white, // Background color of the container
                            boxShadow: [
                              BoxShadow(
                                color: const Color(
                                    0x1A000000), // Equivalent to #0000000F
                                offset: Offset(
                                    0, 0), // No horizontal or vertical offset
                                blurRadius: 10, // Creates a 10px blur
                                spreadRadius:
                                    0.2, // Spreads the shadow outward by 0.2px
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left: 8.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text_Widget(
                                      text: names[index],
                                      fontSize: 14,
                                      fontweight: FontWeight.w400,
                                      color: black1111,
                                    ),
                                    if (index == 2) // Check if the index is 2
                                      Text_Widget(
                                        text: "Monday",
                                        fontSize: 10,
                                        fontweight: FontWeight.w400,
                                        color: black1111,
                                      ),
                                  ],
                                ),
                              ),
                              Transform.scale(
                                scale: 1.2,
                                child: Checkbox(
                                  activeColor: green34C7,
                                  shape: const CircleBorder(),
                                  checkColor: Colors.white,
                                  value: val.selectedIndex == index,
                                  side: const BorderSide(
                                      color: grey9B9B, width: 1),
                                  onChanged: (bool? value) {
                                    if (value == true) {
                                      val.selectIndex(index);
                                    }
                                  },
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
              ],
            );
          }),
        ),
        actions: [
          Row(
            children: [
              Expanded(
                child: TextButton(
                  onPressed: () {
                    back(context);
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 15),
                    width: width / 2,
                    decoration: BoxDecoration(
                        color:
                            Colors.white, // Background color of the container
                        boxShadow: [
                          BoxShadow(
                            color: const Color(
                                0x1A000000), // Equivalent to #0000000F
                            offset: Offset(
                                0, 0), // No horizontal or vertical offset
                            blurRadius: 10, // Creates a 10px blur
                            spreadRadius:
                                0.2, // Spreads the shadow outward by 0.2px
                          ),
                        ], // Background color of the container
                        borderRadius: BorderRadius.circular(50)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text_Widget(
                          text: "Cancel",
                          fontSize: 12,
                          fontweight: FontWeight.w600,
                          color: blue2C3F,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              sizedBoxWT5,
              Expanded(
                child: TextButton(
                  onPressed: () {
                    callNext(ProfilescreenSubscriber(), context);
                    // callNext(MarkVacationScreen(), context);
                  },
                  child: Container(
                    width: width / 2,
                    padding: EdgeInsets.symmetric(vertical: 15),
                    decoration: BoxDecoration(
                        color: blue2C3F,
                        borderRadius: BorderRadius.circular(50)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text_Widget(
                          text: "Submit",
                          fontSize: 12,
                          fontweight: FontWeight.w600,
                          color: whiteFFFF,
                        ),
                      ],
                    ),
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
