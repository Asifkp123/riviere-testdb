import 'dart:math';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Cashier/Controllers/casher_controller.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';

// class CouponDetailsForCashier extends StatelessWidget {
//   const CouponDetailsForCashier({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: whiteFFFF,
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//         child: Column(
//           children: [
//             Row(
//               children: [
//                 InkWell(
//                   onTap: () {
//                     back(context);
//                   },
//                   child: const Icon(Icons.arrow_back_ios_new, size: 18),
//                 ),
//                 sizedBoxWT5,
//                 Text_Widget(
//                   text: 'Coupon Details',
//                   fontSize: 18,
//                   fontweight: wt500,
//                   color: black1111,
//                 ),
//                 const Spacer(),
//                 Container(
//                   padding: const EdgeInsets.only(top: 10, bottom: 10, left: 20, right: 11),
//                   decoration: BoxDecoration(
//                     color: whiteFFFF,
//                     borderRadius: BorderRadius.circular(30),
//                     border: Border.all(
//                       color: grey9B9B,
//                       width: 1,
//                     ),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.1),
//                         offset: const Offset(0, 4),
//                         blurRadius: 8,
//                         spreadRadius: -2,
//                       ),
//                     ],
//                   ),
//                   child: Row(
//                     children: [
//                       Consumer<CashierControllers>(
//                         builder: (context, dateProvider, child) {
//                           return InkWell(
//                             onTap: () async {
//
//                               DateTime? pickedDate = await showDatePicker(
//                                 context: context,
//                                 initialDate: DateTime.now(),
//                                 firstDate: DateTime(2000),
//                                 lastDate: DateTime(2101),
//                               );
//                               if (pickedDate != null) {
//                                 String formattedDate = "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
//                                 dateProvider.selectDate(formattedDate);
//                               }
//                             },
//                             child: Text(
//                               dateProvider.selectedDate.isEmpty
//                                   ? 'Select Date'
//                                   : dateProvider.selectedDate,
//                               style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w400, color: Colors.black),
//                             ),
//                           );
//                         },
//                       ),
//
//                       sizedBoxWT5,
//                       Container(
//                         color: grey9B9B,
//                         width: 1,
//                         height: 20,
//                       ),
//                       sizedBoxWT5,
//                       const Icon(Icons.calendar_month),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//             sizedBoxHT20,
//             Row(
//               children: [
//                 Text_Widget(text: 'Rahman Khan', fontSize: 16,fontweight: wt500,),
//                 Text_Widget(text: 'Salesman', fontSize: 16,fontweight: wt400,color: grey5454,),
//                 Text_Widget(text: 'Emp ID : 524158', fontSize: 16,fontweight: wt400,color: grey5454,),
//                 const CircleAvatar(
//                   radius: 15,
//                   backgroundColor: greyEBEB,
//                   child: Icon(Icons.keyboard_arrow_up_rounded),
//                 )
//
//               ],
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }

