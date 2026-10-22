import 'package:flutter/material.dart';

class TableDataForPenaltyCashierForHeadCashier extends StatelessWidget {
  const TableDataForPenaltyCashierForHeadCashier({
    super.key,
  });

  static List<Map<String, String>> _getPaymentHistory() {
    return [
      {
        "Customers": "TechNova Solutions",
        "Bottle": '8',
        "Penalty": "40 AED",
        "Customer Code": "ID987456",
        "Payment Mode": "Cash",
        "Time": "12:40 PM"
      },
      {
        "Customers": "BrightFuture Innovations",
        "Bottle": '8',
        "Penalty": "40 AED",
        "Customer Code": "ID987456",
        "Payment Mode": "Cash",
        "Time": "12:40 PM"
      },
      {
        "Customers": "Quantum Dynamics",
        "Bottle": '8',
        "Penalty": "40 AED",
        "Customer Code": "ID987456",
        "Payment Mode": "Cash",
        "Time": "12:40 PM"
      },
      {
        "Customers": "EcoWave Technologies",
        "Bottle": '8',
        "Penalty": "40 AED",
        "Customer Code": "ID987456",
        "Payment Mode": "Cash",
        "Time": "12:40 PM"
      },
      {
        "Customers": "NextGen Enterprises",
        "Bottle": '8',
        "Penalty": "40 AED",
        "Customer Code": "ID987456",
        "Payment Mode": "Cash",
        "Time": "12:40 PM"
      },
      {
        "Customers": "Visionary Labs",
        "Bottle": '8',
        "Penalty": "40 AED",
        "Customer Code": "ID987456",
        "Payment Mode": "Cash",
        "Time": "12:40 PM"
      },
      {
        "Customers": "Pinnacle Systems",
        "Bottle": '8',
        "Penalty": "40 AED",
        "Customer Code": "ID987456",
        "Payment Mode": "Cash",
        "Time": "12:40 PM"
      },
      {
        "Customers": "Synergy Corp",
        "Bottle": '8',
        "Penalty": "40 AED",
        "Customer Code": "ID987456",
        "Payment Mode": "Cash",
        "Time": "12:40 PM"
      },
      {
        "Customers": "Apex Solutions",
        "Bottle": '8',
        "Penalty": "40 AED",
        "Customer Code": "ID987456",
        "Payment Mode": "Cash",
        "Time": "12:40 PM"
      },
      {
        "Customers": "Horizon Ventures",
        "Bottle": '8',
        "Penalty": "40 AED",
        "Customer Code": "ID987456",
        "Payment Mode": "Cash",
        "Time": "12:40 PM"
      },
      {
        "Customers": "Vertex Innovations",
        "Bottle": '8',
        "Penalty": "40 AED",
        "Customer Code": "ID987456",
        "Payment Mode": "Cash",
        "Time": "12:40 PM"
      },
      {
        "Customers": "Catalyst Technologies",
        "Bottle": '8',
        "Penalty": "40 AED",
        "Customer Code": "ID987456",
        "Payment Mode": "Cash",
        "Time": "12:40 PM"
      },
      {
        "Customers": "Total",
        "Bottle": '96',
        "Penalty": "480 AED",
        "Customer Code": "",
        "Payment Mode": "",
        "Time": ""
      }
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
      'Customers',
      'Bottle',
      'Penalty',
      'Customer Code',
      'Payment Mode',
      'Time',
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
    final isTotal = payment["Customers"] == "Total";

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
