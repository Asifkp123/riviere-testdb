import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/headCashierDashboardScreenController.dart';

class TotalSalesAmountDetailScreenForHeadCashier extends StatelessWidget {
  const TotalSalesAmountDetailScreenForHeadCashier({super.key});

  static const List<Map<String, String>> paymentHistory = [
    {
      "Product": "Five Gallon",
      "Count": "200",
      "4 AED": "50",
      "5 AED": "100",
      "6.5 AED": "100",
      "FOC": "50",
      "Facility": "50",
      "Total Amount": "1100 AED"
    },
    {
      "Product": "Mini Water Dispenser",
      "Count": "10",
      "4 AED": "",
      "5 AED": "",
      "6.5 AED": "",
      'FOC': "",
      'Facility': "",
      "Total Amount": "250 AED",
    },
    {
      "Product": "Hot & Cool Dispenser",
      "Count": "20",
      "4 AED": "",
      "5 AED": "",
      "6.5 AED": "",
      'FOC': "",
      'Facility': "",
      "Total Amount": "800 AED",
    },
    {
      "Product": "Manual Pump",
      "Count": "20",
      "4 AED": "",
      "5 AED": "",
      "6.5 AED": "",
      'FOC': "",
      'Facility': "",
      "Total Amount": "100 AED"
    },
    {
      "Product": "Bottle Rak",
      "Count": "20",
      "4 AED": "",
      "5 AED": "",
      "6.5 AED": "",
      'FOC': "",
      'Facility': "",
      "Total Amount": "200 AED"
    },
    {
      "Product": "220 ml",
      "Count": "10",
      "4 AED": "",
      "5 AED": "",
      "6.5 AED": "",
      'FOC': "",
      'Facility': "",
      "Total Amount": "100 AED"
    },
    {
      "Product": "330 ml",
      "Count": "10",
      "4 AED": "",
      "5 AED": "",
      "6.5 AED": "",
      'FOC': "",
      'Facility': "",
      "Total Amount": "100 AED"
    },
    {
      "Product": "500 ml",
      "Count": "10",
      "4 AED": "",
      "5 AED": "",
      "6.5 AED": "",
      'FOC': "",
      'Facility': "",
      "Total Amount": "100 AED"
    },
    {
      "Product": "1.5 L",
      "Count": "10",
      "4 AED": "",
      "5 AED": "",
      "6.5 AED": "",
      'FOC': "",
      'Facility': "",
      "Total Amount": "100 AED"
    },
    {
      "Product": "Coupon Book AED 375",
      "Count": "2",
      "4 AED": "",
      "5 AED": "",
      "6.5 AED": "",
      'FOC': "",
      'Facility': "",
      "Total Amount": "750 AED"
    },
    {
      "Product": "Coupon Book AED 320",
      "Count": "2",
      "4 AED": "",
      "5 AED": "",
      "6.5 AED": "",
      'FOC': "",
      'Facility': "",
      "Total Amount": "640 AED"
    },
    {
      "Product": "Coupon Book AED 160",
      "Count": "4",
      "4 AED": "",
      "5 AED": "",
      "6.5 AED": "",
      'FOC': "",
      'Facility': "",
      "Total Amount": "640 AED"
    },
    {
      "Product": "Coupon Book AED 65",
      "Count": "5",
      "4 AED": "",
      "5 AED": "",
      "6.5 AED": "",
      'FOC': "",
      'Facility': "",
      "Total Amount": "325 AED"
    },
    {
      "Product": "Total",
      "Count": "320",
      "4 AED": "200 AED",
      "5 AED": "250 AED",
      "6.5 AED": "650 AED",
      'FOC': "50 AED",
      'Facility': "50 AED",
      "Total Amount": "4215 AED"
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(flex: 3, child: _buildMainTableSection(context)),
        Expanded(flex: 1, child: _buildSummarySection()),
      ],
    );
  }

  Widget _buildMainTableSection(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(8),
      decoration: _buildBoxDecoration(),
      child: Column(
        children: [
          sizedBoxHT20,
          _buildHeaderWithBackButton(context),
          sizedBoxHT20,
          _buildTableHeader(),
          //expanded
          Expanded(
            child: ListView.separated(
              itemCount: paymentHistory.length,
              separatorBuilder: (_, __) =>
                  const Divider(color: greyDADA, height: 1),
              itemBuilder: (context, index) =>
                  _buildPaymentRow(paymentHistory[index]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderWithBackButton(BuildContext context) {
    final provider = Provider.of<HeadCashierDashboardScreenController>(context);
    return Row(
      children: [
        SizedBox(
          width: 10,
        ),
        GestureDetector(
          onTap: () => provider.backToPreviousScreen(),
          child: Row(
            children: [
              const Icon(Icons.arrow_back_ios_new,
                  size: 18, color: Colors.black),
              sizedBoxWT10,
              const Text(
                'Total Sales Amount',
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTableHeader() {
    const headers = [
      'Product',
      'Count',
      '4 AED',
      '5 AED',
      '6.5 AED',
      'FOC',
      'Facility',
      'Total Amount'
    ];
    return Container(
      color: blueF3FF,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: headers.map((header) {
          return Expanded(
            child: Padding(
              padding: EdgeInsets.only(left: 12),
              child: Text(
                header,
                style: TextStyle(
                    fontSize: 16, fontWeight: wt500, color: black1111),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildPaymentRow(Map<String, String> payment) {
    final isTotal = payment["Product"] == "Total";
    const keys = [
      'Product',
      'Count',
      '4 AED',
      '5 AED',
      '6.5 AED',
      'FOC',
      'Facility',
      'Total Amount'
    ];

    return Container(
      color: isTotal ? greyDADA : Colors.transparent,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: keys.map((key) {
          final isProductColumn = key == 'Product';
          return Expanded(
            child: Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 12),
                child: Text(
                  payment[key] ?? '',
                  style: TextStyle(
                      fontSize: 12, fontWeight: wt500, color: black1111),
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
          sizedBoxHT10,
          _buildTotalRoutesCard('Total Routes', '120', black1111),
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
        boxShadow: [_buildBoxShadow()],
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('13,360 AED',
              style:
                  TextStyle(fontSize: 32, fontWeight: wt800, color: blue3F9D)),
          sizedBoxHT8,
          Text('Total Sales Amount',
              style:
                  TextStyle(fontSize: 12, fontWeight: wt500, color: grey5454)),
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
          Text(title,
              style:
                  TextStyle(fontSize: 16, fontWeight: wt600, color: black1111)),
          Text(value,
              style: TextStyle(
                  fontSize: 16, fontWeight: wt600, color: valueColor)),
        ],
      ),
    );
  }

  BoxDecoration _buildBoxDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(13),
      boxShadow: [_buildBoxShadow()],
    );
  }

  BoxShadow _buildBoxShadow() {
    return BoxShadow(
      color: Colors.black.withOpacity(0.2),
      offset: const Offset(0, 16),
      blurRadius: 16,
      spreadRadius: -2,
    );
  }
}
