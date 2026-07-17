import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';

class CancelledOrderPendingTaskBm extends StatelessWidget {

  List<String> allColumns = [
    'Region',
    'Route',
    'Customer Name',
    'Customer ID',
    'Phone Number',
    'Customer Massage',
    'Date',
    'Time',
    'Forwarded by',
    'Remarks',
    'Called by',
    'Date',
    'Time',
    'Status'
  ];

  List<List<String>> allRows = [
    ['Dubai', '105', 'Aflah Shadil', '10265', '+971 2-8765432', '-----','Rajesh', '10:30 AM', '------', 'B', 'Anees', '30/09/2024','10:30 AM','Pending'],
    ['Dubai', '105', 'Aflah Shadil', '10265', '+971 2-8765432', '-----','Rajesh', '10:30 AM', '------', 'B', 'Anees', '30/09/2024','10:30 AM','Pending'],
    ['Dubai', '105', 'Aflah Shadil', '10265', '+971 2-8765432', '-----','Rajesh', '10:30 AM', '------', 'B', 'Anees', '30/09/2024','10:30 AM','Called'],
    ['Dubai', '105', 'Aflah Shadil', '10265', '+971 2-8765432', '-----','Rajesh', '10:30 AM', '------', 'B', 'Anees', '30/09/2024','10:30 AM','Called'],
    ['Dubai', '105', 'Aflah Shadil', '10265', '+971 2-8765432', '-----','Rajesh', '10:30 AM', '------', 'B', 'Anees', '30/09/2024','10:30 AM','Pending'],
    ['Dubai', '105', 'Aflah Shadil', '10265', '+971 2-8765432', '-----','Rajesh', '10:30 AM', '------', 'B', 'Anees', '30/09/2024','10:30 AM','Called'],
    ['Dubai', '105', 'Aflah Shadil', '10265', '+971 2-8765432', '-----','Rajesh', '10:30 AM', '------', 'B', 'Anees', '30/09/2024','10:30 AM','Called'],
    ['Dubai', '105', 'Aflah Shadil', '10265', '+971 2-8765432', '-----','Rajesh', '10:30 AM', '------', 'B', 'Anees', '30/09/2024','10:30 AM','Pending'],
  ];

  CancelledOrderPendingTaskBm({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 8,horizontal: 16),
                decoration: BoxDecoration(
                    color: blueDAEE,
                    borderRadius: BorderRadius.circular(8)),
                child: Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(text: 'Total',
                        fontSize: 10,
                        color: grey5454,
                        textOverflow: TextOverflow.ellipsis,
                      ),
                      Text_Widget(text: "60",
                        textOverflow: TextOverflow.ellipsis,
                        fontSize: font16,
                        color: blue3F9D,
                        fontweight: wt700,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            sizedBoxWT16,
            Expanded(
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 8,horizontal: 16),
                decoration: BoxDecoration(
                    color: blueDAEE,
                    borderRadius: BorderRadius.circular(8)),
                child: Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(text: 'Pending',
                        fontSize: 10,
                        color: grey5454,
                        textOverflow: TextOverflow.ellipsis,
                      ),
                      Text_Widget(text: "15",
                        textOverflow: TextOverflow.ellipsis,
                        fontSize: font16,
                        color: blue3F9D,
                        fontweight: wt700,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            sizedBoxWT16,
            Expanded(
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 8,horizontal: 16),
                decoration: BoxDecoration(
                    color: blueDAEE,
                    borderRadius: BorderRadius.circular(8)),
                child: Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(text: 'Completed',
                        fontSize: 10,
                        color: grey5454,
                        textOverflow: TextOverflow.ellipsis,
                      ),
                      Text_Widget(text: "45",
                        textOverflow: TextOverflow.ellipsis,
                        fontSize: font16,
                        color: blue3F9D,
                        fontweight: wt700,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            sizedBoxWT16,

            ElevatedButton(
              onPressed: (){},
              style: ElevatedButton.styleFrom(
                backgroundColor: blue3F9D,
                fixedSize: Size(200,57),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/web/icons/downloadicon.png',
                    width: 24.0,
                    height: 24.0,
                  ),
                  sizedBoxWT8,
                  Text_Widget(text: 'Download', fontSize: font16,
                    fontweight: wt500,color: whiteFFFF,),
                ],
              ),
            )
          ],
        ),

