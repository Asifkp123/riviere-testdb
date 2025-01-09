import 'package:flutter/material.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
class couponUsage extends StatelessWidget {

  const couponUsage({super.key});

  @override
  Widget build(BuildContext context) {


    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: "Coupon Usage",
        fontSize: 16,
        fontWeight: wt500,
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Column(
          children: [

            sizedBoxHT25,
            Stack(
              children: [
                Container(
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.asset(
                          "assets/blu bg2 1.png",
                          fit: BoxFit.cover,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text_Widget(text: "5 Gallon Bottles", fontSize: font27,fontweight: wt900,color: whiteFFFF,),
                            sizedBoxHT5,
                            Text_Widget(
                              text: "Using coupons, you will be able to pay and receive our\nproducts at the lowest possible price.",
                              fontSize: font11,
                              fontweight: wt300,
                              color: whiteFFFF,
                            ),
                            sizedBoxHT15,

                            sizedBoxHT5, // Space before button
                            SizedBox(
                              height: height/28, // Fixed height for button
                              width: width/4,
                              child: Container(
                                padding: EdgeInsets.symmetric(vertical: 8,horizontal: 5),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  border: Border.all(color: whiteFFFF,)
                                ),
                                child: Center(child: Text_Widget(text: "Buy Coupon", fontSize: font9,fontweight: wt500,color: whiteFFFF,)),
                              ),
                            ),
                            sizedBoxHT15,

                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                    left: 310,
                    bottom: 147,
                    child: Image.asset("assets/Riviere logo arabic.png",scale: 4,)),
                Positioned(
                    left: 230,
                    bottom: 27,
                    child: Image.asset("assets/Ellipse 31.png",scale: 4,)),

              ],
            ),
            sizedBoxHT15,
            Container(
              // width: width/1,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                color: greyFAFA,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Image.asset(
                          "assets/couponbottleWithbackground.png",
                          scale: 4.5,
                        ),
                        sizedBoxWT10,
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: "58 bottle",
                              fontSize: font16,
                              fontweight: wt600,
                              color: blue5BCC,
                            ),
                            Text_Widget(
                              text: "58 Coupons",
                              fontSize: font12,
                              fontweight: wt400,
                              color: grey5454,
                            ),
                            Text_Widget(
                              text: "360 AED",
                              fontSize: font12,
                              fontweight: wt500,
                              color: blue3F9D,
                            ),
                          ],
                        ),
                      ],
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [

                        Row(
                          children: [
                            Icon(
                              Icons.fire_truck_sharp,
                              size: 17,
                              color: grey5454,
                            ),
                            // sizedBoxWT3,
                            Text_Widget(
                              text: "Delivered by",
                              fontSize: font12,
                              fontweight: wt400,
                              color: grey5454,
                            ),
                          ],
                        ),
                        Text_Widget(
                          text: "06 July 24",
                          fontSize: font12,
                          fontweight: wt400,
                          color: black1111,
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
            Divider(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                    Text_Widget(text: "Filled bottles", fontSize: font12,fontweight: wt400,color: black1111,),
                    sizedBoxWT10,
                    Row(
                      children: [
                        Image.asset("assets/Bottle.png",scale: 8,),
                        Text_Widget(text: "46", fontSize: font14,fontweight: wt500,color: Colors.green,)
                      ],
                    )
                  ],
                  ),
                  Row(
                    children: [
                      Text_Widget(text: "Used bottles", fontSize: font12,fontweight: wt400,color: black1111,),
                      sizedBoxWT10,
                      Row(
                        children: [
                          Image.asset("assets/Bottle.png",scale: 8,),
                          Text_Widget(text: "12", fontSize: font14,fontweight: wt500,color: Colors.red,)
                        ],
                      )
                    ],
                  ),

                ],
              ),
            ),
            sizedBoxHT20,


            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.grey.shade300,
                    radius: 15,
                    child: Icon(Icons.arrow_back,color: Colors.red,size: 17,),
                  ),
                  sizedBoxWT10,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(text: "C31001", fontSize: font14,fontweight: wt400,color: black1111,),
                      Text_Widget(text: "16-11-2024", fontSize: font10,fontweight: wt400,color: grey9B9B,),

                    ],
                  )
                ],
              ),
            ),
            sizedBoxHT10,
            Divider(),
            sizedBoxHT10,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.grey.shade300,
                    radius: 15,
                    child: Icon(Icons.arrow_back,color: Colors.red,size: 17,),
                  ),
                  sizedBoxWT10,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(text: "C31001", fontSize: font14,fontweight: wt400,color: black1111,),
                      Text_Widget(text: "16-11-2024", fontSize: font10,fontweight: wt400,color: grey9B9B,),

                    ],
                  )
                ],
              ),
            ),
            sizedBoxHT10,
            Divider(),
            sizedBoxHT10,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.grey.shade300,
                    radius: 15,
                    child: Icon(Icons.arrow_back,color: Colors.red,size: 17,),
                  ),
                  sizedBoxWT10,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(text: "C31001", fontSize: font14,fontweight: wt400,color: black1111,),
                      Text_Widget(text: "16-11-2024", fontSize: font10,fontweight: wt400,color: grey9B9B,),

                    ],
                  )
                ],
              ),
            ),
            sizedBoxHT10,
            Divider(),

            Padding(
              padding: EdgeInsets.only(top: 120),
              child: Container(
                width: width/1,
                  height: height/18,
                  child: PrimaryButton_Widget(text: "Buy More Coupon", onPressed: (){},)),
            ),
          ],
        ),
      ),
    );
  }
}
