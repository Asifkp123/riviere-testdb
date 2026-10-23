import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Salesman/controllers/saleReportScreenController.dart';
import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/searchBar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Sales Executive/Dialogs/calenderDialogue.dart';
import '../../widgets/salseByCashDatePicker.dart';

class FocMfocReportScreen extends StatelessWidget {
  final String userId;
  const FocMfocReportScreen({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final DateFormat outputDateTimeFormat = DateFormat('dd-MM-yyyy hh:mm a');

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        fontSize: 16,
        fontWeight: wt600,
        title: 'FOC / MFOC / PET FOC Details',
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              sizedBoxHT10,
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 6, horizontal: 13),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Consumer<SaleReportScreenProvider>(
                          builder: (context22, reportPro, child) {
                        return SearchBar_Widget(
                          length: width,
                          label: "Search",
                          onChanged: (text) {
                            reportPro.searchByFocReport(text);
                          },
                        );
                      }),
                    ),
                    sizedBoxWT8,
                    Consumer<SaleReportScreenProvider>(
                        builder: (context22, reportPro, child) {
                      return CalenderBoxWithDateSalesReport(
                        iconColor: Colors.cyan,
                        onDateSelected: (DateTime selectedDate) {
                          DateTime firstDate = DateTime(selectedDate.year,
                              selectedDate.month, selectedDate.day);
                          DateTime endDate = firstDate.add(const Duration(
                              hours: 23, seconds: 59, minutes: 59));
                          reportPro.setSalesByFocDefault(selectedDate);
                          reportPro.fetchSalesByFocForSalesman(
                              userId, firstDate, endDate);
                        },
                        controller: reportPro.salesByFocDateCt,
                      );
                    }),
                  ],
                ),
              ),
              Consumer<SaleReportScreenProvider>(
                  builder: (context21, reportPro, child) {
                return Container(
                  height: 115,
                  width: width,
                  margin: const EdgeInsets.only(top: 16, left: 15, right: 15),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: whiteFFFF,
                      boxShadow: [
                        BoxShadow(
                          color: grey.withOpacity(0.3),
                          spreadRadius: 0.6,
                          blurRadius: 2,
                          offset: const Offset(0, 1),
                        ),
                      ]),
                  child: Column(
                    children: [
                      Container(
                        height: 45,
                        width: width,
                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.only(
                              topRight: Radius.circular(15),
                              topLeft: Radius.circular(15)),
                          color: Colors.cyan.withValues(alpha: 0.1),
                        ),
                        child: Center(
                          child: Text_Widget(
                            text: 'FOC / MFOC / PET FOC Total Counts',
                            fontSize: font14,
                            fontweight: wt600,
                            color: grey5454,
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 12,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            children: [
                              Text_Widget(
                                text: 'FOC',
                                fontSize: font14,
                                color: grey5454,
                              ),
                              Text_Widget(
                                text: reportPro.totalFocBottlesCount.toString(),
                                fontSize: font14,
                                fontweight: wt800,
                                color: Colors.cyan,
                              ),
                            ],
                          ),
                          Container(
                            margin: const EdgeInsets.only(top: 10, bottom: 10),
                            width: 1,
                            height: 25,
                            color: greyB2B2,
                          ),
                          Column(
                            children: [
                              Text_Widget(
                                text: 'M-FOC',
                                fontSize: font14,
                                color: grey5454,
                              ),
                              Text_Widget(
                                text:
                                    reportPro.totalMFocBottlesCount.toString(),
                                fontSize: font14,
                                fontweight: wt800,
                                color: Colors.cyan,
                              ),
                            ],
                          ),
                          Container(
                            margin: const EdgeInsets.only(top: 10, bottom: 10),
                            width: 1,
                            height: 25,
                            color: greyB2B2,
                          ),
                          Column(
                            children: [
                              Text_Widget(
                                text: 'PET FOC',
                                fontSize: font14,
                                color: grey5454,
                              ),
                              Text_Widget(
                                text:
                                    reportPro.totalPetBottleFocCount.toString(),
                                fontSize: font14,
                                fontweight: wt800,
                                color: Colors.cyan,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              }),
              sizedBoxHT15,
              Consumer<SaleReportScreenProvider>(
                  builder: (context88, provider, child) {
                return provider.isLoadingFocPayments
                    ? Image.asset(
                  'assets/loading-ezgif.com-gif-to-webp-converter.webp',
                        scale: 4.5,
                      )
                    : provider.filterSalesByFocList.isEmpty
                        ? SizedBox(
                            height: height / 2,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  "assets/saleExecutive/emptyEnquiryList.png",
                                  scale: 1.1,
                                ),
                                Text_Widget(
                                  text: "No Data found",
                                  fontSize: font14,
                                  fontweight: wt500,
                                  color: Colors.black,
                                ),
                              ],
                            ),
                          )
                        : ListView.builder(
                            itemCount: provider.filterSalesByFocList.length,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (context5, index) {
                              var item = provider.filterSalesByFocList[index];
                              return InkWell(
                                onTap: () {
                                  provider.paymentByFocListExpand(index);
                                },
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 300),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 10),
                                  margin: const EdgeInsets.only(
                                      left: 15, right: 15, bottom: 15),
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text_Widget(
                                                  text: "Customer Name",
                                                  fontSize: font11),
                                              Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 6),
                                                margin:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 5),
                                                constraints: BoxConstraints(
                                                    maxWidth: width / 2.9),
                                                decoration: BoxDecoration(
                                                  color: greyF3F3,
                                                  borderRadius:
                                                      BorderRadius.circular(16),
                                                ),
                                                child: Text_Widget(
                                                  text: item.customerName,
                                                  fontSize: font11,
                                                  color: blue3F9D,
                                                ),
                                              )
                                            ],
                                          ),
                                          if (!item.isExpandedList)
                                            Text_Widget(
                                              text: outputDateTimeFormat
                                                  .format(item.saleDate),
                                              fontSize: font11,
                                              fontweight: FontWeight.w500,
                                              color: Colors.grey,
                                            ),
                                        ],
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(top: 6),
                                        child: Row(
                                          children: [
                                            if (item.focBottles > 0) ...[
                                              Text_Widget(
                                                  text: "FOC: ",
                                                  fontSize: font11),
                                              Text_Widget(
                                                  text: "${item.focBottles} ",
                                                  fontSize: font11,
                                                  fontweight: FontWeight.w700),
                                            ],
                                            if (item.mfocBottles > 0) ...[
                                              Text_Widget(
                                                  text: "M-FOC: ",
                                                  fontSize: font11),
                                              Text_Widget(
                                                  text: "${item.mfocBottles} ",
                                                  fontSize: font11,
                                                  fontweight: FontWeight.w700),
                                            ],
                                            if (item.petBottleFocCount > 0) ...[
                                              Builder(
                                                builder: (context) {
                                                  final petProds = item.productsList.where((e) {
                                                    final cat = (e['category'] ?? '').toString().toLowerCase();
                                                    final pName = (e['productName'] ?? '').toString().toLowerCase();
                                                    final foc = (e['foc'] is num) ? (e['foc'] as num).toInt() : (int.tryParse(e['foc']?.toString() ?? '') ?? 0);
                                                    return foc > 0 || cat.contains('pet') || pName.contains('pet') || pName.contains('ml') || pName.contains('ltr');
                                                  }).toList();

                                                  if (petProds.isNotEmpty) {
                                                    return Wrap(
                                                      children: petProds.map((prod) {
                                                        String pName = prod['productName'] ?? "PET Bottle";
                                                        int focVal = (prod['foc'] is num) ? (prod['foc'] as num).toInt() : (int.tryParse(prod['foc']?.toString() ?? '') ?? 0);
                                                        int count = focVal > 0 ? focVal : item.petBottleFocCount;
                                                        return Row(
                                                          mainAxisSize: MainAxisSize.min,
                                                          children: [
                                                            Text_Widget(
                                                                text: "$pName FOC: ",
                                                                fontSize: font11),
                                                            Text_Widget(
                                                                text: "$count ",
                                                                fontSize: font11,
                                                                fontweight: FontWeight.w700),
                                                          ],
                                                        );
                                                      }).toList(),
                                                    );
                                                  }

                                                  return Row(
                                                    mainAxisSize: MainAxisSize.min,
                                                    children: [
                                                      Text_Widget(
                                                          text: "PET Bottle FOC: ",
                                                          fontSize: font11),
                                                      Text_Widget(
                                                          text: "${item.petBottleFocCount} ",
                                                          fontSize: font11,
                                                          fontweight: FontWeight.w700),
                                                    ],
                                                  );
                                                }
                                              ),
                                            ],
                                          ],
                                        ),
                                      ),

                                      // Expanded content
                                      if (item.isExpandedList)
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.only(top: 6),
                                              child: Row(
                                                children: [
                                                  Text_Widget(
                                                      text: "Building Name",
                                                      fontSize: font11),
                                                  Container(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 6),
                                                    margin:
                                                        const EdgeInsets.only(
                                                            left: 5),
                                                    constraints: BoxConstraints(
                                                        maxWidth: width / 1.75),
                                                    decoration: BoxDecoration(
                                                      color: greyF3F3,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              16),
                                                    ),
                                                    child: Text_Widget(
                                                      text: item.buildingName,
                                                      fontSize: font11,
                                                      color: blue3F9D,
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.only(top: 6),
                                              child: Row(
                                                children: [
                                                  Text_Widget(
                                                      text: "Mobile Number",
                                                      fontSize: font11),
                                                  Container(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 6),
                                                    margin: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 5),
                                                    constraints: BoxConstraints(
                                                        maxWidth: width / 1.6),
                                                    decoration: BoxDecoration(
                                                      color: greyF3F3,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              16),
                                                    ),
                                                    child: Text_Widget(
                                                      text: item.phone,
                                                      fontSize: font11,
                                                      color: blue3F9D,
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.only(top: 6),
                                              child: Row(
                                                children: [
                                                  Text_Widget(
                                                      text: "Customer Code/ID",
                                                      fontSize: font11),
                                                  Container(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 6),
                                                    margin: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 5),
                                                    constraints: BoxConstraints(
                                                        maxWidth: width / 1.6),
                                                    decoration: BoxDecoration(
                                                      color: greyF3F3,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              16),
                                                    ),
                                                    child: Text_Widget(
                                                      text: item.customerCode.trim().isNotEmpty
                                                          ? item.customerCode
                                                          : (item.customerId.trim().isNotEmpty
                                                              ? item.customerId
                                                              : "-"),
                                                      fontSize: font11,
                                                      color: blue3F9D,
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.only(top: 6),
                                              child: Row(
                                                children: [
                                                  Text_Widget(
                                                      text: "Customer Type",
                                                      fontSize: font11),
                                                  Container(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 6),
                                                    margin: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 5),
                                                    constraints: BoxConstraints(
                                                        maxWidth: width / 1.6),
                                                    decoration: BoxDecoration(
                                                      color: greyF3F3,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              16),
                                                    ),
                                                    child: Text_Widget(
                                                      text: item.customerType,
                                                      fontSize: font11,
                                                      color: blue3F9D,
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  top: 6, right: 1),
                                              child: Row(
                                                children: [
                                                  Text_Widget(
                                                      text: "Floor Number",
                                                      fontSize: font11),
                                                  Container(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 6),
                                                    margin: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 5),
                                                    constraints: BoxConstraints(
                                                        maxWidth: width / 1.6),
                                                    decoration: BoxDecoration(
                                                      color: greyF3F3,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              16),
                                                    ),
                                                    child: Text_Widget(
                                                      text: item.floorNumber,
                                                      fontSize: font11,
                                                      color: blue3F9D,
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  top: 6, right: 1),
                                              child: Row(
                                                children: [
                                                  Text_Widget(
                                                      text: "Room Number",
                                                      fontSize: font11),
                                                  Container(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 6),
                                                    margin: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 5),
                                                    constraints: BoxConstraints(
                                                        maxWidth: width / 1.6),
                                                    decoration: BoxDecoration(
                                                      color: greyF3F3,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              16),
                                                    ),
                                                    child: Text_Widget(
                                                      text: item.roomNumber,
                                                      fontSize: font11,
                                                      color: blue3F9D,
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text_Widget(
                                                  text: outputDateTimeFormat
                                                      .format(item.saleDate),
                                                  fontSize: font11,
                                                  fontweight: FontWeight.w500,
                                                  color: Colors.grey,
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                    ],
                                  ),
                                ),
                              );
                            });
              }),
              sizedBoxHT15,
            ],
          ),
        ),
      ),
    );
  }
}