        Padding(
          padding: const EdgeInsets.only(top: 16),
          child: _buildDataTable(allColumns, allRows,context),
        ),
        // Pagination
        Padding(
          padding: const EdgeInsets.all(16),
          child: _buildPagination(),
        ),
      ],
    );
  }

  Widget _buildDataTable(
      List<String> columns, List<List<String>> rows, BuildContext context) {
    final double tableWidth = MediaQuery.of(context).size.width*2;

    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints: BoxConstraints(minWidth: tableWidth),
          child: Theme(
            data: Theme.of(context).copyWith(
              dataTableTheme: DataTableThemeData(
                headingTextStyle: GoogleFonts.poppins(textStyle: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: black0000,
                ),),
                dataTextStyle: const TextStyle(fontSize: 14),
                horizontalMargin: 12,
                columnSpacing: 20,
                dividerThickness: 0.5,
                headingRowColor: MaterialStateProperty.all(blueF3FF),
              ),
            ),
            child: DataTable(
              border: TableBorder.all(
                color: Colors.white,
                width: 1.5,
              ),
              decoration: const BoxDecoration(
                color: Colors.white,
              ),
              columns: [
                const DataColumn(
                  label: Text(
                    'SL',
                    style: TextStyle(
                        color: black0000,
                        fontSize: 12 ,
                        fontWeight: FontWeight.w500),
                  ),
                ),
                ...columns.map((column) {
                  Widget label;
                  if (column == 'Joined Date' ||
                      column == 'Initial Bottles' ||
                      column == 'DSR Bottles') {
                    label = Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                            column,
                            style: GoogleFonts.poppins(textStyle: TextStyle(
                                color: black0000,
                                fontSize: 12,
                                fontWeight: FontWeight.w500),)
                        ),
                        Image.asset(
                          'assets/icons/sortIcon.png',
                          height: 16,
                          width: 16,
                        ),
                      ],
                    );
                  } else {
                    label = Text(
                      column,
                      style: const TextStyle(
                          color: black0000,
                          fontSize: 12,
                          fontWeight: FontWeight.w500),
                    );
                  }
                  return DataColumn(label: label);
                }),
              ],
              rows: List.generate(
                rows.length,
                    (index) {
                  return DataRow(
                    color: MaterialStateProperty.all(
                      index.isEven ? Colors.white : whiteF5F5,
                    ),
                    cells: [
                      DataCell(Text(
                          '${index + 1}',
                          style:  GoogleFonts.poppins(textStyle:TextStyle(
                              color: Color(0xFF545454),
                              fontSize: 12,
                              fontWeight: FontWeight.w600),)
                      )),
                      ...rows[index].asMap().entries.map((entry) {
                        int colIndex = entry.key;
                        String cell = entry.value;

                        // Conditional rendering for "Edit" and "Status" columns
                        if (columns[colIndex] == "Edit") {
                          return DataCell(
                            Center(
                              child: InkWell(
                                onTap: () {
                                  // Add your edit logic here
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal:20, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: blue8ED0,
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  child: Text_Widget(
                                    text: 'Edit',
                                    fontSize: font12,
                                    fontweight: wt600,
                                    color: whiteFFFF,
                                  ),
                                ),
                              ),
                            ),
                          );
                        } else if (columns[colIndex] == "Status") {
                          Color containerColor;
                          String statusText = cell;
                          Color textColor = black0000;

                          if (statusText == "Pending") {
                            containerColor = blueECFF;
                            textColor = black1111;
                          } else if (statusText == "Called") {
                            containerColor = greenFFC7;
                          } else {
                            containerColor = Colors.grey;
                          }

                          return DataCell(
                            Center(
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
                                decoration: BoxDecoration(
                                  color: containerColor,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text_Widget(
                                  text: statusText,
                                  fontSize: font12,
                                  fontweight: wt600,
                                  color: textColor,
                                ),
                              ),
                            ),
                          );
                        } else {
                          return DataCell(Text(
                              cell,
                              style: GoogleFonts.poppins(textStyle:TextStyle(
                                  color: Color(0xFF545454),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600), )
                          ));
                        }
                      }),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }


  Widget _buildPagination() {
    return Container(
      decoration: const BoxDecoration(
        color: whiteFFFF,
        boxShadow: [
          BoxShadow(
            color: Color(0x1F000000),
            offset: Offset(0, -1),
            blurRadius: 16.6,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            icon: const Icon(Icons.chevron_left),
            onPressed: () {},
            color: Colors.grey,
          ),
          for (int i = 1; i <= 5; i++)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: TextButton(
                onPressed: () {},
                child: Text(
                  '$i',
                  style: TextStyle(
                    color: i == 1 ? const Color(0xFF3F9DE0) : Colors.grey,
                  ),
                ),
              ),
            ),
          const Text('...', style: TextStyle(color: Colors.grey)),
          TextButton(
            onPressed: () {},
            child: const Text('35', style: TextStyle(color: Colors.grey)),
          ),
          IconButton(
            icon: const Icon(Icons.chevron_right),
            onPressed: () {},
            color: Colors.grey,
          ),
        ],
      ),
    );
  }
}
