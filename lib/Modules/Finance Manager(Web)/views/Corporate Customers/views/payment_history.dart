import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';

import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../../../../../Constants/fontWeights.dart';

class PaymentHistory extends StatelessWidget {
  const PaymentHistory({super.key});

  @override
  Widget build(BuildContext context) {
    // Sample Data
    final List<Map<String, String>> paymentHistory = [
      {"date": "12/05/2024", "method": "Bank", "amount": "1500.0 AED"},
      {"date": "12/05/2024", "method": "Bank", "amount": "1500.0 AED"},
      {"date": "12/05/2024", "method": "Bank", "amount": "1500.0 AED"},
      {"date": "12/05/2024", "method": "Bank", "amount": "1500.0 AED"},
      {"date": "12/05/2024", "method": "Check", "amount": "1500.0 AED"},
      {"date": "12/05/2024", "method": "Check", "amount": "1500.0 AED"},
      {"date": "12/05/2024", "method": "Check", "amount": "1500.0 AED"},
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Container(
            decoration: const BoxDecoration(
              color: whiteFFFF,
              boxShadow: [
                BoxShadow(
                  color: Color(0x1A000000),
                  offset: Offset(0, 4),
                  blurRadius: 4,
                  spreadRadius: -1,
                ),
                BoxShadow(
                  color: Color(0x33000000),
                  offset: Offset(0, 8),
                  blurRadius: 16,
                  spreadRadius: -2,
                ),
              ],
            ),
            child: Container(
              padding: EdgeInsets.all(16),
              decoration:  BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(16),

                boxShadow: [
                  BoxShadow(
                    color: Color(0x1A000000),
                    offset: Offset(0, 4),
                    blurRadius: 4,
                    spreadRadius: -1,
                  ),
                  BoxShadow(
                    color: Color(0x33000000),
                    offset: Offset(0, 8),
                    blurRadius: 16,
                    spreadRadius: -2,
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    InkWell(
                      onTap: (){
                        back(context);
                      },
                        child: const Icon(Icons.arrow_back_ios, size: 24, color: Colors.black)),
                    sizedBoxWT10,
                    Image.asset('assets/images/user 2.png',scale: 2,),
                    sizedBoxWT10,
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Muhammed Al Waris P',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          '+0548392361',
                          style: TextStyle(fontSize: 14, color: Colors.grey),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          padding:
                          const EdgeInsets.only(top: 1,bottom: 1,left: 10,right: 10),
                          decoration: BoxDecoration(
                            color: blueF3FF,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            'Corporate',
                            style: TextStyle(
                              fontSize: 12,
                              color: blue3F9D,
                              fontWeight: wt500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
            sizedBoxHT10,
            // Table Header
            Container(
              color: Colors.blue.shade100,
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Date',
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: Colors.black),
                  ),
                  Text(
                    'Method',
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: Colors.black),
                  ),
                  Text(
                    'Amount',
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: Colors.black),
                  ),
                ],
              ),
            ),

            // Table Content
            Expanded(
              child: ListView.builder(
                itemCount: paymentHistory.length,
                itemBuilder: (context, index) {
                  final payment = paymentHistory[index];
                  return Padding(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          payment["date"]!,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.black,
                          ),
                        ),
                        Text(
                          payment["method"]!,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        Text(
                          payment["amount"]!,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
// class PaymentHistory extends StatelessWidget {
//   const PaymentHistory({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//
//     List<String> allColumns = ['Date', 'Method', 'Amount',];
//     List<List<String>> allRows = [
//       ['12/05/2024', 'Bank', '1500.0 AED',],
//       ['12/05/2024', 'Bank', '1500.0 AED',],
//       ['12/05/2024', 'Bank', '1500.0 AED',],
//       ['12/05/2024', 'Bank', '1500.0 AED',],
//       ['12/05/2024', 'Check', '1500.0 AED',],
//       ['12/05/2024', 'Check', '1500.0 AED',],
//       ['12/05/2024', 'Check', '1500.0 AED',],
//     ];
//
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: Column(
//           children: [
//             Container(
//               decoration: const BoxDecoration(
//                 color: whiteFFFF,
//                 boxShadow: [
//                   BoxShadow(
//                     color: Color(0x1A000000),
//                     offset: Offset(0, 4),
//                     blurRadius: 4,
//                     spreadRadius: -1,
//                   ),
//                   BoxShadow(
//                     color: Color(0x33000000),
//                     offset: Offset(0, 8),
//                     blurRadius: 16,
//                     spreadRadius: -2,
//                   ),
//                 ],
//               ),
//               child: Container(
//                 padding: EdgeInsets.all(16),
//                 decoration:  BoxDecoration(
//                   color: whiteFFFF,
//                   borderRadius: BorderRadius.circular(16),
//
//                   boxShadow: [
//                     BoxShadow(
//                       color: Color(0x1A000000),
//                       offset: Offset(0, 4),
//                       blurRadius: 4,
//                       spreadRadius: -1,
//                     ),
//                     BoxShadow(
//                       color: Color(0x33000000),
//                       offset: Offset(0, 8),
//                       blurRadius: 16,
//                       spreadRadius: -2,
//                     ),
//                   ],
//                 ),
//                 child: Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Row(
//                     children: [
//                       InkWell(
//                           onTap: (){
//                             back(context);
//                           },
//                           child: const Icon(Icons.arrow_back_ios, size: 24, color: Colors.black)),
//                       sizedBoxWT10,
//                       Image.asset('assets/images/user 2.png',scale: 2,),
//                       sizedBoxWT10,
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           const Text(
//                             'Muhammed Al Waris P',
//                             style: TextStyle(
//                               fontSize: 18,
//                               fontWeight: FontWeight.bold,
//                               color: Colors.black,
//                             ),
//                           ),
//                           const SizedBox(height: 4),
//                           const Text(
//                             '+0548392361',
//                             style: TextStyle(fontSize: 14, color: Colors.grey),
//                           ),
//                           const SizedBox(height: 8),
//                           Container(
//                             padding:
//                             const EdgeInsets.only(top: 1,bottom: 1,left: 10,right: 10),
//                             decoration: BoxDecoration(
//                               color: blueF3FF,
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                             child: Text(
//                               'Corporate',
//                               style: TextStyle(
//                                 fontSize: 12,
//                                 color: blue3F9D,
//                                 fontWeight: wt500,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//             sizedBoxHT10,
//             // Table Header
//             _buildDataTable(allColumns, allRows),
//           ],
//         ),
//       ),
//     );
//   }
//   List<DataRow> buildDataRows(List<List<String>> rowData) {
//     return rowData.map((row) {
//       return DataRow(
//         cells: row.map((cellData) {
//           return DataCell(
//             Text_Widget(
//               text: cellData,
//               fontSize: font14,
//             ),
//           );
//         }).toList(),
//       );
//     }).toList();
//   }
//
//   List<DataColumn> buildDataColumns(List<String> columnLabels) {
//     return columnLabels.map((label) {
//       return DataColumn(
//         label: Text_Widget(
//           text: label,
//           fontSize: font16,
//           fontweight: wt500,
//           color: whiteFFFF,
//         ),
//       );
//     }).toList();
//   }
//   Widget _buildDataTable(List<String> columns, List<List<String>> rows) {
//     return SingleChildScrollView(
//       scrollDirection: Axis.horizontal,
//       child: DataTable(
//         dividerThickness: 0,
//         border: TableBorder.all(color: whiteF7F7),
//         columns: buildDataColumns(columns),
//         rows: buildDataRows(rows),
//         headingRowColor: MaterialStateProperty.resolveWith((states) => blue8ED0),
//         dataRowColor: MaterialStateProperty.resolveWith((states) => whiteFFFF),
//       ),
//     );
//   }
// }

