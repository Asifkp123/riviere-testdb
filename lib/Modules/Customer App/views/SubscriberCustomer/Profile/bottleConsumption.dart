import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../../Widgets/AlertBoxes/orderCancel_customerApp.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/containerWidgets/Cancelled_delivered_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
class bottleConsumption extends StatelessWidget {
  const bottleConsumption({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,

      body: SafeArea(
        child: Column(
          children: [
            AppBar(
              scrolledUnderElevation: 0,
              leading: IconButton(
                onPressed: () {
                  back(context);
                },
                icon: Icon(
                  Icons.arrow_back_ios,
                  size: 18,
                ),
              ),
              centerTitle: true,
              title: Text(
                'Bottles Consumption',
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontWeight: wt500,
                  fontSize: width / 22.83,
                ),
              ),
              backgroundColor:Colors.grey.withOpacity(0.10),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Column(
                    children: [
                      sizedBoxHT20,
                      Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16,vertical: 20
                          ),
                          decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(12)),
                          child:Column(
                            children: [
                              Row(
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                        text: "Phone Order",
                                        fontSize: font14,
                                        fontweight: wt600,
                                        color: black1111,
                                      ),
                                      sizedBoxHT3,
                                      Text_Widget(text: " Five Gallon Bottle   1", fontSize: font12,fontweight: wt400,color: black1111,),


                                      sizedBoxHT3,
                                      Text_Widget(
                                        text: " 26-12-2024  03:04 PM",
                                        fontSize: font10,
                                        fontweight: wt500,
                                        color: grey9B9B,
                                      ),

                                    ],
                                  ),
                                  Spacer(),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Container(
                                        padding: EdgeInsets.symmetric(horizontal: 13,vertical: 6),
                                        decoration: BoxDecoration(
                                          color: orange9500.withAlpha(25),
                                          borderRadius: BorderRadius.circular(18),
                                        ),
                                        child: Text_Widget(text: "Pending", fontSize: font12,fontweight: wt600,color: orange9500,),
                                      ),

                                      sizedBoxHT5,
                                      Text_Widget(text: "6.5 AED", fontSize: font12,fontweight: wt600,color: black1111,),
                                      sizedBoxHT3,
                                      Text_Widget(text: "Delivery Time  03:04 PM", fontSize: font10,fontweight: FontWeight.w500,color: grey9B9B,)
                                    ],
                                  )


                                ],
                              ),
                              sizedBoxHT20,
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 7
                                    ),
                                    decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      borderRadius: BorderRadius.circular(17),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.08), // Light shadow
                                          offset: const Offset(0, 2),            // Shadow position (x,y)
                                          blurRadius: 4,                         // Blur effect
                                          spreadRadius: 0,                       // Spread effect
                                        ),
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.04), // Lighter shadow for depth
                                          offset: const Offset(0, 4),            // Slightly lower shadow
                                          blurRadius: 8,                         // More blur for depth
                                          spreadRadius: 2,                       // Slight spread for softer look
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      children: [
                                        Image.asset("assets/calendar_clock.png",scale: 4,),
                                        sizedBoxWT5,
                                        Text_Widget(text: "Reschedule", fontSize: font14,fontweight: wt500,color: blue3F9D,)
                                      ],
                                    ),
                                  ),
                                  sizedBoxWT8,
                                  InkWell(
                                    onTap: (){
                                      showDialog(
                                        context: context,
                                        builder: (BuildContext context) {
                                          // return AlertBox_ProcessCompleted();
                                          return orderCancel_customerApp();
                                        },
                                      );
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 7
                                      ),
                                      decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        borderRadius: BorderRadius.circular(17),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(0.08), // Light shadow
                                            offset: const Offset(0, 2),            // Shadow position (x,y)
                                            blurRadius: 4,                         // Blur effect
                                            spreadRadius: 0,                       // Spread effect
                                          ),
                                          BoxShadow(
                                            color: Colors.black.withOpacity(0.04), // Lighter shadow for depth
                                            offset: const Offset(0, 4),            // Slightly lower shadow
                                            blurRadius: 8,                         // More blur for depth
                                            spreadRadius: 2,                       // Slight spread for softer look
                                          ),
                                        ],
                                      ),
                                      child: Row(
                                        children: [
                                          Icon(Icons.cancel,color: red3B30,size: 20,),
                                          sizedBoxWT5,
                                          Text_Widget(text: "Cancel Order", fontSize: font14,fontweight: wt500,color: red3B30,)
                                        ],
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ],
                          )
                      ),
                      sizedBoxHT18,
                      ListView.builder(
                        shrinkWrap: true,
                        itemCount: 5,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          final routeName = 'Five Gallon Bottle ${2+ index}';
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: InkWell(
                              onTap: () {
                                // Navigator.push(
                                //     context,
                                //     MaterialPageRoute(
                                //         builder: (context) =>RouteScreenStoreManager(routeName: routeName)));
                              },
                              child: Container(

                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,vertical: 20
                                ),
                                decoration: BoxDecoration(
                                    color: whiteFFFF,
                                    borderRadius: BorderRadius.circular(12)),
                                child: Row(
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text_Widget(
                                          text: routeName,
                                          fontSize: font14,
                                          fontweight: wt600,
                                        ),
                                        sizedBoxHT3,
                                        Text_Widget(
                                          text: " 26-12-2024  03:04 PM",
                                          fontSize: font10,
                                          fontweight: wt500,
                                          color: grey9B9B,
                                        ),

                                      ],
                                    ),
                                    Spacer(),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.end,
                                      children: [
                                        cancelled_Delivered_Widget(status: 'Delivered',),
                                        sizedBoxHT5,
                                        Text_Widget(text: "6.5 AED", fontSize: font12,fontweight: wt600,color: black1111,),
                                        sizedBoxHT3,
                                        Text_Widget(text: "Delivery Time  03:04 PM", fontSize: font10,fontweight: FontWeight.w500,color: grey9B9B,)
                                      ],
                                    )


                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      )
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
