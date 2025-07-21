import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class waterCombinations_TransparentContainer extends StatelessWidget {
  const waterCombinations_TransparentContainer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return  WillPopScope(
      onWillPop: () async{
        return false;
      },
      child: AlertDialog(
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
                Row(
                  children: [
                    Icon(
                      Icons.water_drop,
                      color: whiteFFFF,
                    ),
                    sizedBoxWT5,
                    Text_Widget(
                      text: "Water Combinations",
                      fontSize: font16,
                      fontweight: wt600,
                      color: whiteFFFF,
                    )
                  ],
                ),
                InkWell(
                  onTap: () {
                    back(context);
                  },
                  child: CircleAvatar(
                    backgroundColor: grey5454.withOpacity(.5),
                    radius: 15,
                    child: Icon(
                      Icons.close,
                      color: whiteFFFF,
                      size: 12,
                    ),
                  ),
                )
              ],
            ),
            sizedBoxHT20,
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 25),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text_Widget(
                                text: "Sodium",
                                fontSize: font12,
                                fontweight: wt700,
                                color: whiteFFFF,
                              ),
                              sizedBoxWT3,
                              Text_Widget(
                                text: "Na",
                                fontSize: font12,
                                fontweight: wt400,
                                color: blue8ED0,
                              ),
                            ],
                          ),
                          Text_Widget(
                            text: "5mg/L",
                            fontSize: font12,
                            fontweight: wt700,
                            color: whiteFFFF,
                          ),
                          Text_Widget(
                            text: "Necessary for regulation of movements.",
                            fontSize: font12,
                            fontweight: wt400,
                            color: whiteFFFF,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                sizedBoxHT20,
                Padding(
                  padding: const EdgeInsets.only(left: 25),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text_Widget(
                                text: "Chloride",
                                fontSize: font12,
                                fontweight: wt700,
                                color: whiteFFFF,
                              ),
                              sizedBoxWT3,
                              Text_Widget(
                                text: "Cl",
                                fontSize: font12,
                                fontweight: wt400,
                                color: blue8ED0,
                              ),
                            ],
                          ),
                          Text_Widget(
                            text: "45mg/L",
                            fontSize: font12,
                            fontweight: wt700,
                            color: whiteFFFF,
                          ),
                          Text_Widget(
                            text:
                                "Promoting proper digestion as well effective regulation of\nstomach and intestinal acids.",
                            fontSize: font10,
                            fontweight: wt400,
                            color: whiteFFFF,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                sizedBoxHT20,
                Padding(
                  padding: const EdgeInsets.only(left: 25),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text_Widget(
                                text: "Calcium",
                                fontSize: font12,
                                fontweight: wt700,
                                color: whiteFFFF,
                              ),
                              sizedBoxWT3,
                              Text_Widget(
                                text: "Ca",
                                fontSize: font12,
                                fontweight: wt400,
                                color: blue8ED0,
                              ),
                            ],
                          ),
                          Text_Widget(
                            text: "22mg/L",
                            fontSize: font12,
                            fontweight: wt700,
                            color: whiteFFFF,
                          ),
                          Text_Widget(
                            text:
                                "Essential for bone development healthy teeth & Prevention of osteoporosis. Beneficial for proper nerve and muscular impulse helps in control stress.",
                            fontSize: font10,
                            fontweight: wt400,
                            color: whiteFFFF,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                sizedBoxHT20,
                Padding(
                  padding: const EdgeInsets.only(left: 25),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text_Widget(
                                text: "Magnesium",
                                fontSize: font12,
                                fontweight: wt700,
                                color: whiteFFFF,
                              ),
                              sizedBoxWT3,
                              Text_Widget(
                                text: "Mg",
                                fontSize: font12,
                                fontweight: wt400,
                                color: blue8ED0,
                              ),
                            ],
                          ),
                          Text_Widget(
                            text: "6mg/L",
                            fontSize: font12,
                            fontweight: wt700,
                            color: whiteFFFF,
                          ),
                          Text_Widget(
                            text:
                                "Riviere is rich in magnesium, which is essential for our health.",
                            fontSize: font10,
                            fontweight: wt400,
                            color: whiteFFFF,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
