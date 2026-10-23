import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Sales Executive/models/salesReportModelForSe.dart';
import '../../../Controllers/HeadCashierMainProvider.dart';
import '../../../Controllers/headCashierDashboardScreenController.dart';



class StatCardForHeadCashier extends StatelessWidget {
  final String title;
  final String? count;
  final String? amount;
  final String value;
  final Color? color;
  final String icon;
  final String? subTitle2;
  final bool? notShowAED;
  // final Color iconColor;
  final Color themeColor;
  final String? bottleCount;
  final String? payment;

  StatCardForHeadCashier({
    required this.title,
    this.count,
    this.amount,
    this.value = '',
    this.color,
    required this.icon,
    //required this.iconColor,
    required this.themeColor,
    this.subTitle2,
    this.notShowAED = false,
    this.bottleCount,
    this.payment,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        image: DecorationImage(
            image: AssetImage(
              'assets/icons/FrameBg1.png',
            ),
            fit: BoxFit.cover),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            spreadRadius: 1,
            blurRadius: 7,
            offset: Offset(0, 1), // changes position of shadow
          ),
        ],
        color: color ?? Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Flexible(
            child: Container(
              decoration: BoxDecoration(
                  color: whiteEBEB, borderRadius: BorderRadius.circular(30)),
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 3),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    scale: 4,
                    icon,
                    color: themeColor,
                  ),
                  sizedBoxWT10,
                  Flexible( // wrap Text in Flexible to allow wrapping
                    child: Text(
                      title,
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                      overflow: TextOverflow.ellipsis, // prevent overflow
                    ),
                  ),
                ],
              ),
            ),
          ),

          Spacer(),
          if (value.isNotEmpty)
            Text(value,
                style: TextStyle(fontSize: 16, color: color ?? Colors.black)),
          if (count != null && amount != null)
            Row(
              children: [
                Column(
                  children: [
                    Text('$count',
                        style: TextStyle(
                            fontSize: 24,
                            color: themeColor,
                            fontWeight: wt600)),
                    Text('Count',
                        style: TextStyle(
                            fontSize: 12, color: grey5454, fontWeight: wt500)),
                  ],
                ),
                Spacer(),
                title== 'Sales By Coupon'?SizedBox.shrink():  Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text('$amount',
                            style: TextStyle(
                                fontSize: 24,
                                color: themeColor,
                                fontWeight: wt600)),
                        notShowAED == false
                            ? Text(' AED',
                            style: TextStyle(
                                fontSize: 17,
                                color: grey5454,
                                fontWeight: wt600))
                            : SizedBox(),
                      ],
                    ),
                    Text(subTitle2 ?? 'Amount',
                        style: TextStyle(
                            fontSize: 12, color: grey5454, fontWeight: wt500
                        )
                    ),
                  ],
                ),
                if (bottleCount != null) ...[
                  Spacer(),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                          bottleCount!,
                          style: TextStyle(
                              fontSize: 24,
                              color: Colors.blue,
                              fontWeight: wt600
                          )
                      ),
                      Text(
                          'Total Amount',
                          style: TextStyle(
                              fontSize: 12,
                              color: grey5454,
                              fontWeight: wt500
                          )
                      ),
                    ],
                  ),
                ],
                if (payment != null) ...[
                  Spacer(),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                          payment!,
                          style: TextStyle(
                              fontSize: 24,
                              color: Colors.black,
                              fontWeight: wt600
                          )
                      ),
                      Text(
                          'Total Coupons',
                          style: TextStyle(
                              fontSize: 12,
                              color: grey5454,
                              fontWeight: wt500
                          )
                      ),
                    ],
                  ),
                ],
              ],
            ),
        ],
      ),
    );
  }
}


class HeadCashierShortageExcess extends StatelessWidget {
  String? dataType;
  String adminRegionId;

