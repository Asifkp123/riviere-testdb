import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/searchBar_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../controllers/salesManager/salesManagerMainProvider.dart';

class SalesmanAssigned extends StatelessWidget {
  const SalesmanAssigned({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const Appbar_Widget(title: 'Salesman Assigned',),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 15),
          child: Column(
            children: [
              const SearchBar_Widget(label: "Search",textColor: grey9B9B,),
              sizedBoxHT15,
              Consumer<SalesManagerMainProvider>(
                  builder: (context1,sale,child) {
                  return Row(mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.corporate_fare_outlined,
                        color: black0000,
                        size: 14,
                      ),
                      sizedBoxWT5,
                      Text_Widget(text: "Building", fontSize: 12,fontweight: FontWeight.w400,color: grey8181,),
                      sizedBoxWT8,
                      Image.asset(
                        "assets/icons/stacks.png",
                        scale: 4,
                      ),
                      sizedBoxWT5,
                      Text_Widget(text: "Floor", fontSize: 12,fontweight: FontWeight.w400,color: grey8181,),
                      sizedBoxWT8,
                      const Icon(
                        Icons.brightness_1,
                        color: green00CF,
                        size: 14,
                      ),
                      sizedBoxWT5,
                      Text_Widget(text: "New", fontSize: 12,fontweight: FontWeight.w400,color: grey8181,),
                      sizedBoxWT8,
                      Image.asset(
                        "assets/petBottles/dnd.png",
                        scale: 3.5,
                      ),
                      sizedBoxWT5,
                      Text_Widget(text: "DND", fontSize: 12,fontweight: FontWeight.w400,color: grey8181,),

                    ],
                  );
                }
              ),
              sizedBoxHT15,
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 20),
                decoration: BoxDecoration(
                    color: blue3F9D,
                    borderRadius: BorderRadius.circular(15),
                  image: DecorationImage(image: AssetImage("assets/images/bgimgg.png"),fit: BoxFit.fill)

                ),
                child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Image.asset("assets/images/building.png",scale: 5,),
                    Column(
                      children: [
                        Text_Widget(text:'109 A - SHADIYA STC BUILDING',fontSize: 16,fontweight: wt700,color: whiteFFFF,),
                        Row(
                          children: [
                            Image.asset("assets/images/water_bot.png",scale: 5,),
                            sizedBoxWT5,
                            Text_Widget(text:'100',fontSize: 14,fontweight: wt700,color: whiteFFFF,),

                          ],
                        )
                      ],
                    )

                  ],
                ),
              ),
              ///floor
              sizedBoxHT15,
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 8),
                decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(15),

                ),
                child:  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.corporate_fare_outlined,
                          color: blue2C3F,
                          size: 14,
                        ),
                        sizedBoxWT5,
                        Text_Widget(text: "Floor 01", fontSize: 14,fontweight: FontWeight.w500,color: blue2C3F,),


                      ],
                    ),
                    Row(
                      children: [
                        Image.asset(
                          "assets/images/water_bo.png",
                          scale: 3.5,
                        ),
                        sizedBoxWT5,
                        Text_Widget(text: "60", fontSize: 14,fontweight: FontWeight.w500,color: blue2C3F,),


                      ],
                    ),
                  ],
                ),
              ),
              Consumer<SalesManagerMainProvider>(
                  builder: (context1,sale,child) {
                  return ListView.builder(
                    shrinkWrap: true,
                    itemCount: sale.driverAssignments.length,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      var item=sale.driverAssignments[index];
                      return   Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: InkWell(
                          onTap: (){

                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                            decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child:Column(crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Image.asset("assets/images/corporate_fare.png",scale: 4,),
                                    sizedBoxWT5,
                                    const Text_Widget(text: "Demo Building Name", fontSize: 14,fontweight: FontWeight.w500,color: black1111,),
                                  ],
                                ),
                                sizedBoxHT5,
                               CustomerCardWidget(showContactButtons: true,),

                              ],
                            ),

                          ),
                        ),
                      );
                      },
                  );
                }
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 8),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(15),

                ),
                child:  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.corporate_fare_outlined,
                          color: blue2C3F,
                          size: 14,
                        ),
                        sizedBoxWT5,
                        Text_Widget(text: "Floor 02", fontSize: 14,fontweight: FontWeight.w500,color: blue2C3F,),


                      ],
                    ),
                    Row(
                      children: [
                        Image.asset(
                          "assets/images/water_bo.png",
                          scale: 3.5,
                        ),
                        sizedBoxWT5,
                        const Text_Widget(text: "60", fontSize: 14,fontweight: FontWeight.w500,color: blue2C3F,),


                      ],
                    ),
                  ],
                ),
              ),
              sizedBoxHT15,
              ListView.builder(
                shrinkWrap: true,
                itemCount: 2,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return   Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: InkWell(
                      onTap: (){

                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child:Column(crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Image.asset("assets/images/corporate_fare.png",scale: 4,),
                                sizedBoxWT5,
                                Text_Widget(text: "Demo Building Name", fontSize: 14,fontweight: FontWeight.w500,color: black1111,),
                              ],
                            ),
                            sizedBoxHT5,
                           CustomerCardWidget(showContactButtons: true,)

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
    );
  }
}
