import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';

import '../../../../../../Widgets/textWidget/texts_Widget.dart';

class ReferandearnCustomer extends StatelessWidget {
  const ReferandearnCustomer({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteFFFF,
      appBar: AppBar(
        title: Text_Widget(text: "Refer & Earn", fontSize: 18,fontweight: FontWeight.w500),
        centerTitle: true,
        backgroundColor: const Color(0xFFF9F9F9),
        leading: const Icon(Icons.arrow_back_ios, color: Colors.black),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 15),
        child: Column(
          children: [
            Container(
              width: width,
              height: 270,
              decoration: BoxDecoration(
                image: DecorationImage(image: AssetImage("assets/gif/refer.gif"),fit: BoxFit.fill)
              ),
            ),
            sizedBoxHT15,
            Text_Widget(text: "Love our service? Share the joy! Refer your friends to Riviere and get Five "
                "Gallon bottle every time they make their first purchase"
                ". It’s simple:", fontSize: 14,fontweight: FontWeight.w400,color: black1111,),
            sizedBoxHT15,
            Text_Widget(text: "1.  Invite your friends using your unique referral link.",
              fontSize: 14,fontweight: FontWeight.w400,color: black1111,),
            sizedBoxHT10,
            Text_Widget(text: "2.  Invite your friends Sharing your unique referral code.",
              fontSize: 14,fontweight: FontWeight.w400,color: black1111,),
            sizedBoxHT15,
            Container(
              width: width,
              padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
              decoration: BoxDecoration(
                color: greyF4F4,
                borderRadius: BorderRadius.circular(50)
              ),
              child:  Row(
                children: [
                  Text_Widget(text: "128RIV0089",
                    fontSize: 14,fontweight: FontWeight.w400,color: black1111,),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                    decoration: BoxDecoration(
                        color: blue2C3F.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(50)
                    ),
                    child:  Row(
                      children: [
                        Icon(Icons.content_copy,color: blue2C3F,size: 15,),
                        sizedBoxWT8,
                        Text_Widget(text: "Copy",
                          fontSize: 14,fontweight: FontWeight.w400,color: blue2C3F,),
                      ],
                    ),
                  ),
                  Container(
                    height: 30,
                    width: 30,
                    decoration: BoxDecoration(
                        color: blue2C3F,
                      shape: BoxShape.circle
                    ),
                    child:  Row(mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.share,color: blue2C3F,size: 15,),
                      ],
                    ),
                  ),
                ],
              ),
            ),



          ],
        ),
      ),
    );
  }
}
