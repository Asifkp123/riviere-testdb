import 'package:flutter/material.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class TotalRecievedAmountScreen extends StatelessWidget {
  const TotalRecievedAmountScreen({super.key});

  static List<Map<String, String>> _getPaymentHistory() {
    return [
      {"Routs": "Rout 105", "Settled Amount": "1,500 AED",},
      {"Routs": "Rout 105", "Settled Amount": "1,500 AED",},
      {"Routs": "Rout 105", "Settled Amount": "1,500 AED",},
      {"Routs": "Rout 105", "Settled Amount": "1,500 AED",},
      {"Routs": "Rout 105", "Settled Amount": "1,500 AED",},
      {"Routs": "Rout 105", "Settled Amount": "1,500 AED",},
      {"Routs": "Rout 105", "Settled Amount": "1,500 AED",},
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
              child: _buildMainTableSection(),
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

  Widget _buildMainTableSection() {
    final paymentHistory = _getPaymentHistory();

    return Container(
      margin: const EdgeInsets.all(8),
      decoration: _buildBoxDecoration(),
      child: Column(
        children: [
          _buildTableHeader(),
          Expanded(
            child: ListView.separated(
              // padding: const EdgeInsets.all(8),
              itemCount: paymentHistory.length,
              separatorBuilder: (_, __) => Divider(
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
    const headers = ['Routs','Settled Amount'];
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
    final isTotal = payment["Routs"] == "Total";
    final keys = ['Routs','Settled Amount'];

    return Container(
      color: isTotal ? const Color(0xFFF0F0F0) : Colors.transparent,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: keys.map((key) {
          final isProductColumn = key == 'Routs'; // Check if it's the 'Routs' column
          return Expanded(
            child: Align(
              alignment: isProductColumn ? Alignment.centerLeft : Alignment.center, // Left-align 'Routs', center others
              child: Padding(
                padding: isProductColumn
                    ? const EdgeInsets.only(left: 12)
                    : EdgeInsets.zero,
                child: Row(
                  children: [
                    if (isProductColumn) // Only show the image in the 'Routs' section
                      Image.asset("assets/images/timeline.png",scale: 4,),
                    sizedBoxWT3,
                    Column(crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          payment[key] ?? '',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                        ),
                        if (isProductColumn)
                        Text_Widget(text: "Region", fontSize: 12,fontweight: wt500,color: grey5454,)
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      )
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
          const SizedBox(height: 10),
          _buildTotalRoutesCard('Completed', '100', Colors.black),
          const SizedBox(height: 10),
          _buildTotalRoutesCard('Pending Routes', '20', Colors.red),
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
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: valueColor,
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
  Widget _buildSalesByCardHeader() {
    return Container(
      width: 400,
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
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
      child: Column(
        children: [
          Text_Widget(text: "10,460 AED", fontSize: 32,fontweight: wt800,
              color:greenC346),
          sizedBoxHT8,
          Text_Widget(text: "Total Received Amount", fontSize: 12,fontweight: wt500,color:grey5454)

        ],
      ),
    );
  }
}