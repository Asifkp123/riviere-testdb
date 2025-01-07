import 'package:flutter/material.dart';
import 'package:riviere/Constants/myColors.dart';

class SalesByCardAllForHc extends StatelessWidget {
  const SalesByCardAllForHc({super.key});

  static List<Map<String, String>> _getPaymentHistory() {
    return [
      {
        "Product": "Five Gallon",
        "Count": "200",
        "4 AED": "50",
        "5 AED": "50",
        "6.5 AED": "100",
        "Total Amount": "1100 AED"
      },
      {
        "Product": "Mini Water Dispenser",
        "Count": "10",
        "4 AED": "",
        "5 AED": "",
        "6.5 AED": "",
        "Total Amount": "250 AED"
      },
      {
        "Product": "Hot & Cool Dispenser",
        "Count": "20",
        "4 AED": "",
        "5 AED": "",
        "6.5 AED": "",
        "Total Amount": "800 AED"
      },
      {
        "Product": "Manual Pump",
        "Count": "20",
        "4 AED": "",
        "5 AED": "",
        "6.5 AED": "",
        "Total Amount": "100 AED"
      },
      {
        "Product": "Bottle Rak",
        "Count": "20",
        "4 AED": "",
        "5 AED": "",
        "6.5 AED": "",
        "Total Amount": "200 AED"
      },
      {
        "Product": "220 ml",
        "Count": "10",
        "4 AED": "",
        "5 AED": "",
        "6.5 AED": "",
        "Total Amount": "100 AED"
      },
      {
        "Product": "330 ml",
        "Count": "10",
        "4 AED": "",
        "5 AED": "",
        "6.5 AED": "",
        "Total Amount": "100 AED"
      },
      {
        "Product": "500 ml",
        "Count": "10",
        "4 AED": "",
        "5 AED": "",
        "6.5 AED": "",
        "Total Amount": "100 AED"
      },
      {
        "Product": "1.5 L",
        "Count": "10",
        "4 AED": "",
        "5 AED": "",
        "6.5 AED": "",
        "Total Amount": "100 AED"
      },
      {
        "Product": "Coupon Book AED 375",
        "Count": "2",
        "4 AED": "",
        "5 AED": "50",
        "6.5 AED": "",
        "Total Amount": "750 AED"
      },
      {
        "Product": "Coupon Book AED 320",
        "Count": "2",
        "4 AED": "",
        "5 AED": "50",
        "6.5 AED": "",
        "Total Amount": "640 AED"
      },
      {
        "Product": "Coupon Book AED 160",
        "Count": "4",
        "4 AED": "",
        "5 AED": "50",
        "6.5 AED": "",
        "Total Amount": "640 AED"
      },
      {
        "Product": "Coupon Book AED 65",
        "Count": "5",
        "4 AED": "",
        "5 AED": "50",
        "6.5 AED": "",
        "Total Amount": "325 AED"
      },
      {
        "Product": "Total",
        "Count": "320",
        "4 AED": "200 AED",
        "5 AED": "250 AED",
        "6.5 AED": "650 AED",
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
      'Total Amount'
    ];

    return Container(
      color: isTotal ? const Color(0xFFF0F0F0) : Colors.transparent,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: keys.map((key) {
          final isProductColumn =
              key == 'Product'; // Check if it's the 'Product' column
          return Expanded(
            child: Align(
              alignment: isProductColumn
                  ? Alignment.centerLeft
                  : Alignment.center, // Left-align 'Product', center others
              child: Padding(
                padding: isProductColumn
                    ? const EdgeInsets.only(
                        left: 12) // Add padding for 'Product' column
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
