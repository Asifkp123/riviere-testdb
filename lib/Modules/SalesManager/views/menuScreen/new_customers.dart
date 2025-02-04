import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/dropDownButton_Widget.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

// ignore: must_be_immutable
class NewCustomersForSalesManager extends StatelessWidget {
  NewCustomersForSalesManager({super.key});

  List<String> generateRoutes() {
    return List.generate(
      55,
      (index) => 'Route-${101 + index}',
    );
  }
  List<String> count(){
    return List.generate(15, (index) => "${index}",);
  }


  List<String> allColumns = [
    'Route',
    'Customer',
    'Joined Date',
    'Sales Executive',
    'Initial Bottles',
    'DSR Bottles',
    'This Week',
    'Last Week',
    '2nd Last Week'
  ];
  List<List<String>> allRows = [
    [
      '109',
      'Muhammed Al Waris',
      '08/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2'
    ],
    ['109', 'Faris KP', '08/12/2024', 'Muhammed RC', '2', '2', '0', '0', '0'],
    ['108', 'Rahman TH', '07/12/2024', 'Mustafa', '2', '2', '2', '2', '2'],
    ['108', 'Mustafa', '06/12/2024', 'Faris KP', '2', '2', '2', '2', '2'],
    ['106', 'Muhammed', '06/12/2024', 'Rahman TH', '2', '2', '2', '2', '2'],
    [
      '122',
      'Muhammed Al Waris',
      '05/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2'
    ],
    [
      '125',
      'Muhammed Al Waris',
      '05/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2'
    ],
    [
      '152',
      'Muhammed Al Waris',
      '04/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2'
    ],
    [
      '125',
      'Muhammed Al Waris',
      '04/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2'
    ],
    [
      '109',
      'Muhammed Al Waris',
      '03/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2'
    ],
    [
      '120',
      'Muhammed Al Waris',
      '02/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2'
    ],
    [
      '109',
      'Muhammed Al Waris',
      '01/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2'
    ],
    [
      '109',
      'Muhammed Al Waris',
      '01/12/2024',
      'Rahman KP',
      '2',
      '2',
      '2',
      '2',
      '2'
    ],
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const Appbar_Widget(
        title: 'New Customers',
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                children: [
                  const Expanded(
                      child: DropDownButton_Widget(
                    items: [
                      'Sunday',
                      'Monday',
                      'Tuesday',
                      'Wednesday',
                      'Thursday',
                      'Friday',
                      'Saturday'
                    ],
                    label: 'Select Week',
                    textColor: grey5454,
                  )),
                  sizedBoxWT5,
                  // const Expanded(
                  //     child: DropDownButton_Widget(
                  //   items: [
                  //     'Akbhar',
                  //     'Rahman',
                  //     'Muneer',
                  //     'Rajan',
                  //   ],
                  //   label: 'Sales Executive',
                  //   textColor: grey5454,
                  // )),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Autocomplete<String>(
                        optionsBuilder: (TextEditingValue textEditingValue) {
                          List<String> salesExecutives = [
                            'Akbhar',
                            'Rahman',
                            'Muneer',
                            'Rajan'
                          ];
                          return salesExecutives
                              .where((String name) => name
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
                              contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                              border: const OutlineInputBorder(
                                borderRadius: BorderRadius.all(Radius.circular(8)),
                                borderSide: BorderSide(width: 0.5, color: Colors.transparent),
                              ),
                              focusedBorder: const OutlineInputBorder(
                                borderRadius: BorderRadius.all(Radius.circular(8)),
                                borderSide: BorderSide(width: 0.5, color: Colors.transparent),
                              ),
                              enabledBorder: const OutlineInputBorder(
                                borderRadius: BorderRadius.all(Radius.circular(8)),
                                borderSide: BorderSide(width: 0.5, color: Colors.transparent),
                              ),
                              hintText: "Sales Executive",
                              hintStyle: TextStyle(
                                color: grey5454,
                                fontSize: 14,
                                fontFamily: 'Poppins',
                                fontWeight: wt400,
                                height: 0,
                              ),
                              suffixIcon: GestureDetector(
                                onTap: () {
                                  fieldFocusNode.requestFocus();
                                },
                                child: const Icon(Icons.keyboard_arrow_down, color: grey5454),
                              ),
                            ),
                            style: TextStyle(
                                fontWeight: wt400, fontSize: 14, color: grey5454),
                          );
                        },
                        onSelected: (String selection) {
                          print("Selected: $selection");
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
                                        height: 40,
                                        width: width - 30,
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(option,
                                                style: TextStyle(
                                                    fontWeight: wt500, color: grey5454)),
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
              SizedBox(
                height: 47,
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(14)),
                        child: Autocomplete<String>(
                          optionsBuilder: (TextEditingValue textEditingValue) {
                            return generateRoutes()
                                .where((String route) => route
                                    .toLowerCase()
                                    .contains(
                                        textEditingValue.text.toLowerCase()))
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
                                  horizontal: 20,
                                ),
                                border: const OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(8)),
                                  borderSide: BorderSide(
                                      width: 0.5,
                                      color: Colors.transparent), // grey5454
                                ),
                                focusedBorder: const OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(8)),
                                  borderSide: BorderSide(
                                      width: 0.5, color: Colors.transparent),
                                ),
                                enabledBorder: const OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(8)),
                                  borderSide: BorderSide(
                                      width: 0.5, color: Colors.transparent),
                                ),
                                hintText: "Select Routes",
                                hintStyle: TextStyle(
                                  color: grey5454,
                                  fontSize: 14,
                                  fontFamily: 'Poppins',
                                  fontWeight: wt400,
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
                              style: TextStyle(
                                  fontWeight: wt400,
                                  fontSize: 14,
                                  color: grey5454),
                            );
                          },
                          onSelected: (String selection) {},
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
                                    itemBuilder:
                                        (BuildContext context, int index) {
                                      final String option =
                                          options.elementAt(index);

                                      return GestureDetector(
                                        onTap: () {
                                          onSelected(option);
                                        },
                                        child: Container(
                                          color: Colors.white,
                                          height: 40,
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
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(14)),
                        child: Autocomplete<String>(
                          optionsBuilder: (TextEditingValue textEditingValue) {
                            return count()
                                .where((String route) => route
                                .toLowerCase()
                                .contains(
                                textEditingValue.text.toLowerCase()))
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
                                  horizontal: 20,
                                ),
                                border: const OutlineInputBorder(
                                  borderRadius:
                                  BorderRadius.all(Radius.circular(8)),
                                  borderSide: BorderSide(
                                      width: 0.5,
                                      color: Colors.transparent), // grey5454
                                ),
                                focusedBorder: const OutlineInputBorder(
                                  borderRadius:
                                  BorderRadius.all(Radius.circular(8)),
                                  borderSide: BorderSide(
                                      width: 0.5, color: Colors.transparent),
                                ),
                                enabledBorder: const OutlineInputBorder(
                                  borderRadius:
                                  BorderRadius.all(Radius.circular(8)),
                                  borderSide: BorderSide(
                                      width: 0.5, color: Colors.transparent),
                                ),
                                hintText: "Consumption Count",
                                hintStyle: TextStyle(
                                  color: grey5454,
                                  fontSize: 14,
                                  fontFamily: 'Poppins',
                                  fontWeight: wt400,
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
                              style: TextStyle(
                                  fontWeight: wt400,
                                  fontSize: 14,
                                  color: grey5454),
                            );
                          },
                          onSelected: (String selection) {},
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
                                    itemBuilder:
                                        (BuildContext context, int index) {
                                      final String option =
                                      options.elementAt(index);

                                      return GestureDetector(
                                        onTap: () {
                                          onSelected(option);
                                        },
                                        child: Container(
                                          color: Colors.white,
                                          height: 40,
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
                    // const Expanded(
                    //     child: DropDownButton_Widget(
                    //   items: ['1', '2', '3', '4', '5', '6', '7','8','9','10'],
                    //   label: 'Consumption Count',
                    //   textColor: grey5454,
                    // )),
                  ],
                ),
              ),
              sizedBoxHT10,
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
                          fontSize: font16,
                          fontWeight: FontWeight.w500,
                          color: whiteFFFF),
                    ),
                  ],
                ),
              ),
              sizedBoxHT10,
              _buildDataTable(allColumns, allRows),
            ],
          ),
        ),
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
      if ([
        'Joined Date',
        'Initial Bottles',
        'DSR Bottles',
        'This Week',
        'Last Week',
        '2nd Last Week'
      ].contains(label)) {
        return DataColumn(
          label: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text_Widget(
                text: label,
                fontSize: font16,
                fontweight: wt500,
                color: whiteFFFF,
              ),
              sizedBoxWT10,
              Image.asset('assets/icons/sortIcon.png', height: 20, width: 20),
            ],
          ),
        );
      } else {
        return DataColumn(
          label: Text_Widget(
            text: label,
            fontSize: font16,
            fontweight: wt500,
            color: whiteFFFF,
          ),
        );
      }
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
