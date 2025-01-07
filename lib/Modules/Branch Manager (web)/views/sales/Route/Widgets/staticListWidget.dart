import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';

Widget buildDataTable(List<String> columns, List<List<String>> rows, BuildContext context) {
  var width = MediaQuery.of(context).size.width;

  double reducedColumnWidth = width * 0.6 / columns.length;

  return DataTable(
    dividerThickness: 0,
    border: TableBorder.all(color: whiteF7F7),
    columns: List.generate(columns.length, (index) {
      return DataColumn(
        label: SizedBox(
          width: reducedColumnWidth, // Set reduced width for each column
          child: Text_Widget(
            text: columns[index],
            fontSize: font14,
          ),
        ),
      );
    }),
    rows: List.generate(rows.length, (index) {
      Color rowColor = index.isEven ? whiteFFFF : whiteF4F4;
      return DataRow(
        color: WidgetStateProperty.resolveWith((states) => rowColor),
        cells: rows[index].map((cellData) {
          return DataCell(
            GestureDetector(
              onTap: () {
                // callNext(const RouteDetailsScreen(), context);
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
  );
}
