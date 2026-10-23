import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Salesman/controllers/saleReportScreenController.dart';
import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/containerWidgets/container_Widget.dart';
import '../../../../Widgets/searchBar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Sales Executive/Dialogs/calenderDialogue.dart';
import 'petBottleProductsTableScreen_ForSe.dart';

class PetBottleSalesScreen_ForSe extends StatelessWidget {
  final String userId;
  const PetBottleSalesScreen_ForSe({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        fontSize: 16,
        fontWeight: wt600,
        title: 'Pet Bottle Sales',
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
                padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 13),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Consumer<SaleReportScreenProvider>(
                          builder: (context, reportPro, child) {
                        return SearchBar_Widget(
                          length: width,
                          label: "Search",
                          onChanged: (text) {
                            reportPro.searchPetBottleReport(text);
                          },
                        );
                      }),
                    ),
                    sizedBoxWT8,
                    Consumer<SaleReportScreenProvider>(
                        builder: (context, reportPro, child) {
                      return CalenderBoxWithDateSalesReport(
                        iconColor: blue3F9D,
                        onDateSelected: (DateTime selectedDate) {
                          DateTime firstDate = DateTime(selectedDate.year,
                              selectedDate.month, selectedDate.day);
                          DateTime endDate = firstDate.add(const Duration(
                              hours: 23, seconds: 59, minutes: 59));
                          reportPro.setSalesByCashDefault(selectedDate);
                          reportPro.fetchPetBottleSalesForSalesman(
                              userId, firstDate, endDate);
                        },
                        controller: reportPro.salesByCardDateCt,
                      );
                    }),
                  ],
                ),
              ),
              Consumer<SaleReportScreenProvider>(
                  builder: (context, reportPro, child) {
                return Container_Widget(
                    backgroundColor: const Color(0xffE0F2F1),
                    title: 'Pet Bottle Sales',
                    paymentData: '${reportPro.amountFormat(reportPro.totalPetBottleAmount)}AED',
                    countData: '${reportPro.totalPetBottleCount}',
                    textColor: const Color(0xff004D40));
              }),
              Consumer<SaleReportScreenProvider>(
                builder: (context, provider, _) {
                  return Padding(
                    padding:
                        const EdgeInsets.only(left: 16.0, right: 16.0, top: 8.0),
                    child: InkWell(
                      onTap: () {
                        provider.clearExpandedReports();
                        callNext(const PetBottleProductsTableScreen_ForSe(), context);
                      },
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 15, vertical: 6),
                        decoration: BoxDecoration(
                          color: blueF1F5,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 1,
                              spreadRadius: 2,
                            ),
                          ],
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Products',
                              style: GoogleFonts.poppins(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                                color: cl000000,
                              ),
                            ),
                            const Icon(Icons.keyboard_arrow_right_outlined,
                                color: cl000000),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
              sizedBoxHT15,
              Consumer<SaleReportScreenProvider>(
                  builder: (context, provider, child) {
                return provider.isLoadingPetBottleSales
                    ? Image.asset(
                        'assets/loading-ezgif.com-gif-to-webp-converter.webp',
                        scale: 4.5,
                      )
                    : provider.filterPetBottleSalesList.isEmpty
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
                            itemCount: provider.filterPetBottleSalesList.length,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (context, index) {
                              var item = provider.filterPetBottleSalesList[index];
                              return InkWell(
                                onTap: () {
                                  provider.paymentByPetBottleListExpand(index);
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
                                    crossAxisAlignment: CrossAxisAlignment.start,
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
                                                padding: const EdgeInsets.symmetric(
                                                    horizontal: 6),
                                                margin: const EdgeInsets.symmetric(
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
                                              text: "${item.petBottleTotalAmount.toStringAsFixed(2)} AED",
                                              fontSize: font12,
                                              fontweight: FontWeight.w600,
                                            ),
                                        ],
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(top: 6),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              children: [
                                                Text_Widget(
                                                    text: "Water",
                                                    fontSize: font11),
                                                Container(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                          horizontal: 8),
                                                  margin:
                                                      const EdgeInsets.symmetric(
                                                          horizontal: 5),
                                                  constraints: BoxConstraints(
                                                      maxWidth: width / 1.6),
                                                  decoration: BoxDecoration(
                                                    color: greyF3F3,
                                                    borderRadius:
                                                        BorderRadius.circular(16),
                                                  ),
                                                  child: Text_Widget(
                                                    text: item.waterQuantity
                                                        .toString(),
                                                    fontSize: font12,
                                                    fontweight: FontWeight.w600,
                                                  ),
                                                ),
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
                                      ),
                                      if (item.isExpandedList)
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.only(top: 6),
                                              child: Row(
                                                children: [
                                                  Text_Widget(
                                                      text: "Building Name",
                                                      fontSize: font11),
                                                  Container(
                                                    padding: const EdgeInsets.symmetric(
                                                        horizontal: 6),
                                                    margin: const EdgeInsets.only(
                                                        left: 5),
                                                    constraints: BoxConstraints(
                                                        maxWidth: width / 1.75),
                                                    decoration: BoxDecoration(
                                                      color: greyF3F3,
                                                      borderRadius:
                                                          BorderRadius.circular(16),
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
                                              padding: const EdgeInsets.only(top: 6),
                                              child: Row(
                                                children: [
                                                  Text_Widget(
                                                      text: "Mobile Number",
                                                      fontSize: font11),
                                                  Container(
                                                    padding: const EdgeInsets.symmetric(
                                                        horizontal: 6),
                                                    margin: const EdgeInsets.symmetric(
                                                        horizontal: 5),
                                                    constraints: BoxConstraints(
                                                        maxWidth: width / 1.6),
                                                    decoration: BoxDecoration(
                                                      color: greyF3F3,
                                                      borderRadius:
                                                          BorderRadius.circular(16),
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
                                              padding: const EdgeInsets.only(top: 6),
                                              child: Row(
                                                children: [
                                                  Text_Widget(
                                                      text: "Customer Code/ID",
                                                      fontSize: font11),
                                                  Container(
                                                    padding: const EdgeInsets.symmetric(
                                                        horizontal: 6),
                                                    margin: const EdgeInsets.symmetric(
                                                        horizontal: 5),
                                                    constraints: BoxConstraints(
                                                        maxWidth: width / 1.6),
                                                    decoration: BoxDecoration(
                                                      color: greyF3F3,
                                                      borderRadius:
                                                          BorderRadius.circular(16),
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
                                              padding: const EdgeInsets.only(top: 6),
                                              child: Row(
                                                children: [
                                                  Text_Widget(
                                                      text: "Customer Type",
                                                      fontSize: font11),
                                                  Container(
                                                    padding: const EdgeInsets.symmetric(
                                                        horizontal: 6),
                                                    margin: const EdgeInsets.symmetric(
                                                        horizontal: 5),
                                                    constraints: BoxConstraints(
                                                        maxWidth: width / 1.6),
                                                    decoration: BoxDecoration(
                                                      color: greyF3F3,
                                                      borderRadius:
                                                          BorderRadius.circular(16),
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
                                              padding: const EdgeInsets.only(top: 6, right: 1),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Row(
                                                    children: [
                                                      Text_Widget(
                                                          text: "Floor Number",
                                                          fontSize: font11),
                                                      Container(
                                                        padding: const EdgeInsets.symmetric(
                                                            horizontal: 6),
                                                        margin: const EdgeInsets.symmetric(
                                                            horizontal: 5),
                                                        constraints: BoxConstraints(
                                                            maxWidth: width / 1.6),
                                                        decoration: BoxDecoration(
                                                          color: greyF3F3,
                                                          borderRadius:
                                                              BorderRadius.circular(16),
                                                        ),
                                                        child: Text_Widget(
                                                          text: item.floorNumber,
                                                          fontSize: font11,
                                                          color: blue3F9D,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  Text_Widget(
                                                    text: item.petBottleTotalAmount.toStringAsFixed(2) + " AED",
                                                    fontSize: font14,
                                                    fontweight: FontWeight.w600,
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(top: 6),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Row(
                                                    children: [
                                                      Text_Widget(
                                                          text: "Room Number",
                                                          fontSize: font11),
                                                      Container(
                                                        padding: const EdgeInsets.symmetric(
                                                            horizontal: 6),
                                                        margin: const EdgeInsets.symmetric(
                                                            horizontal: 5),
                                                        constraints: BoxConstraints(
                                                            maxWidth: width / 1.6),
                                                        decoration: BoxDecoration(
                                                          color: greyF3F3,
                                                          borderRadius:
                                                              BorderRadius.circular(16),
                                                        ),
                                                        child: Text_Widget(
                                                          text: item.roomNumber.isNotEmpty
                                                              ? item.roomNumber
                                                              : "-",
                                                          fontSize: font11,
                                                          color: blue3F9D,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  Text_Widget(
                                                    text: outputDateTimeFormat
                                                        .format(item.saleDate),
                                                    fontSize: font11,
                                                    fontweight: FontWeight.w500,
                                                    color: Colors.grey,
                                                  ),
                                                ],
                                              ),
                                            ),
                                            item.productsList
                                                    .where((e) => (e['category'] ==
                                                            "Pet Bottles" ||
                                                        e['category'] == "Others"))
                                                    .toList()
                                                    .isNotEmpty
                                                ? Padding(
                                                    padding:
                                                        const EdgeInsets.only(top: 5),
                                                    child: Row(
                                                      children: [
                                                        Container(
                                                          padding:
                                                              const EdgeInsets.symmetric(
                                                                  horizontal: 4),
                                                          decoration: BoxDecoration(
                                                              color: blueF3FF,
                                                              borderRadius:
                                                                  BorderRadius.circular(
                                                                      26)),
                                                          child: Text_Widget(
                                                            text: 'Other Items',
                                                            fontSize: font10,
                                                            color: blue3F9D,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  )
                                                : const SizedBox.shrink(),
                                            item.productsList
                                                    .where((e) => (e['category'] ==
                                                            "Pet Bottles" ||
                                                        e['category'] == "Others"))
                                                    .toList()
                                                    .isNotEmpty
                                                ? Padding(
                                                    padding:
                                                        const EdgeInsets.only(top: 3),
                                                    child: ListView.builder(
                                                        itemCount: item.productsList
                                                            .where((e) => (e['category'] ==
                                                                    "Pet Bottles" ||
                                                                e['category'] ==
                                                                    "Others"))
                                                            .length,
                                                        physics:
                                                            const NeverScrollableScrollPhysics(),
                                                        shrinkWrap: true,
                                                        itemBuilder:
                                                            (BuildContext context5,
                                                                int index) {
                                                          var productMap = item
                                                              .productsList
                                                              .where((e) => (e['category'] ==
                                                                      "Pet Bottles" ||
                                                                  e['category'] ==
                                                                      "Others"))
                                                              .toList()[index];
                                                          var productName =
                                                              productMap['productName'] ??
                                                                  "";
                                                          var qty =
                                                              (productMap['qty'] ?? 0)
                                                                  .toDouble();

                                                          var productVatTotal =
                                                              productMap[
                                                                  'productVatTotal'];
                                                          var amount = 0.0;
                                                          if (productVatTotal != null &&
                                                              productVatTotal != "" &&
                                                              productVatTotal != 0) {
                                                            amount = (productVatTotal
                                                                    is String)
                                                                ? (double.tryParse(
                                                                        productVatTotal) ??
                                                                    0.0)
                                                                : (productVatTotal is num
                                                                    ? productVatTotal
                                                                        .toDouble()
                                                                    : 0.0);
                                                          } else {
                                                            var price =
                                                                (productMap['price'] ??
                                                                        0)
                                                                    .toDouble();
                                                            amount = price * qty;
                                                          }
                                                          return Padding(
                                                            padding:
                                                                const EdgeInsets.only(
                                                                    top: 3),
                                                            child: Column(
                                                              children: [
                                                                Row(
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .spaceBetween,
                                                                  children: [
                                                                    Text_Widget(
                                                                      text:
                                                                          '$productName(${qty.toInt()})',
                                                                      fontSize: font11,
                                                                    ),
                                                                    Text_Widget(
                                                                      text:
                                                                          '${amount.toStringAsFixed(2)} AED',
                                                                      fontSize: font13,
                                                                    )
                                                                  ],
                                                                ),
                                                              ],
                                                            ),
                                                          );
                                                        }),
                                                  )
                                                : const SizedBox.shrink(),
                                          ],
                                        ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          );
                  }),
              ],
            ),
          ),
        ),

    );
  }
}
