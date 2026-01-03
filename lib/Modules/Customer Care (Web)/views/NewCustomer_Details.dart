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
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Customerdetails_Viewmore.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/ThreeDropDown_Containers.dart';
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
            appbarWithblue(from: "Customer Care",),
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
                        width: width / 2.35,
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
                        width: width / 2.35,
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
                                        text: "Voerijiew More",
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

                      // Buttons_customerDetails(custID: "",region: "",),

                      sizedBoxHT120,
                    ],
                  ),
                ),

                // 2nd column
                // next column start product details
                sizedBoxWT25,
                Column(
                  children: [
                    sizedBoxHT10,
                    // Start product status container
                    Container(
                      height: height / 1,
                      width: width / 1.98,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        children: [
                          Customerdetails_Viewmore(CustID: '',),
                          // Container(
                          //   height: height / 2,
                          //   width: width / 2.1,
                          //   decoration: BoxDecoration(
                          //     color: whiteFFFF,
                          //     borderRadius: BorderRadius.circular(25),
                          //   ),
                          //   child:
                          // ),
                          // sizedBoxHT45,
                        ],
                      ),
                    ),
                    // product status container end

                    sizedBoxHT25,
                    // information
                    ThreeDropDown_Containers(),
                    sizedBoxHT45,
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
