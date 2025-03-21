import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/CancelOrder_showDialogue.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/Reschedule_ShowDialog.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/followUpCall_showDialogue.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class ActivityLogs_Widget extends StatelessWidget {
  const ActivityLogs_Widget({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<CustomerCareWebMainProvider>(
      builder: (context,value,child) {
        return Row(
          children: [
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
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: "Activity Logs",
                          fontSize: font14,
                          fontweight: wt600,
                          color: black1111,
                        ),
                        InkWell(
                          // onTap: ActivityLogsCustomTabWebScreen(),
                          child: Row(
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
                          ),
                        )
                      ],
                    ),
                  ),
                  sizedBoxHT5,

                  //2nd part
                  // Container(
                  //   padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                  //   width: width / 2.6,
                  //   decoration: BoxDecoration(
                  //     color: whiteFFFF,
                  //     borderRadius: BorderRadius.circular(20),
                  //     border: Border.all(color: greyE9E9),
                  //     boxShadow: [
                  //       BoxShadow(
                  //         color: black0000.withOpacity(0.1),
                  //         spreadRadius: -5,
                  //         blurRadius: 8,
                  //         offset: Offset(0, 2),
                  //       ),
                  //     ],
                  //   ),
                  //   child: Column(
                  //     children: [
                  //       Row(
                  //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //         children: [
                  //           Text_Widget(
                  //             text: "Phone Order",
                  //             fontSize: font12,
                  //             fontweight: wt600,
                  //             color: black1111,
                  //           ),
                  //           Container(
                  //             height: height / 35,
                  //             width: width / 15,
                  //             decoration: BoxDecoration(
                  //               color: orange9500.withAlpha(15),
                  //               borderRadius: BorderRadius.circular(18),
                  //             ),
                  //             child: Center(
                  //                 child: Text_Widget(
                  //               text: "Pending",
                  //               fontSize: font10,
                  //               color: orange9500,
                  //               fontweight: wt600,
                  //             )),
                  //           ),
                  //         ],
                  //       ),
                  //       sizedBoxHT5,
                  //       //next
                  //       Row(
                  //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //         children: [
                  //           Expanded(
                  //             child: Container(
                  //               child: ListView.builder(
                  //                 shrinkWrap: true,
                  //                 itemCount: 8,
                  //                 itemBuilder: (context, index) {
                  //                   return Row(
                  //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //                     children: [
                  //                       Row(
                  //                         children: [
                  //                           Text_Widget(
                  //                             text: "Five gallon ",
                  //                             fontSize: font12,
                  //                             fontweight: wt400,
                  //                             color: black1111,
                  //                           ),
                  //                           sizedBoxWT10,
                  //                           Text_Widget(
                  //                             text:  "1   34 AED",
                  //                             fontSize: font12,
                  //                             fontweight: wt500,
                  //                             color: black1111,
                  //                           ),
                  //                         ],
                  //                       ),
                  //                       // Row(
                  //                       //   children: [
                  //                       //     Text_Widget(
                  //                       //       text: "Delivery Time :",
                  //                       //       fontSize: font12,
                  //                       //       fontweight: wt400,
                  //                       //       color: grey5454,
                  //                       //     ),
                  //                       //     sizedBoxWT10,
                  //                       //     Text_Widget(
                  //                       //       text: "03:00 PM",
                  //                       //       fontSize: font12,
                  //                       //       fontweight: wt500,
                  //                       //       color: black1111,
                  //                       //     ),
                  //                       //   ],
                  //                       // ),
                  //                     ],
                  //                   );
                  //                 },
                  //               ),
                  //             ),
                  //           ),
                  //           Row(
                  //             children: [
                  //               Text_Widget(
                  //                 text: "Delivery Time :",
                  //                 fontSize: font12,
                  //                 fontweight: wt400,
                  //                 color: grey5454,
                  //               ),
                  //               sizedBoxWT10,
                  //               Text_Widget(
                  //                 text: "03:00 PM",
                  //                 fontSize: font12,
                  //                 fontweight: wt500,
                  //                 color: black1111,
                  //               ),
                  //             ],
                  //           ),
                  //         ],
                  //       ),
                  //       sizedBoxHT5,
                  //       //next
                  //       Row(
                  //         children: [
                  //           Text_Widget(
                  //             text: "01-07-2024  04:37 PM",
                  //             fontSize: font10,
                  //             fontweight: wt400,
                  //             color: grey5454,
                  //           ),
                  //         ],
                  //       ),
                  //       //1st container of 2nd part
                  //       sizedBoxHT5,
                  //       Container(
                  //         margin: EdgeInsets.symmetric(horizontal: 10),
                  //         width: width / 2.6,
                  //         height: height / 16,
                  //         decoration: BoxDecoration(
                  //             color: greyF4F4,
                  //             borderRadius: BorderRadius.circular(15)),
                  //         child: Row(
                  //           // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //           children: [
                  //             Container(
                  //               margin: EdgeInsets.symmetric(
                  //                   horizontal: 5, vertical: 5),
                  //               width: width / 5.8,
                  //               height: height / 10,
                  //               decoration: BoxDecoration(
                  //                   color: whiteFFFF,
                  //                   borderRadius: BorderRadius.circular(10)),
                  //               child: Padding(
                  //                 padding:
                  //                     const EdgeInsets.symmetric(horizontal: 10),
                  //                 child: Row(
                  //                   mainAxisAlignment:
                  //                       MainAxisAlignment.spaceBetween,
                  //                   children: [
                  //                     Text_Widget(
                  //                       text: "Upload Transaction Document",
                  //                       fontSize: font11,
                  //                       fontweight: wt400,
                  //                       color: black1111,
                  //                     ),
                  //                     Icon(
                  //                       Icons.add_photo_alternate,
                  //                       color: blue3F9D,
                  //                       size: 21,
                  //                     ),
                  //                   ],
                  //                 ),
                  //               ),
                  //             ),
                  //             sizedBoxWT40,
                  //             Column(
                  //               mainAxisAlignment: MainAxisAlignment.center,
                  //               children: [
                  //                 Container(
                  //                   height: height / 35,
                  //                   width: width / 10,
                  //                   decoration: BoxDecoration(
                  //                     color: whiteFFFF,
                  //                     borderRadius: BorderRadius.circular(18),
                  //                   ),
                  //                   child: Center(
                  //                       child: Text_Widget(
                  //                     text: "Transaction Verified",
                  //                     fontSize: font10,
                  //                     color: greenC759,
                  //                     fontweight: wt600,
                  //                   )),
                  //                 ),
                  //                 sizedBoxHT3,
                  //                 Text_Widget(
                  //                   text: "1-07-2024  04:37 PM",
                  //                   fontSize: font8,
                  //                   color: grey5454,
                  //                   fontweight: wt400,
                  //                 ),
                  //               ],
                  //             )
                  //           ],
                  //         ),
                  //       ),
                  //       sizedBoxHT15,
                  //       //buttons
                  //       Padding(
                  //         padding: const EdgeInsets.symmetric(horizontal: 10),
                  //         child: Row(
                  //           children: [
                  //             // Follow Up Call Button
                  //             InkWell(
                  //               onTap: () {
                  //                 showDialog(
                  //                   context: context,
                  //                   builder: (context) {
                  //                     return followUpCall_showDialogue();
                  //                   },
                  //                 );
                  //               },
                  //               child: Container(
                  //                   padding: EdgeInsets.symmetric(horizontal: 5),
                  //                   width: width / 9,
                  //                   height: height / 25,
                  //                   decoration: BoxDecoration(
                  //                       border: Border.all(color: blue3F9D),
                  //                       borderRadius: BorderRadius.circular(15)),
                  //                   child: Row(
                  //                     children: [
                  //                       Icon(
                  //                         Icons.phone,
                  //                         color: blue3F9D,
                  //                         size: 19,
                  //                       ),
                  //                       sizedBoxWT5,
                  //                       Text_Widget(
                  //                         text: "Follow Up Call",
                  //                         fontSize: font12,
                  //                         fontweight: wt500,
                  //                         color: blue3F9D,
                  //                       ),
                  //                     ],
                  //                   )),
                  //             ),
                  //             sizedBoxWT5, // Spacing between buttons
                  //             // Reschedule Button
                  //             InkWell(
                  //               onTap: () {
                  //                 showDialog(
                  //                   context: context,
                  //                   builder: (context) {
                  //                     return Reschedule_ShowDialog();
                  //                   },
                  //                 );
                  //               },
                  //               child: Container(
                  //                   padding: EdgeInsets.symmetric(horizontal: 5),
                  //                   width: width / 10,
                  //                   height: height / 25,
                  //                   decoration: BoxDecoration(
                  //                       border: Border.all(color: blue3F9D),
                  //                       borderRadius: BorderRadius.circular(15)),
                  //                   child: Row(
                  //                     children: [
                  //                       Icon(
                  //                         Icons.calendar_today,
                  //                         color: blue3F9D,
                  //                         size: 19,
                  //                       ),
                  //                       sizedBoxWT5,
                  //                       Text_Widget(
                  //                         text: "Reschedule",
                  //                         fontSize: font12,
                  //                         fontweight: wt500,
                  //                         color: blue3F9D,
                  //                       ),
                  //                     ],
                  //                   )),
                  //             ),
                  //             sizedBoxWT5, // Spacing between buttons
                  //
                  //             InkWell(
                  //               onTap: () {
                  //                 showDialog(
                  //                   context: context,
                  //                   builder: (context) {
                  //                     return CancelOrder_showDialogue();
                  //                   },
                  //                 );
                  //               },
                  //               child: Container(
                  //                   padding: EdgeInsets.symmetric(horizontal: 5),
                  //                   width: width / 10,
                  //                   height: height / 25,
                  //                   decoration: BoxDecoration(
                  //                       border: Border.all(color: red3B30),
                  //                       borderRadius: BorderRadius.circular(15)),
                  //                   child: Row(
                  //                     children: [
                  //                       Icon(
                  //                         Icons.cancel,
                  //                         color: red3B30,
                  //                         size: 21,
                  //                       ),
                  //                       sizedBoxWT5,
                  //                       Text_Widget(
                  //                         text: "Cancel Order",
                  //                         fontSize: font12,
                  //                         fontweight: wt500,
                  //                         color: red3B30,
                  //                       ),
                  //                     ],
                  //                   )),
                  //             ),
                  //
                  //             // Cancel Order Button
                  //           ],
                  //         ),
                  //       ),
                  //     ],
                  //   ),
                  // ),
                 value.phoneOrderList.isNotEmpty? ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: 1,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 33),
                        child: Container(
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
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text_Widget(
                                    text: "Phone Order",
                                    fontSize: font12,
                                    fontweight: wt600,
                                    color: black1111,
                                  ),
                                  Container(
                                    height: height / 35,
                                    width: width / 15,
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
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Container(
                                      child: ListView.builder(
                                        shrinkWrap: true,
                                        physics: NeverScrollableScrollPhysics(),
                                        itemCount: value.phoneOrderList.length,
                                        itemBuilder: (context, index) {
                                          final order = value.phoneOrderList[index];
                                          return Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                children: [
                                                  Text_Widget(
                                                    text: order.productName,
                                                    fontSize: font12,
                                                    fontweight: wt400,
                                                    color: black1111,
                                                  ),
                                                  sizedBoxWT10,
                                                  Text_Widget(
                                                    text: "${order.quantity} -  ${order.productPrice} AED",
                                                    fontSize: font12,
                                                    fontweight: wt500,
                                                    color: black1111,
                                                  ),
                                                ],
                                              ),
                                            ],
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                  Column(
                                    children: [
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
                                            fontSize: font12,
                                            fontweight: wt500,
                                            color: black1111,
                                          ),
                                        ],
                                      ), Row(
                                        children: [
                                          Text_Widget(
                                            text: "Delivery Date :",
                                            fontSize: font11,
                                            fontweight: wt400,
                                            color: grey5454,
                                          ),
                                          sizedBoxWT10,
                                          Text_Widget(
                                            text: "1-07-2024",
                                            fontSize: font12,
                                            fontweight: wt500,
                                            color: black1111,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              sizedBoxHT5,
                              //next
                              Row(
                                children: [
                                  Text_Widget(
                                    text: value.phoneOrderList[index].orderTime,
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: grey5454,
                                  ),
                                ],
                              ),
                              sizedBoxHT5,
                              Container(
                                margin: EdgeInsets.symmetric(horizontal: 10),
                                width: width / 2.6,
                                height: height / 16,
                                decoration: BoxDecoration(
                                    color: greyF4F4, borderRadius: BorderRadius.circular(15)),
                                child: Row(
                                  children: [
                                    Container(
                                      margin: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                                      width: width / 5.8,
                                      height: height / 10,
                                      decoration: BoxDecoration(
                                          color: whiteFFFF,
                                          borderRadius: BorderRadius.circular(10)),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 10),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text_Widget(
                                              text: "Upload Transaction Document",
                                              fontSize: font11,
                                              fontweight: wt400,
                                              color: black1111,
                                            ),
                                            Icon(
                                              Icons.add_photo_alternate,
                                              color: blue3F9D,
                                              size: 21,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    sizedBoxWT40,
                                    Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Container(
                                          height: height / 35,
                                          width: width / 10,
                                          decoration: BoxDecoration(
                                            color: whiteFFFF,
                                            borderRadius: BorderRadius.circular(18),
                                          ),
                                          child: Center(
                                              child: Text_Widget(
                                                text: "Transaction Verified",
                                                fontSize: font10,
                                                color: greenC759,
                                                fontweight: wt600,
                                              )),
                                        ),
                                        sizedBoxHT3,
                                        Text_Widget(
                                          text: "1-07-2024  04:37 PM",
                                          fontSize: font8,
                                          color: grey5454,
                                          fontweight: wt400,
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                              sizedBoxHT15,
                              //buttons
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 10),
                                child: Row(
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        showDialog(
                                          context: context,
                                          builder: (context) {
                                            return followUpCall_showDialogue();
                                          },
                                        );
                                      },
                                      child: Container(
                                          padding: EdgeInsets.symmetric(horizontal: 5),
                                          width: width / 9,
                                          height: height / 25,
                                          decoration: BoxDecoration(
                                              border: Border.all(color: blue3F9D),
                                              borderRadius: BorderRadius.circular(15)),
                                          child: Row(
                                            children: [
                                              Icon(
                                                Icons.phone,
                                                color: blue3F9D,
                                                size: 19,
                                              ),
                                              sizedBoxWT5,
                                              Text_Widget(
                                                text: "Follow Up Call",
                                                fontSize: font12,
                                                fontweight: wt500,
                                                color: blue3F9D,
                                              ),
                                            ],
                                          )),
                                    ),
                                    sizedBoxWT5,
                                    InkWell(
                                      onTap: () {
                                        showDialog(
                                          context: context,
                                          builder: (context) {
                                            return RescheduleShowDialog();
                                          },
                                        );
                                      },
                                      child: Container(
                                          padding: EdgeInsets.symmetric(horizontal: 5),
                                          width: width / 10,
                                          height: height / 25,
                                          decoration: BoxDecoration(
                                              border: Border.all(color: blue3F9D),
                                              borderRadius: BorderRadius.circular(15)),
                                          child: Row(
                                            children: [
                                              Icon(
                                                Icons.calendar_today,
                                                color: blue3F9D,
                                                size: 19,
                                              ),
                                              sizedBoxWT5,
                                              Text_Widget(
                                                text: "Reschedule",
                                                fontSize: font12,
                                                fontweight: wt500,
                                                color: blue3F9D,
                                              ),
                                            ],
                                          )),
                                    ),
                                    sizedBoxWT5,
                                    InkWell(
                                      onTap: () {
                                        showDialog(
                                          context: context,
                                          builder: (context) {
                                            return CancelOrder_showDialogue();
                                          },
                                        );
                                      },
                                      child: Container(
                                          padding: EdgeInsets.symmetric(horizontal: 5),
                                          width: width / 10,
                                          height: height / 25,
                                          decoration: BoxDecoration(
                                              border: Border.all(color: red3B30),
                                              borderRadius: BorderRadius.circular(15)),
                                          child: Row(
                                            children: [
                                              Icon(
                                                Icons.cancel,
                                                color: red3B30,
                                                size: 21,
                                              ),
                                              sizedBoxWT5,
                                              Text_Widget(
                                                text: "Cancel Order",
                                                fontSize: font12,
                                                fontweight: wt500,
                                                color: red3B30,
                                              ),
                                            ],
                                          )),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ):Text("No order"),

                  sizedBoxHT10,
                  //3rd part
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                    height: height / 4.6,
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
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(
                              text: "Complaint - Service",
                              fontSize: font12,
                              fontweight: wt600,
                              color: black1111,
                            ),
                            Container(
                              height: height / 35,
                              width: width / 15,
                              decoration: BoxDecoration(
                                color: greenC759.withAlpha(15),
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: Center(
                                  child: Text_Widget(
                                text: "Resolved",
                                fontSize: font10,
                                color: greenC759,
                                fontweight: wt600,
                              )),
                            ),
                          ],
                        ),
                        sizedBoxHT5,
                        //next
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(
                              text: "Dissatisfied with delivery time",
                              fontSize: font12,
                              fontweight: wt400,
                              color: black1111,
                            ),
                            sizedBoxWT10,
                            Text_Widget(
                              text: "By Salman Ali",
                              fontSize: font12,
                              fontweight: wt500,
                              color: grey5454,
                            ),
                          ],
                        ),
                        sizedBoxHT5,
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
                        sizedBoxHT15,
                        //buttons
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            OutlinedButton.icon(
                              onPressed: () {},
                              icon: Icon(Icons.call, color: blue3F9D),
                              label: Text_Widget(
                                text: "Follow Up Call",
                                fontSize: font12,
                                fontweight: wt500,
                                color: blue3F9D,
                              ),
                              style: OutlinedButton.styleFrom(
                                side: BorderSide(color: blue3F9D),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  sizedBoxHT10,
                  //4th part
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                    height: height / 6,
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
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(
                              text: "Customer Details Edited",
                              fontSize: font12,
                              fontweight: wt600,
                              color: black1111,
                            ),
                            Text_Widget(
                              text: "By Salman Ali",
                              fontSize: font12,
                              color: grey5454,
                              fontweight: wt500,
                            ),
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Text_Widget(
                                  text: "Previous Room Number : ",
                                  fontSize: font12,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                Text_Widget(
                                  text: "102",
                                  fontSize: font12,
                                  fontweight: wt500,
                                  color: black1111,
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Text_Widget(
                                  text: "Room Number Edited as: ",
                                  fontSize: font12,
                                  fontweight: wt400,
                                  color: grey5454,
                                ),
                                Text_Widget(
                                  text: "104",
                                  fontSize: font12,
                                  fontweight: wt500,
                                  color: black1111,
                                ),
                              ],
                            ),
                          ],
                        ),
                        sizedBoxHT10,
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
                  sizedBoxHT10,
                ],
              ),
            ),
          ],
        );
      }
    );
  }
}
