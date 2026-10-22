import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/myColors.dart';
import 'dart:ui';

import '../GuestCustomer/Views/Home Screen/View/locationScreen_CA.dart';
import 'getOtpScreen.dart'; // for BackdropFilter



class Addlocationscreen extends StatelessWidget {
  const Addlocationscreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return Scaffold(

        body: Container(
          height: height,
          width: width,
          decoration: const BoxDecoration(
            image: DecorationImage(
                // image:AssetImage("assets/gif/customerAppbg.gif") ,
                image:AssetImage("assets/gif/customerAppbgWeb.gif") ,
              fit: BoxFit.fill,

            ),
            // color: Colors.blue.withOpacity(0.8),
          ),
          child:
          Padding(
            padding:  EdgeInsets.only(top:height/9),
            child: Container(
              height: height/2,
              width: width/2,
              decoration: const BoxDecoration(
                image: DecorationImage(image: AssetImage("assets/images/location_bg.png")),

              ),
              child: Padding(
                padding:  EdgeInsets.only(left: width/10,right: width/10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: height/4,
                    ),
                    const Text_Widget(text: "Please Add Your",fontSize: 28,fontweight: FontWeight.w600,color: blue9CFE,),
                    const Text_Widget(text: "Emirate",fontSize: 28,fontweight: FontWeight.w700,color: whiteFFFF,),
                    sizedBoxHT15,
                    const Text_Widget(text: "Adding your Emirate will help us find delivery options available in your area.",fontSize: 12,fontweight: FontWeight.w400,color: whiteFFFF,),

                    SizedBox(height: height/16,),
                    InkWell(
                      onTap: () {
                        // callNext(Getotpscreen(), context);
                        callNext(LocationScreenCa(), context);
                      },
                      child: Container(
                        height: height/15,
                        width: width,
                        decoration: BoxDecoration(
                          color: blue3F9D,
                          borderRadius: BorderRadius.circular(50)
                        ),
                        child: const Center(child:
                        Text_Widget(text: "Add current Emirate", fontSize: 16,fontweight: FontWeight.w600,color: whiteFFFF,)),
                      ),
                    ),
                    SizedBox(height: height/14,),
                  ],
                ),
              ),
            ),
          ),
        ),
    );
  }
}
