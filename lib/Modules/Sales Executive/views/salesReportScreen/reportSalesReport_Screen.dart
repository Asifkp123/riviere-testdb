import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/Driver/views/salesmanAssigned/views/reportScreen/reportsSalesReportScreen_ForDriver.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/createPhoneOrderScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/saleReportScreenController.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/filter_Widget.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/calendarWidgets/calendarBox_Widget.dart';
import '../../../../Widgets/containerWidgets/salseReportDatePicker.dart';
import '../../controller/homeScreenController.dart';

class ReportSalesReport_Screen extends StatelessWidget {
  const ReportSalesReport_Screen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    final value = Provider.of<SalesExecutiveHomeScreenController>(context);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      value.datePickerDashBoardController.text =
          DateFormat('dd-MM-yyyy').format(DateTime.now());
    });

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
        sizedBoxHT5,
        if (value.isSalesReportContainerVisible) SalesReportDatePicker(),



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
                        const EdgeInsets.only(left: 15, right: 15, bottom: 15),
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

class CalenderBoxWithDate_Widget_SalseReport extends StatelessWidget {
  final Color? iconColor;
  const CalenderBoxWithDate_Widget_SalseReport({super.key, this.iconColor});

  @override
  Widget build(BuildContext context) {
    final value =
        Provider.of<Createphoneorderscreencontroller>(context, listen: false);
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
      child: Consumer<Createphoneorderscreencontroller>(
          builder: (context1, value, child) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (value.isDateTextVisible)
              Container(
                constraints: BoxConstraints(
                  minWidth: 80,
                  maxWidth: 83,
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
                  child: Icon(Icons.calendar_month_outlined, color: iconColor)),
            ),
          ],
        );
      }),
    );
  }
}
