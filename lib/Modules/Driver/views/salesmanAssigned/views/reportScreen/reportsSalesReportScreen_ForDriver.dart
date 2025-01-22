import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Providers/MainProvider.dart';
import '../../../../../../Widgets/calendarBox_Widget.dart';
import '../../../../../../Widgets/calendarWidgets/calendarBox_Widget.dart';
import '../../../../../../Widgets/filter_Widget.dart';
import '../../../../../../Widgets/searchBar_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';

class ReportsSalesReportScreenForDriver extends StatelessWidget {
  const ReportsSalesReportScreenForDriver({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(right: 13, left: 13),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 2,
                child: SearchBar_Widget_SalseReport(
                  label: "Search ",
                  // length: width / 1.3,
                ),
              ),
              sizedBoxWT8,
              SizedBox(
                child: const CalenderBoxWithDate_Widget_SalseReport(
                  iconColor: blue3F9D,
                ),
              ),
            ],
          ),
        ),
        Consumer<MainProvider>(builder: (context, value, child) {
          return ListView.builder(
              itemCount: 5,
              shrinkWrap: true,
              itemBuilder: (context, index) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  margin:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
                          Text_Widget(text: "Customer Type", fontSize: font11),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6),
                            margin: const EdgeInsets.symmetric(horizontal: 5),
                            constraints: BoxConstraints(maxWidth: width / 1.6),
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
                              margin: const EdgeInsets.symmetric(horizontal: 5),
                              constraints:
                                  BoxConstraints(maxWidth: width / 1.6),
                              decoration: BoxDecoration(
                                color: greyF3F3,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Text_Widget(
                                text: 'Residence Customer',
                                fontSize: font11,
                                color: blue3F9D,
                              ),
                            )
                          ],
                        ),
                      ),

                      // Expanded content
                      if (value.isExpanded)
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
                                      text: "Customer Name", fontSize: font11),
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
                                      text: "Mobile Number", fontSize: font11),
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

                      InkWell(
                        onTap: () {
                          value.toggle(); // Toggle function from provider
                        },
                        child: Container(
                            margin: EdgeInsets.only(top: 8),
                            padding: const EdgeInsets.all(4),
                            width: width / 1.2,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              color: blueF3FF,
                            ),
                            child: Text_Widget(
                              text:
                                  value.isExpanded ? 'Show Less' : 'Show More',
                              fontSize: font9,
                              color: blue3F9D,
                              fontweight: wt500,
                            )),
                      ),
                    ],
                  ),
                );
              });
        }),
      ],
    );
  }
}


class SearchBar_Widget_SalseReport extends StatelessWidget {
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

  const SearchBar_Widget_SalseReport({
    super.key,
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
    this.fontSize

  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return SizedBox(
        height: boxHeight??height / 15,
        child: TextField(
          controller: controller,
          onChanged: onChanged,
          onTap: () {

            context.read<DriverProvider>().hideDateText();
          },
          onSubmitted: (_) {

            context.read<DriverProvider>().showDateText();
          },
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.only(bottom: 11),
            filled: true,
            fillColor: whiteFFFF,
            hintText: label,
            hintStyle: GoogleFonts.poppins(
              textStyle: TextStyle(
                fontSize: fontSize??font14,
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
              borderSide:  BorderSide(
                color:  borderColor??greyDEDEDE,
                width: 1.0,
              ),
              borderRadius: BorderRadius.circular((borderRadius??12),

              ),),
            enabledBorder: OutlineInputBorder(
              borderSide:  BorderSide(
                color:  borderColor??greyDEDEDE,
                width: 1.0,
              ),
              borderRadius: BorderRadius.circular((borderRadius??12),

              ),),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius??12),
              borderSide: BorderSide(
                color: borderColor??greyDEDEDE,
                width: 1,
              ),
            ),
          ),
        )

    );
  }
}
//

class CalenderBoxWithDate_Widget_SalseReport extends StatelessWidget {
  final Color? iconColor;
  const CalenderBoxWithDate_Widget_SalseReport({super.key, this.iconColor});

  @override
  Widget build(BuildContext context) {
    final value = Provider.of<DriverProvider>(context,listen: false);
    TextEditingController datePickerController = TextEditingController(
        text: DateFormat('dd-MM-yyyy').format(DateTime.now()));
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    void onTapFunction(BuildContext context) async {
      DateTime? pickedDate = await showDatePicker(
        context: context,
        lastDate: DateTime.now(),
        firstDate: DateTime(2015),
        initialDate: DateTime.now(),
      );

      if (pickedDate != null) {

        value.updateDateReport(DateFormat('dd-MM-yyyy').format(pickedDate));
      }
    }

    return Container(
      height: 49,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: whiteFFFF,
      ),
      child: Consumer<DriverProvider>(
          builder: (context1, value, child) {
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (value.isDateTextVisible)
                  Container(
                    constraints: BoxConstraints(
                      minWidth: 90,
                      maxWidth: 100,
                    ),
                    child: TextField(
                      controller: TextEditingController(text: value.dateValue),
                      readOnly: true,
                      style: const TextStyle(
                        fontSize: 14,
                        fontFamily: 'Poppins',
                        package: 'google_fonts',
                      ),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.only(left: 8),
                      ),
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: InkWell(
                      onTap: () => onTapFunction(context),
                      child: Icon(Icons.calendar_month_outlined, color: iconColor)
                  ),
                ),
              ],
            );
          }
      ),
    );
  }
}
