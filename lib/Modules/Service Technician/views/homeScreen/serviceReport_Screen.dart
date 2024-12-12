import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';

class ServiceReportScreen extends StatelessWidget {
  const ServiceReportScreen({super.key});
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
        body: Padding(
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
                          SizedBox(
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
                          SizedBox(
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
                  Container(
                    color: whiteFFFF,
                    child: Autocomplete<String>(
                      optionsBuilder: (TextEditingValue textEditingValue) {
                        // Filter the places based on the input text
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
                              borderSide: BorderSide(width: 0.5, color: Color(0xFF545454)),
                            ),
                            focusedBorder: const OutlineInputBorder(
                              borderRadius: BorderRadius.all(Radius.circular(8)),
                              borderSide: BorderSide(width: 0.5, color: Color(0xFF545454)),
                            ),
                            enabledBorder: const OutlineInputBorder(
                              borderRadius: BorderRadius.all(Radius.circular(8)),
                              borderSide: BorderSide(width: 0.5, color: Color(0xFF545454)),
                            ),
                            hintText: "Select Places",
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
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: Container(
                      color: whiteFFFF,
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
                                    width: 0.5,
                                    color: Color(0xFF545454)),
                              ),
                              focusedBorder: const OutlineInputBorder(
                                borderRadius: BorderRadius.all(Radius.circular(8)),
                                borderSide: BorderSide(
                                    width: 0.5,
                                    color: Color(0xFF545454)), // grey5454
                              ),
                              enabledBorder: const OutlineInputBorder(
                                borderRadius: BorderRadius.all(Radius.circular(8)),
                                borderSide: BorderSide(
                                    width: 0.5,
                                    color: Color(0xFF545454)), // grey5454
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
            ],
          ),
        )
    );
  }
}
