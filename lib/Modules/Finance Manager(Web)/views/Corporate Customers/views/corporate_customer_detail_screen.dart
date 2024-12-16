import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class CorporateCustomerDetailScreen extends StatelessWidget {
  const CorporateCustomerDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
        child: Column(

          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: const BoxDecoration(
                color: whiteFFFF,
                boxShadow: [

                   BoxShadow(
                    color: Color(0x1A000000),
                    offset: Offset(0, 4),
                    blurRadius: 4,
                    spreadRadius: -1,
                  ),

                   BoxShadow(
                    color: Color(0x33000000),
                    offset: Offset(0, 8),
                    blurRadius: 16,
                    spreadRadius: -2, 
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            children: [
                              Text_Widget(text: 'Tech Innovations Inc.', fontSize: 18,fontweight: wt500,color: black1111,),
                              Container(
                                padding: const EdgeInsets.only(top: 1,bottom: 1,left: 10,right: 10),
                                decoration: BoxDecoration(
                                  color: blueF3FF,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text_Widget(text: 'Corporate Customer', fontSize: 12,fontweight: wt600,color: blue3F9D,),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Image.asset(
                                'assets/whatsAppButton.png',
                                scale: 2.8,
                              ),
                              sizedBoxWT20,
                              Image.asset(
                                'assets/icons/phoneButton.png',
                                scale: 4.5,
                              ),
                            ],
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                            decoration: BoxDecoration(
                                color: blue8ED0,
                                borderRadius: BorderRadius.circular(4)
                            ),
                            child: Text_Widget(text: 'Payment History', fontSize: 14,fontweight: wt400,color: whiteFFFF,),
                          )
                        ],
                      ),

                      sizedBoxHT10,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            children: [
                              Text_Widget(text: 'Customer Status', fontSize: 12,fontweight: wt400,color: black1111,),
                              Text_Widget(text: 'Active', fontSize: 16,fontweight: wt700,color: greenCB00,),
                              sizedBoxHT20,
                              Text_Widget(text: 'Phone Number 1', fontSize: 12,fontweight: wt400,color: grey9B9B,),
                              Text_Widget(text: '+054 839 2339', fontSize: 14,fontweight: wt400,color: black1111,),
                              sizedBoxHT10,
                              Text_Widget(text: 'Phone Number 4', fontSize: 12,fontweight: wt400,color: grey9B9B,),
                              Text_Widget(text: '+054 839 2339', fontSize: 14,fontweight: wt400,color: black1111,),
                              sizedBoxHT10,
                              Text_Widget(text: 'Authority Name', fontSize: 12,fontweight: wt400,color: grey9B9B,),
                              Text_Widget(text: 'Ali Abdullah', fontSize: 14,fontweight: wt400,color: black1111,),
                              sizedBoxHT10,
                              Text_Widget(text: 'Customer ID', fontSize: 12,fontweight: wt400,color: grey9B9B,),
                              Text_Widget(text: '10250', fontSize: 14,fontweight: wt400,color: black1111,),
                              sizedBoxHT10,
                              Text_Widget(text: 'Email', fontSize: 12,fontweight: wt400,color: grey9B9B,),
                              Text_Widget(text: 'customer@gmail.com', fontSize: 14,fontweight: wt400,color: black1111,),
                              sizedBoxHT10,
                              Text_Widget(text: 'Street Name', fontSize: 12,fontweight: wt400,color: grey9B9B,),
                              Text_Widget(text: 'Street Name', fontSize: 14,fontweight: wt400,color: black1111,),
                              sizedBoxHT10,
                              Text_Widget(text: 'Sales Executive', fontSize: 12,fontweight: wt400,color: grey9B9B,),
                              Text_Widget(text: 'Executive Name', fontSize: 14,fontweight: wt400,color: black1111,),
                              sizedBoxHT10,
                              Text_Widget(text: 'Building Number', fontSize: 12,fontweight: wt400,color: grey9B9B,),
                              Text_Widget(text: '80', fontSize: 14,fontweight: wt400,color: black1111,),
                              sizedBoxHT10,
                              Text_Widget(text: 'Previous Supplier', fontSize: 12,fontweight: wt400,color: grey9B9B,),
                              Text_Widget(text: 'Rainbow Water LLC', fontSize: 14,fontweight: wt400,color: black1111,),
                              sizedBoxHT10,

                            ],
                          ),
                          Column(
                            children: [
                              Text_Widget(text: 'Weekly Average Consumption', fontSize: 12,fontweight: wt400,color: grey9B9B,),
                              Text_Widget(text: '14', fontSize: 16,fontweight: wt700,color: blue8ED0,),
                              sizedBoxHT20,
                              Text_Widget(text: 'Phone Number 2', fontSize: 12,fontweight: wt400,color: grey9B9B,),
                              Text_Widget(text: '+054 839 2339', fontSize: 14,fontweight: wt400,color: black1111,),
                              sizedBoxHT10,
                              Text_Widget(text: 'WhatsApp Number', fontSize: 12,fontweight: wt400,color: grey9B9B,),
                              Text_Widget(text: '+054 839 2339', fontSize: 14,fontweight: wt400,color: black1111,),
                              sizedBoxHT10,
                              Text_Widget(text: 'Designation', fontSize: 12,fontweight: wt400,color: grey9B9B,),
                              Text_Widget(text: 'Manager', fontSize: 14,fontweight: wt400,color: black1111,),
                              sizedBoxHT10,
                              Text_Widget(text: 'Service Day', fontSize: 12,fontweight: wt400,color: grey9B9B,),
                              Text_Widget(text: 'Monday', fontSize: 14,fontweight: wt400,color: black1111,),
                              sizedBoxHT10,
                              Text_Widget(text: 'Emirates', fontSize: 12,fontweight: wt400,color: grey9B9B,),
                              Text_Widget(text: 'Dubai', fontSize: 14,fontweight: wt400,color: black1111,),
                              sizedBoxHT10,
                              Text_Widget(text: 'Main Road', fontSize: 12,fontweight: wt400,color: grey9B9B,),
                              Text_Widget(text: 'Main Road', fontSize: 14,fontweight: wt400,color: black1111,),
                              sizedBoxHT10,
                              Text_Widget(text: 'Salesman', fontSize: 12,fontweight: wt400,color: grey9B9B,),
                              Text_Widget(text: 'Salesman Name', fontSize: 14,fontweight: wt400,color: black1111,),
                              sizedBoxHT10,
                              Text_Widget(text: 'Floor', fontSize: 12,fontweight: wt400,color: grey9B9B,),
                              Text_Widget(text: '12', fontSize: 14,fontweight: wt400,color: black1111,),
                              sizedBoxHT10,
                              Text_Widget(text: 'Previous Weekly Consumption', fontSize: 12,fontweight: wt400,color: grey9B9B,),
                              Text_Widget(text: '5', fontSize: 14,fontweight: wt400,color: black1111,),
                              sizedBoxHT10,
                            ],
                          ),
                          Column(
                            children: [
                              Text_Widget(text: 'Customer Price', fontSize: 12,fontweight: wt400,color: grey9B9B,),
                              Text_Widget(text: '4 AED', fontSize: 16,fontweight: wt700,color: blue3F9D,),
                              sizedBoxHT20,
                              Text_Widget(text: 'Phone Number 3', fontSize: 12,fontweight: wt400,color: grey9B9B,),
                              Text_Widget(text: '+054 839 2339', fontSize: 14,fontweight: wt400,color: black1111,),
                              sizedBoxHT10,
                              Text_Widget(text: 'Joined Date', fontSize: 12,fontweight: wt400,color: grey9B9B,),
                              Text_Widget(text: '12-02-2022', fontSize: 14,fontweight: wt400,color: black1111,),
                              sizedBoxHT10,
                              Text_Widget(text: 'Mobile Number', fontSize: 12,fontweight: wt400,color: grey9B9B,),
                              Text_Widget(text: '+971 2-8765432', fontSize: 14,fontweight: wt400,color: black1111,),
                              sizedBoxHT10,
                              Text_Widget(text: 'Next Service Date', fontSize: 12,fontweight: wt400,color: grey9B9B,),
                              Text_Widget(text: '10-12-2024', fontSize: 14,fontweight: wt400,color: black1111,),
                              sizedBoxHT10,
                              Text_Widget(text: 'Location', fontSize: 12,fontweight: wt400,color: grey9B9B,),
                              Text_Widget(text: '12.401370, 75.716531', fontSize: 14,fontweight: wt400,color: blue8ED0,),
                              sizedBoxHT10,
                              Text_Widget(text: 'Landmark', fontSize: 12,fontweight: wt400,color: grey9B9B,),
                              Text_Widget(text: 'Landmark', fontSize: 14,fontweight: wt400,color: black1111,),
                              sizedBoxHT10,
                              Text_Widget(text: 'Building Name', fontSize: 12,fontweight: wt400,color: grey9B9B,),
                              Text_Widget(text: 'Shadhiya STC Building', fontSize: 14,fontweight: wt400,color: black1111,),
                              sizedBoxHT10,
                              Text_Widget(text: 'Room Number', fontSize: 12,fontweight: wt400,color: grey9B9B,),
                              Text_Widget(text: '313', fontSize: 14,fontweight: wt400,color: black1111,),
                              sizedBoxHT10,
                              Text_Widget(text: 'Route', fontSize: 12,fontweight: wt400,color: grey9B9B,),
                              Text_Widget(text: '106', fontSize: 14,fontweight: wt400,color: black1111,),
                              sizedBoxHT10,
                            ],
                          )
                        ],
                      )
                    ],
                  ),

                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
