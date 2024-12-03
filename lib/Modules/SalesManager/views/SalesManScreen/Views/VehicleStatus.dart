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

class VehicleStatus extends StatelessWidget {
  const VehicleStatus({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
          title: 'Vehicle Status', onBackPressed: () {}, height: height / 12.7),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              sizedBoxHT20,
              Container(
                height: height / 3.8,
                width: width / 1,
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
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
                        height: height / 6,
                        width: width / 1,
                        color: whiteF7F7,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 15, vertical: 5),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text_Widget(
                                    text: "Five Gallon Bottle",
                                    fontSize: font14,
                                    color: black1111,
                                    fontweight: wt500,
                                  ),
                                  Container(
                                    width: width / 3.45,
                                    height: height / 28,
                                    decoration: BoxDecoration(
                                        color: blue8ED0,
                                        borderRadius:
                                            BorderRadius.circular(18)),
                                    child: Center(
                                      child: Text_Widget(
                                        text: "Send Request",
                                        fontSize: font12,
                                        color: whiteFFFF,
                                        fontweight: wt500,
                                      ),
                                    ),
                                  )
                                ],
                              ),
                              sizedBoxHT25,
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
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
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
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
              ),
              sizedBoxHT10,
              Bottlestatus_Widget(
                  title: '5 Gallon Bottles - 35328',
                  filledCount: '28,002',
                  emptyCount: '7,006',
                  damagedCount: '320'),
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
