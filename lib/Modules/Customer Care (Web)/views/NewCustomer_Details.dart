import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Buttons_customerDetails.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/ActivityLogs_Widget.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/ConsumptionHistory_Widget.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/CreditHistory_Widget.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/ProductStatus_widget.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/ServiceAgreement_Widget.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/appbarWidget/appbarWithblue.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class NewCustomer_Details extends StatelessWidget {
  const NewCustomer_Details({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      body: SingleChildScrollView(
        child: Column(
          children: [
            appbarWithblue(),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1st column
                Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      sizedBoxHT20,
                      Text_Widget(
                        text: "Good morning!",
                        fontSize: font10,
                        fontweight: wt700,
                        color: orange7100,
                      ),
                      Text_Widget(
                        text:
                            "Thank you for calling Riviere water, my name is Rashid, How may I assist you?",
                        fontSize: font12,
                        fontweight: wt400,
                        color: black1111,
                      ),
                      sizedBoxHT15,
                      // customer message container start
                      Container(
                        // margin:  EdgeInsets.only(top: 5,left: 16,right: 16),
                        height: height / 7,
                        width: width / 2.5,
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(
                            left: 15,
                            top: 10,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text_Widget(
                                text: "Customer Message",
                                fontSize: font10,
                                fontweight: wt600,
                                color: blue3F9D,
                              ),
                              TextField(
                                keyboardType: TextInputType.text,
                                // controller: emailController,
                                decoration: InputDecoration(
                                  border: const OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                  ),
                                  // labelText: "Customer Message",
                                  hintText: "Type here...",
                                  contentPadding: EdgeInsets.zero,
                                  hintStyle: TextStyle(
                                    color: grey9B9B,
                                    fontSize: font10,
                                    fontWeight: wt400,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      sizedBoxHT25,
                      // ActivityLogs_Widget started
                      Container(
                        // height: height / 2,
                        width: width / 2.5,
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          children: [
                            //1st part
                            Padding(
                              padding: const EdgeInsets.only(
                                  left: 20, right: 20, top: 10, bottom: 10),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text_Widget(
                                    text: "Activity Logs",
                                    fontSize: font14,
                                    fontweight: wt600,
                                    color: black1111,
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text_Widget(
                                        text: "View More",
                                        fontSize: font11,
                                        fontweight: wt500,
                                        color: blue3F9D,
                                      ),
                                      Icon(
                                        Icons.arrow_forward_ios,
                                        color: blue3F9D,
                                        size: 11,
                                      )
                                    ],
                                  )
                                ],
                              ),
                            ),
                            sizedBoxHT5,

                            //2nd part
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 15, vertical: 10),
                              height: height / 4.8,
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
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                        text: "Enquiry",
                                        fontSize: font11,
                                        fontweight: wt600,
                                        color: black1111,
                                      ),
                                      Text_Widget(
                                        text: "By Salman Ali",
                                        fontSize: font10,
                                        fontweight: wt500,
                                        color: grey5454,
                                      )
                                    ],
                                  ),
                                  sizedBoxHT8,
                                  Text_Widget(
                                    text: "Customer Message",
                                    fontSize: font11,
                                    fontweight: wt600,
                                    color: blue3F9D,
                                  ),
                                  sizedBoxHT8,
                                  Text_Widget(
                                    text:
                                        "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.",
                                    fontSize: font11,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  sizedBoxHT13,
                                  Text_Widget(
                                    text: "01-07-2024  04:37 PM",
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: grey5454,
                                  ),
                                ],
                              ),
                            ),
                            sizedBoxHT10,
                            //3rd part
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 15, vertical: 10),
                              height: height / 4.8,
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
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                        text: "Enquiry",
                                        fontSize: font11,
                                        fontweight: wt600,
                                        color: black1111,
                                      ),
                                      Text_Widget(
                                        text: "By Salman Ali",
                                        fontSize: font10,
                                        fontweight: wt500,
                                        color: grey5454,
                                      )
                                    ],
                                  ),
                                  sizedBoxHT8,
                                  Text_Widget(
                                    text: "Customer Message",
                                    fontSize: font11,
                                    fontweight: wt600,
                                    color: blue3F9D,
                                  ),
                                  sizedBoxHT8,
                                  Text_Widget(
                                    text:
                                        "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.",
                                    fontSize: font11,
                                    fontweight: wt400,
                                    color: grey9B9B,
                                  ),
                                  sizedBoxHT13,
                                  Text_Widget(
                                    text: "01-07-2024  04:37 PM",
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: grey5454,
                                  ),
                                ],
                              ),
                            ),
                            sizedBoxHT10,
                          ],
                        ),
                      ),
                      // Activity Logs End
                      sizedBoxHT25,
                      // complete container good morning customer message phone order buttons

                      Buttons_customerDetails(),

                      sizedBoxHT120,
                    ],
                  ),
                ),

                // 2nd column
                // next column start product details
                sizedBoxWT80,
                Column(
                  children: [
                    sizedBoxHT20,
                    // Start product status container
                    Container(
                      // height: height / 1.5,
                      width: width / 2,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                              left: 20,
                              right: 20,
                              top: 20,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: "Customer Details",
                                  fontSize: font14,
                                  fontweight: wt600,
                                  color: black1111,
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text_Widget(
                                      text: "View More",
                                      fontSize: font11,
                                      fontweight: wt500,
                                      color: blue3F9D,
                                    ),
                                    Icon(
                                      Icons.arrow_forward_ios,
                                      color: blue3F9D,
                                      size: 11,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Container(
                            height: height / 2,
                            width: width / 2.1,
                            decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(25),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(left: 5, top: 10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        children: [
                                          Text_Widget(
                                            text: "Muhammed Faris KK",
                                            fontSize: font14,
                                            fontweight: wt500,
                                          ),
                                          sizedBoxHT5,
                                          Row(
                                            children: [
                                              Container(
                                                height: height / 35,
                                                width: width / 10,
                                                decoration: BoxDecoration(
                                                  color: blueF3FF,
                                                  borderRadius:
                                                      BorderRadius.circular(18),
                                                ),
                                                child: Center(
                                                    child: Text_Widget(
                                                  text: "Residence Customer",
                                                  fontSize: font10,
                                                  color: blue3F9D,
                                                  fontweight: wt600,
                                                )),
                                              ),
                                              sizedBoxWT5,
                                              CircleAvatar(
                                                backgroundColor: blueF3FF,
                                                radius: 10,
                                                child: Icon(
                                                  Icons.copy,
                                                  color: blue3F9D,
                                                  size: 12,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          CircleAvatar(
                                            backgroundColor: greenCB00,
                                            radius: 15,
                                            child: Icon(
                                              Icons.phone,
                                              color: whiteFFFF,
                                              size: 13,
                                            ),
                                          ),
                                          sizedBoxWT20,
                                          CircleAvatar(
                                            backgroundColor: greenCB00,
                                            radius: 15,
                                            child: Icon(
                                              Icons.chat,
                                              color: whiteFFFF,
                                              size: 13,
                                            ),
                                          ),
                                          sizedBoxWT20,
                                          Container(
                                            width: width / 17,
                                            height: height / 25,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              color: blue8ED0,
                                            ),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Icon(
                                                  Icons.edit,
                                                  color: whiteFFFF,
                                                  size: 15,
                                                ),
                                                sizedBoxWT5,
                                                Text_Widget(
                                                  text: "Edit",
                                                  fontSize: font10,
                                                  fontweight: wt500,
                                                  color: whiteFFFF,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  sizedBoxHT20,
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          // sizedBoxHT45,
                                          Text_Widget(
                                            text: "Customer Status",
                                            fontSize: font9,
                                            fontweight: wt400,
                                            color: black1111,
                                          ),
                                          Text_Widget(
                                            text: "Active",
                                            fontSize: font12,
                                            fontweight: wt700,
                                            color: greenCB00,
                                          ),
                                          sizedBoxHT15,
                                          Text_Widget(
                                            text: "Phone Number 1",
                                            fontSize: font9,
                                            fontweight: wt400,
                                            color: grey9B9B,
                                          ),
                                          Text_Widget(
                                            text: "+0548392315",
                                            fontSize: font10,
                                            fontweight: wt400,
                                            color: black1111,
                                          ),
                                          sizedBoxHT15,
                                          Text_Widget(
                                            text: "Emirates",
                                            fontSize: font9,
                                            fontweight: wt400,
                                            color: grey9B9B,
                                          ),
                                          Text_Widget(
                                            text: "Dubai",
                                            fontSize: font10,
                                            fontweight: wt400,
                                            color: black1111,
                                          ),
                                          sizedBoxHT15,
                                          Text_Widget(
                                            text: "Location",
                                            fontSize: font9,
                                            fontweight: wt400,
                                            color: grey9B9B,
                                          ),
                                          Text_Widget(
                                            text: "12.401370, 75.716531",
                                            fontSize: font10,
                                            fontweight: wt400,
                                            color: blue8ED0,
                                          ),
                                          sizedBoxHT15,
                                          Text_Widget(
                                            text: "Landmark",
                                            fontSize: font9,
                                            fontweight: wt400,
                                            color: grey9B9B,
                                          ),
                                          Text_Widget(
                                            text: "Landmark",
                                            fontSize: font10,
                                            fontweight: wt400,
                                            color: black1111,
                                          ),
                                          sizedBoxHT15,
                                          Text_Widget(
                                            text: "Floor",
                                            fontSize: font9,
                                            fontweight: wt400,
                                            color: grey9B9B,
                                          ),
                                          Text_Widget(
                                            text: "12",
                                            fontSize: font10,
                                            fontweight: wt400,
                                            color: black1111,
                                          ),
                                        ],
                                      ),
                                      sizedBoxWT100,
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text_Widget(
                                            text: "Weekly Average Consumption",
                                            fontSize: font9,
                                            fontweight: wt400,
                                            color: grey9B9B,
                                          ),
                                          Text_Widget(
                                            text: "14",
                                            fontSize: font12,
                                            fontweight: wt700,
                                            color: blue8ED0,
                                          ),
                                          sizedBoxHT15,
                                          Text_Widget(
                                            text: "Phone Number 2",
                                            fontSize: font9,
                                            fontweight: wt400,
                                            color: grey9B9B,
                                          ),
                                          Text_Widget(
                                            text: "+0548392315",
                                            fontSize: font10,
                                            fontweight: wt400,
                                            color: black1111,
                                          ),
                                          sizedBoxHT15,
                                          Text_Widget(
                                            text: "Route",
                                            fontSize: font9,
                                            fontweight: wt400,
                                            color: grey9B9B,
                                          ),
                                          Text_Widget(
                                            text: "106",
                                            fontSize: font10,
                                            fontweight: wt400,
                                            color: black1111,
                                          ),
                                          sizedBoxHT15,
                                          Text_Widget(
                                            text: "Street Name",
                                            fontSize: font9,
                                            fontweight: wt400,
                                            color: grey9B9B,
                                          ),
                                          Text_Widget(
                                            text: "Street Name",
                                            fontSize: font10,
                                            fontweight: wt400,
                                            color: black1111,
                                          ),
                                          sizedBoxHT15,
                                          Text_Widget(
                                            text: "Building Name",
                                            fontSize: font9,
                                            fontweight: wt400,
                                            color: grey9B9B,
                                          ),
                                          Text_Widget(
                                            text: "Shadhiya STC Building",
                                            fontSize: font10,
                                            fontweight: wt400,
                                            color: black1111,
                                          ),
                                          sizedBoxHT15,
                                          Text_Widget(
                                            text: "Room Number",
                                            fontSize: font9,
                                            fontweight: wt400,
                                            color: grey9B9B,
                                          ),
                                          Text_Widget(
                                            text: "313",
                                            fontSize: font10,
                                            fontweight: wt400,
                                            color: black1111,
                                          ),
                                        ],
                                      ),
                                      sizedBoxWT100,
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text_Widget(
                                            text: "Customer Prize",
                                            fontSize: font9,
                                            fontweight: wt400,
                                            color: grey9B9B,
                                          ),
                                          Text_Widget(
                                            text: "6.5 AED",
                                            fontSize: font12,
                                            fontweight: wt700,
                                            color: blue3F9D,
                                          ),
                                          sizedBoxHT15,
                                          Text_Widget(
                                            text: "WhatsApp Number",
                                            fontSize: font9,
                                            fontweight: wt400,
                                            color: grey9B9B,
                                          ),
                                          Text_Widget(
                                            text: "+054 839 2339",
                                            fontSize: font10,
                                            fontweight: wt400,
                                            color: black1111,
                                          ),
                                          sizedBoxHT15,
                                          Text_Widget(
                                            text: "Service Day",
                                            fontSize: font9,
                                            fontweight: wt400,
                                            color: grey9B9B,
                                          ),
                                          Text_Widget(
                                            text: "Monday",
                                            fontSize: font10,
                                            fontweight: wt400,
                                            color: black1111,
                                          ),
                                          sizedBoxHT15,
                                          Text_Widget(
                                            text: "Main Road",
                                            fontSize: font9,
                                            fontweight: wt400,
                                            color: grey9B9B,
                                          ),
                                          Text_Widget(
                                            text: "Main Road",
                                            fontSize: font10,
                                            fontweight: wt400,
                                            color: black1111,
                                          ),
                                          sizedBoxHT15,
                                          Text_Widget(
                                            text: "Building Number",
                                            fontSize: font9,
                                            fontweight: wt400,
                                            color: grey9B9B,
                                          ),
                                          Text_Widget(
                                            text: "80",
                                            fontSize: font10,
                                            fontweight: wt400,
                                            color: black1111,
                                          ),
                                        ],
                                      )
                                    ],
                                  )
                                ],
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                                left: 20, right: 20, top: 10, bottom: 10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: "Coupon Status",
                                  fontSize: font14,
                                  fontweight: wt600,
                                  color: black1111,
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text_Widget(
                                      text: "View More",
                                      fontSize: font11,
                                      fontweight: wt500,
                                      color: blue3F9D,
                                    ),
                                    Icon(
                                      Icons.arrow_forward_ios,
                                      color: blue3F9D,
                                      size: 11,
                                    )
                                  ],
                                )
                              ],
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Container(
                                height: height / 8,
                                width: width / 4.5,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(18),
                                  color: greyFAFA,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 20),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          Image.asset(
                                            "assets/couponbottleWithbackground.png",
                                            scale: 6,
                                          ),
                                          sizedBoxWT10,
                                          Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text_Widget(
                                                text: "58 bottle",
                                                fontSize: font12,
                                                fontweight: wt600,
                                                color: blue5BCC,
                                              ),
                                              Text_Widget(
                                                text: "58 Coupons",
                                                fontSize: font9,
                                                fontweight: wt400,
                                                color: grey5454,
                                              ),
                                              Text_Widget(
                                                text: "360 AED",
                                                fontSize: font10,
                                                fontweight: wt500,
                                                color: greenC759,
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        children: [
                                          Text_Widget(
                                            text: "85620021",
                                            fontSize: font10,
                                            fontweight: wt400,
                                            color: grey5454,
                                          ),
                                          Row(
                                            children: [
                                              Icon(
                                                Icons.fire_truck_sharp,
                                                size: 15,
                                                color: grey5454,
                                              ),
                                              // sizedBoxWT3,
                                              Text_Widget(
                                                text: "Delivered by",
                                                fontSize: font8,
                                                fontweight: wt400,
                                                color: grey5454,
                                              ),
                                            ],
                                          ),
                                          Text_Widget(
                                            text: "06 July 24  ",
                                            fontSize: font10,
                                            fontweight: wt400,
                                            color: grey5454,
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              ),
                              Container(
                                height: height / 8,
                                width: width / 4.5,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  color: greyFAFA,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 18),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          Image.asset(
                                            "assets/couponbottleWithbackground.png",
                                            scale: 6,
                                          ),
                                          sizedBoxWT10,
                                          Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text_Widget(
                                                text: "58 bottle",
                                                fontSize: font12,
                                                fontweight: wt600,
                                                color: blue5BCC,
                                              ),
                                              Text_Widget(
                                                text: "58 Coupons",
                                                fontSize: font9,
                                                fontweight: wt400,
                                                color: grey5454,
                                              ),
                                              Text_Widget(
                                                text: "360 AED",
                                                fontSize: font10,
                                                fontweight: wt500,
                                                color: greenC759,
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        children: [
                                          Text_Widget(
                                            text: "85620021",
                                            fontSize: font10,
                                            fontweight: wt400,
                                            color: grey5454,
                                          ),
                                          Row(
                                            children: [
                                              Icon(
                                                Icons.fire_truck_sharp,
                                                size: 15,
                                                color: grey5454,
                                              ),
                                              // sizedBoxWT3,
                                              Text_Widget(
                                                text: "Delivered by",
                                                fontSize: font8,
                                                fontweight: wt400,
                                                color: grey5454,
                                              ),
                                            ],
                                          ),
                                          Text_Widget(
                                            text: "06 July 24  ",
                                            fontSize: font10,
                                            fontweight: wt400,
                                            color: grey5454,
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          sizedBoxHT20,
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 20, vertical: 7),
                            height: height / 16,
                            width: width / 2.15,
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
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                  text: "Consumed 3 Coupons",
                                  fontSize: font11,
                                  fontweight: wt400,
                                  color: redF575A,
                                ),
                                Text_Widget(
                                  text: "25 March 2024",
                                  fontSize: font9,
                                  fontweight: wt400,
                                  color: grey5454,
                                ),
                              ],
                            ),
                          ),
                          sizedBoxHT10,
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 20, vertical: 7),
                            height: height / 16,
                            width: width / 2.15,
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
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                  text: "Consumed 3 Coupons",
                                  fontSize: font11,
                                  fontweight: wt400,
                                  color: redF575A,
                                ),
                                Text_Widget(
                                  text: "25 March 2024",
                                  fontSize: font9,
                                  fontweight: wt400,
                                  color: grey5454,
                                ),
                              ],
                            ),
                          ),
                          sizedBoxHT15,
                        ],
                      ),
                    ),
                    // product status container end

                    sizedBoxHT25,
                    // information
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                      height: height / 14,
                      width: width / 2,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.info_rounded,
                                color: blue3F9D,
                              ),
                              sizedBoxWT5,
                              Text_Widget(
                                text: "Information",
                                fontSize: font12,
                                fontweight: wt600,
                              )
                            ],
                          ),
                          CircleAvatar(
                            backgroundColor: blueF3FF,
                            radius: 12,
                            child: Icon(
                              Icons.keyboard_arrow_down,
                              color: blue3F9D,
                              size: 18,
                            ),
                          )
                        ],
                      ),
                    ),
                    sizedBoxHT25,
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                      height: height / 14,
                      width: width / 2,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.offline_bolt_sharp,
                                color: blue3F9D,
                              ),
                              sizedBoxWT5,
                              Text_Widget(
                                text: "Offers",
                                fontSize: font12,
                                fontweight: wt600,
                              )
                            ],
                          ),
                          CircleAvatar(
                            backgroundColor: blueF3FF,
                            radius: 12,
                            child: Icon(
                              Icons.keyboard_arrow_down,
                              color: blue3F9D,
                              size: 18,
                            ),
                          )
                        ],
                      ),
                    ),
                    sizedBoxHT25,
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                      height: height / 14,
                      width: width / 2,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.water_drop,
                                color: blue3F9D,
                              ),
                              sizedBoxWT5,
                              Text_Widget(
                                text: "Water Combinations",
                                fontSize: font12,
                                fontweight: wt600,
                              )
                            ],
                          ),
                          CircleAvatar(
                            backgroundColor: blueF3FF,
                            radius: 12,
                            child: Icon(
                              Icons.keyboard_arrow_down,
                              color: blue3F9D,
                              size: 18,
                            ),
                          )
                        ],
                      ),
                    ),
                    // 2nd column end
                    // sizedBoxHT1300
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
