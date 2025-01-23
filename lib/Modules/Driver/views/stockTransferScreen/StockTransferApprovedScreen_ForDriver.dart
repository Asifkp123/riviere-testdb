import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class StockTransferApprovedScreenForDriver extends StatelessWidget {
  const StockTransferApprovedScreenForDriver(
      {super.key,
      this.warehouseBackground,
      this.warehouseinnerCardBackground,
      this.routBackground,
      this.routinnerCardBackground});
  final Color? warehouseBackground;
  final Color? warehouseinnerCardBackground;
  final Color? routBackground;
  final Color? routinnerCardBackground;
  @override
  Widget build(BuildContext context) {
    final List<String> transfer = ["Transfer To:", "Transfer To:", "Transfer From:","Transfer To:"];
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            // margin: EdgeInsets.symmetric(
            //   horizontal: 16,
            // ),
            // padding: EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(
                  color: grey.withOpacity(0.1),
                  spreadRadius: 0,
                  blurRadius: 2,
                  offset: const Offset(0, 0),
                ),
              ],
            ),
            child: HorizontalCalendar(),
          ),
          sizedBoxHT16,
          SizedBox(
            height: 45,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Container(
                    height: height / 16,
                    padding: EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      color: whiteFFFF,
                      boxShadow: [
                        BoxShadow(
                          color: grey.withOpacity(0.1),
                          spreadRadius: 0,
                          blurRadius: 2,
                          offset: const Offset(0, 0),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: yellowFFEB,
                              radius: 7,
                            ),
                            sizedBoxWT5,
                            Text_Widget(text: 'Warehouse', fontSize: font12),
                          ],
                        ),
                        Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: blueF3FF,
                              radius: 7,
                            ),
                            sizedBoxWT5,
                            Text_Widget(text: 'Route', fontSize: font12),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                sizedBoxWT10,
                Container(
                    width: width / 3,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      color: whiteFFFF,
                      boxShadow: [
                        BoxShadow(
                          color: grey.withOpacity(0.1),
                          spreadRadius: 0,
                          blurRadius: 2,
                          offset: const Offset(0, 0),
                        ),
                      ],
                    ),
                    child: const DropDownButton_Widget(
                      items: ["All", 'Warehouse', 'Route'],
                      label: 'All',
                      fontSize: 14,
                      textColor: black1111,
                      fontWeight: FontWeight.w400,
                    )),
              ],
            ),
          ),
          ListView.separated(
            // physics: ScrollPhysics(),
            physics: NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: 3,
            itemBuilder: (context, index) {
              return Container(
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
                decoration: BoxDecoration(
                  color: warehouseBackground ?? yellowFFEB,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: grey.withOpacity(0.1),
                      spreadRadius: 0.8,
                      blurRadius: 1.8,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                child:Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text_Widget(
                                text:"Warehouse AUH",
                                fontSize: font16,
                                fontweight: wt500,
                              ),
                              Text_Widget(
                                text:"08/12/2024",
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text_Widget(
                                text: "Approve",
                                fontSize: font14,
                                fontweight: wt500,
                                color: red30000,
                              ),
                              Text_Widget(
                                text: "10:00 AM",
                                fontSize: font14,
                                fontweight: wt500,
                                color: grey5454,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    StockTransferContainer_Widget(
                      title: 'Loaded',
                      filledCount:10,
                      emptyCount: 20,
                      items: [
                        {'label': 'Hot&Cool dispenser', 'count': '3'},
                        {'label': 'Bottle Rak ', 'count': '4'},
                        {'label': '330 ml Bottle', 'count': '100'},
                        {'label': 'Manual pump', 'count': '10'},
                      ],
                      icon: CupertinoIcons.arrow_up_circle_fill,
                      color: greenA140,
                      backgroundColor: warehouseinnerCardBackground ?? greenFFCC,
                    ),
                    StockTransferContainer_Widget(
                      title: 'Unloaded',
                      filledCount:5,
                      emptyCount: 25,
                      items: [
                        {'label': 'Hot&Cool dispenser', 'count': '3'},
                        {'label': 'Bottle Rak ', 'count': '4'},
                        {'label': '330 ml Bottle', 'count': '100'},
                        {'label': 'Manual pump', 'count': '10'},
                      ],
                      icon: CupertinoIcons.arrow_down_circle_fill,
                      backgroundColor: warehouseinnerCardBackground ?? redE4E0,
                    ),

                  ],
                ),
              );
            }, separatorBuilder: (context, index) {
            return sizedBoxHT10;
          }, ),


          sizedBoxHT10,
          ///transer to
          ListView.separated(
            itemCount: 3,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              // Determine if the transfer is "To" or "From"
              bool isTransferTo = transfer[index] == "Transfer To:";
              return Container(
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
                //margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: routBackground ?? blueF3FF,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: grey.withOpacity(0.2),
                      spreadRadius: 1,
                      blurRadius: 4,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                child:Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(isTransferTo?
                                  CupertinoIcons.arrow_up_circle_fill:CupertinoIcons.arrow_down_circle_fill,
                                    color: isTransferTo?greenA140:grey5D5D,
                                    size: 18,
                                  ),
                                  sizedBoxWT3,
                                  Text_Widget(
                                    text: transfer[index],
                                    fontSize: font16,
                                    fontweight: wt500,
                                  ),
                                  Text_Widget(
                                    text: "Route 105",
                                    fontSize: font16,
                                    fontweight: wt500,
                                  ),
                                ],
                              ),
                              Text_Widget(
                                text: "08/12/2024",
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text_Widget(
                                text: "Approve",
                                fontSize: font14,
                                fontweight: wt500,
                                color: red30000,
                              ),
                              Text_Widget(
                                text: "10:00 AM",
                                fontSize: font14,
                                fontweight: wt500,
                                color: grey5454,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    // Stock transfer container color based on transfer direction
                    StockTransferContainer_Widget(
                      backgroundColor:isTransferTo? greenFFCC:redE4E0,
                      // backgroundColor: routinnerCardBackground ?? greenFFCC,
                      filledCount: 10,
                      emptyCount: 20,
                      items: [
                        {'label': 'Hot&Cool dispenser', 'count': '3'},
                        {'label': 'Bottle Rak ', 'count': '4'},
                        {'label': '330 ml Bottle', 'count': '100'},
                        {'label': 'Manual pump', 'count': '10'},
                      ],
                    ),

                  ],
                ),
              );
            }, separatorBuilder: (context, index) {
            return sizedBoxHT10;
          },),

          // sizedBoxHT10,
          // Container(
          //   padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
          //   //margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          //   decoration: BoxDecoration(
          //     color: warehouseBackground ?? yellowFFEB,
          //     borderRadius: BorderRadius.circular(16),
          //     boxShadow: [
          //       BoxShadow(
          //         color: grey.withOpacity(0.2),
          //         spreadRadius: 1,
          //         blurRadius: 4,
          //         offset: const Offset(0, 1),
          //       ),
          //     ],
          //   ),
          //   child: Column(
          //     children: [
          //       Row(
          //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //         children: [
          //           SizedBox(
          //             child: Column(
          //               crossAxisAlignment: CrossAxisAlignment.start,
          //               children: [
          //                 Text_Widget(
          //                   text: 'Warehouse AUH',
          //                   fontSize: font16,
          //                   fontweight: wt500,
          //                 ),
          //                 Text_Widget(
          //                   text: '08/12/2024',
          //                   fontSize: font14,
          //                   fontweight: wt500,
          //                 ),
          //               ],
          //             ),
          //           ),
          //           SizedBox(
          //             child: Column(
          //               crossAxisAlignment: CrossAxisAlignment.end,
          //               children: [
          //                 Text_Widget(
          //                   text: 'Approved',
          //                   fontSize: font14,
          //                   fontweight: wt500,
          //                   color: greenB315,
          //                 ),
          //                 Text_Widget(
          //                   text: '10:00 AM',
          //                   fontSize: font14,
          //                   fontweight: wt500,
          //                   color: grey5454,
          //                 ),
          //               ],
          //             ),
          //           ),
          //         ],
          //       ),
          //       StockTransferContainer_Widget(
          //         title: 'Loaded',
          //         filledCount: 10,
          //         emptyCount: 20,
          //         items: [
          //           {'label': 'Hot&Cool dispenser', 'count': '3'},
          //           {'label': 'Bottle Rak ', 'count': '4'},
          //           {'label': '330 ml Bottle', 'count': '100'},
          //           {'label': 'Manual pump', 'count': '10'},
          //         ],
          //         icon: CupertinoIcons.arrow_up_circle_fill,
          //         color: greenA140,
          //         backgroundColor: warehouseinnerCardBackground ?? greenFFCC,
          //       ),
          //       StockTransferContainer_Widget(
          //         title: 'Unloaded',
          //         filledCount: 10,
          //         emptyCount: 20,
          //         items: [
          //           {'label': 'Hot&Cool dispenser', 'count': '3'},
          //           {'label': 'Bottle Rak ', 'count': '4'},
          //           {'label': '330 ml Bottle', 'count': '100'},
          //           {'label': 'Manual pump', 'count': '10'},
          //         ],
          //         icon: CupertinoIcons.arrow_down_circle_fill,
          //         backgroundColor: warehouseinnerCardBackground ?? redE4E0,
          //       ),
          //       sizedBoxHT5,
          //       // PrimaryButton_Widget(
          //       //     text: 'Approve',
          //       //     backgroundColor: blue8ED0,
          //       //     width: width / 1,
          //       //     height: height / 18,
          //       //     onPressed: () {})
          //     ],
          //   ),
          // ),
          // sizedBoxHT10,
          // Container(
          //   padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
          //   // margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          //   decoration: BoxDecoration(
          //     color: routBackground ?? blueF3FF,
          //     borderRadius: BorderRadius.circular(16),
          //     boxShadow: [
          //       BoxShadow(
          //         color: grey.withOpacity(0.2),
          //         spreadRadius: 1,
          //         blurRadius: 4,
          //         offset: const Offset(0, 1),
          //       ),
          //     ],
          //   ),
          //   child: Column(
          //     children: [
          //       Row(
          //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //         children: [
          //           SizedBox(
          //             child: Column(
          //               crossAxisAlignment: CrossAxisAlignment.start,
          //               children: [
          //                 Row(
          //                   children: [
          //                     Icon(
          //                       CupertinoIcons.arrow_up_circle_fill,
          //                       color: greenA140,
          //                       size: 18,
          //                     ),
          //                     sizedBoxWT3,
          //                     Text_Widget(
          //                       text: 'Transfer To : ',
          //                       fontSize: font16,
          //                       fontweight: wt500,
          //                     ),
          //                     Text_Widget(
          //                       text: 'Route 103',
          //                       fontSize: font16,
          //                       fontweight: wt500,
          //                     ),
          //                   ],
          //                 ),
          //                 Text_Widget(
          //                   text: '08/12/2024',
          //                   fontSize: font14,
          //                   fontweight: wt500,
          //                 ),
          //               ],
          //             ),
          //           ),
          //           SizedBox(
          //             child: Column(
          //               crossAxisAlignment: CrossAxisAlignment.end,
          //               children: [
          //                 Text_Widget(
          //                   text: 'Approved',
          //                   fontSize: font14,
          //                   fontweight: wt500,
          //                   color: greenB315,
          //                 ),
          //                 Text_Widget(
          //                   text: '10:00 AM',
          //                   fontSize: font14,
          //                   fontweight: wt500,
          //                   color: grey5454,
          //                 ),
          //               ],
          //             ),
          //           ),
          //         ],
          //       ),
          //       StockTransferContainer_Widget(
          //         backgroundColor: routinnerCardBackground ?? greenFFCC,
          //         filledCount: 10,
          //         emptyCount: 20,
          //         items: [
          //           {'label': 'Hot&Cool dispenser', 'count': '3'},
          //           {'label': 'Bottle Rak ', 'count': '4'},
          //           {'label': '330 ml Bottle', 'count': '100'},
          //           {'label': 'Manual pump', 'count': '10'},
          //         ],
          //       ),
          //     ],
          //   ),
          // ),
          // sizedBoxHT10,
          // Container(
          //   padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
          //   //margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          //   decoration: BoxDecoration(
          //     color: routBackground ?? blueF3FF,
          //     borderRadius: BorderRadius.circular(16),
          //     boxShadow: [
          //       BoxShadow(
          //         color: grey.withOpacity(0.2),
          //         spreadRadius: 1,
          //         blurRadius: 4,
          //         offset: const Offset(0, 1),
          //       ),
          //     ],
          //   ),
          //   child: Column(
          //     children: [
          //       Row(
          //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //         children: [
          //           SizedBox(
          //             child: Column(
          //               crossAxisAlignment: CrossAxisAlignment.start,
          //               children: [
          //                 Row(
          //                   children: [
          //                     Icon(
          //                       CupertinoIcons.arrow_down_circle_fill,
          //                       color: grey5D5D,
          //                       size: 18,
          //                     ),
          //                     sizedBoxWT3,
          //                     Text_Widget(
          //                       text: 'Transfer From : ',
          //                       fontSize: font16,
          //                       fontweight: wt500,
          //                     ),
          //                     Text_Widget(
          //                       text: 'Route 102',
          //                       fontSize: font16,
          //                       fontweight: wt500,
          //                     ),
          //                   ],
          //                 ),
          //                 Text_Widget(
          //                   text: '08/12/2024',
          //                   fontSize: font14,
          //                   fontweight: wt500,
          //                 ),
          //               ],
          //             ),
          //           ),
          //           SizedBox(
          //             child: Column(
          //               crossAxisAlignment: CrossAxisAlignment.end,
          //               children: [
          //                 Text_Widget(
          //                   text: 'Approved',
          //                   fontSize: font14,
          //                   fontweight: wt500,
          //                   color: greenB315,
          //                 ),
          //                 Text_Widget(
          //                   text: '10:00 AM',
          //                   fontSize: font14,
          //                   fontweight: wt500,
          //                   color: grey5454,
          //                 ),
          //               ],
          //             ),
          //           ),
          //         ],
          //       ),
          //       StockTransferContainer_Widget(
          //         filledCount: 10,
          //         emptyCount: 20,
          //         items: [
          //           {'label': 'Hot&Cool dispenser', 'count': '3'},
          //           {'label': 'Bottle Rak ', 'count': '4'},
          //           {'label': '330 ml Bottle', 'count': '100'},
          //           {'label': 'Manual pump', 'count': '10'},
          //         ],
          //         backgroundColor: routinnerCardBackground ?? redE4E0,
          //       ),
          //     ],
          //   ),
          // ),
          // sizedBoxHT120,
        ],
      ),
    );
  }
}
