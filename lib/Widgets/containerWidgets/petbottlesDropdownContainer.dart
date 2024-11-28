import 'package:flutter/material.dart';
import 'package:riviere/Constants/myColors.dart';

import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../textWidget/texts_Widget.dart';

class petbottlesDropdownContainer extends StatelessWidget {
  final String imageBox;
  final Color backgroundColor;
  final IconData icon;
  petbottlesDropdownContainer({
    super.key,
    required this.imageBox,
    required this.backgroundColor,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    List<String> items = [
      '330 ml',
      '500 ml',
      '1.5 l',
    ];
    List<String> quantity = [
      "0",
      "30",
      "50",
    ];
    List<String> accessories = [
      "Cooler",
      "Bottle Rak",
      "Mini Water Dispenser",
      "Hot&Cool Dispenser",
      "Manual Pump"
    ];
    List<String> quantity2 = [
      "5",
      "4",
      "20",
      "20",
      "28",
    ];
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.only(left: 10, right: 10, top: 10),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: ListView.builder(
                itemCount: 3,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (BuildContext context, int index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 15),
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      height: height / 15,
                      width: width / 1.1,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(13),
                        border: Border.all(color: blueE9FF),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                backgroundColor: backgroundColor,
                                child: Icon(
                                  icon,
                                  size: 15,
                                ),
                                radius: 13,
                              ),
                              sizedBoxWT10,
                              Text_Widget(
                                text: items[index],
                                fontSize: font16,
                                fontweight: wt600,
                                color: black1111,
                              ),
                            ],
                          ),
                          sizedBoxWT5,
                          Container(
                            height: height / 25,
                            width: width / 3.6,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              color: whiteF7F7,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(left: 15),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Image.asset(
                                    "assets/icons/$imageBox",
                                    scale: 4,
                                  ),
                                  sizedBoxWT5,
                                  Text_Widget(
                                    text: quantity[index],
                                    fontSize: font16,
                                    fontweight: wt600,
                                    color: black1111,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 10),
            child: Row(
              children: [
                Text_Widget(
                  text: "Accessories",
                  fontSize: font16,
                  fontweight: wt400,
                  color: black1111,
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: ListView.builder(
                itemCount: 5,
                shrinkWrap: true,
                itemBuilder: (BuildContext context, int index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 13),
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      height: height / 15,
                      width: width / 1.1,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: blueE9FF),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                backgroundColor: backgroundColor,
                                child: Icon(
                                  icon,
                                  size: 15,
                                ),
                                radius: 13,
                              ),
                              sizedBoxWT10,
                              Text_Widget(
                                text: accessories[index],
                                fontSize: font16,
                                fontweight: wt600,
                                color: black1111,
                              ),
                            ],
                          ),
                          sizedBoxWT5,
                          Container(
                            height: height / 25,
                            width: width / 3.6,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              color: whiteF7F7,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(left: 15),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Image.asset(
                                    "assets/icons/$imageBox",
                                    scale: 4,
                                  ),
                                  sizedBoxWT5,
                                  Text_Widget(
                                    text: quantity2[index],
                                    fontSize: font16,
                                    fontweight: wt600,
                                    color: black1111,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
          ),
        ],
      ),
    );
  }
}
