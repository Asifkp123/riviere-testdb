import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/generalcontroller.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/SalesReportTab/salesreporttabview_general.dart';
import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Constants/my_functions.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';

class SalesrepotGeneralTab extends StatelessWidget {
  SalesrepotGeneralTab({super.key});

  int selectedIndex = 0;

  final List<String> menuItems = [
    'Dashboard',
    'Sales Reports',
    'Credit Report',
    'Product Wise'
  ];
  final List<String> names = [
    'Cash',
    'Coupon',
    'Cash',
    'Coupon',
  ];

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<GeneralProvider>(builder: (context, genValue, child) {
      return Scaffold(
        body: SingleChildScrollView(
          child: Column(
            children: [
              sizedBoxHT16,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 7),
                child: Container(
                  height: 60,
                  decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                          color:
                              CupertinoColors.inactiveGray.withOpacity(0.34))),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      InkWell(
                        onTap: () {
                          back(context);
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Container(
                            height: 30,
                            width: 30,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(
                                    color: CupertinoColors.inactiveGray
                                        .withOpacity(0.34)),
                                shape: BoxShape.circle),
                            child: Icon(
                              Icons.arrow_back_ios_new,
                              color: grey4F4F,
                              size: 16,
                            ),
                          ),
                        ),
                      ),
                      sizedBoxWT15,
                      Text_Widget(
                        text: "Sale Report",
                        fontSize: 13,
                        fontweight: FontWeight.w600,
                        color: black1111,
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 7),
                child: Container(
                  width: width,
                  height: height,
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: CupertinoColors.inactiveGray.withOpacity(0.34),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          sizedBoxHT10,
                          Row(
                            children: [
                              Expanded(
                                child: Container(
                                  height: 45,
                                  padding: EdgeInsets.symmetric(
                                      vertical: 4, horizontal: 10),
                                  decoration: BoxDecoration(
                                      color: Colors.transparent,
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                          color: CupertinoColors.inactiveGray
                                              .withOpacity(0.22))),
                                  child: GridView.builder(
                                    itemCount: menuItems.length,
                                    physics: NeverScrollableScrollPhysics(),
                                    gridDelegate:
                                        const SliverGridDelegateWithFixedCrossAxisCount(
                                            crossAxisCount:
                                                4, // Set the number of items per row
                                            crossAxisSpacing:
                                                10.0, // Spacing between columns
                                            mainAxisSpacing: 10,
                                            mainAxisExtent:
                                                35 // Spacing between rows
                                            ),
                                    itemBuilder: (context, index) {
                                      return GestureDetector(
                                        onTap: () {
                                          genValue.setSelectedIndexSales(index);
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 10),
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                            color:
                                                genValue.selectedIndexsales ==
                                                        index
                                                    ? const Color(0xFF3F51B5)
                                                    : Color(0xffEBEBEB)
                                                        .withOpacity(1),
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                          child: Text(
                                            menuItems[index],
                                            style: TextStyle(
                                              color:
                                                  genValue.selectedIndexsales ==
                                                          index
                                                      ? Colors.white
                                                      : Colors.black,
                                              fontSize: font14,
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                              sizedBoxWT20,
                              Expanded(
                                child: Row(
                                  children: [
                                    Flexible(
                                      flex: 1,
                                      child: InkWell(
                                        onTap: () => genValue
                                            .fromeDatepickerForSalesReportTabPage(
                                                context),
                                        child: Container(
                                          width: 298,
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 8, horizontal: 16),
                                          decoration: BoxDecoration(
                                              color: Colors.transparent,
                                              borderRadius:
                                                  BorderRadius.circular(14),
                                              border: Border.all(
                                                  color: CupertinoColors
                                                      .inactiveGray
                                                      .withOpacity(0.34),
                                                  width: 1)),
                                          child: Row(
                                            children: [
                                              const Icon(
                                                Icons.calendar_month,
                                                color: grey5454,
                                              ),
                                              genValue.selectedFromDateSalesReportTab !=
                                                      null
                                                  ? Text(DateFormat(
                                                          'dd/MM/yyyy')
                                                      .format(genValue
                                                          .selectedFromDateSalesReportTab!))
                                                  : Flexible(
                                                      child: Text(
                                                        "From Date",
                                                        style:
                                                            GoogleFonts.poppins(
                                                          color: grey5454,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          fontSize: 14,
                                                        ),
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                      ),
                                                    ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    sizedBoxWT20,
                                    Flexible(
                                      flex: 1,
                                      child: InkWell(
                                        onTap: () => genValue
                                            .ToDatepickerForSalesReportTabPage(
                                                context),
                                        child: Container(
                                          width: 298,
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 8, horizontal: 16),
                                          decoration: BoxDecoration(
                                              color: Colors.transparent,
                                              borderRadius:
                                                  BorderRadius.circular(14),
                                              border: Border.all(
                                                  color: CupertinoColors
                                                      .inactiveGray
                                                      .withOpacity(0.34),
                                                  width: 1)),
                                          child: Row(
                                            children: [
                                              const Icon(
                                                Icons.calendar_month,
                                                color: grey5454,
                                              ),
                                              genValue.selectedToDateSalesReportTab !=
                                                      null
                                                  ? Text(DateFormat(
                                                          'dd/MM/yyyy')
                                                      .format(genValue
                                                          .selectedToDateSalesReportTab!))
                                                  : Flexible(
                                                      child: Text(
                                                        "To Date",
                                                        style:
                                                            GoogleFonts.poppins(
                                                          color: grey5454,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          fontSize: 14,
                                                        ),
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                      ),
                                                    ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          Center(
                            child: Builder(
                              builder: (context) {
                                if (genValue.selectedIndexsales == 0) {
                                  return SalesReportDashboardGeneral(
                                    context,
                                    genValue.selectedIndexsales,
                                  );
                                } else if (genValue.selectedIndexsales == 1) {
                                  return ReportListGeneral(context,
                                      genValue.selectedIndexsales, names);
                                } else if (genValue.selectedIndexsales == 2) {
                                  return CrediReportSalesGeneral(
                                      context, genValue.selectedIndexsales);
                                } else if (genValue.selectedIndexsales == 3) {
                                  return ProductwiseReportGeneral(
                                      context, genValue.selectedIndexsales);
                                } else {
                                  return Text(
                                      'No data available for the selected item.');
                                }
                              },
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      );
    });
  }
}
