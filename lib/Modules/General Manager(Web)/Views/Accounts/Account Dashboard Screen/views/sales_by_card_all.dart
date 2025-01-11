import 'package:flutter/material.dart';

class SalesByCardAllGM extends StatelessWidget {
  const SalesByCardAllGM({super.key});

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
    return SafeArea(
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: _buildMainTableSectionGM(),
          ),
          Expanded(
            flex: 1,
            child: _buildSummarySectionGM(),
          ),
        ],
      ),
    );
  }

  Widget _buildMainTableSectionGM() {
    final paymentHistory = _getPaymentHistory();

    return Container(
      margin: const EdgeInsets.all(8),
      decoration: _buildBoxDecorationGM(),
      child: Column(
        children: [
          _buildTableHeaderGM(),
          Expanded(
            child: ListView.separated(
              // padding: const EdgeInsets.all(8),
              itemCount: paymentHistory.length,
              separatorBuilder: (_, __) => const Divider(
                color: Color(0xFFE6E6E6),
                height: 1,
                thickness: 1,
              ),
              itemBuilder: (context, index) {
                return _buildPaymentRowGM(paymentHistory[index]);
              },
            ),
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
      color: const Color(0xFFF3F8FF),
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

  Widget _buildPaymentRowGM(Map<String, String> payment) {
    final isTotal = payment["Product"] == "Total";

    return Container(
      color: isTotal ? const Color(0xFFF0F0F0) : Colors.transparent,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: payment.entries
            .map((entry) => Expanded(
                  child: Center(
                    child: Text(
                      entry.value,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ))
            .toList(),
      ),
    );
  }

  Widget _buildSummarySectionGM() {
    return Container(
      margin: const EdgeInsets.all(10),
      child: Column(
        children: [
          _buildSalesByCardHeaderGM(),
          const SizedBox(height: 10),
          _buildTotalRoutesCardGM('Total Routes', '500', Colors.black),
          const SizedBox(height: 10),
          _buildTotalRoutesCardGM('Completed', '450', Colors.black),
          const SizedBox(height: 10),
          _buildTotalRoutesCardGM('Pending Routes', '50', Colors.red),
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

  BoxDecoration _buildBoxDecorationGM() {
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

  Widget _buildSummaryColumnGM(String value, String label) {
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
                        color: Colors.green,
                      ),
                    ),
                    TextSpan(
                      text: ' AED',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[600],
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
                  color: Colors.green,
                ),
              ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Widget _buildSalesByCardHeaderGM() {
    return Container(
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
                  Image.asset('assets/icons/salesByCardIcon.png', scale: 2.5),
                  const SizedBox(width: 8),
                  const Text(
                    'Sales By Card',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildSummaryColumnGM('20', 'Count'),
              _buildSummaryColumnGM('170 AED', 'Payments'),
            ],
          ),
        ],
      ),
    );
  }
}
