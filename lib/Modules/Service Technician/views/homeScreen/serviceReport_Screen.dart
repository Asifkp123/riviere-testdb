import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class ServiceReportScreen extends StatelessWidget {
   ServiceReportScreen({super.key});
  List<String> generateRoutes() {
    return List.generate(
      55,
          (index) => 'Route-${101 + index}',
    );
  }

  List<String> generatePlaces() {
    return [
      'Dubai',
      'Abu Dhabi',
      'Sharjah',
      'Ajman',
      'Ras Al Khaimah',
      'Fujairah',
      'Al Ain',
      'Umm Al Quwain',
      'Khor Fakkan',
      'Dibba',
      // Add more places as needed
    ];
  }
  List<String> customer() {
    return [
      'Amina',
      'Omar',
      'Layla',
      'Zara',
      'Rashid',
      'Fatima',
      'Amina',
      'Omar',
      'Layla',
      'Rashid',
      // Add more places as needed
    ];
  }
  List<String> customerId() {
    return [
      'A1B2C3',
      'D4E5F6',
      'G7H8I9',
      'J0K1L2',
      'M3N4O5',
      'P6Q7R8',
      'S9T0U1',
      'V2W3X4',
      'Y5Z6A7',
      'B8C9D0',
      // Add more places as needed
    ];
  }

  List<String> allColumns = [
    'SL',
    'Product',
    'Serial number ',
    'Complaint',
    'Complaint Brief',
    'Customer',
    'Customer ID',
    'Region',
    'Route',
    'Salesman',
    'Initiation Date',
    'Serviced Date',
    'Returned Date',
  ];
  List<List<String>> allRows = [
    ['1', 'Hot& Cool Dispenser','RD2548796528', 'Over Heating ', 'I received a water gallon that is leaking, causing inconvenience.','Amina','A1B2C3','Dubai','102','Amina','29/04/2026','15/04/2024','20/10/2024'],
    ['2', 'Mini Water Dispenser','RD2548796528', 'Water Leaking','The water gallon I got is leaking, which is really inconvenient.','Omar','D4E5F6','Dubai','102','Omar','16/09/2023','30/12/2023','26/12/2023'],
    ['3', 'Hot& Cool Dispenser','RD2548796528', 'Slow Water Flow','I have a leaking water gallon that’s causing me some trouble.','Layla','G7H8I9','Dubai','102','Layla','21/07/2025','11/06/2025','01/05/2026'],
    ['4', 'Mini Water Dispenser','RD2548796528', 'Pipe Damaged','I received a water gallon that’s leaking, and it’s quite bothersome.','Zara','J0K1L2','Dubai','102','Zara','03/03/2024','02/01/2024','15/01/2024'],
    ['5', 'Hot& Cool Dispenser','RD2548796528', 'Excessive Noise','The water gallon I received is leaking, leading to some inconvenience.','Rashid','M3N4O5','Dubai','102','Rashid','14/12/2025','17/11/2025','29/03/2025'],
    ['6', 'Hot& Cool Dispenser','RD2548796528', 'Slow Cooling','I got a water gallon that’s leaking, which is pretty inconvenient.','Fatima','P6Q7R8','Dubai','102','Fatima','05/08/2023','28/02/2023','22/07/2023'],
    ['7', 'Hot& Cool Dispenser', 'RD2548796528','Over Heating ','I have a leaking water gallon, and it’s causing me some hassle.','Amina','S9T0U1','Dubai','102','Amina','27/01/2026','10/07/2024','09/11/2024'],
    ['8', 'Hot& Cool Dispenser','RD2548796528', 'Water Leaking', 'The water gallon I received is leaking, and it’s quite annoying.','Omar','V2W3X4','Dubai','102','Omar','19/10/2024','24/03/2026','31/08/2025'],
    ['9', 'Hot& Cool Dispenser', 'RD2548796528','Slow Water Flow','I received a water gallon that’s leaking, which is really inconvenient.','Layla','Y5Z6A7','Dubai','102','Layla','23/05/2023','06/08/2023','04/02/2023'],
    ['10', 'Hot& Cool Dispenser', 'RD2548796528','Excessive Noise','I have a water gallon that is leaking, causing a bit of a hassle.','Rashid','B8C9D0','Dubai','102','Rashid','08/09/2025','13/09/2025','18/06/2026'],
  ];

  List<DataRow> buildDataRows(List<List<String>> rowData) {
    return rowData.map((row) {
      return DataRow(
        cells: row.map((cellData) {
          return DataCell(
            Text_Widget(
              text: cellData,
              fontSize: font14,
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
          fontSize: font15,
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

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final mainPro = Provider.of<MainProvider>(context);
    return Scaffold(
        backgroundColor: whiteF4F4,
        appBar: Appbar_Widget(
          title: "Service  Report",
          fontSize: 16,
          fontWeight: wt500,
          onBackPressed: () {
            Navigator.pop(context);
          },
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () => mainPro.selectFromDate(context),
                      child: Container(
                        width: width / 2.25,
                        padding: const EdgeInsets.symmetric(
                            vertical: 12, horizontal: 16),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.calendar_month_outlined,
                              color: blue2C3F,
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            mainPro.selectedFromDateSalesManager != null
                                ? Text(DateFormat('dd/MM/yyyy').format(
                                mainPro.selectedFromDateSalesManager!))
                                : Text("From Date",
                                style: GoogleFonts.poppins(
                                  color: grey8080,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                )),
                          ],
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () => mainPro.selectToDate(context),
                      child: Container(
                        width: width / 2.25,
                        padding: const EdgeInsets.symmetric(
                            vertical: 12, horizontal: 16),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.calendar_month_outlined,
                              color: blue2C3F,
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            mainPro.selectedToDateSalesManager != null
                                ? Text(DateFormat('dd/MM/yyyy').format(
                                mainPro.selectedToDateSalesManager!))
                                : Text("To Date",
                                style: GoogleFonts.poppins(
                                  color: grey8080,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                )),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                sizedBoxHT16,
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(8)),
                          color: whiteFFFF,
                        ),
                        child: Autocomplete<String>(
                          optionsBuilder: (TextEditingValue textEditingValue) {
                      
                            return generatePlaces()
                                .where((String place) =>
                                place.toLowerCase().contains(textEditingValue.text.toLowerCase()))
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
                                contentPadding:
                                const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                                border: const OutlineInputBorder(
                                  borderRadius: BorderRadius.all(Radius.circular(8)),
                                  borderSide: BorderSide.none
                                ),
                                focusedBorder: const OutlineInputBorder(
                                  borderRadius: BorderRadius.all(Radius.circular(8)),
                                  borderSide: BorderSide.none
                                ),
                                enabledBorder: const OutlineInputBorder(
                                  borderRadius: BorderRadius.all(Radius.circular(8)),
                                  borderSide: BorderSide.none
                                ),
                                hintText: "Select Places",
                                hintStyle: GoogleFonts.poppins(
                                  color: grey5454,
                                  fontSize: 13,
                                  fontWeight: wt500,
                                  height: 0,
                                ),
                                suffixIcon: GestureDetector(
                                  onTap: () {
                                    fieldFocusNode.requestFocus();
                                  },
                                  child: const Icon(Icons.keyboard_arrow_down, color: grey5454),
                                ),
                              ),
                              style: TextStyle(fontWeight: wt400, fontSize: 14),
                            );
                          },
                          onSelected: (String selection) {
                            print("Selected place: $selection");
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
                    const SizedBox(width: 10,),
                    Expanded(
                      child: Container(
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(8)),
                          color: whiteFFFF,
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
                                  borderSide: BorderSide.none
                                ),
                                focusedBorder: const OutlineInputBorder(
                                  borderRadius: BorderRadius.all(Radius.circular(8)),
                                  borderSide:BorderSide.none // grey5454
                                ),
                                enabledBorder: const OutlineInputBorder(
                                  borderRadius: BorderRadius.all(Radius.circular(8)),
                                  borderSide: BorderSide.none // grey5454
                                ),
                                hintText: "Select Routes",
                                hintStyle: GoogleFonts.poppins(
                                  color: grey5454,
                                  fontSize: 13,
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
                sizedBoxHT16,
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(8)),
                          color: whiteFFFF,
                        ),
                        child: Autocomplete<String>(
                          optionsBuilder: (TextEditingValue textEditingValue) {

                            return customer()
                                .where((String place) =>
                                place.toLowerCase().contains(textEditingValue.text.toLowerCase()))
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
                                contentPadding:
                                const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                                border: const OutlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                    borderSide: BorderSide.none
                                ),
                                focusedBorder: const OutlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                    borderSide: BorderSide.none
                                ),
                                enabledBorder: const OutlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                    borderSide: BorderSide.none
                                ),
                                hintText: "Customer",
                                hintStyle: GoogleFonts.poppins(
                                  color: grey5454,
                                  fontSize: 13,
                                  fontWeight: wt500,
                                  height: 0,
                                ),
                                suffixIcon: GestureDetector(
                                  onTap: () {
                                    fieldFocusNode.requestFocus();
                                  },
                                  child: const Icon(Icons.keyboard_arrow_down, color: grey5454),
                                ),
                              ),
                              style: TextStyle(fontWeight: wt400, fontSize: 14),
                            );
                          },
                          onSelected: (String selection) {
                            print("Selected customer: $selection");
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
                    const SizedBox(width: 10,),
                    Expanded(
                      child: Container(
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(8)),
                          color: whiteFFFF,
                        ),
                        child: Autocomplete<String>(
                          optionsBuilder: (TextEditingValue textEditingValue) {
                            return customerId()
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
                                    borderSide: BorderSide.none
                                ),
                                focusedBorder: const OutlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                    borderSide:BorderSide.none // grey5454
                                ),
                                enabledBorder: const OutlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                    borderSide: BorderSide.none // grey5454
                                ),
                                hintText: "Customer ID",
                                hintStyle: GoogleFonts.poppins(
                                  color: grey5454,
                                  fontSize: 13,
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
                sizedBoxHT16,
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 10),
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
                        style: GoogleFonts.poppins(
                            fontSize: font16,
                            fontWeight: FontWeight.w500,
                            color: whiteFFFF),
                      ),
                    ],
                  ),
                ),
                sizedBoxHT20,
                _buildDataTable(allColumns, allRows),
              ],
            ),
          ),
        )
    );
  }
}
