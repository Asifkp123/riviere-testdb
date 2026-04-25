import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
class ComplaintsReportBm extends StatelessWidget {
  ComplaintsReportBm({super.key});
  List<String> allColumns = [
    'Region',
    'Route',
    'Customer Type',
    'Customer Name ',
    'Customer ID',
    'Mobile Number',
    'Ticket Raised Date',
    'Complained Category',
    'Complained',
    'Status',




  ];

  List<List<String>> allRows = [
    ['Dubai ', '62', 'Residence Customer','Zayd Al Fadl', 'j548264', '+971 2-8765432','08/12/2024','Service','Damaged Bottle', 'Resolved',],
    ['Abud Abi', '40',   'Residence Customer','Omar Zaki', 'j548264', '+971 2-8765432', '08/12/2024','Leaking','Damaged Bottle','Resolved',],
    ['Sharjah ', '40', 'Residence Customer',  'Ali Hasan', 'j548264', '+971 2-8765432', '08/12/2024','quality','Damaged Bottle', 'Resolved',],
    ['Al Ain', '40',  'Residence Customer', 'Ibrahim Noor', 'j548264', '+971 2-8765432', '08/12/2024','Service','Damaged Bottle', 'Resolved', ],
    ['Ajman', '40',   'Residence Customer','Yusuf', 'j548264',  '+971 2-8765432','08/12/2024','Service','Damaged Bottle', 'Resolved', ],
    ['Ajman', '222',  'Residence Customer', 'Salim Al Farooq', 'j548264', '+971 2-8765432', '08/12/2024','Service','Rahman KP', 'Resolved',],
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteFFFF,
      body:
      SingleChildScrollView(
        child: Column(
          children: [
            Container(
              // margin:EdgeInsets.symmetric(horizontal: 30,vertical: 10),
              // padding:   EdgeInsets.all(16),
              // decoration: BoxDecoration(
              //     color: whiteFFFF,
              //     borderRadius: BorderRadius.circular(12),
              //     border: Border.all(color: whiteEBEB)),
              child: Column(
                children: [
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
              ),
            ),
          ],
        ),
      )
      ,

    );
  }
  Widget _buildDataTable(
      List<String> columns, List<List<String>> rows, BuildContext context) {
    final double tableWidth = MediaQuery.of(context).size.width;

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
                  fontSize: 16,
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
                DataColumn(
                  label: Text_Widget(text:
                  'SL',
                    fontSize: font14 ,
                    fontweight: wt600,
                  ),
                ),
                ...columns.map((column) {
                  Widget label;
                  if (column == '5 Gallon Water' ||
                      column == 'Mini Dispenser' ||
                      column == 'Customer Status') {
                    label = Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                            column,
                            style: GoogleFonts.poppins(textStyle: TextStyle(
                                color: black0000,
                                fontSize: font14,
                                fontWeight: wt600),)
                        ),
                        sizedBoxWT10,
                        Icon(Icons.filter_list,  color: black0000,size: 20,)
                        // Image.asset(
                        //   'assets/icons/sortIcon.png',
                        //   height: 16,
                        //   width: 16,
                        // ),
                      ],
                    );
                  } else {
                    label =
                        Text_Widget(text: column, fontSize: font14,fontweight: wt600,);

                  }
                  return DataColumn(label: label);
                }),
              ],
              rows: List.generate(
                rows.length,
                    (index) {
                  return DataRow(
                    color: MaterialStateProperty.all(whiteFFFF),
                    cells: [
                      DataCell(Text(
                          '${index + 1}',
                          style:  GoogleFonts.poppins(textStyle:TextStyle(
                              color: Color(0xFF545454),
                              fontSize: 16,
                              fontWeight: FontWeight.w500),)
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
                        }  else if (columns[colIndex] == "Status") {
                          Color containerColor;
                          String statusText = cell;
                          Color textColor = black0000;

                          if (statusText == "Resolved") {
                            containerColor = greenF5E9;
                            textColor = greenA140;
                          } else{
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
                                  fontSize: font16,
                                  fontweight: wt500,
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
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500), )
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
