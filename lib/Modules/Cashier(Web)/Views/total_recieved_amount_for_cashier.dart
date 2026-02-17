import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Constants/my_functions.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../../Finance Manager(Web)/Controllers/dashboardScreenController.dart';
import '../../Finance Manager(Web)/Controllers/financeManagerMainProvider.dart';
import '../../Head Cashier/Controllers/HeadCashierMainProvider.dart';
import '../../Head Cashier/Controllers/headCashierDashboardScreenController.dart';
import '../Controllers/casher_controller.dart';

class TotalReceivedAmountForCashier extends StatelessWidget {
  String fromWhere;
  final bool isHeadCashier;
  TotalReceivedAmountForCashier({super.key,required this.fromWhere,this.isHeadCashier = false,});
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
        builder: (context,BoxConstraints constraints) {
          return Scaffold(
            backgroundColor: whiteFFFF,
            body: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                child:Column(
                  children: [
                    Row(
                      children: [
                        Consumer2<HeadCashierDashboardScreenProvider,DashboardScreenProvider>(
                            builder: (context21,hcDPro,dashPro,child) {
                              print("frome............"+fromWhere);
                              return InkWell(
                                onTap: () {
                                  if(fromWhere=="CASHIER"){
                                    back(context);
                                  }else if(fromWhere=="DASHBOARD"){
                                    print("print...........");
                                    hcDPro.backToPreviousScreen();
                                  }else if(fromWhere=="HC"){
                                    hcDPro.showBackHeadCashierInfoRc();
                                  }else if(fromWhere=="FINANCE"){
                                    dashPro.backSale();
                                  }else if(fromWhere=="BM") {
                                    back(context);
                                  }else if(fromWhere=="GM") {
                                    back(context);
                                  }else if(fromWhere=="sale"){
                                    back(context);
                                  }
                                  else{
                                    hcDPro.backToPreviousScreen();
                                  }
                                },
                                child: const Icon(Icons.arrow_back_ios_new, size: 18, color: black1B1F),
                              );
                            }
                        ),
                        sizedBoxWT10,
                        Text_Widget(
                          text: 'Total Received Amount',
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
          fromWhere=="DASHBOARD"||fromWhere=="FINANCE"|| fromWhere=="BM"|| fromWhere=="GM"||fromWhere=="sale" ?
          SizedBox():
          Consumer<CashierProvider>(
              builder: (context32,cashierPro,child) {
                print("object "+ cashierPro.searchStaffName,);
                return isHeadCashier||cashierPro.isRouteReportSelected
                    ? const SizedBox.shrink() // Show empty SizedBox when headCashier is true
                    :  _buildSalesmanCard(cashierPro.searchStaffType, cashierPro.searchStaffName, Colors.black);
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
              style:GoogleFonts.poppins(
                textStyle:  TextStyle(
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
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A000000),
            offset: Offset(0, 1),
            blurRadius: 20,
            spreadRadius: 0,
          ),
        ],
      ),
      padding: const EdgeInsets.only(top: 12,bottom: 12,left: 14,right: 14),
      child: Column(
        children: [
          fromWhere == "DASHBOARD" ||fromWhere == "sale"
              ? Consumer<HeadCashierMainProvider>(
            builder: (context, hcProvider, child) {
              return Text_Widget(
                text: "${amountFormat(
                    (hcProvider.totalSalesByCashAmount + hcProvider.totalSalesByCardAmount) - hcProvider.depositReturnedAmount.abs()
                )} AED",
                fontSize: 32,
                fontweight: wt800,
                color: greenCB00,
              );
            },
          ): fromWhere == "FINANCE" ||fromWhere == "BM"||fromWhere == "GM"
              ? Consumer<FinanaceManagerMainProvider>(
            builder: (context, hcProvider, child) {
              return Text_Widget(
                text: "${amountFormat(
                    (hcProvider.totalSalesByCashAmount + hcProvider.totalSalesByCardAmount) - hcProvider.depositReturnedAmount.abs()
                )} AED",
                fontSize: 32,
                fontweight: wt800,
                color: greenCB00,
              );
            },
          ): fromWhere == "HC"?
          Consumer<HeadCashierMainProvider>(
              builder: (context32,cashier,child) {
                return Text_Widget(
                  text: "${amountFormat(
                      cashier.cashReceived ?? 0.0
                  )} AED",
                  fontSize: 32,
                  fontweight: wt800,
                  color: greenCB00,
                );
              }
          ):
          Consumer<CashierProvider>(
              builder: (context32,cashier,child) {
                return Text_Widget(
                  text: "${amountFormat(
                      (cashier.totalSalesByCashAmount + cashier.totalSalesByCardAmount) - cashier.depositReturnedAmount.abs()
                  )} AED",
                  fontSize: 32,
                  fontweight: wt800,
                  color: greenCB00,
                );
              }
          ),
          sizedBoxHT8,
          Text_Widget(
            text: "Total Received Amount",
            fontSize: 12,
            fontweight: wt500,
            color: grey5454,
          ),
        ],
      ),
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
        fromWhere == "FINANCE"||fromWhere=="BM"||fromWhere=='GM'?
        Expanded(
          child: Consumer<FinanaceManagerMainProvider>(
              builder: (context34,cashierPro,child) {
                return cashierPro.customersByCashReceivedList.isNotEmpty?
                ListView.separated(
                  itemCount: cashierPro.customersByCashReceivedList.length,
                  separatorBuilder: (_, __) => const Divider(color: greyDADA, height: 1),
                  itemBuilder: (context, index) => _buildPaymentRow(cashierPro.customersByCashReceivedList[index],index),
                ):Container(
                  height: height/2,
                  alignment:Alignment.center,
                  child:  Text_Widget(
                    text: "No Data found",
                    fontSize: font14,
                    fontweight: wt500,
                    color: Colors.black,
                  ),
                );
              }
          ),
        ):
        Expanded(
          child: Consumer<CashierProvider>(
              builder: (context34,cashierPro,child) {
                return cashierPro.customersByCashReceivedList.isNotEmpty?
                ListView.separated(
                  itemCount: cashierPro.customersByCashReceivedList.length,
                  separatorBuilder: (_, __) => const Divider(color: greyDADA, height: 1),
                  itemBuilder: (context, index) => _buildPaymentRow(cashierPro.customersByCashReceivedList[index],index),
                ):Container(
                  height: height/2,
                  alignment:Alignment.center,
                  child:  Text_Widget(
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
    final headers = [
      'SL No.',
      'Customer Name',
      'Mobile number',
      'Customer Id',
      'Product',
      'Price',
      'Qty',
      'Cash',
      'Card',
      'Coupon',
      'FOC',
      'M-FOC',
      'Total',
      'Time'
    ];

    // Adjusted flex for better spacing
    final flexMap = {
      'SL No.': 0.7,
      'Customer Name': 2.0,
      'Mobile number': 1.6,
      'Customer Id': 1.5,
      'Product': 2.8,
      'Price': 1.0,
      'Qty': 0.9,
      'Cash': 1.1,
      'Card': 1.1,
      'Coupon': 1.1,
      'FOC': 1.1,
      'M-FOC': 1.1,
      'Total': 1.2,
      'Time': 1.2,
    };

    return Container(
      width: double.infinity,
      color: blueF3FF,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
      child: Row(
        children: headers.map((header) {
          return Expanded(
            flex: (flexMap[header]! * 10).toInt(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6.0), // space between columns
              child: Align(
                alignment: (header == 'Customer Name' || header == 'Product')
                    ? Alignment.centerLeft
                    : Alignment.center,
                child: Text(
                  header,
                  style: GoogleFonts.poppins(
                    textStyle: const TextStyle(
                      fontSize: 14,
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
    List<Map<String, dynamic>> productList = [];
    if (row['products'] != null && row['products'] is List) {
      productList = List<Map<String, dynamic>>.from(row['products']);
    }

    if (productList.isEmpty) {
      productList.add({'productName': '', 'price': 0.0, 'qty': 0, 'category': ''});
    }

    final flexMap = {
      'SL No.': 0.7,
      'Customer Name': 2.0,
      'Mobile number': 1.6,
      'Customer Id': 1.5,
      'Product': 2.8,
      'Price': 1.0,
      'Qty': 0.9,
      'Cash': 1.1,
      'Card': 1.1,
      'Coupon': 1.1,
      'FOC': 1.1,
      'M-FOC': 1.1,
      'Total': 1.2,
      'Time': 1.2,
    };

    // Grand total of NON-coupon products only (for proportioning cash/card/foc/mfoc)
    final double nonCouponGrandTotal = productList.fold(0.0, (sum, p) {
      final isC = (p['category'] ?? '').toString().toLowerCase() == 'coupon';
      if (isC) return sum;
      return sum +
          ((p['price'] ?? 0) as num).toDouble() *
              ((p['qty'] ?? 0) as num).toDouble();
    });

    // Does this row have any COUPON_DATA product rows already?
    // If YES → each coupon row shows its own amount in Coupon column (COUPON_DATA case)
    // If NO  → by coupon (from COUPON_DETAILS) is shown on the first product row
    final bool hasCouponProductRows = productList.any(
          (p) => (p['category'] ?? '').toString().toLowerCase() == 'coupon',
    );

    final double byCoupon = ((row['by coupon'] ?? 0) as num).toDouble();

    return Column(
      children: List.generate(productList.length, (i) {
        final product = productList[i];
        final bool isCouponRow =
            (product['category'] ?? '').toString().toLowerCase() == 'coupon';

        final double productTotal =
            ((product['price'] ?? 0) as num).toDouble() *
                ((product['qty'] ?? 0) as num).toDouble();

        // Cash & Card proportioned only across non-coupon products
        final double cashShare = (!isCouponRow && nonCouponGrandTotal > 0)
            ? ((row['by cash'] ?? 0) as num).toDouble() *
            (productTotal / nonCouponGrandTotal)
            : 0.0;

        final double cardShare = (!isCouponRow && nonCouponGrandTotal > 0)
            ? ((row['by card'] ?? 0) as num).toDouble() *
            (productTotal / nonCouponGrandTotal)
            : 0.0;

        final double focShare = (!isCouponRow && nonCouponGrandTotal > 0)
            ? ((row['by foc'] ?? 0) as num).toDouble() *
            (productTotal / nonCouponGrandTotal)
            : 0.0;

        final double mfocShare = (!isCouponRow && nonCouponGrandTotal > 0)
            ? ((row['by m-foc'] ?? 0) as num).toDouble() *
            (productTotal / nonCouponGrandTotal)
            : 0.0;

        // Coupon column logic:
        //   COUPON_DATA case  → coupon product rows exist → show each row's own price*qty
        //   COUPON_DETAILS case → no coupon product rows → show by coupon on first row only
        double couponColValue;
        if (isCouponRow) {
          // COUPON_DATA: this is a coupon product row — show its own amount
          couponColValue = productTotal;
        } else if (!hasCouponProductRows && i == 0 && byCoupon > 0) {
          // COUPON_DETAILS: no coupon product rows exist, show by coupon on first row
          couponColValue = byCoupon;
        } else {
          couponColValue = 0.0;
        }

        return Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
          decoration: const BoxDecoration(
            border: Border(bottom: BorderSide(color: Color(0xFFE0E0E0))),
          ),
          child: Row(
            children: [
              _buildCell('${i == 0 ? index + 1 : ''}', flexMap['SL No.']!),
              _buildCell(
                i == 0 ? (row['customer name'] ?? '') : '',
                flexMap['Customer Name']!,
                alignLeft: true,
              ),
              _buildCell(
                i == 0 ? (row['customer phone'] ?? '') : '',
                flexMap['Mobile number']!,
              ),
              _buildCell(
                i == 0 ? (row['customer id'] ?? '') : '',
                flexMap['Customer Id']!,
              ),
              _buildCell(
                product['productName'] ?? '',
                flexMap['Product']!,
                alignLeft: true,
              ),
              _buildCell(
                ((product['price'] ?? 0) as num).toDouble().toStringAsFixed(2),
                flexMap['Price']!,
              ),
              _buildCell(
                (product['qty'] ?? 0).toString(),
                flexMap['Qty']!,
              ),

              // Cash — 0 on coupon rows, proportioned on regular rows
              _buildCell(
                cashShare > 0 ? '${cashShare.toStringAsFixed(2)} AED' : '0.00',
                flexMap['Cash']!,
              ),

              // Card — 0 on coupon rows, proportioned on regular rows
              _buildCell(
                cardShare > 0 ? '${cardShare.toStringAsFixed(2)} AED' : '0.00',
                flexMap['Card']!,
              ),

              // Coupon:
              //   COUPON_DATA  → each coupon product row shows price*qty
              //   COUPON_DETAILS → first product row shows by coupon total
              _buildCell(
                couponColValue > 0
                    ? '${couponColValue.toStringAsFixed(2)} AED'
                    : '0.00',
                flexMap['Coupon']!,
              ),

              // FOC — 0 on coupon rows
              _buildCell(
                focShare > 0 ? '${focShare.toStringAsFixed(2)} AED' : '0.00',
                flexMap['FOC']!,
              ),

              // M-FOC — 0 on coupon rows
              _buildCell(
                mfocShare > 0 ? '${mfocShare.toStringAsFixed(2)} AED' : '0.00',
                flexMap['M-FOC']!,
              ),

              // Total — first row only
              _buildCell(
                i == 0
                    ? '${(row['totalAmount'] ?? 0).toStringAsFixed(2)} AED'
                    : '',
                flexMap['Total']!,
              ),

              // Time — first row only
              _buildCell(
                i == 0 ? outputTimeFormat.format(row['time']) : '',
                flexMap['Time']!,
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildCell(String text, double flex,
      {bool alignLeft = false, double fontSize = 13}) {
    return Expanded(
      flex: (flex * 10).toInt(),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6.0), // spacing between columns
        child: Align(
          alignment: alignLeft ? Alignment.centerLeft : Alignment.center,
          child: Text(
            text,
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
            style: GoogleFonts.poppins(
              textStyle: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
            ),
          ),
        ),
      ),
    );
  }


}
