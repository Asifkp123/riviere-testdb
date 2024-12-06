import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/calendarWidgets/leftCalendarTextfield_Widget.dart';
import '../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class InventoryStoreOperator extends StatelessWidget {
  InventoryStoreOperator({super.key});

  List<String> generateRoutes() {
    return List.generate(
      55,
          (index) => 'Route-${101 + index}',
    );
  }

  List<String> allColumns = ['Date', 'Time', 'Particulars', 'Loaded','Unloaded','Balance'];
  List<List<String>> allRows = [
    ['30/09/2024', '08:00 AM', 'Route-121', '200','','2420'],
    ['30/09/2024', '05:00 AM', 'Route-121', '','200','5420'],
    ['30/09/2024', '08:10 AM', 'Route-122', '180','','2320'],
    ['30/09/2024', '05:10 AM', 'Route-122', '','180','5320'],
    ['30/09/2024', '08:20 AM', 'Route-123', '150','','2420'],
    ['30/09/2024', '05:15 AM', 'Route-123', '','150','5420'],
    ['30/09/2024', '08:20 AM', 'Route-124', '180','','2320'],
    ['30/09/2024', '05:15 AM', 'Route-124', '','180','5320'],
    ['30/09/2024', '08:20 AM', 'Route-125', '210','','2320'],
    ['30/09/2024', '05:15 AM', 'Route-125', '','150','5320'],
    ['Total', '', '', '920','860','38,600'],
  ];



  List<DataRow> buildDataRows(List<List<String>> rowData) {
    return rowData.map((row) {
      bool isFooterRow = row[0] == 'Total';
      return DataRow(
        color: MaterialStateProperty.resolveWith(
              (states) => isFooterRow ? whiteE6E6 : whiteFFFF,
        ),
        cells: row.map((cellData) {
          return DataCell(
            Text_Widget(
              text: cellData,
              fontSize: font14,
              color: isFooterRow ? black2129 : black2129,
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


  Widget _buildCard(String title, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(8)),
        color: blueEDFF,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text_Widget(text: title, fontSize: font10, fontweight: wt500),
          Text_Widget(text: value, fontSize: font14, fontweight: wt500),
        ],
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
        headingRowColor: WidgetStateProperty.resolveWith((states) => blue8ED0),
        dataRowColor: WidgetStateProperty.resolveWith((states) => whiteFFFF),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF4F4,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: SingleChildScrollView(
          child: Column(
            children: [
              sizedBoxHT10,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: _buildDateField('From Date', true, context),
                  ),
                  sizedBoxWT10,
                  Expanded(
                    child: _buildDateField('To Date', false, context),
                  ),
                ],
              ),
              sizedBoxHT10,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: DropDownButton_Widget(
                      label: 'Filled 5 Gallon Bottle',
                      textColor: black1111,
                      fontSize: font14,
                      fontWeight: FontWeight.w500,
                      items: const [
                        '220 ml x 1 Carton',
                        '330 ml x 24 Pcs',
                        '500 ml x 24 Pcs',
                        '1.5 Ltr x 12 Pcs'
                      ],
                    ),
                  ),
                  sizedBoxWT10,
                  Expanded(
                    child:  Container(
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
                                    width: 0.5, color: Color(0xFF545454)), // grey5454
                              ),
                              focusedBorder: const OutlineInputBorder(
                                borderRadius: BorderRadius.all(Radius.circular(8)),
                                borderSide: BorderSide(
                                    width: 0.5, color: Color(0xFF545454)), // grey5454
                              ),
                              enabledBorder: const OutlineInputBorder(
                                borderRadius: BorderRadius.all(Radius.circular(8)),
                                borderSide: BorderSide(
                                    width: 0.5, color: Color(0xFF545454)), // grey5454
                              ),
                              hintText: "Select Routes",
                              hintStyle: TextStyle(
                                color: grey5454,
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
                            style: TextStyle(fontWeight: wt400, fontSize: 14),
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
                ],
              ),
              sizedBoxHT10,
              Consumer<MainProvider>(builder: (context, filterProvider, child) {
                return Column(
                  children: [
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
                            style: TextStyle(
                                fontSize: font16, fontWeight: FontWeight.w500, color: whiteFFFF),
                          ),
                        ],
                      ),
                    ),
                    sizedBoxHT20,
                    Row(
                      children: [
                        Expanded(
                          child: _buildCard('Opening Balance', '2,152'),
                        ),
                        sizedBoxWT20,
                        Expanded(
                          child: _buildCard('Closing Balance', '2,000'),
                        ),
                      ],
                    ),
                    sizedBoxHT20,
                    _buildDataTable(allColumns, allRows),
                  ],
                );
              }),
            ],
          ),
        ),
      ),
    );
  }




  Widget _buildDateField(String label, bool isFromDate,BuildContext context) {
    return GestureDetector(
      onTap: (){

      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: whiteFFFF,
        ),
        child: LeftCalendarTextFieldWidget(
          label: label,
          iconColor: blue3F9D,
          isFromDate: isFromDate,
        ),
      ),
    );
  }
}