// class CouponDetailsForCashier extends StatelessWidget {
//   CouponDetailsForCashier({super.key});
//
//   List<String> couponColumns1 = ['Collected Coupons', 'Total'];
//   List<List<dynamic>> couponRows1 = [
//     [ ['C31001', 'C31001', 'C31001','C31001','C31001','C31001','C31001','C31001','C31001','C31001','C31001','C31001','C31001','C31001','C31001','C31001'], '100'],
//   ];
//
//   List<String> couponColumns = ['Coupon Books', 'Sold Coupon Books', 'In Hand'];
//   List<List<dynamic>> couponRows = [
//     ['Coupon 375 AED', ['A10001', 'A10001', 'A10001','A10001','A10001','A10001'], '6'],
//     ['Coupon 320 AED', ['A10001', 'A10001','A10001','A10001','A10001','A10001','A10001'], '7'],
//     ['Coupon 160 AED', ['A10001', 'A10001', 'A10001', 'A10001'], '4'],
//     ['Coupon 65 AED', ['A10001', 'A10001', 'A10001','A10001','A10001','A10001',], '6'],
//     ['Total Coupons', '', '23'],
//   ];
//
//   List<String> couponColumns2 = ['Coupon Books', 'Collected Coupons', 'Collected'];
//   List<List<dynamic>> couponRows2 = [
//     ['Coupon 375 AED', ['C31001 - 3', 'C31002 - 10', 'C31003 - 4'], '17'],
//     ['Coupon 320 AED', ['A1001 - 5', 'B2002 - 1'], '6'],
//     ['Coupon 160 AED', ['E5005 - 10', 'F6006 - 8', 'G7007 - 8', 'G7007 - 4'], '26'],
//     ['Coupon 65 AED', ['I9009 - 4', 'J1010 - 10'], '14'],
//     ['Total Coupons', '', '48'],
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: whiteFFFF,
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Header Row
//             _buildHeader(context),
//
//             sizedBoxHT20,
//
//             // User Info Row
//             _buildUserInfoRow(),
//
//             const Divider(color: grey9B9B, indent: 0, endIndent: 5),
//
//             sizedBoxHT20,
//
//             // Coupon Grid
//             sizedBoxHT10,
//             Expanded(
//               child: SingleChildScrollView(
//                 child: Column(
//                   children: [
//                     _buildDataTable(couponColumns1, couponRows1, true),
//                     sizedBoxHT20,
//                     _buildDataTable(couponColumns, couponRows, false),
//                     sizedBoxHT20,
//                     _buildDataTable(couponColumns2, couponRows2, false),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildHeader(BuildContext context) {
//     return Row(
//       children: [
//         InkWell(
//           onTap: () => back(context),
//           child: const Icon(Icons.arrow_back_ios_new, size: 18),
//         ),
//         sizedBoxWT5,
//         Text_Widget(
//           text: 'Coupon Details',
//           fontSize: 18,
//           fontweight: wt500,
//           color: black1111,
//         ),
//         const Spacer(),
//         _buildDatePicker(),
//       ],
//     );
//   }
//
//   Widget _buildDatePicker() {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//       decoration: BoxDecoration(
//         color: whiteFFFF,
//         borderRadius: BorderRadius.circular(30),
//         border: Border.all(color: grey9B9B),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.1),
//             offset: const Offset(0, 4),
//             blurRadius: 8,
//             spreadRadius: -2,
//           ),
//         ],
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Consumer<CashierControllers>(builder: (context, dateProvider, child) {
//             return InkWell(
//               onTap: () async {
//                 DateTime? pickedDate = await showDatePicker(
//                   context: context,
//                   initialDate: DateTime.now(),
//                   firstDate: DateTime(2000),
//                   lastDate: DateTime(2101),
//                 );
//                 if (pickedDate != null) {
//                   String formattedDate =
//                       "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
//                   dateProvider.selectDate(formattedDate);
//                 }
//               },
//               child: Text(
//                 dateProvider.selectedDate.isEmpty
//                     ? 'Select Date'
//                     : dateProvider.selectedDate,
//                 style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
//               ),
//             );
//           }),
//           sizedBoxWT5,
//           Container(color: grey9B9B, width: 1, height: 20),
//           sizedBoxWT5,
//           const Icon(Icons.calendar_month),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildUserInfoRow() {
//     return Row(
//       children: [
//         Expanded(
//           flex: 3,
//           child: Text_Widget(text: 'Rahman Khan', fontSize: 16, fontweight: wt500),
//         ),
//         Expanded(
//           flex: 1,
//           child: Text_Widget(
//             text: 'Salesman',
//             fontSize: 16,
//             fontweight: wt400,
//             color: grey5454,
//           ),
//         ),
//         Expanded(
//           flex: 1,
//           child: Text_Widget(
//             text: 'Emp ID: 524158',
//             fontSize: 16,
//             fontweight: wt400,
//             color: grey5454,
//           ),
//         ),
//         Expanded(
//           flex: 1,
//           child: Align(
//             alignment: Alignment.centerRight,
//             child: Container(
//               decoration: const BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: greyEBEB,
//               ),
//               padding: const EdgeInsets.all(8),
//               child: const Icon(
//                 Icons.keyboard_arrow_up_rounded,
//                 size: 20,
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildDataTable(List<String> columns, List<List<dynamic>> rows, bool isCouponRow2) {
//     return Container(
//       decoration: BoxDecoration(
//         border: Border.all(
//           color: const Color(0xFFDADADA),
//           width: 0.5,
//         ),
//       ),
//       child: Table(
//         columnWidths: {
//           0: const FlexColumnWidth(4), // Expands the first column
//           1: const FlexColumnWidth(1), // Keeps the last column smaller
//         },
//         border: TableBorder(
//           verticalInside: BorderSide(
//             color: const Color(0xFFDADADA),
//             width: 0.5,
//           ),
//         ),
//         children: [
//           // Header Row
//           TableRow(
//             decoration: BoxDecoration(
//               color:blueF3FF,
//             ),
//             children: columns.map((column) {
//               return _buildTableCell(column, font14, wt500, black1111);
//             }).toList(),
//           ),
//           // Data Rows
//           ...rows.map((row) {
//             return TableRow(
//               decoration: BoxDecoration(
//                 border: Border(
//                   top: BorderSide(
//                     color: const Color(0xFFDADADA),
//                     width: 0.5,
//                   ),
//                 ),
//               ),
//               children: row.map((cell) {
//                 return _buildTableCellContent(cell, isCouponRow2);
//               }).toList(),
//             );
//           }).toList(),
//         ],
//       ),
//     );
//   }
//
//
//   Widget _buildTableCell(String text, double fontSize, FontWeight fontWeight, Color color) {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
//       child: Text_Widget(
//         text: text,
//         fontSize: fontSize,
//         fontweight: fontWeight,
//         color: color,
//       ),
//     );
//   }
//
//   Widget _buildTableCellContent(dynamic cell, bool isCouponRow2) {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
//       child: cell is List
//
//           ? SingleChildScrollView(
//         scrollDirection: Axis.horizontal,
//         child: Row(
//           children: (cell as List<String>).map((code) {
//             return Padding(
//               padding: const EdgeInsets.only(left: 5),
//               child: Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                 decoration: BoxDecoration(
//                   color: isCouponRow2
//                       ? const Color(0xFFFFE2E0)
//                       : const Color(0xFFD7F4DE),
//                   borderRadius: BorderRadius.circular(2),
//                 ),
//                 child: Text_Widget(
//                   text: code,
//                   fontSize: font12,
//                   fontweight: wt500,
//                   color: black1111,
//                 ),
//               ),
//             );
//           }).toList(),
//         ),
//       )
//           : Text_Widget(
//         text: cell.toString(),
//         fontSize: font14,
//         fontweight: wt500,
//         color: black1111,
//       ),
//     );
//   }
//
// }

class CouponDetailsForCashier extends StatelessWidget {
  const CouponDetailsForCashier({super.key});

  // Move data to a separate model class or provider
  static const _couponData = CouponData();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            _Header(),
            SizedBox(height: 20),
            _UserInfo(),
            Divider(color: Colors.grey),
            SizedBox(height: 20),
            Expanded(child: _CouponTables()),
          ],
        ),
      ),
    );
  }
}

