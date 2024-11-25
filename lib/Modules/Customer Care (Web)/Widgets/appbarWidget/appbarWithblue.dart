import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/HomeScreen_CustomerCare.dart';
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
                        child: Icon(
                      Icons.cancel,
                      color: whiteFFFF,
                      size: 25,
                    )),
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
                        child: Icon(
                      Icons.cancel,
                      color: redF1818,
                      size: 25,
                    )),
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
                        child: Icon(
                      Icons.cancel,
                      color: redF1818,
                      size: 25,
                    )),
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
