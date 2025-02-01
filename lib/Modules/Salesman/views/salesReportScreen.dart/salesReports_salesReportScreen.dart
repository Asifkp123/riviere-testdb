import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Salesman/controllers/saleReportScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/salesReportScreen.dart/views/product_wise_sale_screen.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/calendarBox_Widget.dart';
import '../../../../Widgets/calendarTextfield_Widget.dart';
import '../../../../Widgets/filter_Widget.dart';
import '../../../../Widgets/searchBar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../SalesManager/controllers/salesExecutiveScreenController.dart';

class salesReports_salesReportScreen extends StatelessWidget {
  const salesReports_salesReportScreen({super.key});
  Future<void> _selectDate(BuildContext context) async {
    final dateProvider =
        Provider.of<SalesmenHomescreenController>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: dateProvider.selectedSalesReportFromDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != dateProvider.selectedSalesReportFromDate) {
      dateProvider.salesReportFromDate(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<SalesmenHomescreenController>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    // TextEditingController datePickerController = TextEditingController();
    //
    // void onTapFunction(BuildContext context) async {
    //   DateTime? pickedDate = await showDatePicker(
    //     context: context,
    //     lastDate: DateTime.now(),
    //     firstDate: DateTime(2015),
    //     initialDate: DateTime.now(),
    //   );
    //
    //   if (pickedDate != null) {
    //     datePickerController.text = DateFormat('dd-MM-yyyy').format(pickedDate);
    //   }
    // }
    return Column(
      children: [
        Consumer<SalesmenHomescreenController>(
            builder: (context2,value2,child) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  children: [
                    Expanded(
                      flex: value2.isDateVisible ? 2 : 7,
                      child: SearchBar_WidgetVacation(
                        label: "Search",
                      ),
                    ),
                    // Filter_Widget(onPressed: () {}),
                    sizedBoxWT5,
                    Expanded(
                      child: CalenderBox_WidgetVacation(
                      ),
                    )
                  ],
                ),
              );
            }
        ),
        sizedBoxHT16,
        InkWell(
          onTap: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProductWiseSaleScreen(),
                ));
          },
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 14),
            padding: EdgeInsets.only(left: 15),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: blue8ED0,
            ),
            child: Row(
              children: [
                Container(
                  width: width / 20,
                  height: height / 40,
                  decoration: BoxDecoration(
                      image: DecorationImage(
                    image: AssetImage('assets/icons/inventory_Icon.png'),
                    fit: BoxFit.cover,
                  )),
                ),
                sizedBoxWT10,
                Text_Widget(
                  text: 'Product wise sales ',
                  fontSize: font14,
                  fontweight: wt500,
                  color: whiteFFFF,
                ),
                Spacer(),
                IconButton(
                  onPressed: () {
                    callNext(ProductWiseSaleScreen(), context);
                  },
                  icon: Icon(Icons.navigate_next_outlined,
                      color: whiteFFFF, size: 15),
                ),
              ],
            ),
          ),
        ),
        sizedBoxHT16,
        Consumer<SaleReportScreenController>(
            builder: (context, provider, child) {
          return ListView.builder(
              itemCount: 10,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    provider.toggle(index); // Toggle the specific index
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 10),
                    margin:
                        const EdgeInsets.only(left: 16, right: 16, bottom: 16),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: grey.withOpacity(0.2),
                          spreadRadius: 1,
                          blurRadius: 2,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text_Widget(
                                text: "Customer Type", fontSize: font11),
                            Container(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 6),
                              margin: const EdgeInsets.symmetric(horizontal: 5),
                              constraints:
                                  BoxConstraints(maxWidth: width / 1.6),
                              decoration: BoxDecoration(
                                color: greyF3F3,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Text_Widget(
                                text: 'Residency Customer',
                                fontSize: font11,
                                color: blue3F9D,
                              ),
                            )
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Row(
                            children: [
                              Text_Widget(
                                  text: "Building Name", fontSize: font11),
                              Container(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 6),
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 5),
                                constraints:
                                    BoxConstraints(maxWidth: width / 1.6),
                                decoration: BoxDecoration(
                                  color: greyF3F3,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Text_Widget(
                                  text: 'Residency Customer',
                                  fontSize: font11,
                                  color: blue3F9D,
                                ),
                              )
                            ],
                          ),
                        ),

                        // Expanded content
                        if (provider.isExpanded(index))
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(top: 6),
                                child: Row(
                                  children: [
                                    Text_Widget(
                                        text: "Invoice ID", fontSize: font11),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 6),
                                      margin: const EdgeInsets.symmetric(
                                          horizontal: 5),
                                      constraints:
                                          BoxConstraints(maxWidth: width / 1.6),
                                      decoration: BoxDecoration(
                                        color: greyF3F3,
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Text_Widget(
                                        text: '042023001',
                                        fontSize: font11,
                                        color: blue3F9D,
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 6),
                                child: Row(
                                  children: [
                                    Text_Widget(
                                        text: "Customer Name",
                                        fontSize: font11),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 6),
                                      margin: const EdgeInsets.symmetric(
                                          horizontal: 5),
                                      constraints:
                                          BoxConstraints(maxWidth: width / 1.6),
                                      decoration: BoxDecoration(
                                        color: greyF3F3,
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Text_Widget(
                                        text: 'Muhammed Irfan',
                                        fontSize: font11,
                                        color: blue3F9D,
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 6),
                                child: Row(
                                  children: [
                                    Text_Widget(
                                        text: "Mobile Number",
                                        fontSize: font11),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 6),
                                      margin: const EdgeInsets.symmetric(
                                          horizontal: 5),
                                      constraints:
                                          BoxConstraints(maxWidth: width / 1.6),
                                      decoration: BoxDecoration(
                                        color: greyF3F3,
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Text_Widget(
                                        text: '055 748 3347',
                                        fontSize: font11,
                                        color: blue3F9D,
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 6),
                                child: Row(
                                  children: [
                                    Text_Widget(
                                        text: "Floor Number", fontSize: font11),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 6),
                                      margin: const EdgeInsets.symmetric(
                                          horizontal: 5),
                                      constraints:
                                          BoxConstraints(maxWidth: width / 1.6),
                                      decoration: BoxDecoration(
                                        color: greyF3F3,
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Text_Widget(
                                        text: '5',
                                        fontSize: font11,
                                        color: blue3F9D,
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 6),
                                child: Row(
                                  children: [
                                    Text_Widget(
                                        text: "Room Number", fontSize: font11),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 6),
                                      margin: const EdgeInsets.symmetric(
                                          horizontal: 5),
                                      constraints:
                                          BoxConstraints(maxWidth: width / 1.6),
                                      decoration: BoxDecoration(
                                        color: greyF3F3,
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Text_Widget(
                                        text: '306',
                                        fontSize: font11,
                                        color: blue3F9D,
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 6),
                                child: Row(
                                  children: [
                                    Text_Widget(
                                        text: "Bottle count", fontSize: font11),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 6),
                                      margin: const EdgeInsets.symmetric(
                                          horizontal: 5),
                                      constraints:
                                          BoxConstraints(maxWidth: width / 1.6),
                                      decoration: BoxDecoration(
                                        color: greyF3F3,
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Text_Widget(
                                        text: '15',
                                        fontSize: font11,
                                        color: blue3F9D,
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),

                        // InkWell(
                        //   onTap: () {
                        //     value.toggle(); // Toggle function from provider
                        //   },
                        //   child: Container(
                        //       margin: EdgeInsets.only(top: 8),
                        //       padding: const EdgeInsets.all(4),
                        //       width: width / 1.2,
                        //       alignment: Alignment.center,
                        //       decoration: BoxDecoration(
                        //         borderRadius: BorderRadius.circular(16),
                        //         color: blueF3FF,
                        //       ),
                        //       child: Text_Widget(
                        //         text:
                        //             value.isExpanded ? 'Show Less' : 'Show More',
                        //         fontSize: font9,
                        //         color: blue3F9D,
                        //         fontweight: wt500,
                        //       )),
                        // ),
                      ],
                    ),
                  ),
                );
              });
        }),
      ],
    );
  }
}


