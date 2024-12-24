import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dashboardScreenControllerForStoreManager.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class TransferStatusStoreweb extends StatelessWidget {
  TransferStatusStoreweb({super.key});

  final List<Map<String, dynamic>> petBottlesData = [
    {
      "image": 'assets/petBottles/petBottle.png',
      "text": '330 ml',
      "count": '80'
    },
    {
      "image": 'assets/petBottles/petBottle.png',
      "text": '500 ml',
      "count": '60'
    },
    {
      "image": 'assets/petBottles/petBottle.png',
      "text": '1.5 Ltr',
      "count": '40'
    },
  ];

  final List<Map<String, dynamic>> accessoriesData = [
    {
      "image": 'assets/hot&Cool Dispenser.png',
      "text": 'Hot & Cool Dispenser',
      "count": '350'
    },
    {"image": 'assets/bottleRak.png', "text": 'Bottle Rak', "count": '20'},
    {
      "image": 'assets/icons/miniwaterdispenser.png',
      "text": 'Mini Water Dispenser',
      "count": '30'
    },
    {"image": 'assets/manual pump.png', "text": 'Manual Pump', "count": '15'},
    {
      "image": 'assets/Tissue.png',
      "text": 'Tissue 1*5 150 double ply',
      "count": '9'
    },
  ];

  @override
  Widget build(BuildContext context) {
    final provider =
        Provider.of<DashboardScreenControllerForStoreManager>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                decoration: BoxDecoration(
                    color: whiteFFFF, border: Border.all(color: greyEBEB)),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InkWell(
                      onTap: () {
                        provider.backToPreviousScreen();
                      },
                      child: Container(
                        height: 30,
                        width: 30,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: whiteFFFF,
                            boxShadow: [
                              BoxShadow(
                                color: Color(
                                    0x14000000), // Equivalent to #00000014 (8% opacity)
                                offset: Offset(0, 0), // No offset
                                blurRadius: 16, // Blur radius
                                spreadRadius: 0, // Spread radius
                              ),
                            ],
                            border: Border.all(color: greyEBEB)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.chevron_left,
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      width: width / 50,
                    ),
                    Text_Widget(
                      text: "Transfer Status",
                      fontSize: 18,
                      fontweight: FontWeight.w500,
                      color: black1111,
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      margin: const EdgeInsets.symmetric(horizontal: 5),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: const HorizontalCalendar(),
                    ),
                  ),
                  sizedBoxWT10,
                  Column(
                    children: [
                      Consumer<MainProvider>(
                        builder: (context, value, child) {
                          return ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              elevation: 0,
                              padding: EdgeInsets.zero,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            onPressed: () {
                              value.selectCusFromDate(context);
                            },
                            child: Container(
                              width: width / 8.5,
                              height: height / 17,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: greyEBEB),
                              ),
                              child: Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Icon(
                                        Icons.calendar_month_outlined,
                                        color: Colors.black,
                                        size: width / 60),
                                  ),
                                  Text_Widget(
                                    text: "From Date",
                                    fontSize: width / 100,
                                    fontweight: FontWeight.w500,
                                    color: grey5454,
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      sizedBoxHT8,
                      Consumer<MainProvider>(
                        builder: (context, value, child) {
                          return ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              elevation: 0,
                              padding: EdgeInsets.zero,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            onPressed: () {
                              value.selectCusToDate(context);
                            },
                            child: Container(
                              width: width / 8.5,
                              height: height / 17,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: greyEBEB),
                              ),
                              child: Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Icon(
                                        Icons.calendar_month_outlined,
                                        color: Colors.black,
                                        size: width / 60),
                                  ),
                                  Text_Widget(
                                    text: "To Date",
                                    fontSize: width / 100,
                                    fontweight: FontWeight.w500,
                                    color: grey5454,
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
              Container(
                padding: EdgeInsets.symmetric(
                    horizontal: width / 80, vertical: width / 80),
                height: height,
                width: width,
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  border: Border.all(color: greyEBEB),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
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
                                    Text_Widget(
                                      text: 'Route : ',
                                      fontSize: font16,
                                      fontweight: wt500,
                                    ),
                                    Text_Widget(
                                      text: '121',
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
                                  text: provider.showPendingTransferStatus ==
                                          true
                                      ? 'Pending'
                                      : provider.showApprovedTransferStatus ==
                                              true
                                          ? 'Approved'
                                          : '',
                                  fontSize: font14,
                                  fontweight: wt500,
                                  color: provider.showPendingTransferStatus ==
                                          true
                                      ? red30000
                                      : provider.showApprovedTransferStatus ==
                                              true
                                          ? Colors.green
                                          : red30000,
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
                      const StockTransferContainer_web(
                        title: 'Loaded',
                        filledCount: 10,
                        emptyCount: 20,
                        backgroundColor: greenFFBA,
                        items: [
                          {'label': 'Hot & Cool Dispenser', 'count': '3'},
                          {'label': 'Mini Water Dispenser', 'count': '4'},
                          {'label': 'Bottle Rak', 'count': '4'},
                          {'label': '330 ml Bottle', 'count': '100'},
                        ],
                        icon: CupertinoIcons.arrow_up_circle_fill,
                        color: greenA140,
                      ),
                      const StockTransferContainer_web(
                        title: 'Unloaded',
                        filledCount: 10,
                        emptyCount: 20,
                        backgroundColor: redFD0CA,
                        items: [
                          {'label': 'Hot & Cool Dispenser', 'count': '3'},
                          {'label': 'Mini Water Dispenser', 'count': '4'},
                          {'label': 'Bottle Rak', 'count': '4'},
                          {'label': '330 ml Bottle', 'count': '100'},
                        ],
                        icon: CupertinoIcons.arrow_down_circle_fill,
                      ),
                      sizedBoxHT15,
                      Container(
                        decoration: BoxDecoration(),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(5),
                              child: Text_Widget(
                                text: 'Pet Bottles',
                                color: black1111,
                                fontweight: FontWeight.w600,
                                fontSize: font14,
                              ),
                            ),
                            ListView.builder(
                                itemCount: petBottlesData.length,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (BuildContext context, int index) {
                                  final petBottleItems = petBottlesData[index];

                                  return Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 10, horizontal: 10),
                                      margin: const EdgeInsets.symmetric(
                                          vertical: 5),
                                      width: width,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(15),
                                        color: whiteFFFF,
                                      ),
                                      child: Row(
                                        children: [
                                          Container(
                                            height: height / 19,
                                            width: width / 20,
                                            margin: const EdgeInsets.only(
                                                right: 10),
                                            padding: const EdgeInsets.all(6),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              boxShadow: const [
                                                BoxShadow(
                                                  color: grey0D0D,
                                                  blurRadius: 1,
                                                  spreadRadius: 1,
                                                ),
                                              ],
                                              color: whiteFFFF,
                                            ),
                                            child: Image.asset(
                                                petBottleItems['image']),
                                          ),
                                          Text_Widget(
                                            text: petBottleItems['text'],
                                            fontSize: font14,
                                          ),
                                          const Spacer(),
                                          Text_Widget(
                                            text: petBottleItems['count'],
                                            fontSize: font16,
                                            fontweight: wt600,
                                          )
                                        ],
                                      ));
                                }),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class StockTransferContainer_web extends StatelessWidget {
  final String? title;
  final Color? backgroundColor;
  final IconData? icon;
  final Color? color;

  final double? size;
  final int filledCount;
  final int emptyCount;
  final List<Map<String, String>> items;

  const StockTransferContainer_web({
    super.key,
    this.title,
    this.backgroundColor,
    this.icon,
    this.color,
    this.size,
    required this.filledCount,
    required this.emptyCount,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      padding: const EdgeInsets.all(8),
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: backgroundColor ?? const Color.fromARGB(255, 204, 255, 204),
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 6.0,
            spreadRadius: 0.0,
            offset: Offset(0, 0),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Spacer(),
                    Text_Widget(
                      text: title!,
                      fontSize: font16,
                      fontweight: wt500,
                    ),
                    const Spacer(),
                    Icon(
                      icon,
                      color: color ?? grey5D5D,
                      size: size ?? 26,
                    ),
                  ],
                ),
                sizedBoxHT10,
              ],
            ),
          Padding(
            padding: const EdgeInsets.only(left: 5, right: 5),
            child: Container(
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: grey9B9B,
                    width: 1.0,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  // Image.asset(
                  //   'assets/bottleFilled_Img.png',
                  //   scale: 4,
                  // ),
                  // sizedBoxWT5,
                  Text_Widget(
                    text: 'Filled',
                    fontSize: font22,
                    fontweight: wt500,
                  ),
                  const Spacer(),
                  Text_Widget(
                    text: filledCount.toString(),
                    fontSize: font22,
                    fontweight: wt500,
                  ),
                ],
              ),
            ),
          ),
          sizedBoxHT10,
          Padding(
            padding: const EdgeInsets.only(left: 5, right: 5),
            child: Container(
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: grey9B9B,
                    width: 1.0,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  // Image.asset(
                  //   'assets/bottleEmpty_Img.png',
                  //   scale: 4,
                  // ),
                  // sizedBoxWT5,
                  Text_Widget(
                    text: 'Empty',
                    fontSize: font22,
                    fontweight: wt500,
                  ),
                  Spacer(),
                  Text_Widget(
                    text: emptyCount.toString(),
                    fontSize: font22,
                    fontweight: wt500,
                  ),
                ],
              ),
            ),
          ),
          sizedBoxHT10,
          Wrap(
            spacing: 5,
            runSpacing: 5,
            children: items.map((item) {
              return Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: whiteFFFF,
                ),
                child: Text_Widget(
                  text: '${item['label']} ${item['count']}',
                  fontSize: font14,
                  fontweight: wt500,
                ),
              );
            }).toList(),
          ),
          sizedBoxHT3,
        ],
      ),
    );
  }
}
