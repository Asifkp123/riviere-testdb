import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dashboardScreenControllerForStoreManager.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/calendarWidgets/leftCalendarTextfield_Widget.dart';
import '../../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class StoreOperatorsInfoScreen extends StatelessWidget {
  const StoreOperatorsInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider =
        Provider.of<DashboardScreenControllerForStoreManager>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 72,
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                decoration: BoxDecoration(
                    color: whiteFFFF,
                    border: Border.all(color: greyEBEB),
                    borderRadius: BorderRadius.circular(12)),
                child: Center(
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
                                color: Color(0x14000000),
                                offset: Offset(0, 0),
                                blurRadius: 16,
                                spreadRadius: 0,
                              ),
                            ],
                            border: Border.all(color: greyEBEB),
                          ),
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
                      const Text_Widget(
                        text: "Store Operator",
                        fontSize: 18,
                        fontweight: FontWeight.w500,
                        color: black1111,
                      ),
                    ],
                  ),
                ),
              ),
              sizedBoxHT20,
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: whiteFFFF,
                    border: Border.all(color: greyEBEB)),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Container(
                              width: width / 2.1,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 20),
                              decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: greyEBEB),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    height: 80,
                                    width: 80,
                                    decoration: BoxDecoration(
                                      color: const Color(0xff26008ED0),
                                      borderRadius: BorderRadius.circular(12),
                                      image: const DecorationImage(
                                        image: AssetImage(
                                            "assets/images/personimg.png"),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                        text: 'Ahsan Abdullah',
                                        fontSize: font14,
                                        fontweight: FontWeight.w500,
                                      ),
                                      RichText(
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text: 'EMP ID ',
                                              style: TextStyle(
                                                fontSize: font10,
                                                fontWeight: FontWeight.w400,
                                                color: grey5454,
                                              ),
                                            ),
                                            TextSpan(
                                              text: '1030',
                                              style: TextStyle(
                                                fontSize: font12,
                                                fontWeight: FontWeight.w600,
                                                color: blue8ED0,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text_Widget(
                                        text: '055 7483347',
                                        fontSize: font10,
                                        fontweight: FontWeight.w400,
                                        color: grey5454,
                                      ),
                                      const SizedBox(height: 4),
                                      Text_Widget(
                                        text: 'EID 784 9876 1234567 1',
                                        fontSize: font10,
                                        fontweight: FontWeight.w400,
                                      ),
                                    ],
                                  ),
                                  Spacer(),
                                  // Remaining children
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      InkWell(
                                        onTap: () {
                                          // callNext( AddStoreOperators(from:  'Edit'), context);
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 8, vertical: 10),
                                          decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              border:
                                                  Border.all(color: blue3F9D)),
                                          child: const Icon(
                                            Icons.edit,
                                            color: blue3F9D,
                                            size: 17,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 20,
                                      ),
                                    ],
                                  ),
                                ],
                              )),
                        ),
                        sizedBoxWT15,
                        Expanded(
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      padding: const EdgeInsets.only(
                                          left: 10, top: 2),
                                      //height:height/17.5,

                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(14),
                                        color: whiteFFFF,
                                        border: Border.all(color: greyEBEB),
                                      ),
                                      child: const LeftCalendarTextFieldWidget(
                                        label: 'From Date',
                                        iconColor: black0000,
                                      ),
                                    ),
                                  ),
                                  sizedBoxWT15,
                                  Expanded(
                                    child: Container(
                                      padding: const EdgeInsets.only(
                                          left: 10, top: 2),
                                      // height:height/17.5,

                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(14),
                                        color: whiteFFFF,
                                        border: Border.all(color: greyEBEB),
                                      ),
                                      child: const LeftCalendarTextFieldWidget(
                                        label: 'To Date',
                                        iconColor: black0000,
                                      ),
                                    ),
                                  ),
                                  sizedBoxWT15,
                                  Expanded(
                                    child: Container(
                                        padding: const EdgeInsets.only(
                                            left: 10, top: 2),
                                        //height:height/17.5,

                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(14),
                                          color: whiteFFFF,
                                          border: Border.all(color: greyEBEB),
                                        ),
                                        child: const DropDownButton_Widget(
                                            label: 'Select Route',
                                            items: ['A', 'B', 'C', 'D'])),
                                  ),
                                ],
                              ),
                              sizedBoxHT12,
                              Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                        padding: const EdgeInsets.only(
                                            left: 10, top: 2),
                                        // height:height/17.5,

                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(14),
                                          color: whiteFFFF,
                                          border: Border.all(color: greyEBEB),
                                        ),
                                        child: const DropDownButton_Widget(
                                            label: 'Select Product',
                                            items: ['A', 'B', 'C', 'D'])),
                                  ),
                                  sizedBoxWT15,
                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      elevation: 0,
                                      padding: EdgeInsets.zero,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                    ),
                                    onPressed: () {},
                                    child: Container(
                                      width: width / 7.5,
                                      height: height / 16,
                                      decoration: BoxDecoration(
                                        color: blue3F9D,
                                        borderRadius: BorderRadius.circular(14),
                                        boxShadow: [
                                          BoxShadow(
                                            color:
                                                Colors.black.withOpacity(0.1),
                                            blurRadius: 4,
                                            offset: const Offset(0, 2),
                                          ),
                                          BoxShadow(
                                            color:
                                                Colors.black.withOpacity(0.2),
                                            blurRadius: 6,
                                            spreadRadius: -0.25,
                                            offset: const Offset(0, 4),
                                          ),
                                        ],
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.search,
                                            color: whiteFFFF,
                                            size: width / 50,
                                          ),
                                          sizedBoxWT5,
                                          Text_Widget(
                                            text: "Search",
                                            fontSize: width / 118,
                                            fontweight: wt500,
                                            color: Colors.white,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    sizedBoxHT20,
                    GridView.builder(
                      itemCount: 6,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 25,
                              mainAxisSpacing: 12,
                              mainAxisExtent: 470),
                      itemBuilder: (BuildContext context, int index) {
                        return Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 16, horizontal: 8),
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: grey.withOpacity(0.25),
                                spreadRadius: 3,
                                blurRadius: 6,
                                offset: const Offset(2, 4),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  SizedBox(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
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
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Text_Widget(
                                          text: 'Pending',
                                          fontSize: font14,
                                          fontweight: wt500,
                                          color: red30000,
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
                              InkWell(
                                onTap: () {
                                  provider.showStockTransferScreen();
                                  // callNext(const StockTransfer_StoreManager(), context);
                                },
                                child: const StockTransferContainer_Widget(
                                  title: 'Loaded',
                                  filledCount: 10,
                                  emptyCount: 20,
                                  backgroundColor: green80FFBA,
                                  items: [
                                    {'label': 'Cooler', 'count': '3'},
                                    {'label': 'Dispenser', 'count': '4'},
                                    {'label': 'Bottle Rak', 'count': '4'},
                                    {'label': '330 ml Bottle', 'count': '100'},
                                  ],
                                  icon: CupertinoIcons.arrow_up_circle_fill,
                                  color: greenA140,
                                ),
                              ),
                              const StockTransferContainer_Widget(
                                title: 'Unloaded',
                                filledCount: 10,
                                emptyCount: 20,
                                backgroundColor: redFD0CA,
                                items: [
                                  {'label': 'Cooler', 'count': '3'},
                                  {'label': 'Dispenser', 'count': '4'},
                                  {'label': 'Bottle Rak', 'count': '4'},
                                  {'label': '330 ml Bottle', 'count': '100'},
                                ],
                                icon: CupertinoIcons.arrow_down_circle_fill,
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
