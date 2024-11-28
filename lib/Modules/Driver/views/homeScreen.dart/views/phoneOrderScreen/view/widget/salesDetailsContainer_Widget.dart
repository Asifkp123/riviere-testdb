import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';

import '../../../../../../../../Constants/SizedBox.dart';
import '../../../../../../../../Constants/fontSize.dart';
import '../../../../../../../../Constants/fontWeights.dart';
import '../../../../../../../../Constants/myColors.dart';
import '../../../../../../../../Widgets/buttonWidgets/containerButton_Widget.dart';
import '../../../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../../../../roomClipper.dart';

class SalesDetailsContainer_Widget extends StatefulWidget {
  final VoidCallback? onPressed;
  const SalesDetailsContainer_Widget({super.key, this.onPressed});

  @override
  State<SalesDetailsContainer_Widget> createState() =>
      _SalesDetailsContainer_WidgetState();
}

class _SalesDetailsContainer_WidgetState
    extends State<SalesDetailsContainer_Widget> {
  TextEditingController fromDateController = TextEditingController();
  TextEditingController toDateController = TextEditingController();
  Future<void> _selectFromDate(BuildContext context) async {
    final dateProvider =
        Provider.of<Salesmanhomescreencontroller>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: dateProvider.selectedSalesDetailsFromDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != dateProvider.selectedSalesDetailsFromDate) {
      dateProvider.salesDetailsFromDate(picked); // Update the date via provider
    }
  }

  Future<void> _selectToDate(BuildContext context) async {
    final dateProvider =
        Provider.of<Salesmanhomescreencontroller>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: dateProvider.selectedSalesDetailsToDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != dateProvider.selectedSalesDetailsToDate) {
      dateProvider.salesDetailsToDate(picked); // Update the date via provider
    }
  }

  bool isExpanded = false;
  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<Salesmanhomescreencontroller>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<MainProvider>(builder: (context, value, child) {
      return AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: whiteFFFF,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: grey.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 2,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(
                    color: blueF3FF,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 3),
                        child: Icon(
                          CupertinoIcons.person,
                          color: blue3F9D,
                          size: 13,
                        ),
                      ),
                      Padding(
                        padding:
                            const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                        child: Text_Widget(
                          text: 'Residency Customer',
                          fontSize: font11,
                          color: blue3F9D,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  child: Row(
                    children: [
                      // Icon(Icons.circle,size: 14,color: greenCF08,),
                      Icon(
                        Icons.remove_circle,
                        size: 14,
                        color: red30000,
                      ),
                      CircleAvatar(
                        backgroundColor: yellowD200,
                        radius: 6,
                        child: ImageIcon(
                            AssetImage('assets/icons/markVacation_Img.png'),
                            color: whiteFFFF,
                            size: 4),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            sizedBoxHT8,
            Row(
              children: [
                const Icon(
                  Icons.corporate_fare_outlined,
                  color: black0000,
                  size: 24,
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: Text_Widget(
                    text: 'Demo Building Name',
                    fontSize: font14,
                    fontweight: wt500,
                  ),
                )
              ],
            ),
            sizedBoxHT15,
            CustomerCardWidget(),
            sizedBoxHT15,
            if (value.isExpanded)
              Column(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: AnimatedContainer(
                      duration: Duration(milliseconds: 300),
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                      width: width / 1,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.2),
                            spreadRadius: 1,
                            blurRadius: 8,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    CircleAvatar(
                                      backgroundColor: yellowD200,
                                      radius: 7,
                                      child: ImageIcon(
                                        AssetImage(
                                            'assets/icons/markVacation_Img.png'),
                                        color: Colors.white,
                                        size: 4,
                                      ),
                                    ),
                                    SizedBox(width: 5),
                                    Text(
                                      "Mark Vacation",
                                      style: TextStyle(fontSize: 13),
                                    ),
                                  ],
                                ),
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      isExpanded = !isExpanded;
                                    });
                                  },
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 5),
                                    decoration: BoxDecoration(
                                      color:
                                          isExpanded ? Colors.white : blue3F9D,
                                      border: isExpanded
                                          ? Border.all(color: Colors.black)
                                          : Border(),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          isExpanded
                                              ? Icons.cancel
                                              : Icons.add_circle_outline,
                                          size: 14,
                                          color: isExpanded
                                              ? Colors.black
                                              : Colors.white,
                                        ),
                                        SizedBox(width: 4),
                                        Text(
                                          isExpanded ? "Cancel" : "Add",
                                          style: TextStyle(
                                            color: isExpanded
                                                ? Colors.black
                                                : Colors.white,
                                            fontSize: 10,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            if (isExpanded) ...[
                              sizedBoxHT16,
                              Column(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 1),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(15),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.withOpacity(0.2),
                                          spreadRadius: 1,
                                          blurRadius: 8,
                                          offset: Offset(0, 4),
                                        ),
                                      ],
                                    ),
                                    child: TextFormField(
                                      onTap: () {
                                        _selectFromDate(context);
                                        fromDateController.text = DateFormat(
                                                'dd/MM/yyyy')
                                            .format(homeProvider
                                                .selectedSalesDetailsFromDate!);
                                      },
                                      controller: fromDateController,
                                      readOnly: true,
                                      decoration: InputDecoration(
                                        hintText: 'From Date',
                                        hintStyle:
                                            TextStyle(color: Colors.black38),
                                        contentPadding: EdgeInsets.symmetric(
                                            horizontal: 8, vertical: 1),
                                        filled: true,
                                        fillColor: Colors.white,
                                        border: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(15),
                                          borderSide: BorderSide.none,
                                        ),
                                        suffixIcon: Icon(
                                            Icons.calendar_month_outlined,
                                            color: Colors.black),
                                        // enabledBorder: OutlineInputBorder(
                                        //   borderRadius:
                                        //       BorderRadius.circular(15),
                                        //   borderSide: BorderSide.none,
                                        // ),
                                        // focusedBorder: OutlineInputBorder(
                                        //   borderRadius:
                                        //       BorderRadius.circular(15),
                                        //   borderSide: BorderSide(
                                        //       color: Colors.white, width: 1),
                                        // ),
                                        // // Adding box shadow
                                        // focusedErrorBorder: OutlineInputBorder(
                                        //   borderRadius:
                                        //       BorderRadius.circular(15),
                                        //   borderSide: BorderSide(
                                        //       color: Colors.red, width: 1),
                                        // ),
                                      ),
                                      style: TextStyle(color: Colors.black),
                                    ),
                                  ),
                                  sizedBoxHT10,
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 1),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(15),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.withOpacity(0.2),
                                          spreadRadius: 1,
                                          blurRadius: 8,
                                          offset: Offset(0, 4),
                                        ),
                                      ],
                                    ),
                                    child: TextFormField(
                                      readOnly: true,
                                      decoration: InputDecoration(
                                        hintText: 'To Date',
                                        hintStyle:
                                            TextStyle(color: Colors.black38),
                                        contentPadding: EdgeInsets.symmetric(
                                            horizontal: 8, vertical: 1),
                                        filled: true,
                                        fillColor: Colors.white,
                                        border: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(15),
                                          borderSide: BorderSide.none,
                                        ),
                                        suffixIcon: Icon(
                                            Icons.calendar_month_outlined,
                                            color: Colors.black),
                                        // enabledBorder: OutlineInputBorder(
                                        //   borderRadius:
                                        //       BorderRadius.circular(15),
                                        //   borderSide: BorderSide.none,
                                        // ),
                                        // focusedBorder: OutlineInputBorder(
                                        //   borderRadius:
                                        //       BorderRadius.circular(15),
                                        //   borderSide: BorderSide(
                                        //       color: Colors.white, width: 1),
                                        // ),
                                        // // Adding box shadow
                                        // focusedErrorBorder: OutlineInputBorder(
                                        //   borderRadius:
                                        //       BorderRadius.circular(15),
                                        //   borderSide: BorderSide(
                                        //       color: Colors.red, width: 1),
                                        // ),
                                      ),
                                      controller: toDateController,
                                      style: TextStyle(color: Colors.black),
                                      onTap: () {
                                        _selectToDate(context);
                                        toDateController.text = DateFormat(
                                                'dd/MM/yyyy')
                                            .format(homeProvider
                                                .selectedSalesDetailsToDate!);
                                      },
                                    ),
                                  ),
                                  sizedBoxHT16,
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 1),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(15),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.withOpacity(0.2),
                                          spreadRadius: 1,
                                          blurRadius: 8,
                                          offset: Offset(0, 4),
                                        ),
                                      ],
                                    ),
                                    child: TextFormField(
                                      decoration: InputDecoration(
                                        labelText: 'Remarks',
                                        labelStyle:
                                            TextStyle(color: Colors.black38),
                                        contentPadding: EdgeInsets.symmetric(
                                            horizontal: 8, vertical: 1),
                                        filled: true,
                                        fillColor: Colors.white,
                                        border: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(15),
                                          borderSide: BorderSide.none,
                                        ),
                                        //   enabledBorder: OutlineInputBorder(
                                        //     borderRadius:
                                        //         BorderRadius.circular(15),
                                        //     borderSide: BorderSide.none,
                                        //   ),
                                        //   focusedBorder: OutlineInputBorder(
                                        //     borderRadius:
                                        //         BorderRadius.circular(15),
                                        //     borderSide: BorderSide(
                                        //         color: Colors.white, width: 1),
                                        //   ),
                                        //   // Adding box shadow
                                        //   focusedErrorBorder: OutlineInputBorder(
                                        //     borderRadius:
                                        //         BorderRadius.circular(15),
                                        //     borderSide: BorderSide(
                                        //         color: Colors.red, width: 1),
                                        //   ),
                                      ),
                                      style: TextStyle(color: Colors.black),
                                    ),
                                  ),
                                  sizedBoxHT10,
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Container(
                                          padding: EdgeInsets.all(6),
                                          decoration: BoxDecoration(
                                              color: Colors.white24,
                                              borderRadius:
                                                  BorderRadius.circular(30),
                                              border: Border.all(
                                                  color: Colors.black)),
                                          child: Center(
                                              child: Text_Widget(
                                                  text: "Clear", fontSize: 12)),
                                        ),
                                      ),
                                      sizedBoxWT10,
                                      Expanded(
                                        child: Container(
                                          padding: EdgeInsets.all(6),
                                          decoration: BoxDecoration(
                                            color: blue8ED0,
                                            borderRadius:
                                                BorderRadius.circular(30),
                                          ),
                                          child: Center(
                                              child: Text_Widget(
                                            text: "Confirm",
                                            fontSize: 12,
                                            color: Colors.white,
                                          )),
                                        ),
                                      )
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ]),
                    ),
                  ),
                  sizedBoxHT15,
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                    // width: width/1.3,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          spreadRadius: 1,
                          blurRadius: 8,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        sizedBoxHT3,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(
                              text: 'Deposit Amount',
                              fontSize: font14,
                            ),
                            Text_Widget(
                              text: '30 AED',
                              fontSize: font14,
                              color: blue3F9D,
                              fontweight: FontWeight.w500,
                            ),
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(
                              text: 'DSR Bottles',
                              fontSize: font14,
                            ),
                            Text_Widget(
                              text: '15',
                              fontSize: font14,
                              color: blue3F9D,
                              fontweight: FontWeight.w500,
                            ),
                          ],
                        ),
                        sizedBoxHT5,
                      ],
                    ),
                  ),
                ],
              ),
            InkWell(
              onTap: () {
                value.toggle(); // Toggle function from provider
              },
              child: Container(
                  margin: EdgeInsets.only(top: 8),
                  padding: const EdgeInsets.all(4),
                  // width: width / 1.1,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: blueF3FF,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Column(
                        children: [
                          Icon(
                            Icons.keyboard_arrow_up_outlined,
                            color: blue3F9D,
                            size: 10,
                          ),
                          Icon(
                            Icons.keyboard_arrow_down_outlined,
                            color: blue3F9D,
                            size: 10,
                          ),
                        ],
                      ),
                      sizedBoxWT3,
                      Text_Widget(
                        text: value.isExpanded ? 'View Less' : 'View More',
                        fontSize: font9,
                        color: blue3F9D,
                        fontweight: wt500,
                      ),
                    ],
                  )),
            ),
          ],
        ),
      );
    });
  }
}
