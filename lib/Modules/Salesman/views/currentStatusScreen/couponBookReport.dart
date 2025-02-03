import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/textWidget/dropDownButton_Widget.dart';

import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
class CouponBookReport extends StatelessWidget {
  const CouponBookReport({super.key});

  @override
  Widget build(BuildContext context) {

    var height = MediaQuery.of(context).size.height;



    List<String> couponColumns = ['Coupon Books', 'In Hand Coupon Books ', 'In Hand'];
    List<List<dynamic>> couponRows = [
      ['Coupon 375 AED', ['c32001', 'c34002', 'c32003'], '5'],
      ['Coupon 320 AED', ['c32001', 'c34002'], '3'],
      ['Coupon 160 AED', ['c32001', 'c34002', 'c32003','c32004'], '8'],
      ['Coupon 65 AED', ['c32001', 'c34002', 'c32003'], '2'],
      ['Total Coupons','', '13'],
    ];

    List<String> couponColumns2 = ['Coupon Books', 'Collected Coupons ', 'Collected'];
    List<List<dynamic>> couponRows2 = [
      ['Coupon 375 AED', ['C31001 - 3', 'C31002 - 10', 'C31003 - 4'], '17'],
      ['Coupon 320 AED', ['A1001 - 5', 'B2002 - 1'], '6'],
      ['Coupon 160 AED', ['E5005 - 10', 'F6006 - 8', 'G7007 - 8','G7007 - 4'], '26'],
      ['Coupon 65 AED', ['I9009 - 4', 'J1010 - 10',], '14'],
      ['Total Coupons','', '48'],
    ];

    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(
        title: 'Coupon Book Report',
        fontSize: font15,
        fontWeight: wt600,
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6,vertical: 10),
          child: Column(
            children: [
                Row(
                  children: [
                    DropDownButton_Widget(
                                          showPrefixIcon: true,
                    items: ['Coupon 375 AED','Coupon 320 AED','Coupon 160 AED','Coupon 65 AED',],
                                        ),
                    sizedBoxWT10,
                    Expanded(child: Consumer<MainProvider>(
                      builder: (context,value,child) {
                        return GestureDetector(
                          onTap: (){
                            value.pickDate(context, true);
                          },
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(14)
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(text:  value.fromDateCustomer != null
                                    ? "${value.fromDateCustomer!.day}/${value.fromDateCustomer!.month}/${value.fromDateCustomer!.year}"
                                    : 'From Date', fontSize: 14,fontweight: wt400,color: grey5454,),
                                const Icon(Icons.calendar_month_outlined,),
                              ],
                            ),
                          ),
                        );
                      }
                    )),
                  ],
                ),
              sizedBoxHT10,
              _buildDataTable(couponColumns, couponRows,false),
              sizedBoxHT20,
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                  child: buildCouponTable()),
            ],
          ),
        ),
      ),
    );
  }
  Widget _buildDataTable(List<String> columns, List<List<dynamic>> rows, bool isCouponRow2) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        dividerThickness: 0.2,
        border: const TableBorder(
          top: BorderSide.none,
          bottom: BorderSide.none,
          left: BorderSide(
            color: Color(0xffDADADA),
            width: 0.5,
            style: BorderStyle.solid,
          ),
          right: BorderSide(
            color: Color(0xffDADADA),
            width: 0.5,
            style: BorderStyle.solid,
          ),
          horizontalInside: BorderSide.none,
          verticalInside: BorderSide(
            color: Color(0xffDADADA),
            width: 0.5,
            style: BorderStyle.solid,
          ),
        ),
        columns: buildDataColumns(columns),
        rows: buildDataRows(rows, isCouponRow2),
        headingRowColor: WidgetStateProperty.resolveWith((states) => blueF3FF),
        dataRowColor: WidgetStateProperty.resolveWith((states) => whiteFFFF),
      ),
    );
  }



  List<DataRow> buildDataRows(List<List<dynamic>> rowData, bool isCouponRow2) {
    return rowData.map((row) {
      return DataRow(
        cells: row.map((cellData) {

          if (cellData is List) {

            return DataCell(
              Row(
                children: (cellData as List<String>).map((couponCode) {
                  return Container(
                    margin: const EdgeInsets.only(right: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: isCouponRow2 ? const Color(0xFFFFE2E0) : const Color(0xFFD7F4DE),
                      borderRadius: BorderRadius.circular(2),
                    ),
                    child: Text_Widget(
                      text: couponCode,
                      fontSize: font12,
                      fontweight: wt500,
                      color: black1111,
                    ),
                  );
                }).toList(),
              ),
            );
          } else {

            return DataCell(
              Text_Widget(
                text: cellData.toString(),
                fontSize: font12,
                fontweight: wt500,
                color: black1111,
              ),
            );
          }
        }).toList(),
      );
    }).toList();
  }




  List<DataColumn> buildDataColumns(List<String> columnLabels) {
    return columnLabels.map((label) {
      return DataColumn(
        label: Text_Widget(
          text: label,
          fontSize: font14,
          fontweight: wt500,
          color: black1111,
        ),
      );
    }).toList();
  }

}

DataTable buildCouponTable() {
  final border = BorderSide(
    color: Colors.grey,
    width: 0.12,
  );

  return DataTable(
    headingRowColor: MaterialStateProperty.all(Color(0xffDBF3FF)),
    border: TableBorder(
      top: BorderSide.none,
      right: BorderSide.none,
      left: BorderSide.none,
      bottom: border,
      verticalInside: border,
    ),
    dividerThickness: 0.12,
    columnSpacing: 0,
    horizontalMargin: 1,
    columns: [
      DataColumn(
        label: Padding(
          padding: EdgeInsets.only(left: 10),
          child: Text(
            'Collected Coupons',
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w500,
              fontSize: 14,
            ),
          ),
        ),
      ),
      DataColumn(
        label: Container(
          padding: EdgeInsets.symmetric(horizontal: 14),
          width: 100,
          child: Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: EdgeInsets.only(right: 16),
              child: Text(
                'Total',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ),
      ),
    ],
    rows: [
      DataRow(
        cells: [
          DataCell(
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8,horizontal: 8),
                child: Row(
                  children: List.generate(
                    16,
                        (index) => Container(
                      width: 65,
                      height: 35,
                      margin: const EdgeInsets.only(right: 8),
                      decoration: BoxDecoration(
                        color: Color(0xffFFE2E0),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Center(
                        child: Text_Widget(
                          color: Colors.black,
                          fontSize: 12,
                          fontweight: wt500,
                          text: 'C31001',
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          DataCell(
            Container(
              padding: EdgeInsets.symmetric(horizontal: 14),
              width: 150,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.only(right: 16),
                  child: Text(
                    '100',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ],
  );
}
