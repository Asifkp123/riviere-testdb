import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/Information_TransparentContainer.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/waterCombinations_TransparentContainer.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class appbarWithblue extends StatelessWidget {
  const appbarWithblue({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      width: width / 1,
      height: height / 10,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(20),
              bottomRight: Radius.circular(20)),
          // color: blue3F9D,
          color: const Color(0xFF122CB1),
          image: new DecorationImage(
            image: new AssetImage("assets/waterImageAppBar.png"),
            fit: BoxFit.fill,
          )),
      child: Padding(
        padding: const EdgeInsets.only(left: 15),
        child: Row(
          children: [
            InkWell(
              // onTap: () {
              //   Navigator.pop(context);
              // },
              child: CircleAvatar(
                radius: 15,
                backgroundColor: violet3F9D.withGreen(80),
                child: Center(
                    child: Icon(
                  Icons.arrow_back_ios,
                  color: whiteFFFF,
                  size: 10,
                )),
              ),
            ),
            sizedBoxWT15,
            Container(
              width: width / 5,
              height: height / 15,
              decoration: BoxDecoration(
                  color: blue8ED0,
                  borderRadius: BorderRadius.only(
                      bottomRight: Radius.circular(15),
                      topLeft: Radius.circular(15))),
              child: Padding(
                padding: const EdgeInsets.only(left: 8, right: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 15,
                          backgroundColor: blue3F9D,
                          child: Center(
                              child: Icon(
                            Icons.person_outline_outlined,
                            color: whiteFFFF,
                            size: 20,
                          )),
                        ),
                        sizedBoxWT5,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text_Widget(
                              text: "055 7483347",
                              fontSize: font12,
                              fontweight: wt500,
                              color: whiteFFFF,
                            ),
                            Text_Widget(
                              text: "Muhammed Faris KK",
                              fontSize: font8,
                              fontweight: wt400,
                              color: whiteFFFF,
                            ),
                          ],
                        )
                      ],
                    ),
                    Center(
                      child: CircleAvatar(
                        backgroundColor: whiteFFFF,
                        radius: 11.5,
                        child: Icon(
                          Icons.close,
                          color: redF1818,
                          size: 15,
                        ),
                      ),
                    ),
                    // CircleAvatar(
                    //     radius: 13,
                    //     backgroundColor: whiteFFFF,
                    //     child: Center(child: Icon(Icons.cancel,color: redF1818,size: 20,)),
                    // ),
                  ],
                ),
              ),
            ),
            sizedBoxWT15,
            InkWell(
              onTap: () {
                showGeneralDialog(
                  barrierLabel: "Label",
                  barrierDismissible: true,
                  barrierColor: Colors.black.withOpacity(0.1),
                  transitionDuration: Duration(milliseconds: 700),
                  context: context,
                  pageBuilder: (context, anim1, anim2) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 385, bottom: 493),
                      child: Align(
                        alignment: Alignment.topCenter,
                        child: AlertDialog(
                          backgroundColor: whiteEEEE,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          content: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.person_pin,
                                    color: black1111,
                                    size: 20,
                                  ),
                                  sizedBoxWT3,
                                  Text_Widget(
                                    text: "Zayan Faris KK",
                                    fontSize: font10,
                                    fontweight: wt500,
                                    color: black1111,
                                  )
                                ],
                              ),
                              sizedBoxHT5,
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.person_pin_sharp,
                                        color: black1111,
                                        size: 20,
                                      ),
                                      sizedBoxWT3,
                                      Text_Widget(
                                        text: "11809",
                                        fontSize: font10,
                                        fontweight: wt500,
                                        color: black1111,
                                      )
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.phone_outlined,
                                        color: black1111,
                                        size: 20,
                                      ),
                                      sizedBoxWT3,
                                      Text_Widget(
                                        text: "055 748 3347",
                                        fontSize: font10,
                                        fontweight: wt500,
                                        color: black1111,
                                      )
                                    ],
                                  )
                                ],
                              ),
                              sizedBoxHT5,
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.location_city,
                                        color: black1111,
                                        size: 20,
                                      ),
                                      sizedBoxWT3,
                                      Text_Widget(
                                        text: "Ajman",
                                        fontSize: font10,
                                        fontweight: wt500,
                                        color: black1111,
                                      )
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.calendar_month,
                                        color: black1111,
                                        size: 20,
                                      ),
                                      sizedBoxWT3,
                                      Text_Widget(
                                        text: "Tuesday",
                                        fontSize: font10,
                                        fontweight: wt500,
                                        color: black1111,
                                      )
                                    ],
                                  )
                                ],
                              ),
                              sizedBoxHT5,
                              Row(
                                children: [
                                  Icon(
                                    Icons.location_on_outlined,
                                    color: black1111,
                                    size: 20,
                                  ),
                                  sizedBoxWT3,
                                  Text_Widget(
                                    text: "Location",
                                    fontSize: font10,
                                    fontweight: wt500,
                                    color: black1111,
                                  )
                                ],
                              ),
                              sizedBoxHT5,
                              Row(
                                children: [
                                  Icon(
                                    Icons.location_city,
                                    color: black1111,
                                    size: 20,
                                  ),
                                  sizedBoxWT3,
                                  Text_Widget(
                                    text: "Shadiya Buliding - 101 A",
                                    fontSize: font10,
                                    fontweight: wt500,
                                    color: black1111,
                                  )
                                ],
                              ),
                              sizedBoxHT5,
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.roundabout_left,
                                        color: black1111,
                                        size: 20,
                                      ),
                                      sizedBoxWT3,
                                      Text_Widget(
                                        text: "109",
                                        fontSize: font10,
                                        fontweight: wt500,
                                        color: black1111,
                                      )
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.location_city,
                                        color: black1111,
                                        size: 20,
                                      ),
                                      sizedBoxWT3,
                                      Text_Widget(
                                        text: "80",
                                        fontSize: font10,
                                        fontweight: wt500,
                                        color: black1111,
                                      )
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.calendar_month,
                                        color: black1111,
                                        size: 20,
                                      ),
                                      sizedBoxWT3,
                                      Text_Widget(
                                        text: "5",
                                        fontSize: font10,
                                        fontweight: wt500,
                                        color: black1111,
                                      )
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.calendar_month,
                                        color: black1111,
                                        size: 20,
                                      ),
                                      sizedBoxWT3,
                                      Text_Widget(
                                        text: "306",
                                        fontSize: font10,
                                        fontweight: wt500,
                                        color: black1111,
                                      )
                                    ],
                                  )
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                  transitionBuilder: (context, anim1, anim2, child) {
                    return SlideTransition(
                      position: Tween<Offset>(
                        begin: Offset(0, -1), // Start from top of the screen
                        end: Offset(0, 0), // End at its original position
                      ).animate(anim1),
                      child: child,
                    );
                  },
                );
              },
              child: Container(
                width: width / 5,
                height: height / 15,
                decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.only(
                        bottomRight: Radius.circular(15),
                        topLeft: Radius.circular(15))),
                child: Padding(
                  padding: const EdgeInsets.only(left: 8, right: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 15,
                            backgroundColor: blueF3FF,
                            child: Center(
                                child: Icon(
                              Icons.person_outline_outlined,
                              color: blue3F9D,
                              size: 20,
                            )),
                          ),
                          sizedBoxWT5,
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text_Widget(
                                text: "055 7483347",
                                fontSize: font12,
                                fontweight: wt500,
                                color: black1111,
                              ),
                              Text_Widget(
                                text: "Muhammed Faris KK",
                                fontSize: font8,
                                fontweight: wt400,
                                color: black1111,
                              ),
                            ],
                          )
                        ],
                      ),
                      Center(
                        child: CircleAvatar(
                          backgroundColor: redF1818.withAlpha(10),
                          radius: 11.5,
                          child: Icon(
                            Icons.close,
                            color: redF1818,
                            size: 15,
                          ),
                        ),
                      ),
                      // CircleAvatar(
                      //     radius: 13,
                      //     backgroundColor: whiteFFFF,
                      //     child: Center(child: Icon(Icons.cancel,color: redF1818,size: 20,)),
                      // ),
                    ],
                  ),
                ),
              ),
            ),
            sizedBoxWT15,
            Container(
              width: width / 5,
              height: height / 15,
              decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.only(
                      bottomRight: Radius.circular(15),
                      topLeft: Radius.circular(15))),
              child: Padding(
                padding: const EdgeInsets.only(left: 8, right: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 15,
                          backgroundColor: blueF3FF,
                          child: Center(
                              child: Icon(
                            Icons.person_outline_outlined,
                            color: blue3F9D,
                            size: 20,
                          )),
                        ),
                        sizedBoxWT5,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text_Widget(
                              text: "055 7483347",
                              fontSize: font12,
                              fontweight: wt500,
                              color: black1111,
                            ),
                            Text_Widget(
                              text: "Muhammed Faris KK",
                              fontSize: font8,
                              fontweight: wt400,
                              color: black1111,
                            ),
                          ],
                        )
                      ],
                    ),
                    Center(
                      child: CircleAvatar(
                        backgroundColor: redF1818.withAlpha(10),
                        radius: 11.5,
                        child: Icon(
                          Icons.close,
                          color: redF1818,
                          size: 15,
                        ),
                      ),
                    )
                    // CircleAvatar(
                    //     radius: 13,
                    //     backgroundColor: whiteFFFF,
                    //     child: Center(child: Icon(Icons.cancel,color: redF1818,size: 20,)),
                    // ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
