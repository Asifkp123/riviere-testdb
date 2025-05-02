import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';

class InHandProductForSalesman extends StatelessWidget {
  const InHandProductForSalesman({super.key});
  @override
  Widget build(BuildContext context) {
   return Scaffold(
     backgroundColor: whiteF4F4,
     appBar: Appbar_Widget(
       title: 'In Hand Products',
       onBackPressed: () {
         Navigator.pop(context);
       },
     ),
     body: const Padding(
       padding: EdgeInsets.symmetric(horizontal: 10,vertical: 14),
       child: SingleChildScrollView(
         child: Column(
           children: [

             InhandProductsPageSalesMen(),
         
           ],
         ),
       ),
     ),
   );
  }
}


class InhandProductsPageSalesMen extends StatelessWidget {
  const InhandProductsPageSalesMen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Column(
      children: [

        Stack(
          children: [
           Column(
              // crossAxisAlignment: CrossAxisAlignment.center,
              // mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  children: [
                    sizedBoxHT10,
                    //1st Row
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 12,horizontal: 5),
                        decoration: BoxDecoration(
                            color: Color(0xffFAFAFA),
                            borderRadius: BorderRadius.circular(15)),
                        child: Row(
                          children: [
                            Padding(
                              padding:  EdgeInsets.only(top: 15),
                              child: Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(color: Colors.grey.withOpacity(0.23), width: 1),
                                ),
                                child: CircleAvatar(
                                  backgroundColor: whiteFFFF,
                                  radius: 34,
                                  child: Image.asset(
                                    "assets/Bottle.png",
                                    scale: 4,
                                  ),
                                ),
                              ),
                            ),
                            Column(
                              children: [
                                Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        SizedBox(width: width/5.34,),
                                        Text_Widget(
                                          text: "Issued",
                                          fontSize: 10.62,
                                          color: black5454,
                                          fontweight: wt500,
                                        ),
                                        SizedBox(width: width/34.34,),
                                        Text_Widget(
                                          text: "Return",
                                          fontSize: 10.62,
                                          color: black5454,
                                          fontweight: wt500,
                                        ),
                                        SizedBox(width: width/22.34,),
                                        Text_Widget(
                                          text: "Net",
                                          fontSize: 10.62,
                                          color: black5454,
                                          fontweight: wt500,
                                        )
                                      ],
                                    ),
                                    sizedBoxHT5,
                                    Row(
                                      children: [
                                        SizedBox(width: width/29.45,),
                                        Text_Widget(
                                          text: "Deposit",
                                          fontSize: 12.75,
                                          color: Color(0xff545454),
                                          fontweight: wt400,
                                        ),
                                        SizedBox(width: width/32.45,),
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 14),
                                          height: 22,
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(5),
                                              border: Border.all(color: CupertinoColors.inactiveGray.withOpacity(0.56),width: 0.45)
                                          ),
                                          child: Center(
                                            child: Text_Widget(
                                              text: "5",
                                              fontSize: 12.75,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            ),
                                          ),
                                        ),
                                        sizedBoxWT10,
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 14),
                                          height: 22,
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(5),
                                              border: Border.all(color: CupertinoColors.inactiveGray.withOpacity(0.56),width: 0.45)
                                          ),
                                          child: Center(
                                            child: Text_Widget(
                                              text: "0",
                                              fontSize: 12.75,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            ),
                                          ),
                                        ),
                                        sizedBoxWT10,
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 14),
                                          height: 22,
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(5),
                                              border: Border.all(color: CupertinoColors.inactiveGray.withOpacity(0.56),width: 0.45)
                                          ),
                                          child: Center(
                                            child: Text_Widget(
                                              text: "5",
                                              fontSize: 12.75,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT3,

                                    Row(
                                      children: [
                                        SizedBox(width: width/29.45,),
                                        Text_Widget(
                                          text: "Facility",
                                          fontSize: 12.75,
                                          color: Color(0xff545454),
                                          fontweight: wt400,
                                        ),
                                        SizedBox(width: width/25.45,),
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 14),
                                          height: 22,
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(5),
                                              border: Border.all(color: CupertinoColors.inactiveGray.withOpacity(0.56),width: 0.45)
                                          ),
                                          child: Center(
                                            child: Text_Widget(
                                              text: "0",
                                              fontSize: 12.75,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            ),
                                          ),
                                        ),
                                        sizedBoxWT10,
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 14),
                                          height: 22,
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(5),
                                              border: Border.all(color: CupertinoColors.inactiveGray.withOpacity(0.56),width: 0.45)
                                          ),
                                          child: Center(
                                            child: Text_Widget(
                                              text: "0",
                                              fontSize: 12.75,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            ),
                                          ),
                                        ),
                                        sizedBoxWT10,
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 14),
                                          height: 22,
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(5),
                                              border: Border.all(color: CupertinoColors.inactiveGray.withOpacity(0.56),width: 0.45)
                                          ),
                                          child: Center(
                                            child: Text_Widget(
                                              text: "0",
                                              fontSize: 12.75,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Expanded(
                              child: Column(
                                children: [
                                  // sizedBoxHT10,
                                  Text_Widget(
                                    text: "Total",
                                    fontSize: 10.62,
                                    color: black5454,
                                    fontweight: wt500,
                                  ),
                                  sizedBoxHT5,
                                  Text_Widget(
                                    text: "32.5",
                                    fontSize: font17,
                                    color: blue3F9D,
                                    fontweight: wt600,
                                  ),  Text_Widget(
                                    text: "AED",
                                    fontSize: 10,
                                    color: blue3F9D,
                                    fontweight: wt600,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),


                  ],
                ),
              ],
            ),
            Positioned(
              left: 23,
              child: Container(
                height: 35,
                width:145 ,
                // width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Center(
                  child: Container(
                    height: 25,
                    width: 135,
                    decoration: BoxDecoration(
                      color: blueF3FF,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text_Widget(
                        text: "Five Gallon Bottle",
                        fontSize: font11,
                        fontweight: wt600,
                        color: black1111,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),

        //Mini Water Dispenser
        sizedBoxHT5,
        Stack(
          children: [
           Column(
              // crossAxisAlignment: CrossAxisAlignment.center,
              // mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  children: [
                    sizedBoxHT10,
                    //1st Row
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 12,horizontal: 5),
                        decoration: BoxDecoration(
                            color: Color(0xffFAFAFA),
                            borderRadius: BorderRadius.circular(15)),
                        child: Row(
                          children: [
                            Padding(
                              padding:  EdgeInsets.only(top: 15),
                              child: Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(color: Colors.grey.withOpacity(0.23), width: 1),
                                ),
                                child: CircleAvatar(
                                  backgroundColor: whiteFFFF,
                                  radius: 34,
                                  child: Image.asset(
                                    "assets/icons/miniwaterdispenser.png",
                                    scale: 3,
                                  ),
                                ),
                              ),
                            ),
                            Column(
                              children: [
                                Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        SizedBox(width: width/5.34,),
                                        Text_Widget(
                                          text: "Issued",
                                          fontSize: 10.62,
                                          color: black5454,
                                          fontweight: wt500,
                                        ),
                                        SizedBox(width: width/34.34,),
                                        Text_Widget(
                                          text: "Return",
                                          fontSize: 10.62,
                                          color: black5454,
                                          fontweight: wt500,
                                        ),
                                        SizedBox(width: width/22.34,),
                                        Text_Widget(
                                          text: "Net",
                                          fontSize: 10.62,
                                          color: black5454,
                                          fontweight: wt500,
                                        )
                                      ],
                                    ),
                                    sizedBoxHT5,
                                    Row(
                                      children: [
                                        SizedBox(width: width/29.45,),
                                        Text_Widget(
                                          text: "Facility",
                                          fontSize: 12.75,
                                          color: Color(0xff545454),
                                          fontweight: wt400,
                                        ),
                                        SizedBox(width: width/32.45,),
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 14),
                                          height: 22,
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(5),
                                              border: Border.all(color: CupertinoColors.inactiveGray.withOpacity(0.56),width: 0.45)
                                          ),
                                          child: Center(
                                            child: Text_Widget(
                                              text: "0",
                                              fontSize: 12.75,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            ),
                                          ),
                                        ),
                                        sizedBoxWT10,
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 14),
                                          height: 22,
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(5),
                                              border: Border.all(color: CupertinoColors.inactiveGray.withOpacity(0.56),width: 0.45)
                                          ),
                                          child: Center(
                                            child: Text_Widget(
                                              text: "0",
                                              fontSize: 12.75,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            ),
                                          ),
                                        ),
                                        sizedBoxWT10,
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 14),
                                          height: 22,
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(5),
                                              border: Border.all(color: CupertinoColors.inactiveGray.withOpacity(0.56),width: 0.45)
                                          ),
                                          child: Center(
                                            child: Text_Widget(
                                              text: "0",
                                              fontSize: 12.75,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT3,

                                    Row(
                                      children: [
                                        SizedBox(width: width/29.45,),
                                        Text_Widget(
                                          text: "Sale",
                                          fontSize: 12.75,
                                          color: Color(0xff545454),
                                          fontweight: wt400,
                                        ),
                                        SizedBox(width: width/13.45,),
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 14),
                                          height: 22,
                                          width: 37,
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(5),
                                              border: Border.all(color: CupertinoColors.inactiveGray.withOpacity(0.56),width: 0.45)
                                          ),
                                          child: Center(
                                            child: Text_Widget(
                                              text: "1",
                                              fontSize: 12.75,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            ),
                                          ),
                                        ),
                                        sizedBoxWT10,
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 14),
                                          height: 22,
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(5),
                                              border: Border.all(color: CupertinoColors.inactiveGray.withOpacity(0.56),width: 0.45)
                                          ),
                                          child: Center(
                                            child: Text_Widget(
                                              text: "0",
                                              fontSize: 12.75,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            ),
                                          ),
                                        ),
                                        sizedBoxWT10,
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 14),
                                          height: 22,
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(5),
                                              border: Border.all(color: CupertinoColors.inactiveGray.withOpacity(0.56),width: 0.45)
                                          ),
                                          child: Center(
                                            child: Text_Widget(
                                              text: "0",
                                              fontSize: 12.75,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Expanded(
                              child: Column(
                                children: [
                                  // sizedBoxHT10,
                                  Text_Widget(
                                    text: "Total",
                                    fontSize: 10.62,
                                    color: black5454,
                                    fontweight: wt500,
                                  ),
                                  sizedBoxHT5,
                                  Text_Widget(
                                    text: "30",
                                    fontSize: font17,
                                    color: blue3F9D,
                                    fontweight: wt600,
                                  ),  Text_Widget(
                                    text: "AED",
                                    fontSize: 10,
                                    color: blue3F9D,
                                    fontweight: wt600,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),


                  ],
                ),
              ],
            ),
            Positioned(
              left: 23,
              child: Container(
                height: 35,
                width:150 ,
                // width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Center(
                  child: Container(
                    height: 25,
                    width: 139,
                    decoration: BoxDecoration(
                      color: blueF3FF,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text_Widget(
                        text: "Mini Water Dispenser",
                        fontSize: font11,
                        fontweight: wt600,
                        color: black1111,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),

        sizedBoxHT5,
        //Hot & Cool Dispenser
        Stack(
          children: [
            Column(
              // crossAxisAlignment: CrossAxisAlignment.center,
              // mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  children: [
                    sizedBoxHT10,
                    //1st Row
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 12,horizontal: 5),
                        decoration: BoxDecoration(
                            color: Color(0xffFAFAFA),
                            borderRadius: BorderRadius.circular(15)),
                        child: Row(
                          children: [
                            Padding(
                              padding:  EdgeInsets.only(top: 15),
                              child: Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(color: Colors.grey.withOpacity(0.23), width: 1),
                                ),
                                child: CircleAvatar(
                                  backgroundColor: whiteFFFF,
                                  radius: 34,
                                  child: Image.asset(
                                    "assets/hot_and_cool_dispenser.png",
                                    scale: 3,
                                  ),
                                ),
                              ),
                            ),
                            Column(
                              children: [
                                Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        SizedBox(width: width/5.34,),
                                        Text_Widget(
                                          text: "Issued",
                                          fontSize: 10.62,
                                          color: black5454,
                                          fontweight: wt500,
                                        ),
                                        SizedBox(width: width/34.34,),
                                        Text_Widget(
                                          text: "Return",
                                          fontSize: 10.62,
                                          color: black5454,
                                          fontweight: wt500,
                                        ),
                                        SizedBox(width: width/22.34,),
                                        Text_Widget(
                                          text: "Net",
                                          fontSize: 10.62,
                                          color: black5454,
                                          fontweight: wt500,
                                        )
                                      ],
                                    ),
                                    sizedBoxHT5,
                                    Row(
                                      children: [
                                        SizedBox(width: width/29.45,),
                                        Text_Widget(
                                          text: "Facility",
                                          fontSize: 12.75,
                                          color: Color(0xff545454),
                                          fontweight: wt400,
                                        ),
                                        SizedBox(width: width/32.45,),
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 14),
                                          height: 22,
                                          width: 37,
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(5),
                                              border: Border.all(color: CupertinoColors.inactiveGray.withOpacity(0.56),width: 0.45)
                                          ),
                                          child: Center(
                                            child: Text_Widget(
                                              text: "1",
                                              fontSize: 12.75,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            ),
                                          ),
                                        ),
                                        sizedBoxWT10,
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 14),
                                          height: 22,
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(5),
                                              border: Border.all(color: CupertinoColors.inactiveGray.withOpacity(0.56),width: 0.45)
                                          ),
                                          child: Center(
                                            child: Text_Widget(
                                              text: "0",
                                              fontSize: 12.75,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            ),
                                          ),
                                        ),
                                        sizedBoxWT10,
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 14),
                                          height: 22,
                                          width: 37,
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(5),
                                              border: Border.all(color: CupertinoColors.inactiveGray.withOpacity(0.56),width: 0.45)
                                          ),
                                          child: Center(
                                            child: Text_Widget(
                                              text: "1",
                                              fontSize: 12.75,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT3,

                                    Row(
                                      children: [
                                        SizedBox(width: width/29.45,),
                                        Text_Widget(
                                          text: "Sale",
                                          fontSize: 12.75,
                                          color: Color(0xff545454),
                                          fontweight: wt400,
                                        ),
                                        SizedBox(width: width/13.45,),
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 14),
                                          height: 22,
                                          // width: 37,
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(5),
                                              border: Border.all(color: CupertinoColors.inactiveGray.withOpacity(0.56),width: 0.45)
                                          ),
                                          child: Center(
                                            child: Text_Widget(
                                              text: "0",
                                              fontSize: 12.75,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            ),
                                          ),
                                        ),
                                        sizedBoxWT10,
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 14),
                                          height: 22,
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(5),
                                              border: Border.all(color: CupertinoColors.inactiveGray.withOpacity(0.56),width: 0.45)
                                          ),
                                          child: Center(
                                            child: Text_Widget(
                                              text: "0",
                                              fontSize: 12.75,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            ),
                                          ),
                                        ),
                                        sizedBoxWT10,
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 14),
                                          height: 22,
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(5),
                                              border: Border.all(color: CupertinoColors.inactiveGray.withOpacity(0.56),width: 0.45)
                                          ),
                                          child: Center(
                                            child: Text_Widget(
                                              text: "0",
                                              fontSize: 12.75,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Expanded(
                              child: Column(
                                children: [
                                  // sizedBoxHT10,
                                  Text_Widget(
                                    text: "Total",
                                    fontSize: 10.62,
                                    color: black5454,
                                    fontweight: wt500,
                                  ),
                                  sizedBoxHT5,
                                  Text_Widget(
                                    text: "000",
                                    fontSize: font17,
                                    color: blue3F9D,
                                    fontweight: wt600,
                                  ),  Text_Widget(
                                    text: "AED",
                                    fontSize: 10,
                                    color: blue3F9D,
                                    fontweight: wt600,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),


                  ],
                ),
              ],
            ),
            Positioned(
              left: 23,
              child: Container(
                height: 35,
                width:150 ,
                // width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Center(
                  child: Container(
                    height: 25,
                    width: 139,
                    decoration: BoxDecoration(
                      color: blueF3FF,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text_Widget(
                        text: "Hot & Cool Dispenser ",
                        fontSize: font11,
                        fontweight: wt600,
                        color: black1111,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),

        //Manual Pumb Rak
        sizedBoxHT5,
        Stack(
          children: [
            Column(
              // crossAxisAlignment: CrossAxisAlignment.center,
              // mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  children: [
                    sizedBoxHT10,
                    //1st Row
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 12,horizontal: 5),
                        decoration: BoxDecoration(
                            color: Color(0xffFAFAFA),
                            borderRadius: BorderRadius.circular(15)),
                        child: Row(
                          children: [
                            Padding(
                              padding:  EdgeInsets.only(top: 15),
                              child: Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(color: Colors.grey.withOpacity(0.23), width: 1),
                                ),
                                child: CircleAvatar(
                                  backgroundColor: whiteFFFF,
                                  radius: 34,
                                  child: Image.asset(
                                    "assets/manual pump.png",
                                    scale: 3,
                                  ),
                                ),
                              ),
                            ),
                            Column(
                              children: [
                                Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        SizedBox(width: width/5.34,),
                                        Text_Widget(
                                          text: "Issued",
                                          fontSize: 10.62,
                                          color: black5454,
                                          fontweight: wt500,
                                        ),
                                        SizedBox(width: width/34.34,),
                                        Text_Widget(
                                          text: "Return",
                                          fontSize: 10.62,
                                          color: black5454,
                                          fontweight: wt500,
                                        ),
                                        SizedBox(width: width/22.34,),
                                        Text_Widget(
                                          text: "Net",
                                          fontSize: 10.62,
                                          color: black5454,
                                          fontweight: wt500,
                                        )
                                      ],
                                    ),
                                    sizedBoxHT5,
                                    Row(
                                      children: [
                                        SizedBox(width: width/29.45,),
                                        Text_Widget(
                                          text: "Facility",
                                          fontSize: 12.75,
                                          color: Color(0xff545454),
                                          fontweight: wt400,
                                        ),
                                        SizedBox(width: width/32.45,),
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 14),
                                          height: 22,
                                          width: 37,
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(5),
                                              border: Border.all(color: CupertinoColors.inactiveGray.withOpacity(0.56),width: 0.45)
                                          ),
                                          child: Center(
                                            child: Text_Widget(
                                              text: "1",
                                              fontSize: 12.75,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            ),
                                          ),
                                        ),
                                        sizedBoxWT10,
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 14),
                                          height: 22,
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(5),
                                              border: Border.all(color: CupertinoColors.inactiveGray.withOpacity(0.56),width: 0.45)
                                          ),
                                          child: Center(
                                            child: Text_Widget(
                                              text: "0",
                                              fontSize: 12.75,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            ),
                                          ),
                                        ),
                                        sizedBoxWT10,
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 14),
                                          height: 22,
                                          width: 37,
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(5),
                                              border: Border.all(color: CupertinoColors.inactiveGray.withOpacity(0.56),width: 0.45)
                                          ),
                                          child: Center(
                                            child: Text_Widget(
                                              text: "1",
                                              fontSize: 12.75,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT3,

                                    Row(
                                      children: [
                                        SizedBox(width: width/29.45,),
                                        Text_Widget(
                                          text: "Sale",
                                          fontSize: 12.75,
                                          color: Color(0xff545454),
                                          fontweight: wt400,
                                        ),
                                        SizedBox(width: width/13.45,),
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 14),
                                          height: 22,
                                          // width: 37,
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(5),
                                              border: Border.all(color: CupertinoColors.inactiveGray.withOpacity(0.56),width: 0.45)
                                          ),
                                          child: Center(
                                            child: Text_Widget(
                                              text: "0",
                                              fontSize: 12.75,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            ),
                                          ),
                                        ),
                                        sizedBoxWT10,
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 14),
                                          height: 22,
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(5),
                                              border: Border.all(color: CupertinoColors.inactiveGray.withOpacity(0.56),width: 0.45)
                                          ),
                                          child: Center(
                                            child: Text_Widget(
                                              text: "0",
                                              fontSize: 12.75,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            ),
                                          ),
                                        ),
                                        sizedBoxWT10,
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 14),
                                          height: 22,
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(5),
                                              border: Border.all(color: CupertinoColors.inactiveGray.withOpacity(0.56),width: 0.45)
                                          ),
                                          child: Center(
                                            child: Text_Widget(
                                              text: "0",
                                              fontSize: 12.75,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Expanded(
                              child: Column(
                                children: [
                                  // sizedBoxHT10,
                                  Text_Widget(
                                    text: "Total",
                                    fontSize: 10.62,
                                    color: black5454,
                                    fontweight: wt500,
                                  ),
                                  sizedBoxHT5,
                                  Text_Widget(
                                    text: "000",
                                    fontSize: font17,
                                    color: blue3F9D,
                                    fontweight: wt600,
                                  ),  Text_Widget(
                                    text: "AED",
                                    fontSize: 10,
                                    color: blue3F9D,
                                    fontweight: wt600,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                  ],
                ),
              ],
            ),
            Positioned(
              left: 23,
              // top: 1,
              child: Container(
                height: 35,
                width:120 ,
                // width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Center(
                  child: Container(
                    height: 25,
                    width: 106,
                    decoration: BoxDecoration(
                      color: blueF3FF,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text_Widget(
                        text: "Manual Pump",
                        fontSize: font11,
                        fontweight: wt600,
                        color: black1111,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),


        //Bottle Rak
        sizedBoxHT5,
        Stack(
          children: [
            Column(
              // crossAxisAlignment: CrossAxisAlignment.center,
              // mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  children: [
                    sizedBoxHT10,
                    //1st Row
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 12,horizontal: 5),
                        decoration: BoxDecoration(
                            color: Color(0xffFAFAFA),
                            borderRadius: BorderRadius.circular(15)),
                        child: Row(
                          children: [
                            Padding(
                              padding:  EdgeInsets.only(top: 15),
                              child: Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(color: Colors.grey.withOpacity(0.23), width: 1),
                                ),
                                child: CircleAvatar(
                                  backgroundColor: whiteFFFF,
                                  radius: 34,
                                  child: Image.asset(
                                    "assets/bottleRak.png",
                                    scale: 3,
                                  ),
                                ),
                              ),
                            ),
                            Column(
                              children: [
                                Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        SizedBox(width: width/5.34,),
                                        Text_Widget(
                                          text: "Issued",
                                          fontSize: 10.62,
                                          color: black5454,
                                          fontweight: wt500,
                                        ),
                                        SizedBox(width: width/34.34,),
                                        Text_Widget(
                                          text: "Return",
                                          fontSize: 10.62,
                                          color: black5454,
                                          fontweight: wt500,
                                        ),
                                        SizedBox(width: width/22.34,),
                                        Text_Widget(
                                          text: "Net",
                                          fontSize: 10.62,
                                          color: black5454,
                                          fontweight: wt500,
                                        )
                                      ],
                                    ),
                                    sizedBoxHT5,
                                    Row(
                                      children: [
                                        SizedBox(width: width/29.45,),
                                        Text_Widget(
                                          text: "Facility",
                                          fontSize: 12.75,
                                          color: Color(0xff545454),
                                          fontweight: wt400,
                                        ),
                                        SizedBox(width: width/25.45,),
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 14),
                                          height: 22,
                                          width: 37,
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(5),
                                              border: Border.all(color: CupertinoColors.inactiveGray.withOpacity(0.56),width: 0.45)
                                          ),
                                          child: Center(
                                            child: Text_Widget(
                                              text: "1",
                                              fontSize: 12.75,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            ),
                                          ),
                                        ),
                                        sizedBoxWT10,
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 14),
                                          height: 22,
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(5),
                                              border: Border.all(color: CupertinoColors.inactiveGray.withOpacity(0.56),width: 0.45)
                                          ),
                                          child: Center(
                                            child: Text_Widget(
                                              text: "0",
                                              fontSize: 12.75,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            ),
                                          ),
                                        ),
                                        sizedBoxWT10,
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 14),
                                          height: 22,
                                          width: 37,
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(5),
                                              border: Border.all(color: CupertinoColors.inactiveGray.withOpacity(0.56),width: 0.45)
                                          ),
                                          child: Center(
                                            child: Text_Widget(
                                              text: "1",
                                              fontSize: 12.75,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT3,

                                    Row(
                                      children: [
                                        SizedBox(width: width/29.45,),
                                        Text_Widget(
                                          text: "Sale",
                                          fontSize: 12.75,
                                          color: Color(0xff545454),
                                          fontweight: wt400,
                                        ),
                                        SizedBox(width: width/12.10,),
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 14),
                                          height: 22,
                                          // width: 37,
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(5),
                                              border: Border.all(color: CupertinoColors.inactiveGray.withOpacity(0.56),width: 0.45)
                                          ),
                                          child: Center(
                                            child: Text_Widget(
                                              text: "0",
                                              fontSize: 12.75,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            ),
                                          ),
                                        ),
                                        sizedBoxWT10,
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 14),
                                          height: 22,
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(5),
                                              border: Border.all(color: CupertinoColors.inactiveGray.withOpacity(0.56),width: 0.45)
                                          ),
                                          child: Center(
                                            child: Text_Widget(
                                              text: "0",
                                              fontSize: 12.75,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            ),
                                          ),
                                        ),
                                        sizedBoxWT10,
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 14),
                                          height: 22,
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(5),
                                              border: Border.all(color: CupertinoColors.inactiveGray.withOpacity(0.56),width: 0.45)
                                          ),
                                          child: Center(
                                            child: Text_Widget(
                                              text: "0",
                                              fontSize: 12.75,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Expanded(
                              child: Column(
                                children: [
                                  // sizedBoxHT10,
                                  Text_Widget(
                                    text: "Total",
                                    fontSize: 10.62,
                                    color: black5454,
                                    fontweight: wt500,
                                  ),
                                  sizedBoxHT5,
                                  Text_Widget(
                                    text: "000",
                                    fontSize: font17,
                                    color: blue3F9D,
                                    fontweight: wt600,
                                  ),  Text_Widget(
                                    text: "AED",
                                    fontSize: 10,
                                    color: blue3F9D,
                                    fontweight: wt600,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                  ],
                ),
              ],
            ),
            Positioned(
              left: 23,
              child: Container(
                height: 35,
                width:115 ,
                // width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Center(
                  child: Container(
                    height: 25,
                    width: 105,
                    decoration: BoxDecoration(
                      color: blueF3FF,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text_Widget(
                        text: "Bottle Rak",
                        fontSize: font11,
                        fontweight: wt600,
                        color: black1111,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
