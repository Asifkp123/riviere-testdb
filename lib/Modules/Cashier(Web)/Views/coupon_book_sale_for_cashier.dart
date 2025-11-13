import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Cashier(Web)/Controllers/casher_controller.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Constants/my_functions.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../../Finance Manager(Web)/Controllers/dashboardScreenController.dart';
import '../../Finance Manager(Web)/Controllers/financeManagerMainProvider.dart';
import '../../Head Cashier/Controllers/HeadCashierMainProvider.dart';
import '../../Sales Executive/models/customerDetailsModel.dart';
import '../../Sales Executive/models/salesReportModelForSe.dart';

class CouponSaleForCashier extends StatelessWidget {
  String fromWhere;
  CouponSaleForCashier({super.key,required this.fromWhere});


  @override
  Widget build(BuildContext context) {
    return Consumer<DashboardScreenProvider>(
        builder: (context33,dashPro,child) {
          return LayoutBuilder(
              builder: (context,BoxConstraints constraints) {
                print("fromeeeeeeeeee"+fromWhere);
                return Scaffold(
                  backgroundColor: whiteFFFF,
                  body: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      child:Column(
                        children: [

                          Row(
                            children: [
                              InkWell(
                                onTap: () {
                                  if(fromWhere=="CASHIER"){
                                    back(context);
                                  }else if(fromWhere=="HC"){
                                    back(context);
                                  }else if(fromWhere=="FINANCE"){
                                    dashPro.backSale();
                                  }else if(fromWhere=="BM"){
                                    back(context);
                                  }
                                  else{
                                    // hcDPro.backToPreviousScreen();
                                  }

                                },
                                child: const Icon(Icons.arrow_back_ios_new, size: 18, color: black1B1F),
                              ),
                              sizedBoxWT10,
                              Text_Widget(
                                text: 'Sale by Coupon',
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

                                constraints.maxWidth>1000? Expanded(
                                  flex: 1,
                                  child: _buildSummarySection(),
                                ):_buildSummarySection(),

                                sizedBoxWT10,

                                Expanded(
                                  flex: 4,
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
                child: Image.asset(
                  'assets/images/cashierRoute.png',
                ),
              ),
              sizedBoxWT5,
              Consumer<CashierProvider>(
                  builder: (context32,cashierPro,child) {
                    return Text_Widget(text: cashierPro.searchStaffRoute.isNotEmpty?cashierPro.searchStaffRoute.join(','):'',
                      fontSize: 14,fontweight: wt600,color: black1111,);
                  }
              )
            ],
          ),
          sizedBoxHT10,
          _buildSalesByCardHeader(),
          sizedBoxHT10,
          fromWhere=="DASHBOARD"||fromWhere=="FINANCE"|| fromWhere=="BM" ?
          SizedBox():
          fromWhere=="HC"?
          Consumer<HeadCashierMainProvider>(
              builder: (context32,cashierPro,child) {
                return _buildSalesmanCard(
                  cashierPro.isSearchingExecutive
                      ? 'Sales Executive'
                      : cashierPro.isSearchingSalesman
                      ? 'Salesman'
                      : cashierPro.isSearchingDriver
                      ? 'Driver'
                      : cashierPro.searchText,   // default
                  cashierPro.selectedStaffName ?? '',
                  Colors.black,
                );

              }
          ):
          Consumer<CashierProvider>(
              builder: (context32,cashierPro,child) {
                return _buildSalesmanCard(
                  cashierPro.searchStaffType,   // default
                  cashierPro.searchStaffName ?? '',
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
                    'Coupon Sale',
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
          fromWhere == "HC"
              ? Consumer<HeadCashierMainProvider>(
            builder: (context21, cashierPro, child) {
              print("count......."+cashierPro.totalSalesCouponCount.toString());
              print("amount......."+cashierPro.totalSalesCouponAmount.toString());
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildSummaryColumn('${cashierPro.totalSalesCouponCount}', 'Count'),
                  _buildSummaryColumn('${amountFormat(cashierPro.totalSalesCouponAmount)} AED', 'Payments'),
                ],
              );
            },
          ):  fromWhere == "FINANCE"||fromWhere == "BM"
              ? Consumer<FinanaceManagerMainProvider>(
            builder: (context21, cashierPro, child) {
              print("count......."+cashierPro.totalSalesCouponCount.toString());
              print("amount......."+cashierPro.totalSalesCouponAmount.toString());
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildSummaryColumn('${cashierPro.totalSalesCouponCount}', 'Count'),
                  _buildSummaryColumn('${amountFormat(cashierPro.totalSalesCouponAmount)} AED', 'Payments'),
                ],
              );
            },
          ):
          Consumer<CashierProvider>(
              builder: (context21,cashierPro,child) {
                print("count cash......."+cashierPro.totalSalesCouponCount.toString());
                print("amount cash......."+cashierPro.totalSalesCouponAmount.toString());
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildSummaryColumn('${cashierPro.totalSalesCouponCount}', 'Count'),
                    // _buildSummaryColumn('${amountFormat(cashierPro.totalSalesCouponAmount)} AED', 'Payments'),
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
            style:GoogleFonts.poppins(
              textStyle:  const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: violet13A2,
              ),
            )
        ),
        sizedBoxHT8,
        Text(
            label,
            style:GoogleFonts.poppins(
              textStyle:  const TextStyle(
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
        fromWhere == "FINANCE" || fromWhere == "BM"
            ? Expanded(
          child: Consumer<FinanaceManagerMainProvider>(
              builder: (context34, cashierPro, child) {
                return cashierPro.couponReportList.isNotEmpty
                    ? ListView.separated(
                  itemCount: cashierPro.couponReportList.length,
                  separatorBuilder: (_, __) =>
                  const Divider(color: greyDADA, height: 1),
                  itemBuilder: (context, index) => _buildPaymentRow(
                      cashierPro.couponReportList[index], index),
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
              }),
        )
            : Expanded(
          child: Consumer<CashierProvider>(
              builder: (context34, cashierPro, child) {
                return cashierPro.couponReportList.isNotEmpty
                    ? ListView.separated(
                  itemCount: cashierPro.couponReportList.length,
                  separatorBuilder: (_, __) =>
                  const Divider(color: greyDADA, height: 1),
                  itemBuilder: (context, index) => _buildPaymentRow(
                      cashierPro.couponReportList[index], index),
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
              }),
        ),
      ],
    );
  }

  Widget _buildTableHeader() {
    final headers = [
      'SL No.',
      'Customer Name',
      'Mobile number',
      'Customer Id',
      'Product',
      fromWhere=="CASHIER"?'Coupon Count':'Price',
      // 'Qty',
      fromWhere=="CASHIER"?'':'Amount',
      'Time'
    ];

    final flexMap = {
      'SL No.': 0.8,
      'Customer Name': 2.0,
      'Mobile number': 1.5,
      'Customer Id': 1.2,
      'Product': 1.8, // 👈 slightly more for long product names
      'Coupon Count': 1.2,
      'Price': 1.0,
      // 'Qty': 0.8,
      'Amount': 1.0,
      'Time': 1.2,
    };

    return Container(
      color: blueF3FF,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      child: Row(
        children: headers.where((h) => h.isNotEmpty).map((header) {
          final flex = (flexMap[header]! * 10).round();
          final isLeftAlign = ['Customer Name', 'Product'].contains(header);
          final isRightAlign = ['Price', 'Amount'].contains(header);

          return Expanded(
            flex: flex,
            child: Align(
              alignment: isLeftAlign
                  ? Alignment.centerLeft
                  : (isRightAlign ? Alignment.centerRight : Alignment.center),
              child: Text(
                header,
                // textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  textStyle: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: black1111,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildPaymentRow(SalesReportModelForSe row, int index) {
    // ✅ Collect all products
    List<Map<String, dynamic>> productList = [];

    // Add 5 Gallon Bottle if exists
    if (row.fiveGallonBottle.totalCount > 0) {
      productList.add({
        'productName': '5 Gallon Bottle',
        'price': row.fiveGallonBottle.totalPrice / row.fiveGallonBottle.totalCount,
        'qty': row.fiveGallonBottle.totalCount,
      });
    }

    // Add normal products
    if (row.products.isNotEmpty) {
      row.products.forEach((key, value) {
        if (value is ProductsModel) {
          productList.add({
            'productName': value.productName ?? '',
            'price': value.price ?? 0,
            'qty': value.quantity ?? 0,
          });
        }
      });
    }

    // Add fallback
    if (productList.isEmpty) {
      productList.add({'productName': 'No products', 'price': 0, 'qty': 0});
    }

    final isEvenRow = index % 2 == 0;

    return Container(
      color: isEvenRow ? Colors.grey.shade50 : Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start, // 👈 Top alignment here
        children: [
          // SL No
          _buildMultiLineCell(
            iText: ['${index + 1}'],
            flex: 0.8,
            center: true,
          ),

          // Customer Name
          _buildMultiLineCell(
            iText: [row.customerName],
            flex: 2,
            left: true,
          ),

          // Mobile number
          _buildMultiLineCell(
            iText: [row.phone],
            flex: 1.5,
            center: true,
          ),

          // Customer ID
          _buildMultiLineCell(
            iText: [row.customerId],
            flex: 1.2,
            center: true,
          ),

          // Product (multi-line)
          _buildMultiLineCell(
            iText: productList.map<String>((p) => p['productName']?.toString() ?? '-').toList(),
            flex: 1.8,
            left: true,
          ),

          // Price (multi-line)
          fromWhere=="CASHIER"?SizedBox.shrink(): _buildMultiLineCell(
            iText: productList
                .map<String>((p) => '${(p['price'] ?? 0).toStringAsFixed(2)} AED')
                .toList(),
            flex: 1,
            center: true,
          ),

          // Qty (multi-line)
          // _buildMultiLineCell(
          //   iText: productList.map<String>((p) => (p['qty'] ?? 0).toString()).toList(),
          //   flex: 0.8,
          //   center: true,
          // ),

          // Amount (only once)
          _buildMultiLineCell(
            iText: [  fromWhere!="CASHIER"?'${row.coupon.toStringAsFixed(2)} AED ':'${row.couponCount} '],
            flex: fromWhere!="CASHIER"?1.0:1.2,
            center: true,

          ),

          // Time (only once)
          _buildMultiLineCell(
            iText: [outputTimeFormat.format(row.saleDate)],
            flex: 1.2,
            center: true,
          ),
        ],
      ),
    );
  }

  /// 🔹 Top-aligned multi-line text cells
  Widget _buildMultiLineCell({
    required List<String> iText,
    required double flex,
    bool left = false,
    bool center = false,
    bool right = false,
  }) {
    return Expanded(
      flex: (flex * 10).round(),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Column(
          crossAxisAlignment: left
              ? CrossAxisAlignment.start
              : (right ? CrossAxisAlignment.end : CrossAxisAlignment.center),
          mainAxisAlignment: MainAxisAlignment.start, // 👈 aligns content to top
          children: iText
              .map(
                (t) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 1.2),
              child: Text(
                t,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.poppins(
                  textStyle: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
          )
              .toList(),
        ),
      ),
    );
  }



}
