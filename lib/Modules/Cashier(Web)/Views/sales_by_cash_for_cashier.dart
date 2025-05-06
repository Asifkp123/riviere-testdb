import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Cashier(Web)/Controllers/casher_controller.dart';

import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Constants/my_functions.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';

class SalesByCashForCashier extends StatelessWidget {
  const SalesByCashForCashier({super.key});

  static List<Map<String, String>> _getPaymentHistory() {
    return [
      {"Product": "Five Gallon", "Count": "200", "4 AED": "50", "5 AED": "50", "6.5 AED": "100", "Total Amount": "1100 AED"},
      {"Product": "Mini Water Dispenser", "Count": "10", "4 AED": "", "5 AED": "", "6.5 AED": "", "Total Amount": "250 AED"},
      {"Product": "Hot & Cool Dispenser", "Count": "20", "4 AED": "", "5 AED": "", "6.5 AED": "", "Total Amount": "800 AED"},
      {"Product": "Manual Pump", "Count": "20", "4 AED": "", "5 AED": "", "6.5 AED": "", "Total Amount": "100 AED"},
      {"Product": "Bottle Rak", "Count": "20", "4 AED": "", "5 AED": "", "6.5 AED": "", "Total Amount": "200 AED"},
      {"Product": "220 ml", "Count": "10", "4 AED": "", "5 AED": "", "6.5 AED": "", "Total Amount": "100 AED"},
      {"Product": "330 ml", "Count": "10", "4 AED": "", "5 AED": "", "6.5 AED": "", "Total Amount": "100 AED"},
      {"Product": "500 ml", "Count": "10", "4 AED": "", "5 AED": "", "6.5 AED": "", "Total Amount": "100 AED"},
      {"Product": "1.5 L", "Count": "10", "4 AED": "", "5 AED": "", "6.5 AED": "", "Total Amount": "100 AED"},
      {"Product": "Coupon Book AED 375", "Count": "2", "4 AED": "", "5 AED": "", "6.5 AED": "", "Total Amount": "750 AED"},
      {"Product": "Coupon Book AED 320", "Count": "2", "4 AED": "", "5 AED": "", "6.5 AED": "", "Total Amount": "640 AED"},
      {"Product": "Coupon Book AED 160", "Count": "4", "4 AED": "", "5 AED": "", "6.5 AED": "", "Total Amount": "640 AED"},
      {"Product": "Coupon Book AED 65", "Count": "5", "4 AED": "", "5 AED": "", "6.5 AED": "", "Total Amount": "325 AED"},
      {"Product": "Coupon Book AED 65", "Count": "5", "4 AED": "", "5 AED": "", "6.5 AED": "", "Total Amount": "325 AED"},
      {"Product": "Coupon Book AED 65", "Count": "5", "4 AED": "", "5 AED": "", "6.5 AED": "", "Total Amount": "325 AED"},
      {"Product": "Coupon Book AED 65", "Count": "5", "4 AED": "", "5 AED": "", "6.5 AED": "", "Total Amount": "325 AED"},
      {"Product": "Coupon Book AED 65", "Count": "5", "4 AED": "", "5 AED": "", "6.5 AED": "", "Total Amount": "325 AED"},
      {"Product": "Coupon Book AED 65", "Count": "5", "4 AED": "", "5 AED": "", "6.5 AED": "", "Total Amount": "325 AED"},
      {"Product": "Coupon Book AED 65", "Count": "5", "4 AED": "", "5 AED": "", "6.5 AED": "", "Total Amount": "325 AED"},
      {"Product": "Coupon Book AED 65", "Count": "5", "4 AED": "", "5 AED": "", "6.5 AED": "", "Total Amount": "325 AED"},
      {"Product": "Total", "Count": "320", "4 AED": "200 AED", "5 AED": "250 AED", "6.5 AED": "650 AED", "Total Amount": "4215 AED"},

    ];
  }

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
                      InkWell(
                        onTap: () {
                          back(context);
                        },
                        child: const Icon(Icons.arrow_back_ios_new, size: 18, color: black1B1F),
                      ),
                      const SizedBox(width: 10),
                      Text_Widget(
                        text: 'Sales By Cash',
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
                                Expanded(child: _buildMainTableSection())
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
              Text_Widget(text: 'Route 115', fontSize: 14,fontweight: wt600,color: black1111,)
            ],
          ),
          sizedBoxHT10,
          _buildSalesByCardHeader(),
          sizedBoxHT10,
          _buildSalesmanCard('Salesman 1', 'Sanil Abid', Colors.black),
          sizedBoxHT10,
          _buildSalesmanCard('Salesman 2', 'Muhammed Noushad', Colors.black),
          sizedBoxHT10,
          _buildSalesmanCard('Driver', 'Muhammed Ameen', Colors.black),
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
            style: TextStyle(
              fontSize: 12,
              fontWeight: wt500,
              color: grey5454,
            ),
          ),
          sizedBoxHT3,
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: wt500,
              color: valueColor,
            ),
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
                  Image.asset('assets/images/salesByCash.png', scale: 4),
                  const SizedBox(width: 8),
                  Text(
                    'Sales By Cash',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: wt600,
                        color: black1111
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 15),
          Consumer<CashierProvider>(
            builder: (context21,cashierPro,child) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildSummaryColumn('${cashierPro.totalSalesByCashAmountCount}', 'Count'),
                  _buildSummaryColumn('${amountFormat(cashierPro.totalSalesByCashAmount)} AED', 'Payments'),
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
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: orange770A,
                ),
              ),
              const TextSpan(
                text: ' AED',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: grey5454,
                ),
              ),
            ],
          ),
        )
            : Text(
          value,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: orange770A,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: grey5454,
          ),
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

  Widget _buildMainTableSection() {
    final paymentHistory = _getPaymentHistory();

    return Column(
      children: [
        _buildTableHeader(),
        Expanded(
          child: ListView.separated(
            // padding: const EdgeInsets.all(8),
            itemCount: paymentHistory.length,
            separatorBuilder: (_, __) => const Divider(
              color: greyDADA,
              height: 1,
              thickness: 1,
            ),
            itemBuilder: (context, index) {
              return _buildPaymentRow(paymentHistory[index]);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildTableHeader() {
    const headers = ['Product', 'Count', '4 AED', '5 AED', '6.5 AED', 'Total Amount'];
    return Container(
      color: blueF3FF,
      padding: const EdgeInsets.symmetric(vertical: 12,),
      child: Row(
        children: headers.map((header) {
          final isProductHeader = header == 'Product';
          return Expanded(
            flex: isProductHeader ? 2 : 1,
            child: Align(
              alignment: isProductHeader ? Alignment.centerLeft : Alignment.center,
              child: Padding(
                padding: const EdgeInsets.only(left: 12),
                child: Text(
                  header,
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      fontSize: 16,
                      fontWeight: wt500,
                      color: black1111,
                    ),
                  )
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildPaymentRow(Map<String, String> payment) {
    final isTotal = payment["Product"] == "Total";
    const keys = ['Product', 'Count', '4 AED', '5 AED', '6.5 AED', 'Total Amount'];

    return Container(
      color: isTotal ? const Color(0xFFF0F0F0) : Colors.transparent,
      padding: const EdgeInsets.symmetric(vertical: 12,),
      child: Row(
        children: keys.map((key) {
          final isProductColumn = key == 'Product';
          return Expanded(
            flex: isProductColumn ? 2 : 1,
            child: Align(
              alignment: isProductColumn ? Alignment.centerLeft : Alignment.center,
              child: Padding(
                padding: isProductColumn
                    ? const EdgeInsets.only(left: 12)
                    : EdgeInsets.zero,
                child: Text(
                  payment[key] ?? '',
                  style:GoogleFonts.poppins(
                    textStyle:  TextStyle(
                      fontSize: 12,
                      fontWeight: wt500,
                      color: isTotal ? Colors.black : Colors.grey[800],
                    ),
                  )
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
