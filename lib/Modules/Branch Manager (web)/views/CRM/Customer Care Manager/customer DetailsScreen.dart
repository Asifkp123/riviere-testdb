import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import 'Widget/Product StatusMainPage.dart';
import 'Widget/ThreeDropDownBotton.dart';

class CustomerDetailsScreen_BM extends StatelessWidget {
  const CustomerDetailsScreen_BM({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            sizedBoxHT16,
            Container(
              child:Padding(
                padding:  EdgeInsets.symmetric(horizontal: 17),
                child: Container(
                  height: 60,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                          color: CupertinoColors.inactiveGray.withOpacity(0.34)
                      )
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      InkWell(
                        onTap: () {
                          back(context);
                        },
                        child: Container(
                          height: 30,
                          width: 30,
                          decoration: BoxDecoration(
                              color: Colors.white,
                              border:  Border.all(
                                  color: CupertinoColors.inactiveGray.withOpacity(0.34)
                              ),
                              shape: BoxShape.circle
                          ),
                          child: Icon(
                            Icons.arrow_back_ios_new,
                            color: grey4F4F,
                            size: 16,
                          ),
                        ),
                      ),
                      sizedBoxWT15,
                      Text_Widget(
                        text: "Customer Details",
                        fontSize: 13,
                        fontweight: FontWeight.w600,
                        color: black1111,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
                padding:  EdgeInsets.symmetric(horizontal: 12,vertical: 15),
                child: SingleChildScrollView(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Column(
                        children: [
                          ProductStatus_widget_Main_Screen_Branch(),
                          SizedBox(height: 24,),
                          ThreeDropDown_Containers_Branch(),
                        ],
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      padding: EdgeInsets.symmetric(horizontal: 12),
                                      width: width / 7,
                                      height: height / 17,
                                      decoration: BoxDecoration(
                                          color: blue8ED0,
                                          borderRadius: BorderRadius.circular(14)),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.only(top: 12),
                                            child: CircleAvatar(
                                              radius: 15,
                                              backgroundColor: blue3F9D,
                                              child: Center(
                                                  child: Icon(
                                                    Icons.person_outline_outlined,
                                                    color: whiteFFFF,
                                                    size: 20,
                                                  )),
                                            ),
                                          ),
                                          sizedBoxWT10,
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Text_Widget(
                                                text: "055 7483347",
                                                fontSize: font12,
                                                fontweight: wt500,
                                                color: whiteFFFF,
                                              ),
                                              Text_Widget(
                                                text: "Muhammed Faris KK",
                                                fontSize: font12,
                                                fontweight: wt400,
                                                color: whiteFFFF,
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Container(
                                      width: width / 7,
                                      height: height / 17,
                                      decoration: BoxDecoration(
                                          color: Colors.transparent,
                                          borderRadius: BorderRadius.circular(5)),
                                      child: Padding(
                                        padding: const EdgeInsets.only(left: 10),
                                        child: Row(
                                          children: [
                                            CircleAvatar(
                                              radius: 15,
                                              backgroundColor: blueF3FF,
                                              child: Center(
                                                  child: Icon(
                                                    Icons.person_outline_outlined,
                                                    color: blue3F9D,
                                                    size: 20,
                                                  )),
                                            ),
                                            sizedBoxWT10,
                                            Column(
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                Text_Widget(
                                                  text: "055 7483347",
                                                  fontSize: font14,
                                                  fontweight: wt500,
                                                  color: black1111,
                                                ),
                                                Text_Widget(
                                                  text: "Al Waza",
                                                  fontSize: font12,
                                                  fontweight: wt400,
                                                  color: Colors.black,
                                                ),

                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              //Activity Logs
                              sizedBoxHT10,
                              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text_Widget(
                                    text: "Activity Logs",
                                    fontSize: font14,
                                    fontweight: wt600,
                                    color: black1111,
                                  ),
                                  Text_Widget(
                                    text: "View More >",
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: blue3F9D,
                                  ),
                                ],
                              ),

                              sizedBoxHT15,
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                                //height: 100,
                                //width: 400,
                                decoration: BoxDecoration(
                                  color: whiteFFFF,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(color: greyE9E9),
                                  boxShadow: [
                                    BoxShadow(
                                      color: black0000.withOpacity(0.1),
                                      spreadRadius: -5,
                                      blurRadius: 8,
                                      offset: Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          child: Text_Widget(
                                            text: "Phone Order",
                                            fontSize: font12,
                                            fontweight: wt600,
                                            color: black1111,
                                          ),
                                        ),
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 13),
                                          height: height / 35,
                                          // width: width / 15,
                                          decoration: BoxDecoration(
                                            color: orange9500.withAlpha(15),
                                            borderRadius: BorderRadius.circular(18),
                                          ),
                                          child: Center(
                                              child: Text_Widget(
                                                text: "Pending",
                                                fontSize: font10,
                                                color: orange9500,
                                                fontweight: wt600,
                                              )),
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT5,
                                    //next
                                    Row(
                                      children: [
                                        Row(
                                          children: [
                                            Text_Widget(
                                              text: "Five Gallon Bottle",
                                              fontSize: font12,
                                              fontweight: wt600,
                                              color: black1111,
                                            ),
                                            sizedBoxWT10,
                                            Text_Widget(
                                              text: "1 - 6.5 AED",
                                              fontSize: font12,
                                              fontweight: wt500,
                                              color: black1111,
                                            ),
                                          ],
                                        ),
                                        Spacer(),
                                        Row(
                                          children: [
                                            Text_Widget(
                                              text: "Delivery Time :",
                                              fontSize: font12,
                                              fontweight: wt400,
                                              color: grey5454,
                                            ),
                                            sizedBoxWT10,
                                            Text_Widget(
                                              text: "03:00 PM",
                                              fontSize: font13,
                                              fontweight: wt600,
                                              color: black1111,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT12,
                                    //next
                                    Row(
                                      children: [
                                        Text_Widget(
                                          text: "01-07-2024  04:37 PM",
                                          fontSize: font10,
                                          fontweight: wt400,
                                          color: grey5454,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              sizedBoxHT5,
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                                //height: 100,
                                //width: 400,
                                decoration: BoxDecoration(
                                  color: whiteFFFF,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(color: greyE9E9),
                                  boxShadow: [
                                    BoxShadow(
                                      color: black0000.withOpacity(0.1),
                                      spreadRadius: -5,
                                      blurRadius: 8,
                                      offset: Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          child: Text_Widget(
                                            text: "Complaixnt - Service  ",
                                            fontSize: font12,
                                            fontweight: wt600,
                                            color: black1111,
                                          ),
                                        ),
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 13),
                                          height: height / 35,
                                          // width: width / 15,
                                          decoration: BoxDecoration(
                                            color: Colors.green.withOpacity(0.10),
                                            borderRadius: BorderRadius.circular(18),
                                          ),
                                          child: Center(
                                              child: Text_Widget(
                                                text: "Resolved",
                                                fontSize: font10,
                                                color: Colors.green,
                                                fontweight: wt600,
                                              )),
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT5,
                                    //next
                                    Row(
                                      children: [
                                        Row(
                                          children: [
                                            Text_Widget(
                                              text: "Dissatisfied with delivery time",
                                              fontSize: font12,
                                              fontweight: wt600,
                                              color: black1111,
                                            ),
                                          ],
                                        ),
                                        Spacer(),
                                        Row(
                                          children: [
                                            sizedBoxWT10,
                                            Text_Widget(
                                              text: "By Salman Ali",
                                              fontSize: font12,
                                              fontweight: wt500,
                                              color: CupertinoColors.inactiveGray.withOpacity(1),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT12,
                                    //next
                                    Row(
                                      children: [
                                        Text_Widget(
                                          text: "01-07-2024  04:37 PM",
                                          fontSize: font10,
                                          fontweight: wt400,
                                          color: grey5454,
                                        ), Spacer(),
                                        Text_Widget(
                                          text: "01-07-2024  04:37 PM",
                                          fontSize: font10,
                                          fontweight: wt400,
                                          color: grey5454,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              sizedBoxHT5,
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                                //height: 100,
                                //width: 400,
                                decoration: BoxDecoration(
                                  color: whiteFFFF,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(color: greyE9E9),
                                  boxShadow: [
                                    BoxShadow(
                                      color: black0000.withOpacity(0.1),
                                      spreadRadius: -5,
                                      blurRadius: 8,
                                      offset: Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          child: Text_Widget(
                                            text: "Customer Details Edited",
                                            fontSize: font12,
                                            fontweight: wt600,
                                            color: black1111,
                                          ),
                                        ),
                                        Spacer(),
                                        Text_Widget(
                                          text: "By Salman Ali",
                                          fontSize: font12,
                                          fontweight: wt500,
                                          color: CupertinoColors.inactiveGray.withOpacity(1),
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT5,
                                    //next
                                    Row(
                                      children: [
                                        Row(
                                          children: [
                                            Text_Widget(
                                              text: "Previous Room Number:",
                                              fontSize: font10,
                                              fontweight: wt400,
                                              color: grey5454,
                                            ),
                                            Text_Widget(
                                              text: "102",
                                              fontSize: font10,
                                              fontweight: wt600,
                                              color: Colors.black,
                                            ),
                                          ],
                                        ),
                                        Spacer(),
                                        Text_Widget(
                                          text: "Room Number Edited as :",
                                          fontSize: font10,
                                          fontweight: wt400,
                                          color: grey5454,
                                        ),
                                        Text_Widget(
                                          text: "104",
                                          fontSize: font10,
                                          fontweight: wt600,
                                          color: Colors.black,
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT12,
                                    //next
                                    Row(
                                      children: [
                                        Text_Widget(
                                          text: "01-07-2024  04:37 PM",
                                          fontSize: font10,
                                          fontweight: wt400,
                                          color: grey5454,
                                        ), Spacer(),
                                        Text_Widget(
                                          text: "01-07-2024  04:37 PM",
                                          fontSize: font10,
                                          fontweight: wt400,
                                          color: grey5454,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),

                              //Consumption History
                              sizedBoxHT10,
                              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text_Widget(
                                    text: "Consumption History",
                                    fontSize: font14,
                                    fontweight: wt600,
                                    color: black1111,
                                  ),
                                  Text_Widget(
                                    text: "View More >",
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: blue3F9D,
                                  ),
                                ],
                              ),

                              sizedBoxHT15,

                              sizedBoxHT15,
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                                decoration: BoxDecoration(
                                  color: whiteFFFF,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(color: greyE9E9),
                                  boxShadow: [
                                    BoxShadow(
                                      color: black0000.withOpacity(0.1),
                                      spreadRadius: -5,
                                      blurRadius: 8,
                                      offset: Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        RichText(
                                          text: TextSpan(
                                            text: "Sale : ",
                                            style: TextStyle(
                                              fontSize: font14,
                                              fontWeight: wt400,
                                              color: grey5454,
                                            ),
                                            children: [
                                              TextSpan(
                                                text: "04",
                                                style: TextStyle(
                                                  fontSize: font14,
                                                  fontWeight: wt600,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        sizedBoxHT8,
                                        RichText(
                                          text: TextSpan(
                                            text: "Type : ",
                                            style: TextStyle(
                                              fontSize: font14,
                                              fontWeight: wt400,
                                              color: grey5454,
                                            ),
                                            children: [
                                              TextSpan(
                                                text: "Coupon",
                                                style: TextStyle(
                                                  fontSize: font14,
                                                  fontWeight: wt600,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        sizedBoxHT8,
                                        Text_Widget(
                                          text: "Monday",
                                          fontSize: font14,
                                          fontweight: wt400,
                                          color: grey5454,
                                        ),
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        RichText(
                                          text: TextSpan(
                                            text: "FOC : ",
                                            style: TextStyle(
                                              fontSize: font14,
                                              fontWeight: wt400,
                                              color: grey5454,
                                            ),
                                            children: [
                                              TextSpan(
                                                text: "01",
                                                style: TextStyle(
                                                  fontSize: font14,
                                                  fontWeight: wt600,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        sizedBoxHT8,
                                        RichText(
                                          text: TextSpan(
                                            text: "Credit : ",
                                            style: TextStyle(
                                              fontSize: font14,
                                              fontWeight: wt400,
                                              color: grey5454,
                                            ),
                                            children: [
                                              TextSpan(
                                                text: "0 AED",
                                                style: TextStyle(
                                                  fontSize: font14,
                                                  fontWeight: wt600,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),

                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        RichText(
                                          text: TextSpan(
                                            text: "Total : ",
                                            style: TextStyle(
                                              fontSize: font14,
                                              fontWeight: wt400,
                                              color: grey5454,
                                            ),
                                            children: [
                                              TextSpan(
                                                text: "05",
                                                style: TextStyle(
                                                  fontSize: font12,
                                                  fontWeight: wt600,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        sizedBoxHT8,
                                        RichText(
                                          text: TextSpan(
                                            text: "Total Amount : ",
                                            style: TextStyle(
                                              fontSize: font13,
                                              fontWeight: wt400,
                                              color: grey5454,
                                            ),
                                            children: [
                                              TextSpan(
                                                text: "32 AED",
                                                style: TextStyle(
                                                  fontSize: font12,
                                                  fontWeight: wt600,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        sizedBoxHT8,
                                        Text_Widget(
                                          text: "09/12/2024  04:37 PM",
                                          fontSize: font10,
                                          fontweight: wt400,
                                          color: grey5454,
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                              sizedBoxHT10,
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                                decoration: BoxDecoration(
                                  color: whiteFFFF,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(color: greyE9E9),
                                  boxShadow: [
                                    BoxShadow(
                                      color: black0000.withOpacity(0.1),
                                      spreadRadius: -5,
                                      blurRadius: 8,
                                      offset: Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        RichText(
                                          text: TextSpan(
                                            text: "Sale : ",
                                            style: TextStyle(
                                              fontSize: font14,
                                              fontWeight: wt400,
                                              color: grey5454,
                                            ),
                                            children: [
                                              TextSpan(
                                                text: "04",
                                                style: TextStyle(
                                                  fontSize: font14,
                                                  fontWeight: wt600,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        sizedBoxHT8,
                                        RichText(
                                          text: TextSpan(
                                            text: "Type : ",
                                            style: TextStyle(
                                              fontSize: font14,
                                              fontWeight: wt400,
                                              color: grey5454,
                                            ),
                                            children: [
                                              TextSpan(
                                                text: "Coupon",
                                                style: TextStyle(
                                                  fontSize: font14,
                                                  fontWeight: wt600,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        sizedBoxHT8,
                                        Text_Widget(
                                          text: "Monday",
                                          fontSize: font14,
                                          fontweight: wt400,
                                          color: grey5454,
                                        ),
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        RichText(
                                          text: TextSpan(
                                            text: "FOC : ",
                                            style: TextStyle(
                                              fontSize: font14,
                                              fontWeight: wt400,
                                              color: grey5454,
                                            ),
                                            children: [
                                              TextSpan(
                                                text: "01",
                                                style: TextStyle(
                                                  fontSize: font14,
                                                  fontWeight: wt600,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        sizedBoxHT8,
                                        RichText(
                                          text: TextSpan(
                                            text: "Credit : ",
                                            style: TextStyle(
                                              fontSize: font14,
                                              fontWeight: wt400,
                                              color: grey5454,
                                            ),
                                            children: [
                                              TextSpan(
                                                text: "0 AED",
                                                style: TextStyle(
                                                  fontSize: font14,
                                                  fontWeight: wt600,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),

                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        RichText(
                                          text: TextSpan(
                                            text: "Total : ",
                                            style: TextStyle(
                                              fontSize: font14,
                                              fontWeight: wt400,
                                              color: grey5454,
                                            ),
                                            children: [
                                              TextSpan(
                                                text: "05",
                                                style: TextStyle(
                                                  fontSize: font12,
                                                  fontWeight: wt600,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        sizedBoxHT8,
                                        RichText(
                                          text: TextSpan(
                                            text: "Total Amount : ",
                                            style: TextStyle(
                                              fontSize: font13,
                                              fontWeight: wt400,
                                              color: grey5454,
                                            ),
                                            children: [
                                              TextSpan(
                                                text: "32 AED",
                                                style: TextStyle(
                                                  fontSize: font12,
                                                  fontWeight: wt600,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        sizedBoxHT8,
                                        Text_Widget(
                                          text: "09/12/2024  04:37 PM",
                                          fontSize: font10,
                                          fontweight: wt400,
                                          color: grey5454,
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                              sizedBoxHT10,
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                                decoration: BoxDecoration(
                                  color: whiteFFFF,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(color: greyE9E9),
                                  boxShadow: [
                                    BoxShadow(
                                      color: black0000.withOpacity(0.1),
                                      spreadRadius: -5,
                                      blurRadius: 8,
                                      offset: Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        RichText(
                                          text: TextSpan(
                                            text: "Sale : ",
                                            style: TextStyle(
                                              fontSize: font14,
                                              fontWeight: wt400,
                                              color: grey5454,
                                            ),
                                            children: [
                                              TextSpan(
                                                text: "04",
                                                style: TextStyle(
                                                  fontSize: font14,
                                                  fontWeight: wt600,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        sizedBoxHT8,
                                        RichText(
                                          text: TextSpan(
                                            text: "Type : ",
                                            style: TextStyle(
                                              fontSize: font14,
                                              fontWeight: wt400,
                                              color: grey5454,
                                            ),
                                            children: [
                                              TextSpan(
                                                text: "Coupon",
                                                style: TextStyle(
                                                  fontSize: font14,
                                                  fontWeight: wt600,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        sizedBoxHT8,
                                        Text_Widget(
                                          text: "Monday",
                                          fontSize: font14,
                                          fontweight: wt400,
                                          color: grey5454,
                                        ),
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        RichText(
                                          text: TextSpan(
                                            text: "FOC : ",
                                            style: TextStyle(
                                              fontSize: font14,
                                              fontWeight: wt400,
                                              color: grey5454,
                                            ),
                                            children: [
                                              TextSpan(
                                                text: "01",
                                                style: TextStyle(
                                                  fontSize: font14,
                                                  fontWeight: wt600,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        sizedBoxHT8,
                                        RichText(
                                          text: TextSpan(
                                            text: "Credit : ",
                                            style: TextStyle(
                                              fontSize: font14,
                                              fontWeight: wt400,
                                              color: grey5454,
                                            ),
                                            children: [
                                              TextSpan(
                                                text: "0 AED",
                                                style: TextStyle(
                                                  fontSize: font14,
                                                  fontWeight: wt600,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),

                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        RichText(
                                          text: TextSpan(
                                            text: "Total : ",
                                            style: TextStyle(
                                              fontSize: font14,
                                              fontWeight: wt400,
                                              color: grey5454,
                                            ),
                                            children: [
                                              TextSpan(
                                                text: "05",
                                                style: TextStyle(
                                                  fontSize: font12,
                                                  fontWeight: wt600,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        sizedBoxHT8,
                                        RichText(
                                          text: TextSpan(
                                            text: "Total Amount : ",
                                            style: TextStyle(
                                              fontSize: font13,
                                              fontWeight: wt400,
                                              color: grey5454,
                                            ),
                                            children: [
                                              TextSpan(
                                                text: "32 AED",
                                                style: TextStyle(
                                                  fontSize: font12,
                                                  fontWeight: wt600,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        sizedBoxHT8,
                                        Text_Widget(
                                          text: "09/12/2024  04:37 PM",
                                          fontSize: font10,
                                          fontweight: wt400,
                                          color: grey5454,
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              ),

                              //Service Agreements
                              sizedBoxHT10,
                              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text_Widget(
                                    text: "Service Agreements ",
                                    fontSize: font14,
                                    fontweight: wt600,
                                    color: black1111,
                                  ),
                                  Text_Widget(
                                    text: "View More >",
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: blue3F9D,
                                  ),
                                ],
                              ),
                              sizedBoxHT15,


                              sizedBoxHT15,
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                                decoration: BoxDecoration(
                                  color: whiteFFFF,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(color: greyE9E9),
                                  boxShadow: [
                                    BoxShadow(
                                      color: black0000.withOpacity(0.1),
                                      spreadRadius: -5,
                                      blurRadius: 8,
                                      offset: Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  mainAxisAlignment:MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        Text_Widget(
                                          text: "Extra Agreement",
                                          fontSize: font14,
                                          fontweight: wt600,
                                          color: Colors.black,
                                        ),
                                        sizedBoxHT8,
                                        Text_Widget(
                                          text: "Sale",
                                          fontSize: font12,
                                          fontweight: wt600,
                                          color: Colors.black,
                                        ),
                                        sizedBoxHT8,
                                        Text_Widget(
                                          text: "05-06-2024  04:37 PM",
                                          fontSize: font12,
                                          fontweight: wt400,
                                          color: grey5454,
                                        ),
                                      ],
                                    ),
                                    RichText(
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text: "1  ",
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 11,
                                              color: Colors.black,
                                            ),
                                          ),
                                          TextSpan(
                                            text: " | ",
                                            style: TextStyle(
                                              fontSize: 16,
                                              color: Colors.black,
                                            ),
                                          ),
                                          TextSpan(
                                            text: "0AED",
                                            style: TextStyle(
                                              fontWeight: FontWeight.normal,
                                              fontSize: 12,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                  ],
                                ),
                              ),
                              sizedBoxHT15,
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                                decoration: BoxDecoration(
                                  color: whiteFFFF,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(color: greyE9E9),
                                  boxShadow: [
                                    BoxShadow(
                                      color: black0000.withOpacity(0.1),
                                      spreadRadius: -5,
                                      blurRadius: 8,
                                      offset: Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  mainAxisAlignment:MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        Text_Widget(
                                          text: "Lost Agreement",
                                          fontSize: font14,
                                          fontweight: wt600,
                                          color: Colors.black,
                                        ),
                                        sizedBoxHT8,
                                        Text_Widget(
                                          text: "Deposit",
                                          fontSize: font12,
                                          fontweight: wt600,
                                          color: Colors.black,
                                        ),
                                        sizedBoxHT8,
                                        Text_Widget(
                                          text: "05-06-2024  04:37 PM",
                                          fontSize: font9,
                                          fontweight: wt400,
                                          color: grey5454,
                                        ),
                                      ],
                                    ),
                                    RichText(
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text: "1  ",
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 11,
                                              color: Colors.black,
                                            ),
                                          ),
                                          TextSpan(
                                            text: " | ",
                                            style: TextStyle(
                                              fontSize: 16,
                                              color: Colors.black,
                                            ),
                                          ),
                                          TextSpan(
                                            text: "0AED",
                                            style: TextStyle(
                                              fontWeight: FontWeight.normal,
                                              fontSize: 12,
                                              color: Colors.red,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                  ],
                                ),
                              ),

                              //Credit History
                              sizedBoxHT20,
                              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text_Widget(
                                    text: "Credit History",
                                    fontSize: font14,
                                    fontweight: wt600,
                                    color: black1111,
                                  ),
                                  Text_Widget(
                                    text: "View More >",
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: blue3F9D,
                                  ),
                                ],
                              ),
                              sizedBoxHT20,
                         Row(
                          children: [
                           Column(
                                children: [
                                  Container(
                                    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                                    height: height / 7,
                                    width: width / 2.6,
                                    decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(color: greyE9E9),
                                      boxShadow: [
                                        BoxShadow(
                                          color: black0000.withOpacity(0.1),
                                          spreadRadius: -5,
                                          blurRadius: 8,
                                          offset: Offset(0, 2),
                                        ),
                                      ],
                                    ),
                                    child: Column(
                                      children: [
                                        Text_Widget(
                                          text: "26 AED ",
                                          fontSize: font27,
                                          color: blue3F9D,
                                          fontweight: wt800,
                                        ),
                                        Text_Widget(
                                          text: "Credit payable ",
                                          fontSize: font12,
                                          color: blue3F9D,
                                          fontweight: wt500,
                                        ),
                                      ],
                                    ),
                                  ),
                                  sizedBoxHT10,
                                  Container(
                                    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                                    height: height / 14,
                                    width: width / 2.6,
                                    decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(color: greyE9E9),
                                      boxShadow: [
                                        BoxShadow(
                                          color: black0000.withOpacity(0.1),
                                          spreadRadius: -5,
                                          blurRadius: 8,
                                          offset: Offset(0, 2),
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                          text: "Credit 26 AED",
                                          fontSize: font12,
                                          color: red3B30,
                                          fontweight: wt600,
                                        ),
                                        Text_Widget(
                                          text: "01-07-2024  04:37 PM",
                                          fontSize: font10,
                                          color: grey5454,
                                          fontweight: wt400,
                                        )
                                      ],
                                    ),
                                  ),
                                  sizedBoxHT10,
                                  Container(
                                      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                                      height: height / 14,
                                      width: width / 2.6,
                                      decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(color: greyE9E9),
                                        boxShadow: [
                                          BoxShadow(
                                            color: black0000.withOpacity(0.1),
                                            spreadRadius: -5,
                                            blurRadius: 8,
                                            offset: Offset(0, 2),
                                          ),
                                        ],
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text_Widget(
                                            text: "Settled 26 AED",
                                            fontSize: font12,
                                            color: greenC759,
                                            fontweight: wt600,
                                          ),
                                          Text_Widget(
                                            text: "08-06-2024  04:37 PM",
                                            fontSize: font10,
                                            color: grey5454,
                                            fontweight: wt400,
                                          )
                                        ],
                                      )),
                                  sizedBoxHT10,
                                  Container(
                                      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                                      height: height / 14,
                                      width: width / 2.6,
                                      decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(color: greyE9E9),
                                        boxShadow: [
                                          BoxShadow(
                                            color: black0000.withOpacity(0.1),
                                            spreadRadius: -5,
                                            blurRadius: 8,
                                            offset: Offset(0, 2),
                                          ),
                                        ],
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text_Widget(
                                            text: "05-06-2024  04:37 PM",
                                            fontSize: font12,
                                            color: red3B30,
                                            fontweight: wt600,
                                          ),
                                          Text_Widget(
                                            text: "08-06-2024  04:37 PM",
                                            fontSize: font10,
                                            color: grey5454,
                                            fontweight: wt400,
                                          )
                                        ],
                                      )),
                                  sizedBoxHT10,
                                ],
                              ),
                          ],
                        ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