  HeadCashierShortageExcess({
    super.key,
    this.dataType,
    required this.adminRegionId,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
        builder: (context, BoxConstraints constraints) {
          return Scaffold(
            backgroundColor: whiteFFFF,
            body: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Consumer<HeadCashierDashboardScreenProvider>(
                            builder: (context21, hcDPro, child) {
                              return InkWell(
                                onTap: () {
                                 back(context);
                                },
                                child: const Icon(Icons.arrow_back_ios_new, size: 18, color: black1B1F),
                              );
                            }
                        ),
                        sizedBoxWT10,
                        Text_Widget(
                          text: _getTitle(),
                          fontSize: 16,
                          fontweight: wt600,
                          color: black1111,
                        ),
                      ],
                    ),
                    sizedBoxHT10,
                    Expanded(
                      child: Row(
                        children: [
                          constraints.maxWidth > 1000
                              ? Expanded(flex: 1, child: _buildSummarySection())
                              : _buildSummarySection(),
                          sizedBoxWT10,
                          Expanded(
                            flex: 3,
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                boxShadow: [
                                  BoxShadow(
                                    offset: const Offset(0, 4),
                                    blurRadius: 10,
                                    spreadRadius: -2,
                                    color: Colors.black.withOpacity(0.1),
                                  ),
                                ],
                              ),
                              child: Column(
                                children: [
                                  Expanded(child: _buildMainTableSection(context))
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                )
            ),
          );
        }
    );
  }

  String _getTitle() {
    if (dataType == "Shortage") return "Shortage";
    if (dataType == "Excess") return "Excess";
    return "Shortage/Excess";
  }

  Widget _buildSummarySection() {
    return Container(
      width: 230,
      margin: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 30,
                height: 30,
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: blue8ED0,
                ),
                child: Image.asset('assets/images/cashierRoute.png'),
              ),
              // sizedBoxWT5,
              // Consumer<HeadCashierMainProvider>(
              //     builder: (context32, headCashierPro, child) {
              //       return Text_Widget(
              //         text: "Region: $adminRegionId",
              //         fontSize: 14,
              //         fontweight: wt600,
              //         color: black1111,
              //       );
              //     }
              // )
            ],
          ),
          sizedBoxHT10,
          _buildSalesByCardHeader(),
          sizedBoxHT10,
          // Consumer<HeadCashierMainProvider>(
          //     builder: (context32, headCashierPro, child) {
          //       return _buildSalesmanCard(
          //         'Head Cashier',
          //         'Region Management',
          //         Colors.black,
          //       );
          //     }
          // ),
        ],
      ),
    );
  }

  Widget _buildSalesmanCard(String title, String value, Color valueColor) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
      decoration: _buildBoxDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
              title,
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  fontSize: 12,
                  fontWeight: wt500,
                  color: grey5454,
                ),
              )
          ),
          sizedBoxHT3,
          Text(
              value,
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  fontSize: 14,
                  fontWeight: wt500,
                  color: valueColor,
                ),
              )
          ),
        ],
      ),
    );
  }

  Widget _buildSalesByCardHeader() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(13),
        image: const DecorationImage(
          image: AssetImage('assets/images/Component 22.png'),
          fit: BoxFit.cover,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            offset: const Offset(0, 16),
            blurRadius: 16,
            spreadRadius: -2,
          ),
        ],
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: const Color(0xFFEBEBEB),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset('assets/finantialManager/penalty.png', scale: 4),
                  const SizedBox(width: 8),
                  Text(
                    _getTitle(),
                    style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                            fontSize: 14,
                            fontWeight: wt600,
                            color: black1111
                        )
                    ),
                  ),
                ],
              ),
            ),
          ),
          sizedBoxHT15,
          Consumer<HeadCashierMainProvider>(
              builder: (context21, headCashierPro, child) {

                int count = headCashierPro.customersByPaymentTypeList.fold<int>(
                  0,
                      (sum, item) => sum + ((item['quantity'] ?? 0) as int),
                );

                double totalAmount = headCashierPro.customersByPaymentTypeList.fold<double>(
                  0.0,
                      (sum, item) => sum + (((item['price'] ?? 0.0) as num).toDouble() * ((item['quantity'] ?? 0) as int)),
                );

                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildSummaryColumn('$count', 'Count'),
                    _buildSummaryColumn('${amountFormat(totalAmount)} AED', 'Amount'),
                  ],
                );
              }
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryColumn(String value, String label) {
    final isAED = value.contains('AED');
    return Column(
      children: [
        isAED
            ? RichText(
          text: TextSpan(
            children: [
              TextSpan(
                  text: value.split(' ')[0],
                  style: GoogleFonts.poppins(
                    textStyle: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      color: blue51C2,
                    ),
                  )
              ),
              TextSpan(
                  text: ' AED',
                  style: GoogleFonts.poppins(
                    textStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: blue51C2,
                    ),
                  )
              ),
            ],
          ),
        )
            : Text(
            value,
            style: GoogleFonts.poppins(
              textStyle: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: blue51C2,
              ),
            )
        ),
        sizedBoxHT8,
        Text(
            label,
            style: GoogleFonts.poppins(
              textStyle: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: grey5454,
              ),
            )
        ),
      ],
    );
  }

  BoxDecoration _buildBoxDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(13),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.2),
          offset: const Offset(0, 4),
          blurRadius: 10,
          spreadRadius: -2,
        ),
      ],
    );
  }

  Widget _buildMainTableSection(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Column(
      children: [
        _buildTableHeader(),
        Expanded(
          child: Consumer<HeadCashierMainProvider>(
              builder: (context34, headCashierPro, child) {
                return headCashierPro.customersByPaymentTypeList.isNotEmpty
                    ? ListView.separated(
                  itemCount: headCashierPro.customersByPaymentTypeList.length,
                  padding: EdgeInsets.zero,
                  separatorBuilder: (_, __) => const Divider(color: greyDADA, height: 1),
                  itemBuilder: (context, index) => _buildPaymentRow(
                      headCashierPro.customersByPaymentTypeList[index], index
                  ),
                )
                    : Container(
                  height: height / 2,
                  alignment: Alignment.center,
                  child: Text_Widget(
                    text: "No Data found",
                    fontSize: font14,
                    fontweight: wt500,
                    color: Colors.black,
                  ),
                );
              }
          ),
        ),
      ],
    );
  }
  Widget _buildTableHeader() {
    final headers = ['SL No.', 'Route', 'Product', 'Qty', 'Price'];

    final flexMap = {
      'SL No.': 0.8,
      'Route': 1.2,   // Compact width for short numeric route IDs
      'Product': 3.5, // More room for long product names
      'Qty': 0.8,
      'Price': 1.2,
    };

    return Container(
      color: blueF3FF,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: headers.map((header) {
          final isLeftAligned = header == 'Route' || header == 'Product';
          return Expanded(
            flex: (flexMap[header]! * 10).toInt(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6.0),
              child: Align(
                alignment: isLeftAligned ? Alignment.centerLeft : Alignment.center,
                child: Text(
                  header,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    textStyle: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: black1111,
                    ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildPaymentRow(Map<String, dynamic> row, int index) {
    final List products = row['products'] ?? [];

    final flexMap = {
      'SL No.': 0.8,
      'Route': 1.2,
      'Product': 3.5,
      'Qty': 0.8,
      'Price': 1.2,
    };

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.black12, width: 0.8)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// 🔹 Route Header Row (Main Row)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // SL No.
              Expanded(
                flex: (flexMap['SL No.']! * 10).toInt(),
                child: Text(
                  '${index + 1}',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
              ),

              // Route
              Expanded(
                flex: (flexMap['Route']! * 10).toInt(),
                child: Align(
                  alignment: Alignment.center,
                  child: Text(
                    row['route'] ?? '',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),

              // Empty placeholders (align columns)
              Expanded(flex: (flexMap['Product']! * 10).toInt(), child: const SizedBox()),
              Expanded(flex: (flexMap['Qty']! * 10).toInt(), child: const SizedBox()),
              Expanded(flex: (flexMap['Price']! * 10).toInt(), child: const SizedBox()),
            ],
          ),

          const SizedBox(height: 4),

          /// 🔹 Product Rows (Top-aligned neatly)
          Padding(
            padding: const EdgeInsets.only(left: 0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Empty space for SL No. and Route columns
                Expanded(flex: (flexMap['SL No.']! * 10).toInt(), child: const SizedBox()),
                Expanded(flex: (flexMap['Route']! * 10).toInt(), child: const SizedBox()),

                // Product Column (stacked texts aligned at top)
                Expanded(
                  flex: (flexMap['Product']! * 10).toInt(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start, // 👈 aligns to top
                    children: products.map<Widget>((prod) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 2.0),
                        child: Text(
                          prod['productName'] ?? '-',
                          style: GoogleFonts.poppins(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w500,
                            color: Colors.black87,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      );
                    }).toList(),
                  ),
                ),

                // Qty Column (stacked numbers, top aligned)
                Expanded(
                  flex: (flexMap['Qty']! * 10).toInt(),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: products.map<Widget>((prod) {
                      final double qty = (prod['qty'] ?? 0).toDouble();
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 2.0),
                        child: Text(
                          qty.toStringAsFixed(0),
                          style: GoogleFonts.poppins(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w400,
                            color: Colors.black87,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),

                // Price Column (top aligned)
                Expanded(
                  flex: (flexMap['Price']! * 10).toInt(),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: products.map<Widget>((prod) {
                      final double price = (prod['price'] ?? 0).toDouble();
                      final double qty = (prod['qty'] ?? 0).toDouble();
                      final double total = price * qty;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 2.0),
                        child: Text(
                          '${total.toStringAsFixed(2)} AED',
                          style: GoogleFonts.poppins(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 6),
        ],
      ),
    );
  }




}

class CouponBookSaleForHeadCashier extends StatelessWidget {
  final String adminRegionId;

  const CouponBookSaleForHeadCashier({super.key, required this.adminRegionId});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
        builder: (context, BoxConstraints constraints) {
          return Scaffold(
            backgroundColor: whiteFFFF,
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: Column(
                children: [
                  Row(
                    children: [
                      InkWell(
                        onTap: () {
                          back(context);
                        },
                        child: const Icon(Icons.arrow_back_ios_new, size: 18, color: black1B1F),
                      ),
                      sizedBoxWT10,
                      Text_Widget(
                        text: 'Coupon Book Sale - Head Cashier',
                        fontSize: 16,
                        fontweight: wt600,
                        color: black1111,
                      ),
                    ],
                  ),
                  sizedBoxHT20,

                  Expanded(
                    child: Row(
                      children: [
                        constraints.maxWidth > 1000
                            ? Expanded(
                          flex: 1,
                          child: _buildSummarySection(),
                        )
                            : _buildSummarySection(),

                        sizedBoxWT10,

                        Expanded(
                          flex: 3,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              boxShadow: [
                                BoxShadow(
                                  offset: const Offset(0, 4),
                                  blurRadius: 10,
                                  spreadRadius: -2,
                                  color: Colors.black.withOpacity(0.1),
                                ),
                              ],
                            ),
                            child: Column(
                              children: [
                                Expanded(child: _buildMainTableSection(context))
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        }
    );
  }

  Widget _buildSummarySection() {
    return Container(
      width: 230,
      margin: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 30,
                height: 30,
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: blue8ED0,
                ),
                child: Image.asset('assets/images/headCashierRoute.png'),
              ),
              sizedBoxWT5,
              Text_Widget(
                text: 'Head Cashier Region',
                fontSize: 14,
                fontweight: wt600,
                color: black1111,
              )
            ],
          ),
          sizedBoxHT10,
          Consumer<HeadCashierMainProvider>(
              builder: (context32, hcProvider, child) {
                return _buildSalesmanCard(
                  'Region ID',
                  adminRegionId,
                  Colors.black,
                );
              }
          ),
        ],
      ),
    );
  }

  Widget _buildSalesmanCard(String title, String value, Color valueColor) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
      decoration: _buildBoxDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
              title,
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  fontSize: 12,
                  fontWeight: wt500,
                  color: grey5454,
                ),
              )
          ),
          sizedBoxHT3,
          Text(
              value,
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  fontSize: 14,
                  fontWeight: wt500,
                  color: valueColor,
                ),
              )
          ),
        ],
      ),
    );
  }

  Widget _buildSalesByCardHeader() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(13),
        image: const DecorationImage(
          image: AssetImage('assets/images/Component 22.png'),
          fit: BoxFit.cover,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            offset: const Offset(0, 16),
            blurRadius: 16,
            spreadRadius: -2,
          ),
        ],
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: const Color(0xFFEBEBEB),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset('assets/finantialManager/couponbooksale.png', scale: 4),
                  sizedBoxWT8,
                  Text(
                    'Coupon Book Sale',
                    style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                            fontSize: 14,
                            fontWeight: wt600,
                            color: black1111
                        )
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 15),
          Consumer<HeadCashierMainProvider>(
              builder: (context21, hcProvider, child) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildSummaryColumn('${hcProvider.totalSalesCouponCount}', 'Count'),
                    _buildSummaryColumn('${amountFormat(hcProvider.totalSalesCouponAmount)} AED', 'Payments'),
                  ],
                );
              }
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryColumn(String value, String label) {
    final isAED = value.contains('AED');
    return Column(
      children: [
        isAED
            ? RichText(
          text: TextSpan(
            children: [
              TextSpan(
                  text: value.split(' ')[0],
                  style: GoogleFonts.poppins(
                    textStyle: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      color: violet13A2,
                    ),
                  )
              ),
              TextSpan(
                  text: ' AED',
                  style: GoogleFonts.poppins(
                    textStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: grey5454,
                    ),
                  )
              ),
            ],
          ),
        )
            : Text(
            value,
            style: GoogleFonts.poppins(
              textStyle: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: violet13A2,
              ),
            )
        ),
        sizedBoxHT8,
        Text(
            label,
            style: GoogleFonts.poppins(
              textStyle: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: grey5454,
              ),
            )
        ),
      ],
    );
  }

  BoxDecoration _buildBoxDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(13),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.2),
          offset: const Offset(0, 4),
          blurRadius: 10,
          spreadRadius: -2,
        ),
      ],
    );
  }

  Widget _buildMainTableSection(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Column(
      children: [
        _buildTableHeader(),
        Expanded(
          child: Consumer<HeadCashierMainProvider>(
              builder: (context34, hcProvider, child) {
                return hcProvider.couponReportListForHC.isNotEmpty
                    ? ListView.separated(
                  itemCount: hcProvider.couponReportListForHC.length,
                  separatorBuilder: (_, __) => const Divider(color: greyDADA, height: 1),
                  itemBuilder: (context, index) => _buildPaymentRow(hcProvider.couponReportListForHC[index], index),
                )
                    : Container(
                  height: height / 2,
                  alignment: Alignment.center,
                  child: Text_Widget(
                    text: "No Data found",
                    fontSize: font14,
                    fontweight: wt500,
                    color: Colors.black,
                  ),
                );
              }
          ),
        ),
      ],
    );
  }

  Widget _buildTableHeader() {
    const headers = ['SL No.', 'Customer Name', 'Mobile number', 'Customer Code', "Amount", "Time"];
    return Container(
      color: blueF3FF,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: headers.map((header) {
          final isProductColumn = header == 'Customer Name';
          return Expanded(
            flex: 1,
            child: Align(
              alignment: isProductColumn ? Alignment.centerLeft : Alignment.center,
              child: Text(
                header,
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: black1111),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildPaymentRow(SalesReportModelForSe row, int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: Text(
              '${index + 1}',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                textStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                  row.customerName,
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      fontSize: 14,
                      fontWeight: wt500,
                      color: Colors.black,
                    ),
                  )
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Align(
              alignment: Alignment.center,
              child: Text(
                  row.phone,
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      fontSize: 14,
                      fontWeight: wt500,
                      color: Colors.black,
                    ),
                  )
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Align(
              alignment: Alignment.center,
              child: Text(
                  row.customerCode.isNotEmpty ? row.customerCode : row.customerId,
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      fontSize: 14,
                      fontWeight: wt500,
                      color: Colors.black,
                    ),
                  )
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Align(
              alignment: Alignment.center,
              child: Text(
                  '${row.coupon.toStringAsFixed(2)} AED',
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      fontSize: 14,
                      fontWeight: wt500,
                      color: Colors.black,
                    ),
                  )
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Align(
              alignment: Alignment.center,
              child: Text(
                  outputTimeFormat.format(row.saleDate),
                  textAlign: TextAlign.right,
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      fontSize: 14,
                      fontWeight: wt500,
                      color: Colors.black,
                    ),
                  )
              ),
            ),
          ),
        ],
      ),
    );
  }
}
