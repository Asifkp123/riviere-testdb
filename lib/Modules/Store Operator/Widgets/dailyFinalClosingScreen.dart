import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../views/navBar_StoreOperator/navBar_storeOperator.dart';

class Dailyfinalclosingscreen extends StatelessWidget {
  const Dailyfinalclosingscreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> items = [
      {"label": "Mini Water Dispenser", "count": 3},
      {"label": "Bottle Rak", "count": 1},
      {"label": "330 ml x 24 Pcs", "count": 5},
    ];
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
            title: "Daily Closing Data",
            onBackPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => NavBar_storeOparator()),
              );
            },
            height: height / 12.7),
        body: SingleChildScrollView(
            child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //Container(
              //   margin: EdgeInsets.symmetric(
              //     horizontal: 16,
              //   ),
              //   padding: EdgeInsets.symmetric(horizontal: 10, vertical: 16),
              //   decoration: BoxDecoration(
              //     color: whiteFFFF,
              //     borderRadius: BorderRadius.circular(22),
              //     boxShadow: [
              //       BoxShadow(
              //         color: grey.withOpacity(0.1),
              //         spreadRadius: 0,
              //         blurRadius: 2,
              //         offset: const Offset(0, 0),
              //       ),
              //     ],
              //   ),
              //   child: HorizontalCalendar(),
              // ),
              //
              sizedBoxHT16,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: SizedBox(
                  height: height / 15,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Container(
                          height: height / 18,
                          padding:
                              EdgeInsets.symmetric(horizontal: 8, vertical: 12),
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
                            children: [
                              CircleAvatar(
                                backgroundColor: yellowFFEB,
                                radius: 7,
                              ),
                              sizedBoxWT5,
                              Text_Widget(text: 'Warehouse', fontSize: font12),
                              sizedBoxWT20,
                              CircleAvatar(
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
                          )),
                    ],
                  ),
                ),
              ),
              sizedBoxHT10,
              Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: yellowFFEB,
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
                              Text_Widget(
                                text: 'Warehouse AUH',
                                fontSize: font16,
                                fontweight: wt500,
                              ),
                              Text_Widget(
                                text: '08/12/2024',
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
                                text: 'Approved',
                                fontSize: font14,
                                fontweight: wt500,
                                color: greenB315,
                              ),
                              Text_Widget(
                                text: '10:00 AM',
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
                        {'label': 'Cooler', 'count': '3'},
                        {'label': 'Dispenser', 'count': '4'},
                        {'label': 'Bottle Rak', 'count': '4'},
                        {'label': '330 ml Bottle', 'count': '100'},
                      ],
                      icon: CupertinoIcons.arrow_up_circle_fill,
                      color: greenA140,
                      backgroundColor: greenFFCC,
                    ),
                    StockTransferContainer_Widget(
                      title: 'Unloaded',
                      filledCount: 10,
                      emptyCount: 20,
                      items: [
                        {'label': 'Cooler', 'count': '3'},
                        {'label': 'Dispenser', 'count': '4'},
                        {'label': 'Bottle Rak', 'count': '4'},
                        {'label': '330 ml Bottle', 'count': '100'},
                      ],
                      icon: CupertinoIcons.arrow_down_circle_fill,
                      backgroundColor: redE4E0,
                    ),
                    sizedBoxHT5,
                    // PrimaryButton_Widget(
                    //     text: 'Approve',
                    //     backgroundColor: blue8ED0,
                    //     width: width / 1,
                    //     height: height / 18,
                    //     onPressed: () {})
                  ],
                ),
              ),
              sizedBoxHT10,
              Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: blueF3FF,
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
                                    CupertinoIcons.arrow_up_circle_fill,
                                    color: greenA140,
                                    size: 18,
                                  ),
                                  sizedBoxWT3,
                                  Text_Widget(
                                    text: 'Transfer To : ',
                                    fontSize: font16,
                                    fontweight: wt500,
                                  ),
                                  Text_Widget(
                                    text: 'Route 103',
                                    fontSize: font16,
                                    fontweight: wt500,
                                  ),
                                ],
                              ),
                              Text_Widget(
                                text: '08/12/2024',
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
                                text: 'Approved',
                                fontSize: font14,
                                fontweight: wt500,
                                color: greenB315,
                              ),
                              Text_Widget(
                                text: '10:00 AM',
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
                      backgroundColor: greenFFCC,
                      filledCount: 10,
                      emptyCount: 20,
                      items: [
                        {'label': 'Cooler', 'count': '3'},
                        {'label': 'Dispenser', 'count': '4'},
                        {'label': 'Bottle Rak', 'count': '4'},
                        {'label': '330 ml Bottle', 'count': '100'},
                      ],
                    ),
                  ],
                ),
              ),
              sizedBoxHT10,
              Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: blueF3FF,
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
                                    CupertinoIcons.arrow_down_circle_fill,
                                    color: grey5D5D,
                                    size: 18,
                                  ),
                                  sizedBoxWT3,
                                  Text_Widget(
                                    text: 'Transfer From : ',
                                    fontSize: font16,
                                    fontweight: wt500,
                                  ),
                                  Text_Widget(
                                    text: 'Route 102',
                                    fontSize: font16,
                                    fontweight: wt500,
                                  ),
                                ],
                              ),
                              Text_Widget(
                                text: '08/12/2024',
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
                                text: 'Approved',
                                fontSize: font14,
                                fontweight: wt500,
                                color: greenB315,
                              ),
                              Text_Widget(
                                text: '10:00 AM',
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
                      filledCount: 10,
                      emptyCount: 20,
                      items: [
                        {'label': 'Cooler', 'count': '3'},
                        {'label': 'Dispenser', 'count': '4'},
                        {'label': 'Bottle Rak', 'count': '4'},
                        {'label': '330 ml Bottle', 'count': '100'},
                      ],
                      backgroundColor: redE4E0,
                    ),
                  ],
                ),
              ),
            ],
          ),
        )),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.all(10.0),
          child: PrimaryButton_Widget(
              text: "Continue",
              onPressed: () {
                Navigator.pop(context);
              }),
        ));
  }
}
