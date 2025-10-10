import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/report_section_widgets.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Modules/Admin(web)/controllers/pagination_provider.dart';

import '../../models/daily_sales_report_model.dart';

class DailySalesReportScreen extends StatelessWidget {
  DailySalesReportScreen({super.key});



  List<String> headingsForCustomerConsumption = [
    'Region',
    'Saled Bottles',
    'Canceled Bottles',
    'Phone Orders',
  ];
  List<List<String>> convertDailySalesReportToRows(List<RegionDeliverySummary> reports,) {

    return reports.map((report) {
      return [
        report.regionName,
        report.completedBottles.toString(),
        report.cancelledBottles.toString(),
        report.totalPhoneOrders.toString(),
      ];
    }).toList();
  }


  @override
  Widget build(BuildContext context) {
    final sidebarProvider = Provider.of<DashboardScreenProviderForAdmin>(context);
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: SingleChildScrollView(
        child: Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
          ),
          child: Consumer<AdminProvider>(
            builder: (context1, adminPro, child) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 8),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      boxShadow: [
                        BoxShadow(
                          color:cl000000.withValues(alpha: 0.12) ,
                          spreadRadius: 0,
                          blurRadius: 15,
                          offset:
                              const Offset(1, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        sidebarProvider.isReportSidebarVisible == false
                            ? Container(
                                height: 40,
                                width: 40,
                                decoration: BoxDecoration(
                                  color: whiteF4F5,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Center(
                                  child: InkWell(
                                      onTap: () {
                                        sidebarProvider
                                            .toggleReportSidebarVisibility();
                                      },
                                      child: Image.asset(
                                        'assets/arrow-right-double.png',
                                        scale: 4,
                                      )),
                                ),
                              )
                            : const SizedBox(),
                        sizedBoxWT16,
                        Text_Widget(
                          text: "Daily Sales Report",
                          fontSize: 22,
                          fontweight: wt500,
                        ),
                      ],
                    ),
                  ),
                  sizedBoxHT10,
                  Container(
                    color: clFFFFFF,
                    padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 16),
                    child: Column(
                      children: [
                        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomFilterButton(
                              text: " ${adminPro.selectedDailySalesReportDate != null ? DateFormat('dd/MM/yyyy').format(adminPro.selectedDailySalesReportDate) : DateFormat('dd/MM/yyyy').format(adminPro.selectedDailySalesReportDate)}",
                              onTap: () => adminPro.selectDailySalesReportDateWiseFilter(context),
                              trailingIcon: Icons.calendar_month,
                              iconColor: const Color(0xff545454),
                              width: 170,
                            ),
                            InkWell(
                              borderRadius: BorderRadius.circular(30),
                              onTap: (){
                                adminPro.downloadFilteredDailySalesReportAsExcel(adminPro.allRegionDeliverySummaries,adminPro.selectedDailySalesReportDate);
                              },
                              child: Container(
                                    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                                    decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      borderRadius: BorderRadius.circular(30),
                                      border: Border.all(color: blue3F9D),
                                    ),
                                    child: Image.asset(
                                      'assets/icons/excel.png',
                                      scale: 4,
                                      color: blue3F9D,
                                    ),
                                  ),
                            ),

                          ],
                        ),
                        sizedBoxHT16,


                        _buildDataTable(headingsForCustomerConsumption,
                            convertDailySalesReportToRows(adminPro.allRegionDeliverySummaries) , context),
                      ],
                    ),
                  ),


                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildDataTable(
      List<String> columns, List<List<String>> rows, BuildContext context) {
    if (rows.isEmpty) {
      return Consumer<AdminProvider>(
        builder: (context,v,child) {
          return SizedBox(
            child: v.isLoadingRegionsDeliveries? Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                        child:const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(color: blue0DED,
                        // constraints: BoxConstraints(minHeight: 24,minWidth: 24),
                        ),
                        )),
            ):Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text(
                'No Data Found!',
                style: GoogleFonts.poppins(color: black1111, fontWeight: FontWeight.w600,fontSize: 14)
            ),
          ),
          );
        }
      );
    }
    var width = MediaQuery.of(context).size.width;
    final columnWidths = <int, TableColumnWidth>{
      0: const FixedColumnWidth(50),
      1:  FixedColumnWidth(width*0.180),
      2:  FixedColumnWidth(width*0.170),
      3:  FixedColumnWidth(width*0.170),
      4:  FixedColumnWidth(width*0.170),
    };

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Table(
        columnWidths: columnWidths,
        border: TableBorder.all(color: Colors.white, width: 1.5),
        children: [
          // Header row
          TableRow(

            decoration: BoxDecoration(color: blueF3FF),
            children: [
               Padding(
                padding:  EdgeInsets.symmetric(vertical: 20, horizontal: 8),
                child: Text('SL', style: GoogleFonts.poppins(color: black1111, fontWeight: FontWeight.w600,fontSize: 14)),
              ),
              ...columns.map((col) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 8),
                child: Text(col,  style: GoogleFonts.poppins(color: black1111, fontWeight: FontWeight.w600,fontSize: 14)),
              )),
            ],
          ),
          // Data rows
          ...List.generate(rows.length, (rowIndex) {
            return TableRow(
              decoration: BoxDecoration(
                  color: rowIndex.isEven ? Colors.white : whiteF5F5),
              children: [
                Padding(
                  padding:  EdgeInsets.symmetric(vertical: 20, horizontal: 8), // <-- increase vertical padding
                  child: Text('${rowIndex + 1}', style: GoogleFonts.poppins(color: black1111, fontWeight: FontWeight.w600,fontSize: 14)),
                ),
                ...List.generate(rows[rowIndex].length, (colIndex) {
                  return Padding(
                    padding:  EdgeInsets.symmetric(vertical: 20, horizontal: 8), // <-- increase vertical padding
                    child: Text(rows[rowIndex][colIndex] ,style: GoogleFonts.inter(color: black1111, fontWeight: FontWeight.w400,fontSize: 16)),
                  );
                }),
              ],
            );
          }),
        ],
      ),
    );
  }







}
