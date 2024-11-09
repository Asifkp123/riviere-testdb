import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../Widgets/containerWidgets/fileed_emptyGallonBottles_Widget.dart';
import '../../Widgets/textWidget/texts_Widget.dart';

class Transfer extends StatelessWidget {
  const Transfer({super.key});

  @override
  Widget build(BuildContext context) {

    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar:Appbar_Widget(title: 'Transfer', onBackPressed: () {  }, height: height/12.7,),
      body: SingleChildScrollView(
        child: Column(
          children: [
            sizedBoxHT15,
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 15,bottom: 5),
                  child: Text_Widget(text: 'Transfer to', fontSize: font12,fontweight: wt400,color: grey5454,),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
               ElevatedButton(
                   onPressed: (){},
                    style: ElevatedButton.styleFrom(
                        backgroundColor: blue8ED0,
                        textStyle: GoogleFonts.poppins(color: whiteFFFF,fontSize: font14,fontWeight: wt600),
                        fixedSize: Size(width/2.3, height/25),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15)
                      ),
                    ),
                   child: Row(
                     mainAxisAlignment: MainAxisAlignment.start,
                     children: [
                       Image.asset("assets/icons/route-03.png",color: whiteFFFF,),
                       sizedBoxWT10,
                       Text_Widget(text: 'Route', fontSize: font14,fontweight: wt600,color: whiteFFFF,),
                     ],
                   ),
               ),
                ElevatedButton(
                  onPressed: (){},
                  style: ElevatedButton.styleFrom(
                      backgroundColor: whiteFFFF,
                      textStyle: GoogleFonts.poppins(color: grey5454,fontSize: font14,fontWeight: wt400),
                      fixedSize: Size(width/2.3, height/25),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15)
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Image.asset("assets/icons/warehouse.png",),
                      sizedBoxWT10,
                      Text_Widget(text: 'Warehouse', fontSize: font14,fontweight: wt400,color: grey5454,),
                    ],
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 25,bottom: 3,top: 10),
                  child: Text_Widget(text: 'Select Route', fontSize: font12,fontweight: wt400,color: grey5454,),
                ),
              ],
            ),
            Container(
              margin: EdgeInsets.only(left: 15,right: 15,),
              height: height/20,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(15)),
                color: whiteFFFF,
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text_Widget(text: 'Route-102', fontSize: font14,fontweight: wt400,color: black1111,),
                    Icon(Icons.keyboard_arrow_down_sharp,color: black1111,),
        
                  ],
                ),
              ),
            ),
            sizedBoxHT15,
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 15,bottom: 15),
                  child: Text_Widget(text: 'Transfer To : Route 102', fontSize: font22,fontweight: wt500,color: black1111,),
                ),
              ],
            ),
            fileed_emptyGallonBottles_Widget(backgroundColor: greenFFBA, data1: '20', data2: 'filledGallonBottle.png',),
            sizedBoxHT10,
            fileed_emptyGallonBottles_Widget(backgroundColor: greenFFBA, data1: '0', data2: 'emptyGallonBottle.png'),
            Padding(
              padding: const EdgeInsets.only(right: 20,left: 20,top: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text_Widget(text: "Pet Bottles", fontSize: font16,fontweight: wt400,color: black1111,),
                  Icon(Icons.arrow_drop_down_circle_outlined,color: black1111,weight: 2,),
                ],
              ),
            ),
            sizedBoxHT25,
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 15,bottom: 15),
                  child: Text_Widget(text: 'Transfer From : Route 102', fontSize: font22,fontweight: wt500,color: black1111,),
                ),
              ],
            ),
            fileed_emptyGallonBottles_Widget(backgroundColor: redD0CA, data1: '0', data2: 'filledGallonBottle.png',),
            sizedBoxHT10,
            fileed_emptyGallonBottles_Widget(backgroundColor: redD0CA, data1: '20', data2: 'emptyGallonBottle.png'),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text_Widget(text: "Pet Bottles", fontSize: font16,fontweight: wt400,color: black1111,),
                  Icon(Icons.arrow_drop_down_circle_outlined,color: black1111,weight: 2,),
                ],
              ),
            ),
            sizedBoxHT10,
            PrimaryButton_Widget(text: 'Continue', onPressed: () {  },height: height/18,width: 365,),
            sizedBoxWT40,
          ],
        ),
      ),
    );
  }
}
