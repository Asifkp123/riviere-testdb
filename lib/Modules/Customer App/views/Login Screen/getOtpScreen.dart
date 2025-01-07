import 'package:flutter/material.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class Getotpscreen extends StatelessWidget {
  const Getotpscreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/gif/customerAppbg.gif"),
            fit: BoxFit.fill,
          ),
          // color: Colors.blue.withOpacity(0.8),
        ),
        child: Padding(
          padding: EdgeInsets.only(top: height / 9),
          child: Container(
            height: height / 2,
            width: width / 2,
            decoration: BoxDecoration(
              image: DecorationImage(
                  image: AssetImage("assets/images/location_bg.png")),
            ),
            child: Padding(
              padding: EdgeInsets.only(left: width / 10, right: width / 10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: height / 4,
                  ),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: "Enter Your",
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w600,
                            color: blue9CFE, // Blue color for "Enter Your"
                          ),
                        ),
                        TextSpan(
                          text: " Mobile",
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w600,
                            color: Colors.white, // White color for "Mobile"
                          ),
                        ),
                        TextSpan(
                          text: " number",
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w700,
                            color: Colors.white, // White color for this part
                          ),
                        ),
                        TextSpan(
                          text: " for OTP",
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w700,
                            color: blue9CFE, // Blue color for OTP
                          ),
                        ),
                      ],
                    ),
                  ),


                  SizedBox(
                    height: height / 20,
                  ),


                  Container(
                    height: height / 15,
                    width: width,
                    decoration: BoxDecoration(
                        color: blue3F9D,
                        borderRadius: BorderRadius.circular(50)),
                    child: Center(
                        child: Text_Widget(
                      text: "Add current location",
                      fontSize: 16,
                      fontweight: FontWeight.w600,
                      color: whiteFFFF,
                    )),
                  ),
                  sizedBoxHT15,
                  Center(
                      child: Text_Widget(
                    text: "Don't You Have Account?",
                    fontSize: 14,
                    fontweight: FontWeight.w400,
                    color: whiteFFFF,
                  )),

                  Center(
                      child: Text(
                    "Register",
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: blueB1FF,
                        decoration: TextDecoration.underline,
                        decorationColor: blueB1FF),
                  )),
                  SizedBox(
                    height: height / 25,
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
