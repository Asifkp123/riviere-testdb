import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/searchBar_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';

class SalesmanAssigned extends StatelessWidget {
  const SalesmanAssigned({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(title: 'Phone Orders',),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 15),
          child: Column(
            children: [
              const SearchBar_Widget(label: "Search",textColor: grey9B9B,),
              sizedBoxHT15,
              Row(mainAxisAlignment: MainAxisAlignment.center,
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
              ),
              sizedBoxHT15,
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 28),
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
                            Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 8,vertical: 10),
                                  decoration: BoxDecoration(
                                      color: whiteF9F9,
                                      borderRadius: BorderRadius.only(
                                        topRight: Radius.circular(15),
                                        bottomRight: Radius.circular(15),
                                      )
                                  ),
                                  child: Column(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.symmetric(horizontal: 8,vertical: 8),
                                        decoration: BoxDecoration(
                                            color: blue008E,
                                            borderRadius: BorderRadius.circular(15)
                                        ),
                                        child: Column(
                                          children: [
                                            Text_Widget(text: "Room", fontSize: 14,fontweight: FontWeight.w500,color: blueDBF3,),
                                            Text_Widget(text: "306", fontSize: 20,fontweight: FontWeight.w700,color: whiteFFFF,),
                                          ],
                                        ),


                                      ),
                                      sizedBoxHT5,
                                      Row(
                                        children: [
                                          Image.asset("assets/petBottles/bttle.png",scale: 4,),
                                          Text_Widget(text: "15", fontSize: 16,fontweight: FontWeight.w600,color: blue2C3F,),

                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                sizedBoxWT5,
                                Expanded(
                                  child: Column(
                                    children: [
                                      Container(
                                        // width: width / 1.44,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(12),
                                          color: const Color.fromARGB(125, 244, 244, 245),
                                        ),
                                        padding:
                                        const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text_Widget(
                                                text: 'Muhammed Muflih Ibn Saidalavi',
                                                color: black0000,
                                                fontweight: wt500,
                                                fontSize: font13),
                                            sizedBoxHT5,
                                            Row(
                                              children: [
                                                Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Text_Widget(
                                                      text: '055 7483347 ',
                                                      fontSize: font13,
                                                      color: grey5A5A,
                                                    ),
                                                    Text_Widget(
                                                      text: 'J14602',
                                                      fontSize: font13,
                                                      color: grey5A5A,
                                                    ),
                                                  ],
                                                ),
                                                Expanded(
                                                  child: Row(
                                                    mainAxisAlignment: MainAxisAlignment.end,
                                                    children: [
                                                      InkWell(
                                                        onTap: () {
                                                          print('map Button clicked');
                                                        },
                                                        child: Image.asset(
                                                          'assets/mapButton.png',
                                                          scale: 2.9,
                                                        ),
                                                      ),
                                                      sizedBoxWT10,
                                                      InkWell(
                                                        onTap: () {
                                                          print('whatapp Button clicked');
                                                        },
                                                        child: Image.asset(
                                                          'assets/whatsAppButton.png',
                                                          scale: 2.9,
                                                        ),
                                                      ),
                                                      sizedBoxWT10,
                                                      InkWell(
                                                        onTap: () {
                                                          print('call Button clicked');
                                                        },
                                                        child: Image.asset(
                                                          'assets/callButton.png',
                                                          scale: 2.9,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        height: 13,
                                      ),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              Container(
                                                padding: const EdgeInsets.symmetric(
                                                    vertical: 5, horizontal: 6),
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(42),
                                                  color: whiteFFFF,
                                                ),
                                                child: Row(
                                                  children: [
                                                    const Icon(
                                                      Icons.corporate_fare_outlined,
                                                      color: black0000,
                                                      size: 14,
                                                    ),
                                                    const SizedBox(
                                                      width: 2,
                                                    ),
                                                    Text_Widget(
                                                      text: '1025',
                                                      fontSize: font14,
                                                      fontweight: wt500,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              SizedBox(
                                                width: 5,
                                              ),
                                              Container(
                                                padding: const EdgeInsets.symmetric(
                                                    vertical: 5, horizontal: 8),
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(42),
                                                  color: whiteFFFF,
                                                ),
                                                child: Row(
                                                  children: [
                                                    Image.asset(
                                                      "assets/icons/stacks.png",
                                                      scale: 4,
                                                    ),
                                                    const SizedBox(
                                                      width: 2,
                                                    ),
                                                    Text_Widget(
                                                      text: '5',
                                                      fontSize: font14,
                                                      fontweight: wt500,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              sizedBoxWT8,
                                              Image.asset("assets/images/img1111.png",scale: 3,)

                                            ],
                                          ),
                                          Icon(Icons.arrow_forward_ios_rounded,color: blue2C3F,size: 15,)

                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              ],
                            )

                          ],
                        ),

                      ),
                    ),
                  );
                  },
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
                        Text_Widget(text: "60", fontSize: 14,fontweight: FontWeight.w500,color: blue2C3F,),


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
                            Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 8,vertical: 10),
                                  decoration: BoxDecoration(
                                      color: whiteF9F9,
                                      borderRadius: BorderRadius.only(
                                        topRight: Radius.circular(15),
                                        bottomRight: Radius.circular(15),
                                      )
                                  ),
                                  child: Column(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.symmetric(horizontal: 8,vertical: 8),
                                        decoration: BoxDecoration(
                                            color: blue008E,
                                            borderRadius: BorderRadius.circular(15)
                                        ),
                                        child: Column(
                                          children: [
                                            Text_Widget(text: "Room", fontSize: 14,fontweight: FontWeight.w500,color: blueDBF3,),
                                            Text_Widget(text: "306", fontSize: 20,fontweight: FontWeight.w700,color: whiteFFFF,),
                                          ],
                                        ),


                                      ),
                                      sizedBoxHT5,
                                      Row(
                                        children: [
                                          Image.asset("assets/petBottles/bttle.png",scale: 4,),
                                          Text_Widget(text: "15", fontSize: 16,fontweight: FontWeight.w600,color: blue2C3F,),

                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                sizedBoxWT5,
                                Expanded(
                                  child: Column(
                                    children: [
                                      Container(
                                        // width: width / 1.44,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(12),
                                          color: const Color.fromARGB(125, 244, 244, 245),
                                        ),
                                        padding:
                                        const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text_Widget(
                                                text: 'Muhammed Muflih Ibn Saidalavi',
                                                color: black0000,
                                                fontweight: wt500,
                                                fontSize: font13),
                                            sizedBoxHT5,
                                            Row(
                                              children: [
                                                Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Text_Widget(
                                                      text: '055 7483347 ',
                                                      fontSize: font13,
                                                      color: grey5A5A,
                                                    ),
                                                    Text_Widget(
                                                      text: 'J14602',
                                                      fontSize: font13,
                                                      color: grey5A5A,
                                                    ),
                                                  ],
                                                ),
                                                Expanded(
                                                  child: Row(
                                                    mainAxisAlignment: MainAxisAlignment.end,
                                                    children: [
                                                      InkWell(
                                                        onTap: () {
                                                          print('map Button clicked');
                                                        },
                                                        child: Image.asset(
                                                          'assets/mapButton.png',
                                                          scale: 2.9,
                                                        ),
                                                      ),
                                                      sizedBoxWT10,
                                                      InkWell(
                                                        onTap: () {
                                                          print('whatapp Button clicked');
                                                        },
                                                        child: Image.asset(
                                                          'assets/whatsAppButton.png',
                                                          scale: 2.9,
                                                        ),
                                                      ),
                                                      sizedBoxWT10,
                                                      InkWell(
                                                        onTap: () {
                                                          print('call Button clicked');
                                                        },
                                                        child: Image.asset(
                                                          'assets/callButton.png',
                                                          scale: 2.9,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        height: 13,
                                      ),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              Container(
                                                padding: const EdgeInsets.symmetric(
                                                    vertical: 5, horizontal: 6),
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(42),
                                                  color: whiteFFFF,
                                                ),
                                                child: Row(
                                                  children: [
                                                    const Icon(
                                                      Icons.corporate_fare_outlined,
                                                      color: black0000,
                                                      size: 14,
                                                    ),
                                                    const SizedBox(
                                                      width: 2,
                                                    ),
                                                    Text_Widget(
                                                      text: '1025',
                                                      fontSize: font14,
                                                      fontweight: wt500,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              SizedBox(
                                                width: 5,
                                              ),
                                              Container(
                                                padding: const EdgeInsets.symmetric(
                                                    vertical: 5, horizontal: 8),
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(42),
                                                  color: whiteFFFF,
                                                ),
                                                child: Row(
                                                  children: [
                                                    Image.asset(
                                                      "assets/icons/stacks.png",
                                                      scale: 4,
                                                    ),
                                                    const SizedBox(
                                                      width: 2,
                                                    ),
                                                    Text_Widget(
                                                      text: '5',
                                                      fontSize: font14,
                                                      fontweight: wt500,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              sizedBoxWT8,
                                              Image.asset("assets/images/img1111.png",scale: 3,)

                                            ],
                                          ),
                                          Icon(Icons.arrow_forward_ios_rounded,color: blue2C3F,size: 15,)
                                        ],
                                      )
                                    ],
                                  ),
                                ),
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
    );
  }
}
