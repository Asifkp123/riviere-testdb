import 'package:flutter/material.dart';
import 'package:riviere/Constants/myColors.dart';

class CouponBookSaleForAll extends StatelessWidget {
  const CouponBookSaleForAll({super.key});

  static List<Map<String, String>> _getPaymentHistory() {
    return [
      {
        "Product": "Coupon Book AED 375",
        "Count": "2",
        "4 AED": "",
        "5 AED": "",
        "6.5 AED": "",
        "FOC": "",
        "Facility": "",
        "Total Amount": "750 AED"
      },
      {
        "Product": "Coupon Book AED 320",
        "Count": "2",
        "4 AED": "",
        "5 AED": "",
        "6.5 AED": "",
        "FOC": "",
        "Facility": "",
        "Total Amount": "640 AED"
      },
      {
        "Product": "Coupon Book AED 160",
        "Count": "4",
        "4 AED": "",
        "5 AED": "",
        "6.5 AED": "",
        "FOC": "",
        "Facility": "",
        "Total Amount": "640 AED"
      },
      {
        "Product": "Coupon Book AED 65",
        "Count": "5",
        "4 AED": "",
        "5 AED": "",
        "6.5 AED": "",
        "FOC": "",
        "Facility": "",
        "Total Amount": "325 AED"
      },
      {
        "Product": "Total",
        "Count": "320",
        "4 AED": "200 AED",
        "5 AED": "250 AED",
        "6.5 AED": "650 AED",
        "FOC": "0 AED",
        "Facility": "0 AED",
        "Total Amount": "4215 AED"
      },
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
          ],
        ),
      ),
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
        children: headers
            .map((header) => Expanded(
                  child: Center(
                    child: Text(
                      header,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ))
            .toList(),
      ),
    );
  }

  Widget _buildPaymentRow(Map<String, String> payment) {
    final isTotal = payment["Product"] == "Total";
    final keys = [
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
      color: isTotal ? const Color(0xFFF0F0F0) : Colors.transparent,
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
}
