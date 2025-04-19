
import 'package:flutter/material.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/views/Routes/homeScreen/route_details_screen.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';

Widget statisticsViewScreen(BuildContext context ,String addedById,String addedByName,String addedByPhone,String addedRegion){
  List<String> allColumns = ['Route', 'Monday', 'Tuesday', 'Wednesday','Thursday','Friday','Saturday','Sunday'];
  List<List<String>> allRows = [
    ['01', '125','89', '90','80','90','80','89'],
    ['02', '60', '50', '20','50','80','90','89'],
    ['03', '40', '60', '85','50','40','80','89'],
    ['04', '89', '89', '89','89','89','89','89'],
    ['05', '89', '89', '89','89','89','89','89'],
    ['06', '89', '89', '89','89','89','89','89'],
    ['07', '89', '89', '89','89','89','89','89'],
    ['08', '89', '89', '89','89','89','89','89'],
    ['09', '89', '89', '89','89','89','89','89'],
    ['10', '89', '89', '89','89','89','89','89'],
    ['11', '89', '89', '89','89','89','89','89'],
    ['12', '89', '89', '89','89','89','89','89'],
  ];

  return SingleChildScrollView(
    child: Column(
      children: [
        _buildDataTable(allColumns, allRows,context),
      ],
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
            fontweight: wt400,
            color: black2129,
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
        fontweight: wt600,
        color: whiteFFFF,
      ),
    );
  }).toList();
}
Widget _buildDataTable(List<String> columns, List<List<String>> rows,BuildContext context) {
  return SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    child: DataTable(
      dividerThickness: 0,
      border: TableBorder.all(color: whiteF7F7),
      columns: buildDataColumns(columns),
      rows: List.generate(rows.length, (index) {
        Color rowColor = index.isEven ? whiteFFFF : whiteF4F4;
        return DataRow(
          color: WidgetStateProperty.resolveWith((states) => rowColor),
          cells: rows[index].map((cellData) {
            return DataCell(
              GestureDetector(
                onTap: (){

                  callNext( RouteDetailsScreen(addedById: '', addedByName: '', addedByPhone: '',addedRegion: '',routeNumber: '',), context);
                },
                child: Text_Widget(
                  text: cellData,
                  fontSize: font14,
                ),
              ),
            );
          }).toList(),
        );
      }),
      headingRowColor: WidgetStateProperty.resolveWith((states) => blue8ED0),
    ),
  );
}
