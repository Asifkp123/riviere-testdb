import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/fontWeights.dart';
class TotalSalesAmountForHeadCashiers extends StatelessWidget {
  const TotalSalesAmountForHeadCashiers({super.key});

  static List<Map<String, String>> _getPaymentHistory() {
    return [
      {"Product": "Five Gallon", "Count": "200", "4 AED": "50", "5 AED": "100", "6.5 AED": "100", "FOC": "50","Facility": "50","Total Amount": "1100 AED"},
      {"Product": "Mini Water Dispenser", "Count": "10", "4 AED": "", "5 AED": "", "6.5 AED": "", "FOC": "","Facility": "10", "Total Amount": "250 AED"},
      {"Product": "Hot & Cool Dispenser", "Count": "20", "4 AED": "", "5 AED": "", "6.5 AED": "",  "FOC": "","Facility": "5","Total Amount": "800 AED"},
      {"Product": "Manual Pump", "Count": "20", "4 AED": "", "5 AED": "", "6.5 AED": "", "FOC": "","Facility": "","Total Amount": "100 AED"},
      {"Product": "Bottle Rak", "Count": "20", "4 AED": "", "5 AED": "", "6.5 AED": "", "FOC": "","Facility": "","Total Amount": "200 AED"},
      {"Product": "220 ml", "Count": "10", "4 AED": "", "5 AED": "", "6.5 AED": "","FOC": "","Facility": "", "Total Amount": "100 AED"},
      {"Product": "330 ml", "Count": "10", "4 AED": "", "5 AED": "", "6.5 AED": "","FOC": "","Facility": "", "Total Amount": "100 AED"},
      {"Product": "500 ml", "Count": "10", "4 AED": "", "5 AED": "", "6.5 AED": "", "FOC": "","Facility": "","Total Amount": "100 AED"},
      {"Product": "1.5 L", "Count": "10", "4 AED": "", "5 AED": "", "6.5 AED": "", "FOC": "","Facility": "","Total Amount": "100 AED"},
      {"Product": "Coupon Book AED 375", "Count": "2", "4 AED": "", "5 AED": "50", "6.5 AED": "", "FOC": "","Facility": "","Total Amount": "750 AED"},
      {"Product": "Coupon Book AED 320", "Count": "2", "4 AED": "", "5 AED": "50", "6.5 AED": "", "FOC": "","Facility": "","Total Amount": "640 AED"},
      {"Product": "Coupon Book AED 160", "Count": "4", "4 AED": "", "5 AED": "50", "6.5 AED": "", "FOC": "","Facility": "","Total Amount": "640 AED"},
      {"Product": "Coupon Book AED 65", "Count": "5", "4 AED": "", "5 AED": "50", "6.5 AED": "", "FOC": "","Facility": "","Total Amount": "325 AED"},
      {"Product": "Total", "Count": "320", "4 AED": "200 AED", "5 AED": "250 AED", "6.5 AED": "650 AED", "FOC": "0 AED","Facility": "0 AED","Total Amount": "4215 AED"},

    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Row(
          children: [
            Expanded(
              flex: 3,
              child: _buildMainTableSection(context),
            ),

            Expanded(
              flex: 1,
              child: _buildSummarySection(),
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildMainTableSection(BuildContext context) {
    final paymentHistory = _getPaymentHistory();

    return Container(
      margin: const EdgeInsets.all(8),
      decoration: _buildBoxDecoration(),
      child: Column(
        children: [
          sizedBoxHT20,
          Row(
            children: [
              GestureDetector(
                onTap: (){
                  back(context);
                },
                  child: const Icon(Icons.arrow_back_ios_new,size: 18,color: black1B1F,)),
              sizedBoxWT10,
              Text_Widget(text: 'Total Sales Amount', fontSize: 16,fontweight: wt600,color: black1111,)
            ],
          ),
          sizedBoxHT20,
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
      ),
    );
  }

  Widget _buildTableHeader() {
    const headers = ['Product', 'Count', '4 AED', '5 AED', '6.5 AED', 'FOC','Facility','Total Amount'];
    return Container(
      color: blueF3FF,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: headers.map((header) =>
            Expanded(
              child: Center(
                child: Text(
                  header,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            )
        ).toList(),
      ),
    );
  }


  Widget _buildPaymentRow(Map<String, String> payment) {
    final isTotal = payment["Product"] == "Total";
    final keys = ['Product', 'Count', '4 AED', '5 AED', '6.5 AED', 'Total Amount'];

    return Container(
      color: isTotal ? const Color(0xFFF0F0F0) : Colors.transparent,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: keys.map((key) {
          final isProductColumn = key == 'Product'; // Check if it's the 'Product' column
          return Expanded(
            child: Align(
              alignment: isProductColumn ? Alignment.centerLeft : Alignment.center, // Left-align 'Product', center others
              child: Padding(
                padding: isProductColumn
                    ? const EdgeInsets.only(left: 12) // Add padding for 'Product' column
                    : EdgeInsets.zero,
                child: Text(
                  payment[key] ?? '',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }



  Widget _buildSummarySection() {
    return Container(
      margin: const EdgeInsets.all(10),
      child: Column(
        children: [
          _buildSalesByCardHeader(),
          const SizedBox(height: 10),
          _buildTotalRoutesCard('Total Routes', '120', Colors.black),

        ],
      ),
    );
  }


  Widget _buildTotalRoutesCard(String title, String value, Color valueColor) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
      decoration: _buildBoxDecoration(),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: valueColor,
            ),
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
          offset: const Offset(0, 16),
          blurRadius: 16,
          spreadRadius: -2,
        ),
      ],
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
        mainAxisSize: MainAxisSize.min,
        children: [
          Text_Widget(text: '13,360 AED', fontSize: 32,fontweight: wt800,color: blue3F9D,),
          sizedBoxWT8,
          Text_Widget(text: 'Total Sales Amount', fontSize: 12,fontweight: wt500,color: grey5454,),
        ],
      ),
    );
  }
}
