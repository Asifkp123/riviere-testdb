import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Widgets/StockTransferContainerSeparate_Widget.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class StockTransferPendingScreenForDriver extends StatelessWidget {
  const StockTransferPendingScreenForDriver(
      {super.key,
      this.warehouseBackground,
      this.routBackground,
      this.warehouseinnerCardBackground,
      this.routinnerCardBackground});
  final Color? warehouseBackground;
  final Color? warehouseinnerCardBackground;
  final Color? routBackground;
  final Color? routinnerCardBackground;

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> warehouseData = [
      {
        'name': 'Warehouse AUH',
        'status': 'Pending',
        'date': '08/12/2024',
        'time': '10:00 AM',
        'loaded': {'filled': 10, 'empty': 20},
        'unloaded': {'filled': 5, 'empty': 25},
      },
      {
        'name': 'Warehouse DXB',
        'status': 'Pending',
        'date': '09/12/2024',
        'time': '11:00 AM',
        'loaded': {'filled': 15, 'empty': 10},
        'unloaded': {'filled': 8, 'empty': 12},
      },
      {
        'name': 'Warehouse AUX',
        'status': 'Pending',
        'date': '10/12/2024',
        'time': '09:30 AM',
        'loaded': {'filled': 20, 'empty': 30},
        'unloaded': {'filled': 10, 'empty': 20},
      },
    ];

    ///for transfer to
    final List<String> routenames = ["Route 101", "Route 102", "Route 103"];
    final List<String> statuses = ["Pending", "Pending", "Pending"];
    final List<String> dates = ["08/12/2024", "07/12/2024", "09/12/2024"];
    final List<String> times = ["10:00 AM", "2:00 PM", "4:00 PM"];
    final List<int> filledCounts = [10, 15, 20];
    final List<int> emptyCounts = [20, 10, 15];

    ///for transfer from
    final List<String> routefromnames = ["Route 101", "Route 102", "Route 103"];
    final List<String> statusesfrom = ["Pending", "Pending", "Pending"];
    final List<String> datesfrom = ["08/12/2024", "07/12/2024", "09/12/2024"];
    final List<String> timesfrom = ["10:00 AM", "2:00 PM", "4:00 PM"];
    final List<int> filledfromCounts = [10, 15, 20];
    final List<int> emptyfromCounts = [20, 10, 15];

    final List<String> transfer = [
      "Transfer To:",
      "Transfer To:",
      "Transfer From:",
      "Transfer To:"
    ];

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 0),
          child: SizedBox(
            height: 45,
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 5, vertical: 15),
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
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const CircleAvatar(
                          backgroundColor: yellowFFEB,
                          radius: 7,
                        ),
                        sizedBoxWT5,
                        Text_Widget(text: 'Warehouse', fontSize: font12),
                        sizedBoxWT20,
                        const CircleAvatar(
                          backgroundColor: blueF3FF,
                          radius: 7,
                        ),
                        sizedBoxWT5,
                        Text_Widget(text: 'Route', fontSize: font12),
                      ],
                    ),
                  ),
                ),
                sizedBoxWT10,
                Container(
                    // padding: EdgeInsets.symmetric(vertical: 0),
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
        ),
        sizedBoxHT10,

        ///warehouse
        //   Container(
        //     padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        //     decoration: BoxDecoration(
        //       color: warehouseBackground ?? yellowFFEB,
        //       borderRadius: BorderRadius.circular(16),
        //       boxShadow: [
        //         BoxShadow(
        //           color: grey.withOpacity(0.1),
        //           spreadRadius: 0.8,
        //           blurRadius: 1.8,
        //           offset: const Offset(0, 1),
        //         ),
        //       ],
        //     ),
        //     child: Column(
        //       children: [
        //         ListView.separated(
        //           itemCount: 3,
        //           shrinkWrap: true,
        //
        //           physics: NeverScrollableScrollPhysics(),
        //           separatorBuilder: (context, index) {
        //             return Divider(
        //               color: grey.withOpacity(0.2),
        //               thickness: 1,
        //             );
        //           },
        //           itemBuilder: (context, index) {
        //             final datta=warehouseData[index];
        //             return Container(
        //               child: Column(
        //                 children: [
        //                   Row(
        //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //                     children: [
        //                       SizedBox(
        //                         child: Column(
        //                           crossAxisAlignment: CrossAxisAlignment.start,
        //                           children: [
        //                             Text_Widget(
        //                               text:datta['name'],
        //                               fontSize: font16,
        //                               fontweight: wt500,
        //                             ),
        //                             Text_Widget(
        //                               text: datta['date'],
        //                               fontSize: font14,
        //                               fontweight: wt500,
        //                             ),
        //                           ],
        //                         ),
        //                       ),
        //                       SizedBox(
        //                         child: Column(
        //                           crossAxisAlignment: CrossAxisAlignment.end,
        //                           children: [
        //                             Text_Widget(
        //                               text: datta['status'],
        //                               fontSize: font14,
        //                               fontweight: wt500,
        //                               color: red30000,
        //                             ),
        //                             Text_Widget(
        //                               text: datta['time'],
        //                               fontSize: font14,
        //                               fontweight: wt500,
        //                               color: grey5454,
        //                             ),
        //                           ],
        //                         ),
        //                       ),
        //                     ],
        //                   ),
        //                   StockTransferContainer_Widget(
        //                     title: 'Loaded',
        //                     filledCount: datta['loaded']['filled'],
        //                     emptyCount: datta['loaded']['empty'],
        //                     items: [
        //                       {'label': 'Hot&Cool dispenser', 'count': '3'},
        //                       {'label': 'Bottle Rak ', 'count': '4'},
        //                       {'label': '330 ml Bottle', 'count': '100'},
        //                       {'label': 'Manual pump', 'count': '10'},
        //                     ],
        //                     icon: CupertinoIcons.arrow_up_circle_fill,
        //                     color: greenA140,
        //                     backgroundColor: warehouseinnerCardBackground ?? greenFFCC,
        //                   ),
        //                   StockTransferContainer_Widget(
        //                     title: 'Unloaded',
        //                     filledCount: datta['unloaded']['filled'],
        //                     emptyCount: datta['unloaded']['empty'],
        //                     items: [
        //                       {'label': 'Hot&Cool dispenser', 'count': '3'},
        //                       {'label': 'Bottle Rak ', 'count': '4'},
        //                       {'label': '330 ml Bottle', 'count': '100'},
        //                       {'label': 'Manual pump', 'count': '10'},
        //                     ],
        //                     icon: CupertinoIcons.arrow_down_circle_fill,
        //                     backgroundColor: warehouseinnerCardBackground ?? redE4E0,
        //                   ),
        //                   sizedBoxHT10,
        //                   PrimaryButton_Widget(
        //                     text: 'Approve',
        //                     backgroundColor: blue8ED0,
        //                     width: width / 1,
        //                     height: height / 18,
        //                     onPressed: () {
        //                       print("approve button clicked ");
        //                     },
        //                   ),
        //                 ],
        //               ),
        //             );
        //           },
        //         ),
        //       ],
        //     ),
        //   ),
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
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: "Warehouse AUH",
                              fontSize: font16,
                              fontweight: wt500,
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
                              text: "Pending",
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
                    filledCount: 10,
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
                    filledCount: 5,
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
                  sizedBoxHT10,
                  PrimaryButton_Widget(
                    text: 'Approve',
                    backgroundColor: blue8ED0,
                    width: width / 1,
                    height: height / 18,
                    onPressed: () {
                      print("approve button clicked ");
                    },
                  ),
                ],
              ),
            );
          },
          separatorBuilder: (context, index) {
            return sizedBoxHT10;
          },
        ),

        sizedBoxHT10,

        ///transer to
        ListView.separated(
          itemCount: 4,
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
              child: Column(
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
                                Icon(
                                  isTransferTo
                                      ? CupertinoIcons.arrow_up_circle_fill
                                      : CupertinoIcons.arrow_down_circle_fill,
                                  color: isTransferTo ? greenA140 : grey5D5D,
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
                              text: "Pending",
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
                    backgroundColor: isTransferTo ? greenFFCC : redE4E0,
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
                  sizedBoxHT10,
                  PrimaryButton_Widget(
                    text: 'Approve',
                    backgroundColor: blue8ED0,
                    width: width / 1,
                    height: height / 18,
                    onPressed: () {
                      print("approve button clicked ");
                    },
                  ),
                ],
              ),
            );
          },
          separatorBuilder: (context, index) {
            return sizedBoxHT10;
          },
        ),

        sizedBoxHT10,

        // ///
        // Container(
        //   padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        //   // margin: const EdgeInsets.symmetric(horizontal: 16),
        //   decoration: BoxDecoration(
        //     color: routBackground ?? blueF3FF,
        //     borderRadius: BorderRadius.circular(16),
        //     boxShadow: [
        //       BoxShadow(
        //         color: grey.withOpacity(0.1),
        //         spreadRadius: 0.8,
        //         blurRadius: 1.8,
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
        //                     const Icon(
        //                       CupertinoIcons.arrow_up_circle_fill,
        //                       color: greenA140,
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
        //                   text: 'Pending',
        //                   fontSize: font14,
        //                   fontweight: wt500,
        //                   color: red30000,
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
        //       sizedBoxHT16,
        //       const StockTransferContainerSeparate_Widget(
        //         statusText: 'Filled',
        //         count: '15',
        //         backgroundColor: greenFFCC,
        //       ),
        //       sizedBoxHT16,
        //       Row(
        //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //         children: [
        //           SizedBox(
        //             child: Row(
        //               children: [
        //                 const Icon(
        //                   CupertinoIcons.arrow_down_circle_fill,
        //                   color: grey5D5D,
        //                   size: 18,
        //                 ),
        //                 sizedBoxWT3,
        //                 Text_Widget(
        //                   text: 'Transfer From : ',
        //                   fontSize: font16,
        //                   fontweight: wt500,
        //                 ),
        //                 Text_Widget(
        //                   text: 'Route 102',
        //                   fontSize: font16,
        //                   fontweight: wt500,
        //                 ),
        //               ],
        //             ),
        //           ),
        //           SizedBox(
        //             child: Text_Widget(
        //               text: 'Pending',
        //               fontSize: font14,
        //               fontweight: wt500,
        //               color: red30000,
        //             ),
        //           ),
        //         ],
        //       ),
        //       sizedBoxHT16,
        //       const StockTransferContainerSeparate_Widget(
        //         statusText: 'Empty',
        //         count: '10',
        //         backgroundColor: redE4E0,
        //       )
        //     ],
        //   ),
        // ),
        // sizedBoxHT120,
      ],
    );
  }
}