// Separate data class
class CouponData {
  const CouponData();

  final List<String> collectedColumns = const ['Collected Coupons', 'Total'];
  final List<List<dynamic>> collectedRows = const [
    [
      ['C31001', 'C31001', 'C31001', 'C31001', 'C31001', 'C31001', 'C31001',
        'C31001', 'C31001', 'C31001', 'C31001', 'C31001', 'C31001', 'C31001',
        'C31001', 'C31001'],
      '100'
    ],
  ];

  final List<String> bookColumns = const ['Coupon Books', 'Sold Coupon Books', 'In Hand'];
  final List<List<dynamic>> bookRows = const [
    ['Coupon 375 AED', ['A10001', 'A10001', 'A10001', 'A10001', 'A10001', 'A10001'], '6'],
    ['Coupon 320 AED', ['A10001', 'A10001', 'A10001', 'A10001', 'A10001', 'A10001', 'A10001'], '7'],
    ['Coupon 160 AED', ['A10001', 'A10001', 'A10001', 'A10001'], '4'],
    ['Coupon 65 AED', ['A10001', 'A10001', 'A10001', 'A10001', 'A10001', 'A10001'], '6'],
    ['Total Coupons', '', '23'],
  ];

  final List<String> collectedDetailsColumns = const ['Coupon Books', 'Collected Coupons', 'Collected'];
  final List<List<dynamic>> collectedDetailsRows = const [
    ['Coupon 375 AED', ['C31001 - 3', 'C31002 - 10', 'C31003 - 4'], '17'],
    ['Coupon 320 AED', ['A1001 - 5', 'B2002 - 1'], '6'],
    ['Coupon 160 AED', ['E5005 - 10', 'F6006 - 8', 'G7007 - 8', 'G7007 - 4'], '26'],
    ['Coupon 65 AED', ['I9009 - 4', 'J1010 - 10'], '14'],
    ['Total Coupons', '', '48'],
  ];
}

// Split into smaller widget components
class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        const SizedBox(width: 5),
        const Text('Coupon Details',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
        const Spacer(),
        const _DatePicker(),
      ],
    );
  }
}

