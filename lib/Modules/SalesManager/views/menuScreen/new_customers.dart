import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/dropDownButton_Widget.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Store Manager/widgets/search_DropdownWidgets.dart';

class NewCustomersForSalesManager extends StatelessWidget {
  NewCustomersForSalesManager({super.key});

  List<String> generateRoutes() {
    return List.generate(
      55,
          (index) => 'Route-${101 + index}',
    );
  }

  List<String> allColumns = ['Route', 'Customer', 'Joined Date', 'Sales Executive','Initial Bottles','DSR Bottles','This Week','Last Week','2nd Last Week'];
  List<List<String>> allRows = [
    ['109', 'Muhammed Al Waris', '08/12/2024','Rahman KP', '2','2','2','2','2'],
    ['109', 'Muhammed Al Waris', '08/12/2024','Rahman KP' ,'2','2','2','2','2'],
    ['109', 'Muhammed Al Waris', '08/12/2024','Rahman KP' ,'2','2','2','2','2'],
    ['109', 'Muhammed Al Waris', '08/12/2024','Rahman KP' ,'2','2','2','2','2'],
    ['109', 'Muhammed Al Waris', '08/12/2024','Rahman KP' ,'2','2','2','2','2'],
    ['109', 'Muhammed Al Waris', '08/12/2024','Rahman KP' ,'2','2','2','2','2'],
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(
        title: 'New Customers',
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(child: DropDownButton_Widget(items: ['Sunday','Monday','Tuesday','Wednesday','Thursday','Friday','Saturday'],label: 'Select Week',)),
                sizedBoxWT5,
                Expanded(child: DropDownButton_Widget(items: ['Akbhar','Rahman','Muneer','Rajan',],label: 'Select Sales Executive',)),
              ],
            ),
            sizedBoxHT10,
            Row(
              children: [

                Expanded(
                  child: Container(

                    decoration: BoxDecoration(
                        color: whiteFFFF,
                      borderRadius: BorderRadius.circular(8)
                    ),
                    child: Autocomplete<String>(
                      optionsBuilder: (TextEditingValue textEditingValue) {
                        return generateRoutes()
                            .where((String route) => route
                            .toLowerCase()
                            .contains(textEditingValue.text.toLowerCase()))
                            .toList();
                      },
                      displayStringForOption: (String option) => option,
                      fieldViewBuilder: (BuildContext context,
                          TextEditingController fieldTextEditingController,
                          FocusNode fieldFocusNode,
                          VoidCallback onFieldSubmitted) {
                        return TextField(
                          textAlign: TextAlign.left,
                          focusNode: fieldFocusNode,
                          controller: fieldTextEditingController,
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 12),
                            border: const OutlineInputBorder(
                              borderRadius: BorderRadius.all(Radius.circular(8)),
                              borderSide: BorderSide(
                                  width: 0.5, color: Colors.transparent), // grey5454
                            ),
                            focusedBorder: const OutlineInputBorder(
                              borderRadius: BorderRadius.all(Radius.circular(8)),
                              borderSide: BorderSide(
                                  width: 0.5, color: Colors.transparent), // grey5454
                            ),
                            enabledBorder: const OutlineInputBorder(
                              borderRadius: BorderRadius.all(Radius.circular(8)),
                              borderSide: BorderSide(
                                  width: 0.5, color:Colors.transparent), // grey5454
                            ),
                            hintText: "Select Routes",
                            hintStyle: TextStyle(
                              color: grey9B9B,
                              fontSize: 14,
                              fontFamily: 'Poppins',
                              fontWeight: wt500,
                              height: 0,
                            ),
                            suffixIcon: GestureDetector(
                              onTap: () {
                                fieldFocusNode.requestFocus();
                              },
                              child: const Icon(Icons.keyboard_arrow_down,
                                  color: grey5454),
                            ),
                          ),
                          style: TextStyle(fontWeight: wt400, fontSize: 14,color: grey5454),
                        );
                      },
                      onSelected: (String selection) {
                        print("Selected route: $selection");
                      },
                      optionsViewBuilder: (BuildContext context,
                          AutocompleteOnSelected<String> onSelected,
                          Iterable<String> options) {
                        return Align(
                          alignment: Alignment.topLeft,
                          child: Material(
                            child: Container(
                              width: width - 30,
                              height: 200,
                              color: Colors.white,
                              child: ListView.builder(
                                padding: const EdgeInsets.all(10.0),
                                itemCount: options.length,
                                itemBuilder: (BuildContext context, int index) {
                                  final String option = options.elementAt(index);
                  
                                  return GestureDetector(
                                    onTap: () {
                                      onSelected(option);
                                    },
                                    child: Container(
                                      color: Colors.white,
                                      height: 50,
                                      width: width - 30,
                                      child: Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          Text(option,
                                              style: TextStyle(
                                                  fontWeight: wt500,
                                                  color: grey5454)),
                                          const SizedBox(height: 10),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                sizedBoxWT5,
                const Expanded(child: DropDownButton_Widget(items: ['102','30','20','40','110','30','78'],label: 'Consumption Count',)),
              ],
            ),
            sizedBoxHT10,
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              decoration: BoxDecoration(
                color: blue3F9D,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.search_sharp, color: whiteFFFF),
                  sizedBoxWT5,
                  Text(
                    "Search",
                    style: TextStyle(fontSize: font16, fontWeight: FontWeight.w500, color: whiteFFFF),
                  ),

                ],
              ),
            ),
            sizedBoxHT10,
            _buildDataTable(allColumns, allRows),
          ],
        ),
      ),
    );
  }

  List<DataRow> buildDataRows(List<List<String>> rowData) {
    return rowData.map((row){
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
          fontSize: font16,
          fontweight: wt500,
          color: whiteFFFF,
        ),
      );
    }).toList();
  }

  Widget _buildDataTable(List<String> columns, List<List<String>> rows) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        dividerThickness: 0,
        border: TableBorder.all(color: whiteF7F7),
        columns: buildDataColumns(columns),
        rows: buildDataRows(rows),
        headingRowColor: WidgetStateProperty.resolveWith((states) => blue8ED0),
        dataRowColor: WidgetStateProperty.resolveWith((states) => whiteFFFF),
      ),
    );
  }

}
