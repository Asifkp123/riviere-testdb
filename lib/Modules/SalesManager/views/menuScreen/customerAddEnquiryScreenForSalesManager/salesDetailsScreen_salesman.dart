import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Driver/Dialogs/showAddOtherProductsDialog.dart';
import 'package:riviere/Modules/Salesman/Dialogs/showAddOtherProductsDialog2.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerAddEnquiryScreen/salesDetailsBottle.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/invoiceScreen.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';

import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/TextLine_widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class SalesDetailsScreen_salesmanger extends StatefulWidget {
  const SalesDetailsScreen_salesmanger({super.key});

  @override
  State<SalesDetailsScreen_salesmanger> createState() =>
      _SalesDetailsScreen_salesmangerState();
}

class _SalesDetailsScreen_salesmangerState
    extends State<SalesDetailsScreen_salesmanger> {
  int depositQuantity = 0;
  int facilityQuantity = 0;
  int saleCount = 0;
  int paidBottlesFOC = 0;
  int totalFOC = 2;
  bool isExpanded = false;

  void incrementPaidBottlesFOC() {
    setState(() {
      paidBottlesFOC++;
    });
  }

  void decrementPaidBottlesFOC() {
    if (paidBottlesFOC > 0) {
      setState(() {
        paidBottlesFOC--;
      });
    }
  }

  void incrementTotalFOC() {
    setState(() {
      totalFOC++;
    });
  }

  void decrementTotalFOC() {
    if (totalFOC > 0) {
      setState(() {
        totalFOC--;
      });
    }
  }

  void incrementDeposit() {
    setState(() {
      depositQuantity++;
    });
  }

  void decrementDeposit() {
    if (depositQuantity > 0) {
      setState(() {
        depositQuantity--;
      });
    }
  }

  void incrementFacility() {
    setState(() {
      facilityQuantity++;
    });
  }

  void decrementFacility() {
    if (facilityQuantity > 0) {
      setState(() {
        facilityQuantity--;
      });
    }
  }

  void incrementSale() {
    setState(() {
      saleCount++;
    });
  }

  void decrementSale() {
    if (saleCount > 0) {
      setState(() {
        saleCount--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final salesDetailsProvider =
        Provider.of<SalesmenHomescreenProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Sales Details',
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.only(right: 16, left: 16, top: 16),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  sizedBoxHT10,
                  Row(
                    children: [
                      Text_Widget(
                        text: 'Five Gallon Bottle  ',
                        fontSize: font16,
                        fontweight: wt500,
                        color: blue3F9D,
                      )
                    ],
                  ),
                  sizedBoxHT20,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: width / 3.7,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Icon(
                              CupertinoIcons.tag,
                              size: 24,
                              color: black0000,
                            ),
                            Text_Widget(
                              text: 'Deposit',
                              fontSize: font16,
                              fontweight: wt600,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        width: width / 3.4,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            InkWell(
                              onTap: decrementDeposit,
                              child: const CircleAvatar(
                                radius: 15,
                                backgroundColor: blueF3FF,
                                child: Icon(
                                  CupertinoIcons.minus,
                                  color: blue3F9D,
                                  size: 18,
                                ),
                              ),
                            ),
                            Text_Widget(
                              text: '$depositQuantity',
                              fontSize: font22,
                              fontweight: wt500,
                            ),
                            InkWell(
                              onTap: incrementDeposit,
                              child: const CircleAvatar(
                                radius: 15,
                                backgroundColor: blueF3FF,
                                child: Icon(
                                  CupertinoIcons.plus,
                                  color: blue3F9D,
                                  size: 18,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  sizedBoxHT20,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: width / 3.7,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Icon(
                              CupertinoIcons.tag,
                              size: 24,
                              color: black0000,
                            ),
                            Text_Widget(
                              text: 'Facility',
                              fontSize: font16,
                              fontweight: wt600,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        width: width / 3.4,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            InkWell(
                              onTap: decrementFacility,
                              child: const CircleAvatar(
                                radius: 15,
                                backgroundColor: blueF3FF,
                                child: Icon(
                                  CupertinoIcons.minus,
                                  color: blue3F9D,
                                  size: 18,
                                ),
                              ),
                            ),
                            Text_Widget(
                              text: '$facilityQuantity',
                              fontSize: font22,
                              fontweight: wt500,
                            ),
                            InkWell(
                              onTap: incrementFacility,
                              child: const CircleAvatar(
                                radius: 15,
                                backgroundColor: blueF3FF,
                                child: Icon(
                                  CupertinoIcons.plus,
                                  color: blue3F9D,
                                  size: 18,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  sizedBoxHT20,
                  const Divider(
                    color: grey9B9B,
                    thickness: 1,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: 'Total Prize',
                        fontSize: font14,
                        fontweight: wt600,
                      ),
                      Text_Widget(
                        text: '112.5 AED',
                        fontSize: font16,
                        fontweight: wt600,
                        color: blue3F9D,
                      ),
                    ],
                  ),
                  sizedBoxHT20,
                  // if (!isExpanded) // Only show this button if not expanded
                  //   Padding(
                  //     padding: const EdgeInsets.only(
                  //       top: 16,
                  //     ),
                  //     child: PrimaryButton_Widget(
                  //         text: 'Add FOC +',
                  //         backgroundColor: blueF3FF,
                  //         textColor: blue3F9D,
                  //         height: 41,
                  //         width: width / 1.1,
                  //         fontweight: wt400,
                  //         onPressed: () {
                  //           setState(() {
                  //             isExpanded = !isExpanded; // Toggle expansion
                  //           });
                  //         }),
                  //   ),
                  // if (isExpanded) // Only show this if expanded
                  //   Column(
                  //     crossAxisAlignment: CrossAxisAlignment.start,
                  //     children: [
                  //       Text_Widget(
                  //         text: 'FOC Bottles',
                  //         fontSize: font16,
                  //         fontweight: wt500,
                  //         color: blue3F9D,
                  //       ),
                  //       SizedBox(height: 10),
                  //       Text(
                  //           "No. of FOC for Paid Bottles"), // Space between header and content
                  //       Row(
                  //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //         children: [
                  //           Text_Widget(
                  //             text: '$paidBottlesFOC',
                  //             fontSize: font22,
                  //             fontweight: wt500,
                  //           ),
                  //           SizedBox(
                  //             width: width / 3.4,
                  //             child: Row(
                  //               mainAxisAlignment: MainAxisAlignment.center,
                  //               children: [
                  //                 InkWell(
                  //                   onTap: decrementPaidBottlesFOC,
                  //                   child: const CircleAvatar(
                  //                     radius: 15,
                  //                     backgroundColor: blueF3FF,
                  //                     child: Icon(
                  //                       CupertinoIcons.minus,
                  //                       color: blue3F9D,
                  //                       size: 18,
                  //                     ),
                  //                   ),
                  //                 ),
                  //                 sizedBoxWT10,
                  //                 InkWell(
                  //                   onTap: incrementPaidBottlesFOC,
                  //                   child: const CircleAvatar(
                  //                     radius: 15,
                  //                     backgroundColor: blueF3FF,
                  //                     child: Icon(
                  //                       CupertinoIcons.plus,
                  //                       color: blue3F9D,
                  //                       size: 18,
                  //                     ),
                  //                   ),
                  //                 ),
                  //               ],
                  //             ),
                  //           ),
                  //         ],
                  //       ),
                  //       Divider(),
                  //       Text("No. of FOC Bottles"),
                  //       Row(
                  //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //         children: [
                  //           Text_Widget(
                  //             text: '$totalFOC',
                  //             fontSize: font22,
                  //             fontweight: wt500,
                  //           ),
                  //           SizedBox(
                  //             width: width / 3.4,
                  //             child: Row(
                  //               mainAxisAlignment: MainAxisAlignment.center,
                  //               children: [
                  //                 InkWell(
                  //                   onTap: decrementTotalFOC,
                  //                   child: const CircleAvatar(
                  //                     radius: 15,
                  //                     backgroundColor: blueF3FF,
                  //                     child: Icon(
                  //                       CupertinoIcons.minus,
                  //                       color: blue3F9D,
                  //                       size: 18,
                  //                     ),
                  //                   ),
                  //                 ),
                  //                 sizedBoxWT10,
                  //                 InkWell(
                  //                   onTap: incrementTotalFOC,
                  //                   child: const CircleAvatar(
                  //                     radius: 15,
                  //                     backgroundColor: blueF3FF,
                  //                     child: Icon(
                  //                       CupertinoIcons.plus,
                  //                       color: blue3F9D,
                  //                       size: 18,
                  //                     ),
                  //                   ),
                  //                 ),
                  //               ],
                  //             ),
                  //           ),
                  //         ],
                  //       ),
                  //     ],
                  //   ),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.only(right: 16, left: 16, top: 16),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  sizedBoxHT10,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: 'Mini Water Dispenser',
                        fontSize: font16,
                        fontweight: wt500,
                        color: blue3F9D,
                      ),
                      Text_Widget(
                        text: '50 AED',
                        fontSize: font16,
                        fontweight: wt500,
                        color: blue3F9D,
                      ),
                    ],
                  ),
                  sizedBoxHT20,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: width / 3.7,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Icon(
                              CupertinoIcons.tag,
                              size: 24,
                              color: black0000,
                            ),
                            Text_Widget(
                              text: 'Sales',
                              fontSize: font16,
                              fontweight: wt600,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        width: width / 3.4,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            InkWell(
                              onTap: decrementSale,
                              child: const CircleAvatar(
                                radius: 15,
                                backgroundColor: blueF3FF,
                                child: Icon(
                                  CupertinoIcons.minus,
                                  color: blue3F9D,
                                  size: 18,
                                ),
                              ),
                            ),
                            Text_Widget(
                              text: '$saleCount',
                              fontSize: font22,
                              fontweight: wt500,
                            ),
                            InkWell(
                              onTap: incrementSale,
                              child: const CircleAvatar(
                                radius: 15,
                                backgroundColor: blueF3FF,
                                child: Icon(
                                  CupertinoIcons.plus,
                                  color: blue3F9D,
                                  size: 18,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  sizedBoxHT20,
                  const Divider(
                    color: grey9B9B,
                    thickness: 1,
                  ),
                  Consumer<MainProvider>(builder: (context, value, child) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: <Widget>[
                        Transform.scale(
                          scale: 1.3,
                          child: Radio<String>(
                            value: 'Sale',
                            activeColor: blue3F9D,
                            groupValue: value.selectedValue,
                            onChanged: value.setSelectedValue,
                          ),
                        ),
                        Text_Widget(
                          text: 'Sale',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                        Transform.scale(
                          scale: 1.3,
                          child: Radio<String>(
                            value: 'Facility',
                            activeColor: blue3F9D,
                            groupValue: value.selectedValue,
                            onChanged: value.setSelectedValue,
                          ),
                        ),
                        Text_Widget(
                          text: 'Facility',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                        // Transform.scale(
                        //   scale: 1.3,
                        //   child: Radio<String>(
                        //     value: 'Deposit',
                        //     activeColor: blue3F9D,
                        //     groupValue: value.selectedValue,
                        //     onChanged: value.setSelectedValue,
                        //   ),
                        // ),
                        // Text_Widget(
                        //   text: 'Deposit',
                        //   fontSize: font14,
                        //   fontweight: wt600,
                        // ),
                      ],
                    );
                  }),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  salesDetailsProvider.is220mlselected == true
                      ? Padding(
                          padding: const EdgeInsets.only(bottom: 16.0),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 13),
                            decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(24),
                            ),
                            child: Column(
                              children: [
                                sizedBoxHT10,
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                      text: '220 ml x 1 Carton',
                                      fontSize: font16,
                                      fontweight: wt500,
                                      color: blue3F9D,
                                    ),
                                    Spacer(),
                                    Text_Widget(
                                      text: '3 AED',
                                      fontSize: font16,
                                      fontweight: wt500,
                                      color: blue3F9D,
                                    ),
                                    IconButton(
                                        onPressed: () {
                                          salesDetailsProvider.unSelect200ml();
                                        },
                                        icon: Icon(Icons.close))
                                  ],
                                ),
                                sizedBoxHT20,
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    SizedBox(
                                      width: width / 3.7,
                                      child: Consumer<MainProvider>(
                                          builder: (context, value, child) {
                                        return Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceAround,
                                          children: [
                                            const Icon(
                                              CupertinoIcons.tag,
                                              size: 24,
                                              color: black0000,
                                            ),
                                            Text_Widget(
                                              text: "Sales",
                                              fontSize: font16,
                                              fontweight: wt600,
                                            ),
                                          ],
                                        );
                                      }),
                                    ),
                                    SizedBox(
                                      width: width / 3.4,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Consumer<SalesmenHomescreenProvider>(
                                              builder: (context, value, child) {
                                            return InkWell(
                                              onTap: value.decrement220mlSale,
                                              child: const CircleAvatar(
                                                radius: 15,
                                                backgroundColor: blueF3FF,
                                                child: Icon(
                                                  CupertinoIcons.minus,
                                                  color: blue3F9D,
                                                  size: 18,
                                                ),
                                              ),
                                            );
                                          }),
                                          Consumer<SalesmenHomescreenProvider>(
                                              builder: (context, value, child) {
                                            return Text_Widget(
                                              text: value.sales220mlCount
                                                  .toString(),
                                              fontSize: font22,
                                              fontweight: wt500,
                                            );
                                          }),
                                          Consumer<SalesmenHomescreenProvider>(
                                              builder: (context, value, child) {
                                            return InkWell(
                                              onTap: value.increment220mlSale,
                                              child: const CircleAvatar(
                                                radius: 15,
                                                backgroundColor: blueF3FF,
                                                child: Icon(
                                                  CupertinoIcons.plus,
                                                  color: blue3F9D,
                                                  size: 18,
                                                ),
                                              ),
                                            );
                                          }),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                sizedBoxHT20,
                                const Divider(
                                  color: grey9B9B,
                                  thickness: 1,
                                ),
                                Consumer<MainProvider>(
                                    builder: (context, value, child) {
                                  return Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: <Widget>[
                                      Transform.scale(
                                        scale: 1.3,
                                        child: Radio<String>(
                                          value: 'One Time',
                                          activeColor: blue3F9D,
                                          groupValue: value.selectedValue,
                                          onChanged: value.setSelectedValue,
                                        ),
                                      ),
                                      Text_Widget(
                                        text: 'One Time',
                                        fontSize: font14,
                                        fontweight: wt600,
                                      ),
                                      Transform.scale(
                                        scale: 1.3,
                                        child: Radio<String>(
                                          value: 'Weakly',
                                          activeColor: blue3F9D,
                                          groupValue: value.selectedValue,
                                          onChanged: value.setSelectedValue,
                                        ),
                                      ),
                                      Text_Widget(
                                        text: 'Weakly',
                                        fontSize: font14,
                                        fontweight: wt600,
                                      ),
                                      Transform.scale(
                                        scale: 1.3,
                                        child: Radio<String>(
                                          value: 'Monthly',
                                          activeColor: blue3F9D,
                                          groupValue: value.selectedValue,
                                          onChanged: value.setSelectedValue,
                                        ),
                                      ),
                                      Text_Widget(
                                        text: 'Monthly',
                                        fontSize: font14,
                                        fontweight: wt600,
                                      ),
                                    ],
                                  );
                                }),
                              ],
                            ),
                          ),
                        )
                      : SizedBox(),
                  salesDetailsProvider.is300mlselected == true
                      ? Padding(
                          padding: const EdgeInsets.only(bottom: 16.0),
                          child: Stack(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 13),
                                decoration: BoxDecoration(
                                  color: whiteFFFF,
                                  borderRadius: BorderRadius.circular(24),
                                ),
                                child: Column(
                                  children: [
                                    sizedBoxHT10,
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                          text: '330 ml x 24 Pcs',
                                          fontSize: font16,
                                          fontweight: wt500,
                                          color: blue3F9D,
                                        ),
                                        Spacer(),
                                        Text_Widget(
                                          text: '3 AED',
                                          fontSize: font16,
                                          fontweight: wt500,
                                          color: blue3F9D,
                                        ),
                                        IconButton(
                                            onPressed: () {
                                              salesDetailsProvider
                                                  .unSelect300ml();
                                            },
                                            icon: Icon(Icons.close))
                                      ],
                                    ),
                                    sizedBoxHT20,
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        SizedBox(
                                          width: width / 3.7,
                                          child: Consumer<MainProvider>(
                                              builder: (context, value, child) {
                                            return Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceAround,
                                              children: [
                                                const Icon(
                                                  CupertinoIcons.tag,
                                                  size: 24,
                                                  color: black0000,
                                                ),
                                                Text_Widget(
                                                  text: "Sales",
                                                  fontSize: font16,
                                                  fontweight: wt600,
                                                ),
                                              ],
                                            );
                                          }),
                                        ),
                                        SizedBox(
                                          width: width / 3.4,
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Consumer<
                                                      SalesmenHomescreenProvider>(
                                                  builder:
                                                      (context, value, child) {
                                                return InkWell(
                                                  onTap:
                                                      value.decrement300mlSale,
                                                  child: const CircleAvatar(
                                                    radius: 15,
                                                    backgroundColor: blueF3FF,
                                                    child: Icon(
                                                      CupertinoIcons.minus,
                                                      color: blue3F9D,
                                                      size: 18,
                                                    ),
                                                  ),
                                                );
                                              }),
                                              Consumer<
                                                      SalesmenHomescreenProvider>(
                                                  builder:
                                                      (context, value, child) {
                                                return Text_Widget(
                                                  text: value.sales300mlCount
                                                      .toString(),
                                                  fontSize: font22,
                                                  fontweight: wt500,
                                                );
                                              }),
                                              Consumer<
                                                      SalesmenHomescreenProvider>(
                                                  builder:
                                                      (context, value, child) {
                                                return InkWell(
                                                  onTap:
                                                      value.increment300mlSale,
                                                  child: const CircleAvatar(
                                                    radius: 15,
                                                    backgroundColor: blueF3FF,
                                                    child: Icon(
                                                      CupertinoIcons.plus,
                                                      color: blue3F9D,
                                                      size: 18,
                                                    ),
                                                  ),
                                                );
                                              }),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT20,
                                    const Divider(
                                      color: grey9B9B,
                                      thickness: 1,
                                    ),
                                    Consumer<MainProvider>(
                                        builder: (context, value, child) {
                                      return Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceAround,
                                        children: <Widget>[
                                          Transform.scale(
                                            scale: 1.3,
                                            child: Radio<String>(
                                              value: 'One Time',
                                              activeColor: blue3F9D,
                                              groupValue: value.selectedValue,
                                              onChanged: value.setSelectedValue,
                                            ),
                                          ),
                                          Text_Widget(
                                            text: 'One Time',
                                            fontSize: font14,
                                            fontweight: wt600,
                                          ),
                                          Transform.scale(
                                            scale: 1.3,
                                            child: Radio<String>(
                                              value: 'Weakly',
                                              activeColor: blue3F9D,
                                              groupValue: value.selectedValue,
                                              onChanged: value.setSelectedValue,
                                            ),
                                          ),
                                          Text_Widget(
                                            text: 'Weakly',
                                            fontSize: font14,
                                            fontweight: wt600,
                                          ),
                                          Transform.scale(
                                            scale: 1.3,
                                            child: Radio<String>(
                                              value: 'Monthly',
                                              activeColor: blue3F9D,
                                              groupValue: value.selectedValue,
                                              onChanged: value.setSelectedValue,
                                            ),
                                          ),
                                          Text_Widget(
                                            text: 'Monthly',
                                            fontSize: font14,
                                            fontweight: wt600,
                                          ),
                                        ],
                                      );
                                    }),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        )
                      : SizedBox(),
                  salesDetailsProvider.is500mlselected == true
                      ? Padding(
                          padding: const EdgeInsets.only(bottom: 16.0),
                          child: Stack(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 13),
                                decoration: BoxDecoration(
                                  color: whiteFFFF,
                                  borderRadius: BorderRadius.circular(24),
                                ),
                                child: Column(
                                  children: [
                                    sizedBoxHT10,
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                          text: '500 ml x 24 Pcs',
                                          fontSize: font16,
                                          fontweight: wt500,
                                          color: blue3F9D,
                                        ),
                                        Spacer(),
                                        Text_Widget(
                                          text: '3 AED',
                                          fontSize: font16,
                                          fontweight: wt500,
                                          color: blue3F9D,
                                        ),
                                        IconButton(
                                            onPressed: () {
                                              salesDetailsProvider
                                                  .unSelect500ml();
                                            },
                                            icon: Icon(Icons.close))
                                      ],
                                    ),
                                    sizedBoxHT20,
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        SizedBox(
                                          width: width / 3.7,
                                          child: Consumer<MainProvider>(
                                              builder: (context, value, child) {
                                            return Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceAround,
                                              children: [
                                                const Icon(
                                                  CupertinoIcons.tag,
                                                  size: 24,
                                                  color: black0000,
                                                ),
                                                Text_Widget(
                                                  text: "Sales",
                                                  fontSize: font16,
                                                  fontweight: wt600,
                                                ),
                                              ],
                                            );
                                          }),
                                        ),
                                        SizedBox(
                                          width: width / 3.4,
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Consumer<
                                                      SalesmenHomescreenProvider>(
                                                  builder:
                                                      (context, value, child) {
                                                return InkWell(
                                                  onTap:
                                                      value.decrement500mlSale,
                                                  child: const CircleAvatar(
                                                    radius: 15,
                                                    backgroundColor: blueF3FF,
                                                    child: Icon(
                                                      CupertinoIcons.minus,
                                                      color: blue3F9D,
                                                      size: 18,
                                                    ),
                                                  ),
                                                );
                                              }),
                                              Consumer<
                                                      SalesmenHomescreenProvider>(
                                                  builder:
                                                      (context, value, child) {
                                                return Text_Widget(
                                                  text: value.sales500mlCount
                                                      .toString(),
                                                  fontSize: font22,
                                                  fontweight: wt500,
                                                );
                                              }),
                                              Consumer<
                                                      SalesmenHomescreenProvider>(
                                                  builder:
                                                      (context, value, child) {
                                                return InkWell(
                                                  onTap:
                                                      value.increment500mlSale,
                                                  child: const CircleAvatar(
                                                    radius: 15,
                                                    backgroundColor: blueF3FF,
                                                    child: Icon(
                                                      CupertinoIcons.plus,
                                                      color: blue3F9D,
                                                      size: 18,
                                                    ),
                                                  ),
                                                );
                                              }),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT20,
                                    const Divider(
                                      color: grey9B9B,
                                      thickness: 1,
                                    ),
                                    Consumer<MainProvider>(
                                        builder: (context, value, child) {
                                      return Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceAround,
                                        children: <Widget>[
                                          Transform.scale(
                                            scale: 1.3,
                                            child: Radio<String>(
                                              value: 'One Time',
                                              activeColor: blue3F9D,
                                              groupValue: value.selectedValue,
                                              onChanged: value.setSelectedValue,
                                            ),
                                          ),
                                          Text_Widget(
                                            text: 'One Time',
                                            fontSize: font14,
                                            fontweight: wt600,
                                          ),
                                          Transform.scale(
                                            scale: 1.3,
                                            child: Radio<String>(
                                              value: 'Weakly',
                                              activeColor: blue3F9D,
                                              groupValue: value.selectedValue,
                                              onChanged: value.setSelectedValue,
                                            ),
                                          ),
                                          Text_Widget(
                                            text: 'Weakly',
                                            fontSize: font14,
                                            fontweight: wt600,
                                          ),
                                          Transform.scale(
                                            scale: 1.3,
                                            child: Radio<String>(
                                              value: 'Monthly',
                                              activeColor: blue3F9D,
                                              groupValue: value.selectedValue,
                                              onChanged: value.setSelectedValue,
                                            ),
                                          ),
                                          Text_Widget(
                                            text: 'Monthly',
                                            fontSize: font14,
                                            fontweight: wt600,
                                          ),
                                        ],
                                      );
                                    }),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        )
                      : SizedBox(),
                  salesDetailsProvider.is1Lselected == true
                      ? Padding(
                          padding: const EdgeInsets.only(bottom: 16.0),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 13),
                            decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(24),
                            ),
                            child: Column(
                              children: [
                                sizedBoxHT10,
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                      text: '1.5 Ltr x 12 Pcs',
                                      fontSize: font16,
                                      fontweight: wt500,
                                      color: blue3F9D,
                                    ),
                                    Spacer(),
                                    Text_Widget(
                                      text: '3 AED',
                                      fontSize: font16,
                                      fontweight: wt500,
                                      color: blue3F9D,
                                    ),
                                    IconButton(
                                        onPressed: () {
                                          salesDetailsProvider.unSelect1L();
                                        },
                                        icon: Icon(Icons.close))
                                  ],
                                ),
                                sizedBoxHT20,
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    SizedBox(
                                      width: width / 3.7,
                                      child: Consumer<MainProvider>(
                                          builder: (context, value, child) {
                                        return Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceAround,
                                          children: [
                                            const Icon(
                                              CupertinoIcons.tag,
                                              size: 24,
                                              color: black0000,
                                            ),
                                            Text_Widget(
                                              text: "Sales",
                                              fontSize: font16,
                                              fontweight: wt600,
                                            ),
                                          ],
                                        );
                                      }),
                                    ),
                                    SizedBox(
                                      width: width / 3.4,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Consumer<SalesmenHomescreenProvider>(
                                              builder: (context, value, child) {
                                            return InkWell(
                                              onTap: value.decrement1LSale,
                                              child: const CircleAvatar(
                                                radius: 15,
                                                backgroundColor: blueF3FF,
                                                child: Icon(
                                                  CupertinoIcons.minus,
                                                  color: blue3F9D,
                                                  size: 18,
                                                ),
                                              ),
                                            );
                                          }),
                                          Consumer<SalesmenHomescreenProvider>(
                                              builder: (context, value, child) {
                                            return Text_Widget(
                                              text:
                                                  value.sales1LCount.toString(),
                                              fontSize: font22,
                                              fontweight: wt500,
                                            );
                                          }),
                                          Consumer<SalesmenHomescreenProvider>(
                                              builder: (context, value, child) {
                                            return InkWell(
                                              onTap: value.increment1LSale,
                                              child: const CircleAvatar(
                                                radius: 15,
                                                backgroundColor: blueF3FF,
                                                child: Icon(
                                                  CupertinoIcons.plus,
                                                  color: blue3F9D,
                                                  size: 18,
                                                ),
                                              ),
                                            );
                                          }),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                sizedBoxHT20,
                                const Divider(
                                  color: grey9B9B,
                                  thickness: 1,
                                ),
                                Consumer<MainProvider>(
                                    builder: (context, value, child) {
                                  return Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: <Widget>[
                                      Transform.scale(
                                        scale: 1.3,
                                        child: Radio<String>(
                                          value: 'One Time',
                                          activeColor: blue3F9D,
                                          groupValue: value.selectedValue,
                                          onChanged: value.setSelectedValue,
                                        ),
                                      ),
                                      Text_Widget(
                                        text: 'One Time',
                                        fontSize: font14,
                                        fontweight: wt600,
                                      ),
                                      Transform.scale(
                                        scale: 1.3,
                                        child: Radio<String>(
                                          value: 'Weakly',
                                          activeColor: blue3F9D,
                                          groupValue: value.selectedValue,
                                          onChanged: value.setSelectedValue,
                                        ),
                                      ),
                                      Text_Widget(
                                        text: 'Weakly',
                                        fontSize: font14,
                                        fontweight: wt600,
                                      ),
                                      Transform.scale(
                                        scale: 1.3,
                                        child: Radio<String>(
                                          value: 'Monthly',
                                          activeColor: blue3F9D,
                                          groupValue: value.selectedValue,
                                          onChanged: value.setSelectedValue,
                                        ),
                                      ),
                                      Text_Widget(
                                        text: 'Monthly',
                                        fontSize: font14,
                                        fontweight: wt600,
                                      ),
                                    ],
                                  );
                                }),
                              ],
                            ),
                          ),
                        )
                      : SizedBox(),
                  salesDetailsProvider.isHotCoolDispenser == true
                      ? Padding(
                          padding: const EdgeInsets.only(bottom: 16.0),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 13),
                            decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(24),
                            ),
                            child: Column(
                              children: [
                                sizedBoxHT10,
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                      text: 'Hot & Cool Dispenser',
                                      fontSize: font16,
                                      fontweight: wt500,
                                      color: blue3F9D,
                                    ),
                                    Spacer(),
                                    Text_Widget(
                                      text: '3 AED',
                                      fontSize: font16,
                                      fontweight: wt500,
                                      color: blue3F9D,
                                    ),
                                    IconButton(
                                        onPressed: () {
                                          salesDetailsProvider
                                              .unSelectHotCoolDispenser();
                                        },
                                        icon: Icon(Icons.close))
                                  ],
                                ),
                                sizedBoxHT20,
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    SizedBox(
                                      width: width / 3.7,
                                      child: Consumer<MainProvider>(
                                          builder: (context, value, child) {
                                        return Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceAround,
                                          children: [
                                            const Icon(
                                              CupertinoIcons.tag,
                                              size: 24,
                                              color: black0000,
                                            ),
                                            Text_Widget(
                                              text: "Sales",
                                              fontSize: font16,
                                              fontweight: wt600,
                                            ),
                                          ],
                                        );
                                      }),
                                    ),
                                    SizedBox(
                                      width: width / 3.4,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Consumer<SalesmenHomescreenProvider>(
                                              builder: (context, value, child) {
                                            return InkWell(
                                              onTap: value
                                                  .decrementHotCoolDispenserSale,
                                              child: const CircleAvatar(
                                                radius: 15,
                                                backgroundColor: blueF3FF,
                                                child: Icon(
                                                  CupertinoIcons.minus,
                                                  color: blue3F9D,
                                                  size: 18,
                                                ),
                                              ),
                                            );
                                          }),
                                          Consumer<SalesmenHomescreenProvider>(
                                              builder: (context, value, child) {
                                            return Text_Widget(
                                              text: value.salesHotCoolDispenser
                                                  .toString(),
                                              fontSize: font22,
                                              fontweight: wt500,
                                            );
                                          }),
                                          Consumer<SalesmenHomescreenProvider>(
                                              builder: (context, value, child) {
                                            return InkWell(
                                              onTap: value
                                                  .incrementHotCoolDispenserSale,
                                              child: const CircleAvatar(
                                                radius: 15,
                                                backgroundColor: blueF3FF,
                                                child: Icon(
                                                  CupertinoIcons.plus,
                                                  color: blue3F9D,
                                                  size: 18,
                                                ),
                                              ),
                                            );
                                          }),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                sizedBoxHT20,
                                const Divider(
                                  color: grey9B9B,
                                  thickness: 1,
                                ),
                                Consumer<MainProvider>(
                                    builder: (context, value, child) {
                                  return Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: <Widget>[
                                      Transform.scale(
                                        scale: 1.3,
                                        child: Radio<String>(
                                          value: 'One Time',
                                          activeColor: blue3F9D,
                                          groupValue: value.selectedValue,
                                          onChanged: value.setSelectedValue,
                                        ),
                                      ),
                                      Text_Widget(
                                        text: 'One Time',
                                        fontSize: font14,
                                        fontweight: wt600,
                                      ),
                                      Transform.scale(
                                        scale: 1.3,
                                        child: Radio<String>(
                                          value: 'Weakly',
                                          activeColor: blue3F9D,
                                          groupValue: value.selectedValue,
                                          onChanged: value.setSelectedValue,
                                        ),
                                      ),
                                      Text_Widget(
                                        text: 'Weakly',
                                        fontSize: font14,
                                        fontweight: wt600,
                                      ),
                                      Transform.scale(
                                        scale: 1.3,
                                        child: Radio<String>(
                                          value: 'Monthly',
                                          activeColor: blue3F9D,
                                          groupValue: value.selectedValue,
                                          onChanged: value.setSelectedValue,
                                        ),
                                      ),
                                      Text_Widget(
                                        text: 'Monthly',
                                        fontSize: font14,
                                        fontweight: wt600,
                                      ),
                                    ],
                                  );
                                }),
                              ],
                            ),
                          ),
                        )
                      : SizedBox(),
                  salesDetailsProvider.isBottleRak == true
                      ? Padding(
                          padding: const EdgeInsets.only(bottom: 16.0),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 13),
                            decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(24),
                            ),
                            child: Column(
                              children: [
                                sizedBoxHT10,
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                      text: 'Bottle Rak',
                                      fontSize: font16,
                                      fontweight: wt500,
                                      color: blue3F9D,
                                    ),
                                    Spacer(),
                                    Text_Widget(
                                      text: '3 AED',
                                      fontSize: font16,
                                      fontweight: wt500,
                                      color: blue3F9D,
                                    ),
                                    IconButton(
                                        onPressed: () {
                                          salesDetailsProvider
                                              .unSelectBottleRak();
                                        },
                                        icon: Icon(Icons.close))
                                  ],
                                ),
                                sizedBoxHT20,
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    SizedBox(
                                      width: width / 3.7,
                                      child: Consumer<MainProvider>(
                                          builder: (context, value, child) {
                                        return Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceAround,
                                          children: [
                                            const Icon(
                                              CupertinoIcons.tag,
                                              size: 24,
                                              color: black0000,
                                            ),
                                            Text_Widget(
                                              text: "Sales",
                                              fontSize: font16,
                                              fontweight: wt600,
                                            ),
                                          ],
                                        );
                                      }),
                                    ),
                                    SizedBox(
                                      width: width / 3.4,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Consumer<SalesmenHomescreenProvider>(
                                              builder: (context, value, child) {
                                            return InkWell(
                                              onTap:
                                                  value.decrementBottleRakSale,
                                              child: const CircleAvatar(
                                                radius: 15,
                                                backgroundColor: blueF3FF,
                                                child: Icon(
                                                  CupertinoIcons.minus,
                                                  color: blue3F9D,
                                                  size: 18,
                                                ),
                                              ),
                                            );
                                          }),
                                          Consumer<SalesmenHomescreenProvider>(
                                              builder: (context, value, child) {
                                            return Text_Widget(
                                              text: value.salesBottleRak
                                                  .toString(),
                                              fontSize: font22,
                                              fontweight: wt500,
                                            );
                                          }),
                                          Consumer<SalesmenHomescreenProvider>(
                                              builder: (context, value, child) {
                                            return InkWell(
                                              onTap:
                                                  value.incrementBottleRakSale,
                                              child: const CircleAvatar(
                                                radius: 15,
                                                backgroundColor: blueF3FF,
                                                child: Icon(
                                                  CupertinoIcons.plus,
                                                  color: blue3F9D,
                                                  size: 18,
                                                ),
                                              ),
                                            );
                                          }),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                sizedBoxHT20,
                                const Divider(
                                  color: grey9B9B,
                                  thickness: 1,
                                ),
                                Consumer<MainProvider>(
                                    builder: (context, value, child) {
                                  return Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: <Widget>[
                                      Transform.scale(
                                        scale: 1.3,
                                        child: Radio<String>(
                                          value: 'One Time',
                                          activeColor: blue3F9D,
                                          groupValue: value.selectedValue,
                                          onChanged: value.setSelectedValue,
                                        ),
                                      ),
                                      Text_Widget(
                                        text: 'One Time',
                                        fontSize: font14,
                                        fontweight: wt600,
                                      ),
                                      Transform.scale(
                                        scale: 1.3,
                                        child: Radio<String>(
                                          value: 'Weakly',
                                          activeColor: blue3F9D,
                                          groupValue: value.selectedValue,
                                          onChanged: value.setSelectedValue,
                                        ),
                                      ),
                                      Text_Widget(
                                        text: 'Weakly',
                                        fontSize: font14,
                                        fontweight: wt600,
                                      ),
                                      Transform.scale(
                                        scale: 1.3,
                                        child: Radio<String>(
                                          value: 'Monthly',
                                          activeColor: blue3F9D,
                                          groupValue: value.selectedValue,
                                          onChanged: value.setSelectedValue,
                                        ),
                                      ),
                                      Text_Widget(
                                        text: 'Monthly',
                                        fontSize: font14,
                                        fontweight: wt600,
                                      ),
                                    ],
                                  );
                                }),
                              ],
                            ),
                          ),
                        )
                      : SizedBox(),
                  salesDetailsProvider.isMiniWaterDispenser == true
                      ? Padding(
                          padding: const EdgeInsets.only(bottom: 16.0),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 13),
                            decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(24),
                            ),
                            child: Column(
                              children: [
                                sizedBoxHT10,
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                      text: 'Mini Water Dispenser',
                                      fontSize: font16,
                                      fontweight: wt500,
                                      color: blue3F9D,
                                    ),
                                    Spacer(),
                                    Text_Widget(
                                      text: '3 AED',
                                      fontSize: font16,
                                      fontweight: wt500,
                                      color: blue3F9D,
                                    ),
                                    IconButton(
                                        onPressed: () {
                                          salesDetailsProvider
                                              .unselectMiniWaterDispenser();
                                        },
                                        icon: Icon(Icons.close))
                                  ],
                                ),
                                sizedBoxHT20,
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    SizedBox(
                                      width: width / 3.7,
                                      child: Consumer<MainProvider>(
                                          builder: (context, value, child) {
                                        return Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceAround,
                                          children: [
                                            const Icon(
                                              CupertinoIcons.tag,
                                              size: 24,
                                              color: black0000,
                                            ),
                                            Text_Widget(
                                              text: "Sales",
                                              fontSize: font16,
                                              fontweight: wt600,
                                            ),
                                          ],
                                        );
                                      }),
                                    ),
                                    SizedBox(
                                      width: width / 3.4,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Consumer<SalesmenHomescreenProvider>(
                                              builder: (context, value, child) {
                                            return InkWell(
                                              onTap: value
                                                  .decrementMiniWaterDispenserSale,
                                              child: const CircleAvatar(
                                                radius: 15,
                                                backgroundColor: blueF3FF,
                                                child: Icon(
                                                  CupertinoIcons.minus,
                                                  color: blue3F9D,
                                                  size: 18,
                                                ),
                                              ),
                                            );
                                          }),
                                          Consumer<SalesmenHomescreenProvider>(
                                              builder: (context, value, child) {
                                            return Text_Widget(
                                              text: value
                                                  .salesMiniWaterDispenser
                                                  .toString(),
                                              fontSize: font22,
                                              fontweight: wt500,
                                            );
                                          }),
                                          Consumer<SalesmenHomescreenProvider>(
                                              builder: (context, value, child) {
                                            return InkWell(
                                              onTap: value
                                                  .incrementMiniWaterDispenserSale,
                                              child: const CircleAvatar(
                                                radius: 15,
                                                backgroundColor: blueF3FF,
                                                child: Icon(
                                                  CupertinoIcons.plus,
                                                  color: blue3F9D,
                                                  size: 18,
                                                ),
                                              ),
                                            );
                                          }),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                sizedBoxHT20,
                                const Divider(
                                  color: grey9B9B,
                                  thickness: 1,
                                ),
                                Consumer<MainProvider>(
                                    builder: (context, value, child) {
                                  return Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: <Widget>[
                                      Transform.scale(
                                        scale: 1.3,
                                        child: Radio<String>(
                                          value: 'One Time',
                                          activeColor: blue3F9D,
                                          groupValue: value.selectedValue,
                                          onChanged: value.setSelectedValue,
                                        ),
                                      ),
                                      Text_Widget(
                                        text: 'One Time',
                                        fontSize: font14,
                                        fontweight: wt600,
                                      ),
                                      Transform.scale(
                                        scale: 1.3,
                                        child: Radio<String>(
                                          value: 'Weakly',
                                          activeColor: blue3F9D,
                                          groupValue: value.selectedValue,
                                          onChanged: value.setSelectedValue,
                                        ),
                                      ),
                                      Text_Widget(
                                        text: 'Weakly',
                                        fontSize: font14,
                                        fontweight: wt600,
                                      ),
                                      Transform.scale(
                                        scale: 1.3,
                                        child: Radio<String>(
                                          value: 'Monthly',
                                          activeColor: blue3F9D,
                                          groupValue: value.selectedValue,
                                          onChanged: value.setSelectedValue,
                                        ),
                                      ),
                                      Text_Widget(
                                        text: 'Monthly',
                                        fontSize: font14,
                                        fontweight: wt600,
                                      ),
                                    ],
                                  );
                                }),
                              ],
                            ),
                          ),
                        )
                      : SizedBox(),
                  salesDetailsProvider.isManualPump == true
                      ? Padding(
                          padding: const EdgeInsets.only(bottom: 16.0),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 13),
                            decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(24),
                            ),
                            child: Column(
                              children: [
                                sizedBoxHT10,
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                      text: 'Manual Pump',
                                      fontSize: font16,
                                      fontweight: wt500,
                                      color: blue3F9D,
                                    ),
                                    Spacer(),
                                    Text_Widget(
                                      text: '3 AED',
                                      fontSize: font16,
                                      fontweight: wt500,
                                      color: blue3F9D,
                                    ),
                                    IconButton(
                                        onPressed: () {
                                          salesDetailsProvider
                                              .unselectManualPamp();
                                        },
                                        icon: Icon(Icons.close))
                                  ],
                                ),
                                sizedBoxHT20,
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    SizedBox(
                                      width: width / 3.7,
                                      child: Consumer<MainProvider>(
                                          builder: (context, value, child) {
                                        return Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceAround,
                                          children: [
                                            const Icon(
                                              CupertinoIcons.tag,
                                              size: 24,
                                              color: black0000,
                                            ),
                                            Text_Widget(
                                              text: "Sales",
                                              fontSize: font16,
                                              fontweight: wt600,
                                            ),
                                          ],
                                        );
                                      }),
                                    ),
                                    SizedBox(
                                      width: width / 3.4,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Consumer<SalesmenHomescreenProvider>(
                                              builder: (context, value, child) {
                                            return InkWell(
                                              onTap:
                                                  value.decrementManualPampSale,
                                              child: const CircleAvatar(
                                                radius: 15,
                                                backgroundColor: blueF3FF,
                                                child: Icon(
                                                  CupertinoIcons.minus,
                                                  color: blue3F9D,
                                                  size: 18,
                                                ),
                                              ),
                                            );
                                          }),
                                          Consumer<SalesmenHomescreenProvider>(
                                              builder: (context, value, child) {
                                            return Text_Widget(
                                              text: value.salesManualPamp
                                                  .toString(),
                                              fontSize: font22,
                                              fontweight: wt500,
                                            );
                                          }),
                                          Consumer<SalesmenHomescreenProvider>(
                                              builder: (context, value, child) {
                                            return InkWell(
                                              onTap:
                                                  value.incrementManualPampSale,
                                              child: const CircleAvatar(
                                                radius: 15,
                                                backgroundColor: blueF3FF,
                                                child: Icon(
                                                  CupertinoIcons.plus,
                                                  color: blue3F9D,
                                                  size: 18,
                                                ),
                                              ),
                                            );
                                          }),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                sizedBoxHT20,
                                const Divider(
                                  color: grey9B9B,
                                  thickness: 1,
                                ),
                                Consumer<MainProvider>(
                                    builder: (context, value, child) {
                                  return Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: <Widget>[
                                      Transform.scale(
                                        scale: 1.3,
                                        child: Radio<String>(
                                          value: 'One Time',
                                          activeColor: blue3F9D,
                                          groupValue: value.selectedValue,
                                          onChanged: value.setSelectedValue,
                                        ),
                                      ),
                                      Text_Widget(
                                        text: 'One Time',
                                        fontSize: font14,
                                        fontweight: wt600,
                                      ),
                                      Transform.scale(
                                        scale: 1.3,
                                        child: Radio<String>(
                                          value: 'Weakly',
                                          activeColor: blue3F9D,
                                          groupValue: value.selectedValue,
                                          onChanged: value.setSelectedValue,
                                        ),
                                      ),
                                      Text_Widget(
                                        text: 'Weakly',
                                        fontSize: font14,
                                        fontweight: wt600,
                                      ),
                                      Transform.scale(
                                        scale: 1.3,
                                        child: Radio<String>(
                                          value: 'Monthly',
                                          activeColor: blue3F9D,
                                          groupValue: value.selectedValue,
                                          onChanged: value.setSelectedValue,
                                        ),
                                      ),
                                      Text_Widget(
                                        text: 'Monthly',
                                        fontSize: font14,
                                        fontweight: wt600,
                                      ),
                                    ],
                                  );
                                }),
                              ],
                            ),
                          ),
                        )
                      : SizedBox(),
                  salesDetailsProvider.isTissueDoubleply == true
                      ? Padding(
                          padding: const EdgeInsets.only(bottom: 16.0),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 13),
                            decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(24),
                            ),
                            child: Column(
                              children: [
                                sizedBoxHT10,
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                      text: 'Tissue 1*5 150 double ply',
                                      fontSize: font16,
                                      fontweight: wt500,
                                      color: blue3F9D,
                                    ),
                                    Spacer(),
                                    Text_Widget(
                                      text: '3 AED',
                                      fontSize: font16,
                                      fontweight: wt500,
                                      color: blue3F9D,
                                    ),
                                    IconButton(
                                        onPressed: () {
                                          salesDetailsProvider
                                              .unselectTissueDoublePly();
                                        },
                                        icon: Icon(Icons.close))
                                  ],
                                ),
                                sizedBoxHT20,
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    SizedBox(
                                      width: width / 3.7,
                                      child: Consumer<MainProvider>(
                                          builder: (context, value, child) {
                                        return Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceAround,
                                          children: [
                                            const Icon(
                                              CupertinoIcons.tag,
                                              size: 24,
                                              color: black0000,
                                            ),
                                            Text_Widget(
                                              text: "Sales",
                                              fontSize: font16,
                                              fontweight: wt600,
                                            ),
                                          ],
                                        );
                                      }),
                                    ),
                                    SizedBox(
                                      width: width / 3.4,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Consumer<SalesmenHomescreenProvider>(
                                              builder: (context, value, child) {
                                            return InkWell(
                                              onTap: value
                                                  .decrementTissueDoublePlySale,
                                              child: const CircleAvatar(
                                                radius: 15,
                                                backgroundColor: blueF3FF,
                                                child: Icon(
                                                  CupertinoIcons.minus,
                                                  color: blue3F9D,
                                                  size: 18,
                                                ),
                                              ),
                                            );
                                          }),
                                          Consumer<SalesmenHomescreenProvider>(
                                              builder: (context, value, child) {
                                            return Text_Widget(
                                              text: value.salesTissueDoublePly
                                                  .toString(),
                                              fontSize: font22,
                                              fontweight: wt500,
                                            );
                                          }),
                                          Consumer<SalesmenHomescreenProvider>(
                                              builder: (context, value, child) {
                                            return InkWell(
                                              onTap: value
                                                  .incrementTissueDoublePlySale,
                                              child: const CircleAvatar(
                                                radius: 15,
                                                backgroundColor: blueF3FF,
                                                child: Icon(
                                                  CupertinoIcons.plus,
                                                  color: blue3F9D,
                                                  size: 18,
                                                ),
                                              ),
                                            );
                                          }),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                sizedBoxHT20,
                                const Divider(
                                  color: grey9B9B,
                                  thickness: 1,
                                ),
                                Consumer<MainProvider>(
                                    builder: (context, value, child) {
                                  return Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: <Widget>[
                                      Transform.scale(
                                        scale: 1.3,
                                        child: Radio<String>(
                                          value: 'One Time',
                                          activeColor: blue3F9D,
                                          groupValue: value.selectedValue,
                                          onChanged: value.setSelectedValue,
                                        ),
                                      ),
                                      Text_Widget(
                                        text: 'One Time',
                                        fontSize: font14,
                                        fontweight: wt600,
                                      ),
                                      Transform.scale(
                                        scale: 1.3,
                                        child: Radio<String>(
                                          value: 'Weakly',
                                          activeColor: blue3F9D,
                                          groupValue: value.selectedValue,
                                          onChanged: value.setSelectedValue,
                                        ),
                                      ),
                                      Text_Widget(
                                        text: 'Weakly',
                                        fontSize: font14,
                                        fontweight: wt600,
                                      ),
                                      Transform.scale(
                                        scale: 1.3,
                                        child: Radio<String>(
                                          value: 'Monthly',
                                          activeColor: blue3F9D,
                                          groupValue: value.selectedValue,
                                          onChanged: value.setSelectedValue,
                                        ),
                                      ),
                                      Text_Widget(
                                        text: 'Monthly',
                                        fontSize: font14,
                                        fontweight: wt600,
                                      ),
                                    ],
                                  );
                                }),
                              ],
                            ),
                          ),
                        )
                      : SizedBox(),
                  // salesDetailsProvider.is220mlselected == true
                  //     ? Padding(
                  //         padding: const EdgeInsets.only(bottom: 16.0),
                  //         child: Container(
                  //           padding: const EdgeInsets.symmetric(
                  //               horizontal: 12, vertical: 13),
                  //           decoration: BoxDecoration(
                  //             color: whiteFFFF,
                  //             borderRadius: BorderRadius.circular(24),
                  //           ),
                  //           child: Column(
                  //             children: [
                  //               sizedBoxHT10,
                  //               Row(
                  //                 mainAxisAlignment:
                  //                     MainAxisAlignment.spaceBetween,
                  //                 children: [
                  //                   Text_Widget(
                  //                     text: '220 ml x 1 Carton',
                  //                     fontSize: font16,
                  //                     fontweight: wt500,
                  //                     color: blue3F9D,
                  //                   ),
                  //                   Spacer(),
                  //                   Text_Widget(
                  //                     text: '3 AED',
                  //                     fontSize: font16,
                  //                     fontweight: wt500,
                  //                     color: blue3F9D,
                  //                   ),
                  //                   IconButton(
                  //                       onPressed: () {
                  //                         salesDetailsProvider.unSelect200ml();
                  //                       },
                  //                       icon: Icon(Icons.close))
                  //                 ],
                  //               ),
                  //               sizedBoxHT20,
                  //               Row(
                  //                 mainAxisAlignment:
                  //                     MainAxisAlignment.spaceBetween,
                  //                 children: [
                  //                   SizedBox(
                  //                     width: width / 3.7,
                  //                     child: Consumer<MainProvider>(
                  //                         builder: (context, value, child) {
                  //                       return Row(
                  //                         mainAxisAlignment:
                  //                             MainAxisAlignment.spaceAround,
                  //                         children: [
                  //                           const Icon(
                  //                             CupertinoIcons.tag,
                  //                             size: 24,
                  //                             color: black0000,
                  //                           ),
                  //                           Text_Widget(
                  //                             text: "Sales",
                  //                             fontSize: font16,
                  //                             fontweight: wt600,
                  //                           ),
                  //                         ],
                  //                       );
                  //                     }),
                  //                   ),
                  //                   SizedBox(
                  //                     width: width / 3.4,
                  //                     child: Row(
                  //                       mainAxisAlignment:
                  //                           MainAxisAlignment.spaceBetween,
                  //                       children: [
                  //                         Consumer<
                  //                                 Salesmanhomescreencontroller>(
                  //                             builder: (context, value, child) {
                  //                           return InkWell(
                  //                             onTap: value.decrement220mlSale,
                  //                             child: const CircleAvatar(
                  //                               radius: 15,
                  //                               backgroundColor: blueF3FF,
                  //                               child: Icon(
                  //                                 CupertinoIcons.minus,
                  //                                 color: blue3F9D,
                  //                                 size: 18,
                  //                               ),
                  //                             ),
                  //                           );
                  //                         }),
                  //                         Consumer<
                  //                                 Salesmanhomescreencontroller>(
                  //                             builder: (context, value, child) {
                  //                           return Text_Widget(
                  //                             text: value.sales220mlCount
                  //                                 .toString(),
                  //                             fontSize: font22,
                  //                             fontweight: wt500,
                  //                           );
                  //                         }),
                  //                         Consumer<
                  //                                 Salesmanhomescreencontroller>(
                  //                             builder: (context, value, child) {
                  //                           return InkWell(
                  //                             onTap: value.increment220mlSale,
                  //                             child: const CircleAvatar(
                  //                               radius: 15,
                  //                               backgroundColor: blueF3FF,
                  //                               child: Icon(
                  //                                 CupertinoIcons.plus,
                  //                                 color: blue3F9D,
                  //                                 size: 18,
                  //                               ),
                  //                             ),
                  //                           );
                  //                         }),
                  //                       ],
                  //                     ),
                  //                   ),
                  //                 ],
                  //               ),
                  //               sizedBoxHT20,
                  //               const Divider(
                  //                 color: grey9B9B,
                  //                 thickness: 1,
                  //               ),
                  //               Consumer<MainProvider>(
                  //                   builder: (context, value, child) {
                  //                 return Row(
                  //                   mainAxisAlignment:
                  //                       MainAxisAlignment.spaceAround,
                  //                   children: <Widget>[
                  //                     Transform.scale(
                  //                       scale: 1.3,
                  //                       child: Radio<String>(
                  //                         value: 'One Time',
                  //                         activeColor: blue3F9D,
                  //                         groupValue: value.selectedValue,
                  //                         onChanged: value.setSelectedValue,
                  //                       ),
                  //                     ),
                  //                     Text_Widget(
                  //                       text: 'One Time',
                  //                       fontSize: font14,
                  //                       fontweight: wt600,
                  //                     ),
                  //                     Transform.scale(
                  //                       scale: 1.3,
                  //                       child: Radio<String>(
                  //                         value: 'Weakly',
                  //                         activeColor: blue3F9D,
                  //                         groupValue: value.selectedValue,
                  //                         onChanged: value.setSelectedValue,
                  //                       ),
                  //                     ),
                  //                     Text_Widget(
                  //                       text: 'Weakly',
                  //                       fontSize: font14,
                  //                       fontweight: wt600,
                  //                     ),
                  //                     Transform.scale(
                  //                       scale: 1.3,
                  //                       child: Radio<String>(
                  //                         value: 'Monthly',
                  //                         activeColor: blue3F9D,
                  //                         groupValue: value.selectedValue,
                  //                         onChanged: value.setSelectedValue,
                  //                       ),
                  //                     ),
                  //                     Text_Widget(
                  //                       text: 'Monthly',
                  //                       fontSize: font14,
                  //                       fontweight: wt600,
                  //                     ),
                  //                   ],
                  //                 );
                  //               }),
                  //             ],
                  //           ),
                  //         ),
                  //       )
                  //     : SizedBox(),
                  // salesDetailsProvider.is300mlselected == true
                  //     ? Padding(
                  //         padding: const EdgeInsets.only(bottom: 16.0),
                  //         child: Stack(
                  //           children: [
                  //             Container(
                  //               padding: const EdgeInsets.symmetric(
                  //                   horizontal: 12, vertical: 13),
                  //               decoration: BoxDecoration(
                  //                 color: whiteFFFF,
                  //                 borderRadius: BorderRadius.circular(24),
                  //               ),
                  //               child: Column(
                  //                 children: [
                  //                   sizedBoxHT10,
                  //                   Row(
                  //                     mainAxisAlignment:
                  //                         MainAxisAlignment.spaceBetween,
                  //                     children: [
                  //                       Text_Widget(
                  //                         text: '330 ml x 24 Pcs',
                  //                         fontSize: font16,
                  //                         fontweight: wt500,
                  //                         color: blue3F9D,
                  //                       ),
                  //                       Spacer(),
                  //                       Text_Widget(
                  //                         text: '3 AED',
                  //                         fontSize: font16,
                  //                         fontweight: wt500,
                  //                         color: blue3F9D,
                  //                       ),
                  //                       IconButton(
                  //                           onPressed: () {
                  //                             salesDetailsProvider
                  //                                 .unSelect300ml();
                  //                           },
                  //                           icon: Icon(Icons.close))
                  //                     ],
                  //                   ),
                  //                   sizedBoxHT20,
                  //                   Row(
                  //                     mainAxisAlignment:
                  //                         MainAxisAlignment.spaceBetween,
                  //                     children: [
                  //                       SizedBox(
                  //                         width: width / 3.7,
                  //                         child: Consumer<MainProvider>(
                  //                             builder: (context, value, child) {
                  //                           return Row(
                  //                             mainAxisAlignment:
                  //                                 MainAxisAlignment.spaceAround,
                  //                             children: [
                  //                               const Icon(
                  //                                 CupertinoIcons.tag,
                  //                                 size: 24,
                  //                                 color: black0000,
                  //                               ),
                  //                               Text_Widget(
                  //                                 text: "Sales",
                  //                                 fontSize: font16,
                  //                                 fontweight: wt600,
                  //                               ),
                  //                             ],
                  //                           );
                  //                         }),
                  //                       ),
                  //                       SizedBox(
                  //                         width: width / 3.4,
                  //                         child: Row(
                  //                           mainAxisAlignment:
                  //                               MainAxisAlignment.spaceBetween,
                  //                           children: [
                  //                             Consumer<
                  //                                     Salesmanhomescreencontroller>(
                  //                                 builder:
                  //                                     (context, value, child) {
                  //                               return InkWell(
                  //                                 onTap:
                  //                                     value.decrement300mlSale,
                  //                                 child: const CircleAvatar(
                  //                                   radius: 15,
                  //                                   backgroundColor: blueF3FF,
                  //                                   child: Icon(
                  //                                     CupertinoIcons.minus,
                  //                                     color: blue3F9D,
                  //                                     size: 18,
                  //                                   ),
                  //                                 ),
                  //                               );
                  //                             }),
                  //                             Consumer<
                  //                                     Salesmanhomescreencontroller>(
                  //                                 builder:
                  //                                     (context, value, child) {
                  //                               return Text_Widget(
                  //                                 text: value.sales300mlCount
                  //                                     .toString(),
                  //                                 fontSize: font22,
                  //                                 fontweight: wt500,
                  //                               );
                  //                             }),
                  //                             Consumer<
                  //                                     Salesmanhomescreencontroller>(
                  //                                 builder:
                  //                                     (context, value, child) {
                  //                               return InkWell(
                  //                                 onTap:
                  //                                     value.increment300mlSale,
                  //                                 child: const CircleAvatar(
                  //                                   radius: 15,
                  //                                   backgroundColor: blueF3FF,
                  //                                   child: Icon(
                  //                                     CupertinoIcons.plus,
                  //                                     color: blue3F9D,
                  //                                     size: 18,
                  //                                   ),
                  //                                 ),
                  //                               );
                  //                             }),
                  //                           ],
                  //                         ),
                  //                       ),
                  //                     ],
                  //                   ),
                  //                   sizedBoxHT20,
                  //                   const Divider(
                  //                     color: grey9B9B,
                  //                     thickness: 1,
                  //                   ),
                  //                   Consumer<MainProvider>(
                  //                       builder: (context, value, child) {
                  //                     return Row(
                  //                       mainAxisAlignment:
                  //                           MainAxisAlignment.spaceAround,
                  //                       children: <Widget>[
                  //                         Transform.scale(
                  //                           scale: 1.3,
                  //                           child: Radio<String>(
                  //                             value: 'One Time',
                  //                             activeColor: blue3F9D,
                  //                             groupValue: value.selectedValue,
                  //                             onChanged: value.setSelectedValue,
                  //                           ),
                  //                         ),
                  //                         Text_Widget(
                  //                           text: 'One Time',
                  //                           fontSize: font14,
                  //                           fontweight: wt600,
                  //                         ),
                  //                         Transform.scale(
                  //                           scale: 1.3,
                  //                           child: Radio<String>(
                  //                             value: 'Weakly',
                  //                             activeColor: blue3F9D,
                  //                             groupValue: value.selectedValue,
                  //                             onChanged: value.setSelectedValue,
                  //                           ),
                  //                         ),
                  //                         Text_Widget(
                  //                           text: 'Weakly',
                  //                           fontSize: font14,
                  //                           fontweight: wt600,
                  //                         ),
                  //                         Transform.scale(
                  //                           scale: 1.3,
                  //                           child: Radio<String>(
                  //                             value: 'Monthly',
                  //                             activeColor: blue3F9D,
                  //                             groupValue: value.selectedValue,
                  //                             onChanged: value.setSelectedValue,
                  //                           ),
                  //                         ),
                  //                         Text_Widget(
                  //                           text: 'Monthly',
                  //                           fontSize: font14,
                  //                           fontweight: wt600,
                  //                         ),
                  //                       ],
                  //                     );
                  //                   }),
                  //                 ],
                  //               ),
                  //             ),
                  //           ],
                  //         ),
                  //       )
                  //     : SizedBox(),
                  // salesDetailsProvider.is500mlselected == true
                  //     ? Padding(
                  //         padding: const EdgeInsets.only(bottom: 16.0),
                  //         child: Stack(
                  //           children: [
                  //             Container(
                  //               padding: const EdgeInsets.symmetric(
                  //                   horizontal: 12, vertical: 13),
                  //               decoration: BoxDecoration(
                  //                 color: whiteFFFF,
                  //                 borderRadius: BorderRadius.circular(24),
                  //               ),
                  //               child: Column(
                  //                 children: [
                  //                   sizedBoxHT10,
                  //                   Row(
                  //                     mainAxisAlignment:
                  //                         MainAxisAlignment.spaceBetween,
                  //                     children: [
                  //                       Text_Widget(
                  //                         text: '500 ml x 24 Pcs',
                  //                         fontSize: font16,
                  //                         fontweight: wt500,
                  //                         color: blue3F9D,
                  //                       ),
                  //                       Spacer(),
                  //                       Text_Widget(
                  //                         text: '3 AED',
                  //                         fontSize: font16,
                  //                         fontweight: wt500,
                  //                         color: blue3F9D,
                  //                       ),
                  //                       IconButton(
                  //                           onPressed: () {
                  //                             salesDetailsProvider
                  //                                 .unSelect500ml();
                  //                           },
                  //                           icon: Icon(Icons.close))
                  //                     ],
                  //                   ),
                  //                   sizedBoxHT20,
                  //                   Row(
                  //                     mainAxisAlignment:
                  //                         MainAxisAlignment.spaceBetween,
                  //                     children: [
                  //                       SizedBox(
                  //                         width: width / 3.7,
                  //                         child: Consumer<MainProvider>(
                  //                             builder: (context, value, child) {
                  //                           return Row(
                  //                             mainAxisAlignment:
                  //                                 MainAxisAlignment.spaceAround,
                  //                             children: [
                  //                               const Icon(
                  //                                 CupertinoIcons.tag,
                  //                                 size: 24,
                  //                                 color: black0000,
                  //                               ),
                  //                               Text_Widget(
                  //                                 text: "Sales",
                  //                                 fontSize: font16,
                  //                                 fontweight: wt600,
                  //                               ),
                  //                             ],
                  //                           );
                  //                         }),
                  //                       ),
                  //                       SizedBox(
                  //                         width: width / 3.4,
                  //                         child: Row(
                  //                           mainAxisAlignment:
                  //                               MainAxisAlignment.spaceBetween,
                  //                           children: [
                  //                             Consumer<
                  //                                     Salesmanhomescreencontroller>(
                  //                                 builder:
                  //                                     (context, value, child) {
                  //                               return InkWell(
                  //                                 onTap:
                  //                                     value.decrement500mlSale,
                  //                                 child: const CircleAvatar(
                  //                                   radius: 15,
                  //                                   backgroundColor: blueF3FF,
                  //                                   child: Icon(
                  //                                     CupertinoIcons.minus,
                  //                                     color: blue3F9D,
                  //                                     size: 18,
                  //                                   ),
                  //                                 ),
                  //                               );
                  //                             }),
                  //                             Consumer<
                  //                                     Salesmanhomescreencontroller>(
                  //                                 builder:
                  //                                     (context, value, child) {
                  //                               return Text_Widget(
                  //                                 text: value.sales500mlCount
                  //                                     .toString(),
                  //                                 fontSize: font22,
                  //                                 fontweight: wt500,
                  //                               );
                  //                             }),
                  //                             Consumer<
                  //                                     Salesmanhomescreencontroller>(
                  //                                 builder:
                  //                                     (context, value, child) {
                  //                               return InkWell(
                  //                                 onTap:
                  //                                     value.increment500mlSale,
                  //                                 child: const CircleAvatar(
                  //                                   radius: 15,
                  //                                   backgroundColor: blueF3FF,
                  //                                   child: Icon(
                  //                                     CupertinoIcons.plus,
                  //                                     color: blue3F9D,
                  //                                     size: 18,
                  //                                   ),
                  //                                 ),
                  //                               );
                  //                             }),
                  //                           ],
                  //                         ),
                  //                       ),
                  //                     ],
                  //                   ),
                  //                   sizedBoxHT20,
                  //                   const Divider(
                  //                     color: grey9B9B,
                  //                     thickness: 1,
                  //                   ),
                  //                   Consumer<MainProvider>(
                  //                       builder: (context, value, child) {
                  //                     return Row(
                  //                       mainAxisAlignment:
                  //                           MainAxisAlignment.spaceAround,
                  //                       children: <Widget>[
                  //                         Transform.scale(
                  //                           scale: 1.3,
                  //                           child: Radio<String>(
                  //                             value: 'One Time',
                  //                             activeColor: blue3F9D,
                  //                             groupValue: value.selectedValue,
                  //                             onChanged: value.setSelectedValue,
                  //                           ),
                  //                         ),
                  //                         Text_Widget(
                  //                           text: 'One Time',
                  //                           fontSize: font14,
                  //                           fontweight: wt600,
                  //                         ),
                  //                         Transform.scale(
                  //                           scale: 1.3,
                  //                           child: Radio<String>(
                  //                             value: 'Weakly',
                  //                             activeColor: blue3F9D,
                  //                             groupValue: value.selectedValue,
                  //                             onChanged: value.setSelectedValue,
                  //                           ),
                  //                         ),
                  //                         Text_Widget(
                  //                           text: 'Weakly',
                  //                           fontSize: font14,
                  //                           fontweight: wt600,
                  //                         ),
                  //                         Transform.scale(
                  //                           scale: 1.3,
                  //                           child: Radio<String>(
                  //                             value: 'Monthly',
                  //                             activeColor: blue3F9D,
                  //                             groupValue: value.selectedValue,
                  //                             onChanged: value.setSelectedValue,
                  //                           ),
                  //                         ),
                  //                         Text_Widget(
                  //                           text: 'Monthly',
                  //                           fontSize: font14,
                  //                           fontweight: wt600,
                  //                         ),
                  //                       ],
                  //                     );
                  //                   }),
                  //                 ],
                  //               ),
                  //             ),
                  //           ],
                  //         ),
                  //       )
                  //     : SizedBox(),
                  // salesDetailsProvider.is1Lselected == true
                  //     ? Padding(
                  //         padding: const EdgeInsets.only(bottom: 16.0),
                  //         child: Container(
                  //           padding: const EdgeInsets.symmetric(
                  //               horizontal: 12, vertical: 13),
                  //           decoration: BoxDecoration(
                  //             color: whiteFFFF,
                  //             borderRadius: BorderRadius.circular(24),
                  //           ),
                  //           child: Column(
                  //             children: [
                  //               sizedBoxHT10,
                  //               Row(
                  //                 mainAxisAlignment:
                  //                     MainAxisAlignment.spaceBetween,
                  //                 children: [
                  //                   Text_Widget(
                  //                     text: '1.5 Ltr x 12 Pcs',
                  //                     fontSize: font16,
                  //                     fontweight: wt500,
                  //                     color: blue3F9D,
                  //                   ),
                  //                   Spacer(),
                  //                   Text_Widget(
                  //                     text: '3 AED',
                  //                     fontSize: font16,
                  //                     fontweight: wt500,
                  //                     color: blue3F9D,
                  //                   ),
                  //                   IconButton(
                  //                       onPressed: () {
                  //                         salesDetailsProvider.unSelect1L();
                  //                       },
                  //                       icon: Icon(Icons.close))
                  //                 ],
                  //               ),
                  //               sizedBoxHT20,
                  //               Row(
                  //                 mainAxisAlignment:
                  //                     MainAxisAlignment.spaceBetween,
                  //                 children: [
                  //                   SizedBox(
                  //                     width: width / 3.7,
                  //                     child: Consumer<MainProvider>(
                  //                         builder: (context, value, child) {
                  //                       return Row(
                  //                         mainAxisAlignment:
                  //                             MainAxisAlignment.spaceAround,
                  //                         children: [
                  //                           const Icon(
                  //                             CupertinoIcons.tag,
                  //                             size: 24,
                  //                             color: black0000,
                  //                           ),
                  //                           Text_Widget(
                  //                             text: "Sales",
                  //                             fontSize: font16,
                  //                             fontweight: wt600,
                  //                           ),
                  //                         ],
                  //                       );
                  //                     }),
                  //                   ),
                  //                   SizedBox(
                  //                     width: width / 3.4,
                  //                     child: Row(
                  //                       mainAxisAlignment:
                  //                           MainAxisAlignment.spaceBetween,
                  //                       children: [
                  //                         Consumer<
                  //                                 Salesmanhomescreencontroller>(
                  //                             builder: (context, value, child) {
                  //                           return InkWell(
                  //                             onTap: value.decrement1LSale,
                  //                             child: const CircleAvatar(
                  //                               radius: 15,
                  //                               backgroundColor: blueF3FF,
                  //                               child: Icon(
                  //                                 CupertinoIcons.minus,
                  //                                 color: blue3F9D,
                  //                                 size: 18,
                  //                               ),
                  //                             ),
                  //                           );
                  //                         }),
                  //                         Consumer<
                  //                                 Salesmanhomescreencontroller>(
                  //                             builder: (context, value, child) {
                  //                           return Text_Widget(
                  //                             text:
                  //                                 value.sales1LCount.toString(),
                  //                             fontSize: font22,
                  //                             fontweight: wt500,
                  //                           );
                  //                         }),
                  //                         Consumer<
                  //                                 Salesmanhomescreencontroller>(
                  //                             builder: (context, value, child) {
                  //                           return InkWell(
                  //                             onTap: value.increment1LSale,
                  //                             child: const CircleAvatar(
                  //                               radius: 15,
                  //                               backgroundColor: blueF3FF,
                  //                               child: Icon(
                  //                                 CupertinoIcons.plus,
                  //                                 color: blue3F9D,
                  //                                 size: 18,
                  //                               ),
                  //                             ),
                  //                           );
                  //                         }),
                  //                       ],
                  //                     ),
                  //                   ),
                  //                 ],
                  //               ),
                  //               sizedBoxHT20,
                  //               const Divider(
                  //                 color: grey9B9B,
                  //                 thickness: 1,
                  //               ),
                  //               Consumer<MainProvider>(
                  //                   builder: (context, value, child) {
                  //                 return Row(
                  //                   mainAxisAlignment:
                  //                       MainAxisAlignment.spaceAround,
                  //                   children: <Widget>[
                  //                     Transform.scale(
                  //                       scale: 1.3,
                  //                       child: Radio<String>(
                  //                         value: 'One Time',
                  //                         activeColor: blue3F9D,
                  //                         groupValue: value.selectedValue,
                  //                         onChanged: value.setSelectedValue,
                  //                       ),
                  //                     ),
                  //                     Text_Widget(
                  //                       text: 'One Time',
                  //                       fontSize: font14,
                  //                       fontweight: wt600,
                  //                     ),
                  //                     Transform.scale(
                  //                       scale: 1.3,
                  //                       child: Radio<String>(
                  //                         value: 'Weakly',
                  //                         activeColor: blue3F9D,
                  //                         groupValue: value.selectedValue,
                  //                         onChanged: value.setSelectedValue,
                  //                       ),
                  //                     ),
                  //                     Text_Widget(
                  //                       text: 'Weakly',
                  //                       fontSize: font14,
                  //                       fontweight: wt600,
                  //                     ),
                  //                     Transform.scale(
                  //                       scale: 1.3,
                  //                       child: Radio<String>(
                  //                         value: 'Monthly',
                  //                         activeColor: blue3F9D,
                  //                         groupValue: value.selectedValue,
                  //                         onChanged: value.setSelectedValue,
                  //                       ),
                  //                     ),
                  //                     Text_Widget(
                  //                       text: 'Monthly',
                  //                       fontSize: font14,
                  //                       fontweight: wt600,
                  //                     ),
                  //                   ],
                  //                 );
                  //               }),
                  //             ],
                  //           ),
                  //         ),
                  //       )
                  //     : SizedBox(),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 16, left: 16, right: 16),
              child: PrimaryButton_Widget(
                  text: 'Add other product  +',
                  backgroundColor: blueF3FF,
                  textColor: blue3F9D,
                  height: 41,
                  width: width / 1.1,
                  fontweight: wt400,
                  onPressed: () {
                    showAddOtherProductDialog2(context);
                  }),
            ),
            Container(
              margin: const EdgeInsets.only(right: 16, left: 16, top: 16),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text_Widget(
                        text: 'Coupons ',
                        fontSize: font16,
                        fontweight: wt500,
                        color: blue3F9D,
                      )
                    ],
                  ),
                  GridView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: 4,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 0,
                      crossAxisSpacing: 0,
                    ),
                    itemBuilder: (context, index) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 8),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(26),
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: const [
                              BoxShadow(
                                color: grey0D0D,
                                blurRadius: 1,
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Container(
                                height: height / 13,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  image: const DecorationImage(
                                    image: AssetImage('assets/coupen_Img.png'),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              sizedBoxHT3,
                              Row(
                                children: [
                                  Text_Widget(
                                      text: '60 bottle + Cooler',
                                      fontSize: font12),
                                ],
                              ),
                              sizedBoxHT3,
                              Row(
                                children: [
                                  Text_Widget(
                                    text: '420 AED',
                                    fontSize: font12,
                                    fontweight: wt500,
                                  ),
                                  sizedBoxWT5,
                                  TextLine_Widget(
                                      text: '425 AED', fontSize: font12)
                                ],
                              ),
                              sizedBoxHT3,
                              Row(
                                children: [
                                  Text_Widget(
                                    text: '10 Gallon Free',
                                    fontSize: font10,
                                    color: greenC759,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.only(right: 16, left: 16, top: 16),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text_Widget(
                        text: 'Payment Type',
                        fontSize: font16,
                        fontweight: wt500,
                        color: blue3F9D,
                      ),
                    ],
                  ),
                  sizedBoxHT20,
                  Consumer<MainProvider>(builder: (context, value, child) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: <Widget>[
                        Transform.scale(
                          scale: 1.3,
                          child: Radio<String>(
                            value: 'Cash',
                            activeColor: blue8ED0,
                            groupValue: value.selectedValue,
                            onChanged: value.setSelectedValue,
                          ),
                        ),
                        Text_Widget(
                          text: 'Cash',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                        sizedBoxWT50,
                        Transform.scale(
                          scale: 1.3,
                          child: Radio<String>(
                            value: 'Card',
                            activeColor: blue8ED0,
                            groupValue: value.selectedValue,
                            onChanged: value.setSelectedValue,
                          ),
                        ),
                        Text_Widget(
                          text: 'Card',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                      ],
                    );
                  }),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.only(right: 16, left: 16, top: 16),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  sizedBoxHT3,
                  Row(
                    children: [
                      Text_Widget(
                        text: 'Order Summery ',
                        fontSize: font14,
                        fontweight: wt500,
                      ),
                    ],
                  ),
                  sizedBoxHT5,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: 'Five Gallon Bottle ( 4 Item)',
                        fontSize: font14,
                      ),
                      Text_Widget(
                        text: '112.5 AED',
                        fontSize: font14,
                      ),
                    ],
                  ),
                  sizedBoxHT5,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: 'Free of Cost ( 1 Item )',
                        fontSize: font14,
                      ),
                      Text_Widget(
                        text: '0 AED',
                        fontSize: font14,
                      ),
                    ],
                  ),
                  sizedBoxHT5,
                  Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                            color: blueF3FF,
                            borderRadius: BorderRadius.circular(26)),
                        child: Text_Widget(
                          text: 'Other Items',
                          fontSize: font10,
                          color: blue3F9D,
                        ),
                      ),
                    ],
                  ),
                  sizedBoxHT5,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: 'water Dispenser',
                        fontSize: font14,
                      ),
                      Text_Widget(
                        text: '50 AED',
                        fontSize: font14,
                      ),
                    ],
                  ),
                  sizedBoxHT5,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: '60 bottle + Cooler Coupon',
                        fontSize: font14,
                      ),
                      Text_Widget(
                        text: '420 AED',
                        fontSize: font14,
                      ),
                    ],
                  ),
                  sizedBoxHT5,
                  const Divider(
                    color: grey9B9B,
                    thickness: 1,
                  ),
                  sizedBoxHT3,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: 'Total ',
                        fontSize: font14,
                        fontweight: wt600,
                      ),
                      Text_Widget(
                        text: '496 AED',
                        fontSize: font14,
                        fontweight: wt600,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            sizedBoxHT20,
            Padding(
              padding: const EdgeInsets.only(top: 16, left: 16, right: 16),
              child: PrimaryButton_Widget(
                  text: 'Submit',
                  width: width / 1.1,
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => InvoiceScreen(),
                        ));
                  }),
            ),
            sizedBoxHT20,
          ],
        ),
      ),
    );
  }
}