class _DatePicker extends StatelessWidget {
  const _DatePicker();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.grey),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            offset: const Offset(0, 4),
            blurRadius: 8,
            spreadRadius: -2,
          ),
        ],
      ),
      child: Consumer<CashierControllers>(
        builder: (context, dateProvider, _) => Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            GestureDetector(
              onTap: () => _showDatePicker(context, dateProvider),
              child: Text(
                dateProvider.selectedDate.isEmpty
                    ? 'Select Date'
                    : dateProvider.selectedDate,
                style: const TextStyle(fontSize: 14),
              ),
            ),
            const SizedBox(width: 5),
            Container(color: Colors.grey, width: 1, height: 20),
            const SizedBox(width: 5),
            const Icon(Icons.calendar_month),
          ],
        ),
      ),
    );
  }

  Future<void> _showDatePicker(BuildContext context, CashierControllers dateProvider) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      final formattedDate = "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
      dateProvider.selectDate(formattedDate);
    }
  }
}

class _UserInfo extends StatelessWidget {
  const _UserInfo();

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(
          flex: 3,
          child: Text('Rahman Khan',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
        ),
        Expanded(
          flex: 1,
          child: Text('Salesman',
              style: TextStyle(fontSize: 16, color: Colors.grey)),
        ),
        Expanded(
          flex: 1,
          child: Text('Emp ID: 524158',
              style: TextStyle(fontSize: 16, color: Colors.grey)),
        ),
        Expanded(
          flex: 1,
          child: _ExpandButton(),
        ),
      ],
    );
  }
}

class _ExpandButton extends StatelessWidget {
  const _ExpandButton();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Color(0xFFEBEBEB),
        ),
        padding: const EdgeInsets.all(8),
        child: const Icon(Icons.keyboard_arrow_up_rounded, size: 20),
      ),
    );
  }
}

class _CouponTables extends StatelessWidget {
  const _CouponTables();

  @override
  Widget build(BuildContext context) {
    const _couponData = CouponData();
    return SingleChildScrollView(
      child: Column(
        children: [
          _CouponTable(
            columns: _couponData.collectedColumns,
            rows: _couponData.collectedRows,
            isCouponRow2: true,
          ),
          const SizedBox(height: 20),
          _CouponTable(
            columns: _couponData.bookColumns,
            rows: _couponData.bookRows,
            isCouponRow2: false,
          ),
          const SizedBox(height: 20),
          _CouponTable(
            columns: _couponData.collectedDetailsColumns,
            rows: _couponData.collectedDetailsRows,
            isCouponRow2: false,
          ),
        ],
      ),
    );
  }
}

class _CouponTable extends StatelessWidget {
  const _CouponTable({
    required this.columns,
    required this.rows,
    required this.isCouponRow2,
  });

  final List<String> columns;
  final List<List<dynamic>> rows;
  final bool isCouponRow2;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: const Color(0xFFDADADA),
          width: 0.5,
        ),
      ),
      child: Table(
        columnWidths: const {
          0: FlexColumnWidth(4),
          1: FlexColumnWidth(1),
        },
        border: const TableBorder(
          verticalInside: BorderSide(
            color: Color(0xFFDADADA),
            width: 0.5,
          ),
        ),
        children: [
          TableRow(
            decoration: const BoxDecoration(color: Color(0xFFF3F3FF)),
            children: columns.map((column) => _TableCell(text: column)).toList(),
          ),
          ...rows.map((row) => _TableDataRow(row: row, isCouponRow2: isCouponRow2)),
        ],
      ),
    );
  }
}

class _TableCell extends StatelessWidget {
  const _TableCell({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class _TableDataRow extends TableRow {
  _TableDataRow({
    required List<dynamic> row,
    required bool isCouponRow2,
  }) : super(
    decoration: const BoxDecoration(
      border: Border(
        top: BorderSide(color: Color(0xFFDADADA), width: 0.5),
      ),
    ),
    children: row.map((cell) => _TableDataCell(
      cell: cell,
      isCouponRow2: isCouponRow2,
    )).toList(),
  );
}

class _TableDataCell extends StatelessWidget {
  const _TableDataCell({
    required this.cell,
    required this.isCouponRow2,
  });

  final dynamic cell;
  final bool isCouponRow2;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
      child: cell is List ? _CouponList(
        codes: cell as List<String>,
        isCouponRow2: isCouponRow2,
      ) : Text(
        cell.toString(),
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class _CouponList extends StatelessWidget {
  const _CouponList({
    required this.codes,
    required this.isCouponRow2,
  });

  final List<String> codes;
  final bool isCouponRow2;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: codes.map((code) => Padding(
          padding: const EdgeInsets.only(left: 5),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: isCouponRow2
                  ? const Color(0xFFFFE2E0)
                  : const Color(0xFFD7F4DE),
              borderRadius: BorderRadius.circular(2),
            ),
            child: Text(
              code,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        )).toList(),
      ),
    );
  }
}