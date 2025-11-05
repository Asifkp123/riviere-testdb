import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/head_cashier_controllers.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/widgets/summerySection.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/widgets/tableDataForCouponBookSale.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../Sales Executive/models/salesReportModelForSe.dart';
import '../../../Controllers/HeadCashierMainProvider.dart';
import '../../../Controllers/headCashierDashboardScreenController.dart';
import '../../Corporate Customers/widgets/custom_tabs_for_FM.dart';

class CouponBookSaleDetailScreenForHeadCashier extends StatelessWidget {
  final String adminRegionId;

  const CouponBookSaleDetailScreenForHeadCashier({super.key, required this.adminRegionId});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
        builder: (context, BoxConstraints constraints) {
          final provider = Provider.of<HeadCashierDashboardScreenProvider>(context);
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
                          provider.backToPreviousScreen();
                        },
                        child: const Icon(Icons.arrow_back_ios_new, size: 18, color: black1B1F),
                      ),
                      sizedBoxWT10,
                      Text_Widget(
                        text: 'Coupon Sale',
                        fontSize: 16,
                        fontweight: wt600,
                        color: black1111,
                      ),
                    ],
                  ),
                  sizedBoxHT20,

                  Expanded(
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
                          Expanded(child: _buildMainTableSection(context)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }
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
    const headers = [
      'SL No.',
      'Customer Name',
      'Mobile number',
      'Customer Id',
      'Product',
      'Coupon Count',
      // 'Amount',
      'Time',
    ];

    final flexMap = {
      'SL No.': 1,
      'Customer Name': 2,
      'Mobile number': 2,
      'Customer Id': 2,
      'Product': 2,
      'Coupon Count': 1,
      // 'Amount': 1,
      'Time': 2,
    };

    return Container(
      color: blueF3FF,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
      child: Row(
        children: headers.map((header) {
          return Expanded(
            flex: flexMap[header]!,
            child: Align(
              alignment: _getColumnAlignment(header),
              child: Text(
                textAlign: TextAlign.center,
                header,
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
    final List<Map<String, dynamic>> products = row.productsList ?? [];

    print(row.productsList.length.toString() + ' RJFNRRF ');

    // Calculate total amount and quantity from products
    double totalAmount = 0.0;
    int totalQty = 0;
    String productNames = '';

    for (var prod in products) {
      final double price = (prod['price'] ?? 0).toDouble();
      final double qty = (prod['qty'] ?? 0).toDouble();
      totalAmount += price * qty;
      totalQty += qty.toInt();

      // Concatenate product names
      if (productNames.isNotEmpty) productNames += ', ';
      productNames += prod['productName']?.toString() ?? 'Unknown';
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
      child: Row(
        children: [
          // SL No. - flex: 1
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
          // Customer Name - flex: 2
          Expanded(
            flex: 2,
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
                ),
              ),
            ),
          ),
          // Mobile number - flex: 2
          Expanded(
            flex: 2,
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
                ),
              ),
            ),
          ),
          // Customer Id - flex: 2
          Expanded(
            flex: 2,
            child: Align(
              alignment: Alignment.center,
              child: Text(
                row.customerId,
                style: GoogleFonts.poppins(
                  textStyle: TextStyle(
                    fontSize: 14,
                    fontWeight: wt500,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
          ),
          // Product - flex: 2
          Expanded(
            flex: 2,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                productNames.isNotEmpty ? productNames : '-',
                style: GoogleFonts.poppins(
                  textStyle: TextStyle(
                    fontSize: 14,
                    fontWeight: wt500,
                    color: Colors.black,
                  ),
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          // Qty - flex: 1
          // Expanded(
          //   flex: 1,
          //   child: Align(
          //     alignment: Alignment.center,
          //     child: Text(
          //       totalQty.toString(),
          //       style: GoogleFonts.poppins(
          //         textStyle: TextStyle(
          //           fontSize: 14,
          //           fontWeight: wt500,
          //           color: Colors.black,
          //         ),
          //       ),
          //     ),
          //   ),
          // ),
          // Amount - flex: 1
          Expanded(
            flex: 1,
            child: Align(
              alignment: Alignment.center,
              child: Text(
                '${ row.couponCount}',
                style: GoogleFonts.poppins(
                  textStyle: TextStyle(
                    fontSize: 14,
                    fontWeight: wt500,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
          ),
          // Time - flex: 2
          Expanded(
            flex: 2,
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
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }  Alignment _getColumnAlignment(String columnName) {
    switch (columnName) {
      case 'Customer Name':
      case 'Product':
        return Alignment.centerLeft;
      default:
        return Alignment.center;
    }
  }

}
