import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class resultContainerWidget extends StatelessWidget {
      // final Color backgroundColor;
      final String name;
      // final String paymentData;
      // final String countData;
      // final Color textColor;
    
  const resultContainerWidget({super.key,
  // required this.backgroundColor,
  required this.name,
  // required this.paymentData,
  // required this.countData,
  // required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
              height:height/2,
              width: width/2.1,
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Padding(
                padding: const EdgeInsets.only(left: 20,top: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text_Widget(text: "$name", fontSize: font16,fontweight: wt500,),
                    sizedBoxHT5,
                    Container(
                      height:height/35,
                      width: width/8,
                      decoration: BoxDecoration(
                        color: blueF3FF,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Center(child: Text_Widget(text: "Residence Customer", fontSize: font10,color: blue3F9D,fontweight: wt600,)),
                    ),
                    sizedBoxHT20,
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // sizedBoxHT45,
                            Text_Widget(text: "Customer Status", fontSize: font10,fontweight: wt400,color: black1111,),
                            Text_Widget(text: "Active", fontSize: font14,fontweight: wt700,color: greenCB00,),
                            sizedBoxHT15,
                            Text_Widget(text: "Phone Number", fontSize: font10,fontweight: wt400,color: grey9B9B,),
                            Text_Widget(text: "+0548392315", fontSize: font12,fontweight: wt400,color: black1111,),
                            sizedBoxHT15,
                            Text_Widget(text: "Route", fontSize: font10,fontweight: wt400,color: grey9B9B,),
                            Text_Widget(text: "102", fontSize: font12,fontweight: wt400,color: black1111,),
                            sizedBoxHT15,
                            Text_Widget(text: "Street Name", fontSize: font10,fontweight: wt400,color: grey9B9B,),
                            Text_Widget(text: "Street Name", fontSize: font12,fontweight: wt400,color: black1111,),
                            sizedBoxHT15,
                            Text_Widget(text: "Building Name", fontSize: font10,fontweight: wt400,color: grey9B9B,),
                            Text_Widget(text: "Shadhiya STC Building", fontSize: font12,fontweight: wt400,color: black1111,),
                            sizedBoxHT15,
                            Text_Widget(text: "Room Number", fontSize: font10,fontweight: wt400,color: grey9B9B,),
                            Text_Widget(text: "404", fontSize: font12,fontweight: wt400,color: black1111,),
                          ],
                        ),
                        sizedBoxWT40,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            
                            Text_Widget(text: "Weekly Average Consumption", fontSize: font10,fontweight: wt400,color: grey9B9B,),
                            Text_Widget(text: "14", fontSize: font14,fontweight: wt700,color: blue8ED0,),
                            sizedBoxHT15,
                            Text_Widget(text: "WhatsApp Number", fontSize: font10,fontweight: wt400,color: grey9B9B,),
                            Text_Widget(text: "+0548392315", fontSize: font12,fontweight: wt400,color: black1111,),
                            sizedBoxHT15,
                            Text_Widget(text: "Service Day", fontSize: font10,fontweight: wt400,color: grey9B9B,),
                            Text_Widget(text: "Monday", fontSize: font12,fontweight: wt400,color: black1111,),
                            sizedBoxHT15,
                            Text_Widget(text: "Main Road", fontSize: font10,fontweight: wt400,color: grey9B9B,),
                            Text_Widget(text: "Main Road", fontSize: font12,fontweight: wt400,color: black1111,),
                            sizedBoxHT15,
                            Text_Widget(text: "Building Number", fontSize: font10,fontweight: wt400,color: grey9B9B,),
                            Text_Widget(text: "80", fontSize: font12,fontweight: wt400,color: black1111,),
                          ],
                        ),
                        sizedBoxWT25,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            
                            Text_Widget(text: "Customer Prize", fontSize: font10,fontweight: wt400,color: grey9B9B,),
                            Text_Widget(text: "6.5 AED", fontSize: font14,fontweight: wt700,color: blue3F9D,),
                            sizedBoxHT15,
                            Text_Widget(text: "WEmirates", fontSize: font10,fontweight: wt400,color: grey9B9B,),
                            Text_Widget(text: "Dubai", fontSize: font12,fontweight: wt400,color: black1111,),
                            sizedBoxHT15,
                            Text_Widget(text: "Location", fontSize: font10,fontweight: wt400,color: grey9B9B,),
                            Text_Widget(text: "Dubai", fontSize: font12,fontweight: wt400,color: black1111,),
                            sizedBoxHT15,
                            Text_Widget(text: "Landmark", fontSize: font10,fontweight: wt400,color: grey9B9B,),
                            Text_Widget(text: "Landmark", fontSize: font12,fontweight: wt400,color: black1111,),
                            sizedBoxHT15,
                            Text_Widget(text: "Floor", fontSize: font10,fontweight: wt400,color: grey9B9B,),
                            Text_Widget(text: "4", fontSize: font12,fontweight: wt400,color: black1111,),
                          ],
                        )
                      ],
                    )
                  ],
                ),
              ),
            );
}
}