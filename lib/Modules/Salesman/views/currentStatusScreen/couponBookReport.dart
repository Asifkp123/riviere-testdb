import 'package:flutter/material.dart';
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
    var width = MediaQuery.of(context).size.width;


    List<String> couponColumns = ['Coupon Books', 'Allocated Coupon Books', 'In Hand'];
    List<List<String>> couponRows = [
      ['Coupon 375 AED', '10:30 AM', '5', ],
      ['Coupon 375 AED', '10:30 AM', '5', ],
      ['Coupon 375 AED', '10:30 AM', '5', ],
      ['Coupon 375 AED', '10:30 AM', '5', ],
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
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
        child: Column(
          children: [
              Row(
                children: [
                  const Expanded(child: DropDownButton_Widget(
                    showPrefixIcon: true,
                      items: ['All','Coupon 1','Coupon 2'],
                    label: 'All',
                  )),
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
            _buildDataTable(couponColumns, couponRows),
          ],
        ),
      ),
    );
  }
  Widget _buildDataTable(List<String> columns, List<List<String>> rows) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        dividerThickness: 0,
        border: TableBorder.all(color: whiteF7F7),
        columns: buildDataColumns(columns),
        rows: buildDataRows(rows),
        headingRowColor: WidgetStateProperty.resolveWith((states) => blueF3FF),
        dataRowColor: WidgetStateProperty.resolveWith((states) => whiteFFFF),
      ),
    );
  }

  List<DataRow> buildDataRows(List<List<String>> rowData) {
    return rowData.map((row) {
      return DataRow(
        cells: row.map((cellData) {
          return DataCell(
            Text_Widget(
              text: cellData,
              fontSize: font14,
            ),
          );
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