class CalenderBox_WidgetVacation extends StatelessWidget {
  final Color? iconColor;
  const CalenderBox_WidgetVacation({super.key, this.iconColor});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    bool _isDateVisible = Provider.of<SalesmenHomescreenController>(context).isDateVisible;

    TextEditingController datePickerController = TextEditingController(
      text: _isDateVisible ? DateFormat('dd-MM-yyyy').format(DateTime.now()) : "",
    );

    void onTapFunction(BuildContext context) async {
      DateTime? pickedDate = await showDatePicker(
        context: context,
        lastDate: DateTime(2100),
        firstDate: DateTime(2015),
        initialDate: DateTime.now(),
      );

      if (pickedDate != null && _isDateVisible) {
        datePickerController.text = DateFormat('dd-MM-yyyy').format(pickedDate);
      }
    }

    return Container(
      height: 47,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: datePickerController,
              textAlign: TextAlign.center,
              readOnly: true,
              decoration: InputDecoration(
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(horizontal: 4),
              ),
              style: TextStyle(fontSize: 13),
            ),
          ),
          SizedBox(
            width: width/8.67,
            child: IconButton(
              icon: Icon(Icons.calendar_month_outlined, color: Colors.black),
              onPressed: () {
                onTapFunction(context);
              },
            ),
          ),
        ],
      ),
    );
  }
}



