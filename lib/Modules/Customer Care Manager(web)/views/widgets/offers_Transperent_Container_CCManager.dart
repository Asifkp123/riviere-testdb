import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class Offers_TransparentContainerCCManager extends StatelessWidget {
  const Offers_TransparentContainerCCManager({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    // list of images
    List<String> imgList = [
      'assets/web/offers_10Gallon.png',
      'assets/web/offers_8Gallon.png',
      'assets/web/offers_8Gallon.png',
      'assets/web/offers_5Gallon.png',
      'assets/web/offers_1Gallon.png',
      'assets/web/offers_1Gallon.png',
    ];
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return AlertDialog(
      backgroundColor: grey5454.withOpacity(.7),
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
                  Image.asset(
                    "assets/web/icons/offer.png",
                    color: whiteFFFF,
                  ),
                  sizedBoxWT5,
                  Text_Widget(
                    text: "Offers",
                    fontSize: font24,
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
                  backgroundColor: grey.withOpacity(0.2),
                  radius: 17,
                  child: Icon(
                    Icons.close,
                    color: whiteFFFF,
                    size: 17,
                  ),
                ),
              )
            ],
          ),
          sizedBoxHT20,
          sizedBoxHT5,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Container(
                  height: height / 26,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(17),
                    color: blue8ED0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.location_on_rounded,
                        color: whiteFFFF,
                        size: 14,
                      ),
                      sizedBoxWT5,
                      Text_Widget(
                        text: "Dubai",
                        fontSize: font10,
                        fontweight: wt400,
                        color: whiteFFFF,
                      )
                    ],
                  ),
                ),
              ),
              sizedBoxWT5,
              Expanded(
                child: Container(
                  height: height / 26,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(17),
                    color: whiteFFFF,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.location_on_rounded,
                        color: grey5454,
                        size: 14,
                      ),
                      sizedBoxWT5,
                      Text_Widget(
                        text: "Abu Dhabi",
                        fontSize: font10,
                        fontweight: wt400,
                        color: grey5454,
                      )
                    ],
                  ),
                ),
              ),
              sizedBoxWT5,
              Expanded(
                child: Container(
                  height: height / 26,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(17),
                    color: whiteFFFF,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.location_on_rounded,
                        color: grey5454,
                        size: 14,
                      ),
                      sizedBoxWT5,
                      Text_Widget(
                        text: "Al Ain",
                        fontSize: font10,
                        fontweight: wt400,
                        color: grey5454,
                      )
                    ],
                  ),
                ),
              ),
              sizedBoxWT5,
              Expanded(
                child: Container(
                  height: height / 26,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(17),
                    color: whiteFFFF,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.location_on_rounded,
                        color: grey5454,
                        size: 14,
                      ),
                      sizedBoxWT5,
                      Text_Widget(
                        text: "Sharjah",
                        fontSize: font10,
                        fontweight: wt400,
                        color: grey5454,
                      )
                    ],
                  ),
                ),
              ),
              sizedBoxWT5,
              Expanded(
                child: Container(
                  height: height / 26,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(17),
                    color: whiteFFFF,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.location_on_rounded,
                        color: grey5454,
                        size: 14,
                      ),
                      sizedBoxWT5,
                      Text_Widget(
                        text: "Ajman",
                        fontSize: font10,
                        fontweight: wt400,
                        color: grey5454,
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
          sizedBoxHT20,
          Row(
            children: [
              Expanded(
                child: Container(
                  child: Image.asset(
                    'assets/web/offers_10Gallon.png',
                    scale: 4,
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  child: Image.asset(
                    'assets/web/offers_8Gallon.png',
                    scale: 4,
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  child: Image.asset(
                    'assets/web/offers_8Gallon.png',
                    scale: 4,
                  ),
                ),
              )
            ],
          ),
          Row(
            children: [
              Expanded(
                child: Container(
                  child: Image.asset(
                    'assets/web/offers_5Gallon.png',
                    scale: 4,
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  child: Image.asset(
                    'assets/web/offers_1Gallon.png',
                    scale: 4,
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  child: Image.asset(
                    'assets/web/offers_1Gallon.png',
                    scale: 4,
                  ),
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
