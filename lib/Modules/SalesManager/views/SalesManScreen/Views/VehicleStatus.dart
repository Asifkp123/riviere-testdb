import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/AccessoriesWidget.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/containerWidgets/bottleStatus_Widgets.dart';
import 'package:riviere/Widgets/petBottlesWidget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class VehicleSatusForSalesman_ForSalesManager extends StatelessWidget {
  const VehicleSatusForSalesman_ForSalesManager({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Vehicle Status',
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            children: [
              sizedBoxHT20,
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                height: height / 3.3,
                width: width / 1,
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    sizedBoxHT10,
                    Row(
                      children: [
                        Text_Widget(
                          text: "Daily Closing Status : ",
                          fontSize: font14,
                          fontweight: wt400,
                          color: grey5454,
                        ),
                        Text_Widget(
                          text: "Pending",
                          fontSize: font14,
                          fontweight: wt600,
                          color: orange9500,
                        )
                      ],
                    ),
                    sizedBoxHT10,
                    Row(
                      children: [
                        Image(
                          image: AssetImage('assets/icons/shortege_Icon.png'),
                          width: 20,
                        ),
                        sizedBoxWT5,
                        Text_Widget(
                          text: 'Shortage',
                          fontSize: font14,
                          fontweight: wt600,
                          // color: red30000,
                        ),
                      ],
                    ),
                    sizedBoxHT10,
                    Container(
                      //  padding: EdgeInsets.symmetric(vertical: 18),
                      width: width / 1,
                      color: whiteF7F7,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 15, vertical: 15),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: "Five Gallon Bottle",
                                  fontSize: font14,
                                  color: black1111,
                                  fontweight: wt500,
                                ),
                                InkWell(
                                  onTap: () {
                                    showConfirmDialog(context);
                                  },
                                  child: Container(
                                    width: width / 3.45,
                                    height: height / 28,
                                    decoration: BoxDecoration(
                                        color: blue8ED0,
                                        borderRadius: BorderRadius.circular(18)),
                                    child: Center(
                                      child: Text_Widget(
                                        text: "Send Request",
                                        fontSize: font12,
                                        color: whiteFFFF,
                                        fontweight: wt500,
                                      ),
                                    ),
                                  ),
                                )
                              ],
                            ),
                            sizedBoxHT25,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: "Five Gallon Bottle",
                                  fontSize: font14,
                                  color: black1111,
                                  fontweight: wt500,
                                ),
                                Text_Widget(
                                  text: "Pending",
                                  fontSize: font14,
                                  color: orange9500,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            sizedBoxHT25,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: "Five Gallon Bottle",
                                  fontSize: font14,
                                  color: black1111,
                                  fontweight: wt500,
                                ),
                                Text_Widget(
                                  text: "Approved",
                                  fontSize: font12,
                                  color: black1111,
                                  fontweight: wt400,
                                )
                              ],
                            )
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
              sizedBoxHT10,
              Bottlestatus_Widget(
                  showDamagedSection: true,
                  title: '5 Gallon Bottles - 35',
                  filledCount: '28',
                  emptyCount: '7',
                  damagedCount: '0'),
              sizedBoxHT28,
              Row(
                children: [
                  Text_Widget(
                    text: 'Pet Bottles',
                    fontSize: font14,
                    fontweight: wt600,
                  ),
                ],
              ),
              PetBottlesWidget(),
              Row(
                children: [
                  Text_Widget(
                    text: 'Accessories',
                    fontSize: font14,
                    fontweight: wt600,
                  ),
                ],
              ),
              AccessoriesWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
void showConfirmDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text("Confirm Request"),
        content: Text("Are you sure you want to send the request?"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Close the dialog
            },
            child: Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Close the dialog
              // Add your send request logic here
            },
            child: Text("Confirm"),
          ),
        ],
      );
    },
  );
}