class SearchBar_WidgetVacation extends StatelessWidget {
  final double? length;
  final double? boxHeight;
  final Color? iconColor;
  final String? label;
  final String? hintText;
  final Color? textColor;
  final TextEditingController? controller;
  final void Function(String)? onChanged;
  final Widget? suffixIcon;
  final String? selectedContainer; // New parameter
  final Widget? containerWidget;
  final Color? borderColor;
  final double? borderRadius;
  final double? iconSize;
  final double? fontSize;

  const SearchBar_WidgetVacation(
      {super.key,
        this.length,
        this.boxHeight,
        this.iconColor,
        this.label,
        this.textColor,
        this.hintText,
        this.suffixIcon,
        this.controller,
        this.onChanged,
        this.selectedContainer,
        this.containerWidget,
        this.borderRadius,
        this.borderColor,
        this.iconSize,
        this.fontSize});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<SalesExecutiveScreenController>(
        builder: (context1,value1,child) {
          return SizedBox(
              height: boxHeight ?? 50,
              child: Focus(
                onFocusChange: (hasFocus) {
                  Provider.of<SalesmenHomescreenController>(context, listen: false)
                      .toggleDateVisibility(!hasFocus);
                },
                child: TextField(
                  controller: controller,
                  onChanged: onChanged,
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.only(bottom: 11),
                    filled: true,
                    fillColor: whiteFFFF,
                    hintText: label,
                    hintStyle: GoogleFonts.poppins(
                      textStyle: TextStyle(
                        fontSize: fontSize ?? font14,
                        fontWeight: wt400,
                        color: textColor ?? grey5454,
                      ),
                    ),
                    prefixIcon: containerWidget ??
                        Icon(
                          Icons.search,
                          color: iconColor ?? black0000,
                          size: iconSize,
                        ),
                    suffixIcon: suffixIcon,
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: borderColor ?? greyDEDEDE,
                        width: 1.0,
                      ),
                      borderRadius: BorderRadius.circular(
                        (borderRadius ?? 12),
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: borderColor ?? greyDEDEDE,
                        width: 1.0,
                      ),
                      borderRadius: BorderRadius.circular(
                        (borderRadius ?? 12),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(borderRadius ?? 12),
                      borderSide: BorderSide(
                        color: borderColor ?? greyDEDEDE,
                        width: 1,
                      ),
                    ),
                  ),
                ),
              ));
        }
    );
  }
}