import 'package:flutter/material.dart';

class TotalReceivedAmountScreen extends StatelessWidget {
  const TotalReceivedAmountScreen({super.key});


  static const List<Map<String, String>> _paymentHistory = [
    {"Routs": "Rout 105", "Settled Amount": "1,500 AED"},
    {"Routs": "Rout 105", "Settled Amount": "1,500 AED"},
    {"Routs": "Rout 105", "Settled Amount": "1,500 AED"},
    {"Routs": "Rout 105", "Settled Amount": "1,500 AED"},
    {"Routs": "Rout 105", "Settled Amount": "1,500 AED"},
    {"Routs": "Rout 105", "Settled Amount": "1,500 AED"},
    {"Routs": "Rout 105", "Settled Amount": "1,500 AED"},
  ];


  static const List<String> _headers = ['Routs', 'Settled Amount'];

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
    return Container(
      margin: const EdgeInsets.all(8),
      decoration: _boxDecoration(),
      child: Column(
        children: [
          _buildTableHeader(),
          Expanded(
            child: ListView.separated(
              itemCount: _paymentHistory.length,
              separatorBuilder: (_, __) => const Divider(
                color: Color(0xFFDADADA), // Use constants or color variables for consistency
                height: 1,
                thickness: 1,
              ),
              itemBuilder: (context, index) {
                return _buildPaymentRow(_paymentHistory[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  // Table header with reusable widget
  Widget _buildTableHeader() {
    return Container(
      color: const Color(0xFFF3FFFF), // Example color variable
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: _headers
            .map(
              (header) => Expanded(
            child: Center(
              child: Text(
                header,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        )
            .toList(),
      ),
    );
  }

  // Payment row widget
  Widget _buildPaymentRow(Map<String, String> payment) {
    final isTotal = payment["Routs"] == "Total";

    return Container(
      color: isTotal ? const Color(0xFFF0F0F0) : Colors.transparent,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: _headers.map((key) {
          final isRoutsColumn = key == 'Routs'; // Align 'Routs' column differently
          return Expanded(
            child: Align(
              alignment:
              isRoutsColumn ? Alignment.centerLeft : Alignment.center,
              child: Padding(
                padding: isRoutsColumn
                    ? const EdgeInsets.only(left: 12)
                    : EdgeInsets.zero,
                child: Row(
                  children: [
                    if (isRoutsColumn) ...[
                      Image.asset(
                        "assets/images/timeline.png",
                        scale: 4,
                      ),
                      const SizedBox(width: 8), // Spacer
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            payment[key] ?? '',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                            ),
                          ),
                          const Text(
                            "Region", // Region text
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF545454),
                            ),
                          ),
                        ],
                      ),
                    ] else
                      Text(
                        payment[key] ?? '',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  BoxDecoration _boxDecoration() {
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
