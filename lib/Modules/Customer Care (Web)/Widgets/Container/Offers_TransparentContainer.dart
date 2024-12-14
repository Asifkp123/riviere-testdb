import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class Offers_TransparentContainer extends StatelessWidget {
  const Offers_TransparentContainer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    // list of images
    List imgList = [
      Image.asset('assets/offers_10Gallon.png'),
      Image.asset('assets/offers_8Gallon.png'),
      Image.asset('assets/offers_8Gallon.png'),
      Image.asset('assets/offers_5Gallon.png'),
      Image.asset('assets/offers_1Gallon.png'),
      Image.asset('assets/offers_1Gallon.png'),
    ];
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
              Row(
                children: [
                  Icon(
                    Icons.voice_chat,
                    color: whiteFFFF,
                  ),
                  sizedBoxWT5,
                  Text_Widget(
                    text: "Offers",
                    fontSize: font16,
                    fontweight: wt600,
                    color: whiteFFFF,
                  )
                ],
              ),
              InkWell(
                onTap:(){
                  finish(context);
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
          sizedBoxHT5,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: width / 10,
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
              sizedBoxWT5,
              Container(
                width: width / 10,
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
              sizedBoxWT5,
              Container(
                width: width / 10,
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
              sizedBoxWT5,
              Container(
                width: width / 10,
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
              sizedBoxWT5,
              Container(
                width: width / 10,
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
              )
            ],
          ),
          sizedBoxHT10,
          Column(
            children: [
              Row(
                children: [
                  Image.asset(
                    "assets/offers_10Gallon.png",
                    scale: 7,
                  ),
                  Image.asset(
                    "assets/offers_8Gallon.png",
                    scale: 7,
                  ),
                  Image.asset(
                    "assets/offers_5Gallon.png",
                    scale: 7,
                  )
                ],
              ),
              Row(
                children: [
                  Image.asset(
                    "assets/offers_10Gallon.png",
                    scale: 7,
                  ),
                  Image.asset(
                    "assets/offers_8Gallon.png",
                    scale: 7,
                  ),
                  Image.asset(
                    "assets/offers_5Gallon.png",
                    scale: 7,
                  )
                ],
              )
            ],
          )
        ],
      ),
    );
  }
}
