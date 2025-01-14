import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/dashboardScreenControllerForGM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/Account%20Dashboard%20Screen/widgets/custom_tabs_for_BM.dart';

import '../../../../../../Widgets/textWidget/texts_Widget.dart';

class TotalSalesAmountDetailScreenForGM extends StatelessWidget {
  TotalSalesAmountDetailScreenForGM({super.key});
  final List<String> _names = [
    'All',
    'Ariff Muhammed',
    'Zainul Abidin',
  ];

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
      "Total Amount": "250 AED",
      "Facility": "10"
    },
    {
      "Product": "Hot & Cool Dispenser",
      "Count": "20",
      "Total Amount": "800 AED",
      "Facility": "5"
    },
    {"Product": "Manual Pump", "Count": "20", "Total Amount": "100 AED"},
    {"Product": "Bottle Rak", "Count": "20", "Total Amount": "200 AED"},
    {"Product": "220 ml", "Count": "10", "Total Amount": "100 AED"},
    {"Product": "330 ml", "Count": "10", "Total Amount": "100 AED"},
    {"Product": "500 ml", "Count": "10", "Total Amount": "100 AED"},
    {"Product": "1.5 L", "Count": "10", "Total Amount": "100 AED"},
    {
      "Product": "Coupon Book AED 375",
      "Count": "2",
      "5 AED": "50",
      "Total Amount": "750 AED"
    },
    {
      "Product": "Coupon Book AED 320",
      "Count": "2",
      "5 AED": "50",
      "Total Amount": "640 AED"
    },
    {
      "Product": "Coupon Book AED 160",
      "Count": "4",
      "5 AED": "50",
      "Total Amount": "640 AED"
    },
    {
      "Product": "Coupon Book AED 65",
      "Count": "5",
      "5 AED": "50",
      "Total Amount": "325 AED"
    },
    {
      "Product": "Total",
      "Count": "320",
      "4 AED": "200 AED",
      "5 AED": "250 AED",
      "6.5 AED": "650 AED",
      "Total Amount": "4215 AED"
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildHeaderWithBackButtonGM(context),
        sizedBoxHT10,
        Expanded(
          child: Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: whiteEBEB)),
            child: Row(
              children: [
                Expanded(flex: 3, child: _buildMainTableSectionGM(context)),
                Expanded(flex: 1, child: _buildSummarySectionGM()),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMainTableSectionGM(BuildContext context) {
    final provider = Provider.of<DashboardScreenControllerForGM>(context);
    return Container(
      margin: const EdgeInsets.all(8),
      decoration: _buildBoxDecorationGM(),
      child: Column(
        children: [
          sizedBoxHT20,
          Row(
            children: [
              sizedBoxWT8,
              provider.selectedTab != 'All'
                  ? Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10)),
                          child: Image.asset(
                            "assets/images/ariffkhanimage.png",
                            scale: 16,
                          ),
                        ),
                        sizedBoxWT8,
                        Column(
                          children: [
                            Text_Widget(
                              text: "Arif Khan",
                              fontSize: 14,
                              fontweight: FontWeight.w500,
                              color: Colors.black,
                            ),
                            sizedBoxHT5,
                            Text_Widget(
                              text: "EMP ID : 1244",
                              fontSize: 10,
                              fontweight: FontWeight.w400,
                              color: grey5454,
                            )
                          ],
                        ),
                      ],
                    )
                  : SizedBox(),
              SizedBox(
                width: 10,
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: CustomTabBarForGM(
                  tabs: _names,
                  onTabChanged: (selectedTab) {
                    provider.selectTab(selectedTab);
                  },
                ),
              ),
            ],
          ),
          sizedBoxHT20,
          _buildTableHeaderGM(),
          Expanded(
            child: ListView.separated(
              itemCount: paymentHistory.length,
              separatorBuilder: (_, __) =>
                  const Divider(color: greyDADA, height: 1),
              itemBuilder: (context, index) =>
                  _buildPaymentRowGM(paymentHistory[index]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderWithBackButtonGM(BuildContext context) {
    final provider = Provider.of<DashboardScreenControllerForGM>(context);
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: whiteEBEB)),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => provider.backToPreviousScreen(),
            child: Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    offset: Offset(0, 1),
                    blurRadius: 2,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: const Icon(Icons.arrow_back_ios_new,
                  size: 18, color: Colors.black),
            ),
          ),
          sizedBoxWT10,
          const Text(
            'Total Sales Amount',
            style: TextStyle(
                fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black),
          ),
        ],
      ),
    );
  }

  Widget _buildTableHeaderGM() {
    const headers = [
      'Product',
      'Count',
      '4 AED',
      '5 AED',
      '6.5 AED',
      'Total Amount'
    ];
    return Container(
      color: blueF3FF,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: headers.map((header) {
          return Expanded(
            child: Center(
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

  Widget _buildPaymentRowGM(Map<String, String> payment) {
    final isTotal = payment["Product"] == "Total";
    const keys = [
      'Product',
      'Count',
      '4 AED',
      '5 AED',
      '6.5 AED',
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
              alignment:
                  isProductColumn ? Alignment.centerLeft : Alignment.center,
              child: Padding(
                padding: isProductColumn
                    ? const EdgeInsets.only(left: 12)
                    : EdgeInsets.zero,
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

  Widget _buildSummarySectionGM() {
    return Container(
      margin: const EdgeInsets.all(10),
      child: Column(
        children: [
          _buildSalesByCardHeaderGm(),
          sizedBoxHT10,
          _buildTotalRoutesCardGM('Total Routes', '120', black1111),
        ],
      ),
    );
  }

  Widget _buildSalesByCardHeaderGm() {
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

  Widget _buildTotalRoutesCardGM(String title, String value, Color valueColor) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
      decoration: _buildBoxDecorationGM(),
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

  BoxDecoration _buildBoxDecorationGM() {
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
