import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Driver/views/salesmanAssigned/views/reportScreen/reportsSalesReportScreen_ForDriver.dart';
import 'package:riviere/Modules/Salesman/controllers/saleReportScreenController.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/calendarBox_Widget.dart';
import '../../../../Widgets/calendarTextfield_Widget.dart';
import '../../../../Widgets/containerWidgets/container_Widget.dart';
import '../../../Sales Executive/Dialogs/calenderDialogue.dart';
import '../../../Sales Executive/models/salesReportModelForSe.dart';
import '../../widgets/salseByOflineCouponDatePicker.dart';
import '../../../../Widgets/filter_Widget.dart';
import '../../../../Widgets/searchBar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Sales Executive/controller/salesExecutiveHomeScreenProvider.dart';

  class CouponBookSaleScreen extends StatelessWidget {
  final String userId;

  const CouponBookSaleScreen({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    final value = Provider.of<SalesExecutiveHomeScreenProvider>(context);

    if (value.datePickerSalesByOfflineCouponController.text.isEmpty) {
      value.datePickerSalesByOfflineCouponController.text =
          DateFormat('dd-MM-yyyy').format(value.salesByOfflineCouponDate);
    }

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        fontSize: 16,
        fontWeight: wt600,
        title: 'Coupon Book Sale',
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 13),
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
                              reportPro.searchCouponBookSaleReport(text);
                            },
                          );
                        },
                      ),
                    ),
                    sizedBoxWT8,
                    Consumer<SaleReportScreenProvider>(
                      builder: (context22, reportPro, child) {
                        return CalenderBoxWithDateSalesReport(
                          iconColor: blue3F9D,
                          onDateSelected: (DateTime selectedDate) {
                            DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                            DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                            reportPro.setCouponBookSaleDefault(selectedDate);
                            reportPro.fetchCouponBookSalesData(userId, firstDate, endDate);
                          },
                          controller: reportPro.couponBookSaleDateCt,
                        );
                      },
                    ),
                  ],
                ),
              ),
              sizedBoxHT5,
              if (value.isSalesByOfflineCouponContainerVisible)
                SalesByOflineCoupon_DatePicker(),
              Consumer<SaleReportScreenProvider>(
                builder: (context, sa, _) {
                  // Calculate VAT-inclusive total from coupon reports
                  double totalAmountWithVat = 0.0;
                  if (sa.couponBookSaleReportList.isNotEmpty) {
                    for (final report in sa.couponBookSaleReportList) {
                      // Use couponAmountBook directly if available, otherwise calculate from couponData
                      double itemAmount = report.couponAmountBook;
                      
                      if (itemAmount == 0 && report.couponData.isNotEmpty) {
                        // Fallback: calculate from couponData
                        final couponMap = Map<String, dynamic>.from(report.couponData);
                        double couponSubtotal = 0;
                        for (final entry in couponMap.entries) {
                          final couponData = Map<String, dynamic>.from(entry.value);
                          final quantity = (couponData['QUANTITY'] ?? 0).toDouble();
                          final price = (couponData['PRICE'] ?? 0).toDouble();
                          couponSubtotal += quantity * price;
                        }
                        itemAmount = couponSubtotal;
                      }
                      
                      final String taxCategory = (report.taxCategory.isEmpty ? 'INCLUDING' : report.taxCategory).toUpperCase();
                      final bool isExcluding = taxCategory == 'EXCLUDING';
                      final double vatAmount = report.vatAmount;
                      
                      if (isExcluding && itemAmount > 0 && vatAmount > 0) {
                        totalAmountWithVat += itemAmount + vatAmount;
                      } else {
                        totalAmountWithVat += itemAmount;
                      }
                    }
                  }
                  
                  // Use VAT-inclusive total if list has data (includes VAT calculation), otherwise use the aggregate
                  final double displayAmount = sa.couponBookSaleReportList.isNotEmpty
                      ? totalAmountWithVat
                      : sa.totalCouponBookSaleDetails.toDouble();
                  
                  return Container_Widget(
                    backgroundColor: blueE0F4,
                    title: 'Coupon Book Sale',
                    paymentData: "${sa.amountFormat(displayAmount)}AED",
                    countData: sa.totalCouponBookSaleCountDetails.toString(),
                    textColor: blue51C2,
                  );
                },
              ),
              sizedBoxHT10,
              Consumer<SaleReportScreenProvider>(
                builder: (context, provider, child) {
                  return ListView.builder(
                    itemCount: provider.filterCouponBookSaleReportList.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      SalesReportModelForSe item = provider.filterCouponBookSaleReportList[index];
        
                      if (provider.filterCouponBookSaleReportList.isEmpty) {
                        return Center(
                          child: Text(
                            "No Data Found",
                            style: GoogleFonts.poppins(
                              fontSize: font14,
                              color: black0000,
                            ),
                          ),
                        );
                      }
        
                      // Calculate VAT-inclusive amount for this item
                      final String taxCategory = (item.taxCategory.isEmpty ? 'INCLUDING' : item.taxCategory).toUpperCase();
                      final bool isExcluding = taxCategory == 'EXCLUDING';
                      final double vatAmount = item.vatAmount;
                      final double itemAmountWithVat = isExcluding && item.couponAmountBook > 0 && vatAmount > 0
                          ? item.couponAmountBook + vatAmount
                          : item.couponAmountBook;
        
                      return InkWell(
                        onTap: () {
                          provider.couponBookSaleExpand(index);
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                          margin: const EdgeInsets.only(left: 15, right: 15, bottom: 15),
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
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                        text: "Customer Name",
                                        fontSize: font11,
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 6),
                                        margin: const EdgeInsets.symmetric(horizontal: 5),
                                        constraints: BoxConstraints(maxWidth: width / 2.9),
                                        decoration: BoxDecoration(
                                          color: greyF3F3,
                                          borderRadius: BorderRadius.circular(16),
                                        ),
                                        child: Text_Widget(
                                          text: item.customerName,
                                          fontSize: font11,
                                          color: blue3F9D,
                                        ),
                                      ),
                                    ],
                                  ),
                                  if (!item.isExpandedList)
                                    Text_Widget(
                                      text: "${itemAmountWithVat.toStringAsFixed(2)} AED",
                                      fontSize: font12,
                                      fontweight: FontWeight.w600,
                                    ),
                                ],
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 6),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Text_Widget(
                                          text: "Water",
                                          fontSize: font11,
                                        ),
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 8),
                                          margin: const EdgeInsets.symmetric(horizontal: 5),
                                          constraints: BoxConstraints(maxWidth: width / 1.6),
                                          decoration: BoxDecoration(
                                            color: greyF3F3,
                                            borderRadius: BorderRadius.circular(16),
                                          ),
                                          child: Text_Widget(
                                            text: item.waterQuantity.toString(),
                                            fontSize: font12,
                                            fontweight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                    if (!item.isExpandedList)
                                      Text_Widget(
                                        text: outputDateTimeFormat.format(item.saleDate),
                                        fontSize: font11,
                                        fontweight: FontWeight.w500,
                                        color: Colors.grey,
                                      ),
                                  ],
                                ),
                              ),
                              // Expanded content
                              if (item.isExpandedList)
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 6),
                                      child: Row(
                                        children: [
                                          Text_Widget(
                                            text: "Building Name",
                                            fontSize: font11,
                                          ),
                                          Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 6),
                                            margin: const EdgeInsets.only(left: 5),
                                            constraints: BoxConstraints(maxWidth: width / 1.75),
                                            decoration: BoxDecoration(
                                              color: greyF3F3,
                                              borderRadius: BorderRadius.circular(16),
                                            ),
                                            child: Text_Widget(
                                              text: item.buildingName,
                                              fontSize: font11,
                                              color: blue3F9D,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(top: 6),
                                      child: Row(
                                        children: [
                                          Text_Widget(
                                            text: "Mobile Number",
                                            fontSize: font11,
                                          ),
                                          Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 6),
                                            margin: const EdgeInsets.symmetric(horizontal: 5),
                                            constraints: BoxConstraints(maxWidth: width / 1.6),
                                            decoration: BoxDecoration(
                                              color: greyF3F3,
                                              borderRadius: BorderRadius.circular(16),
                                            ),
                                            child: Text_Widget(
                                              text: item.phone,
                                              fontSize: font11,
                                              color: blue3F9D,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(top: 6),
                                      child: Row(
                                        children: [
                                          Text_Widget(
                                            text: "Customer Type",
                                            fontSize: font11,
                                          ),
                                          Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 6),
                                            margin: const EdgeInsets.symmetric(horizontal: 5),
                                            constraints: BoxConstraints(maxWidth: width / 1.6),
                                            decoration: BoxDecoration(
                                              color: greyF3F3,
                                              borderRadius: BorderRadius.circular(16),
                                            ),
                                            child: Text_Widget(
                                              text: item.customerType,
                                              fontSize: font11,
                                              color: blue3F9D,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(top: 6, right: 1),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              Text_Widget(
                                                text: "Floor Number",
                                                fontSize: font11,
                                              ),
                                              Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 6),
                                                margin: const EdgeInsets.symmetric(horizontal: 5),
                                                constraints: BoxConstraints(maxWidth: width / 1.6),
                                                decoration: BoxDecoration(
                                                  color: greyF3F3,
                                                  borderRadius: BorderRadius.circular(16),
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
                                            text: "${itemAmountWithVat.toStringAsFixed(2)} AED",
                                            fontSize: font14,
                                            fontweight: FontWeight.w600,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(top: 6),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              Text_Widget(
                                                text: "Room Number",
                                                fontSize: font11,
                                              ),
                                              Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 6),
                                                margin: const EdgeInsets.symmetric(horizontal: 5),
                                                constraints: BoxConstraints(maxWidth: width / 1.6),
                                                decoration: BoxDecoration(
                                                  color: greyF3F3,
                                                  borderRadius: BorderRadius.circular(16),
                                                ),
                                                child: Text_Widget(
                                                  text: item.roomNumber.isNotEmpty ? item.roomNumber : "-",
                                                  fontSize: font11,
                                                  color: blue3F9D,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Text_Widget(
                                            text: outputDateTimeFormat.format(item.saleDate),
                                            fontSize: font11,
                                            fontweight: FontWeight.w500,
                                            color: Colors.grey,
                                          ),
                                        ],
                                      ),
                                    ),
                                    // Coupons Section
                                    Padding(
                                      padding: const EdgeInsets.only(top: 8),
                                      child: Text_Widget(
                                        text: "Coupons",
                                        fontSize: font12,
                                        fontweight: FontWeight.w600,
                                      ),
                                    ),
                                    ...item.couponData.entries.map((entry) {
                                      final coupon = entry.value as Map<String, dynamic>;
                                      final double couponPrice = (coupon['PRICE'] ?? 0).toDouble();
                                      
                                      // Calculate VAT-inclusive price for this coupon
                                      double couponPriceWithVat = couponPrice;
                                      if (isExcluding && item.couponAmountBook > 0 && vatAmount > 0) {
                                        // Allocate VAT proportionally based on coupon's share
                                        final double couponShare = couponPrice / item.couponAmountBook;
                                        final double couponVat = vatAmount * couponShare;
                                        couponPriceWithVat = couponPrice + couponVat;
                                      }
                                      
                                      return Padding(
                                        padding: const EdgeInsets.only(top: 6),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Container(
                                              padding: const EdgeInsets.symmetric(horizontal: 6),
                                              margin: const EdgeInsets.symmetric(horizontal: 5),
                                              constraints: BoxConstraints(maxWidth: width / 1.6),
                                              decoration: BoxDecoration(
                                                color: greyF3F3,
                                                borderRadius: BorderRadius.circular(16),
                                              ),
                                              child: Text_Widget(
                                                text: coupon['NAME'] ?? 'Unknown Coupon',
                                                fontSize: font11,
                                                color: blue3F9D,
                                              ),
                                            ),
                                            Text_Widget(
                                              text: "${couponPriceWithVat.toStringAsFixed(2)} AED",
                                              fontSize: font11,
                                              fontweight: FontWeight.w600,
                                            ),
                                          ],
                                        ),
                                      );
                                    }).toList(),
                                  ],
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
