import 'package:flutter/material.dart';

class TableDataForOfflineCouponCashierForHeadCashier extends StatelessWidget {
  const TableDataForOfflineCouponCashierForHeadCashier({
    super.key,
  });

  static List<Map<String, String>> _getPaymentHistory() {
    return [
      {
        "Coupon": "Coupon 375 AED",
        "Count": "200",
        "4 AED": "50",
        "5 AED": "50",
        "6.5 AED": "100",
        "FOC": "",
        "Dispenser": "5",
        "Total Amount": "1100 AED"
      },
      {
        "Coupon": "Coupon 370 AED",
        "Count": "10",
        "4 AED": "",
        "5 AED": "",
        "6.5 AED": "",
        "FOC": "",
        "Dispenser": "",
        "Total Amount": "250 AED"
      },
      {
        "Coupon": "Coupon 385 AED",
        "Count": "20",
        "4 AED": "",
        "5 AED": "",
        "6.5 AED": "",
        "FOC": "",
        "Dispenser": "",
        "Total Amount": "800 AED"
      },
      {
        "Coupon": "Coupon 395 AED",
        "Count": "20",
        "4 AED": "",
        "5 AED": "",
        "6.5 AED": "",
        "FOC": "",
        "Dispenser": "",
        "Total Amount": "100 AED"
      },
      {
        "Coupon": "Total",
        "Count": "320",
        "4 AED": "200 AED",
        "5 AED": "250 AED",
        "6.5 AED": "650 AED",
        "FOC": "0 AED",
        "Dispenser": "5",
        "Total Amount": "4215 AED"
      },
    ];
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: _buildMainTableSection(),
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
                color: Color(0xFFE6E6E6),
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
      'Coupon',
      'Count',
      '4 AED',
      '5 AED',
      '6.5 AED',
      'FOC',
      'Dispenser',
      'Total Amount'
    ];
    return Container(
      color: const Color(0xFFF3F8FF),
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: headers
            .map((header) => Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 10.0),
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
    final isTotal = payment["Coupon"] == "Total";

    return Container(
      color: isTotal ? const Color(0xFFF0F0F0) : Colors.transparent,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: payment.entries
            .map((entry) => Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 10.0),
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
// Widget _buildSalesByCardHeader() {
//   return Container(
//     decoration: BoxDecoration(
//       borderRadius: BorderRadius.circular(13),
//       image: const DecorationImage(
//         image: AssetImage('assets/images/Component 22.png'),
//         fit: BoxFit.cover,
//       ),
//       boxShadow: [
//         BoxShadow(
//           color: Colors.black.withOpacity(0.2),
//           offset: const Offset(0, 16),
//           blurRadius: 16,
//           spreadRadius: -2,
//         ),
//       ],
//     ),
//     padding: const EdgeInsets.all(12),
//     child: Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Align(
//           alignment: Alignment.centerLeft,
//           child: Container(
//             padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//             decoration: BoxDecoration(
//               color: const Color(0xFFEBEBEB),
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: Row(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Image.asset(
//                   iconImg,
//                   scale: 2.5,
//                   color: themeColor,
//                 ),
//                 const SizedBox(width: 8),
//                 Text(
//                   title,
//                   style: TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//         const SizedBox(height: 15),
//         Row(
//           children: [
//             Column(
//               children: [
//                 Text('$count',
//                     style: TextStyle(
//                         fontSize: 24, color: themeColor, fontWeight: wt600)),
//                 Text('Count',
//                     style: TextStyle(
//                         fontSize: 12, color: grey5454, fontWeight: wt500)),
//               ],
//             ),
//             Spacer(),
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   children: [
//                     Text('$amount',
//                         style: TextStyle(
//                             fontSize: 24,
//                             color: themeColor,
//                             fontWeight: wt600)),
//                     Text(' AED',
//                         style: TextStyle(
//                             fontSize: 17,
//                             color: grey5454,
//                             fontWeight: wt600)),
//                   ],
//                 ),
//                 Text('Amount',
//                     style: TextStyle(
//                         fontSize: 12, color: grey5454, fontWeight: wt500)),
//               ],
//             ),
//           ],
//         ),
//       ],
//     ),
//   );
// }
}
