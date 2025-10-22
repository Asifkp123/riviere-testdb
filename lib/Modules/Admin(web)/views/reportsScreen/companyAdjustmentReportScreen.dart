import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math' as math;
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/controllers/reports_provider.dart';
import 'package:riviere/Modules/Admin(web)/models/missing_adjustment_model.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/widgets/customDropDouwnButton.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'dart:math';
import 'package:riviere/Modules/Admin(web)/controllers/pagination_provider.dart';

class CompanyAdjustmentReportScreen extends StatelessWidget {
  CompanyAdjustmentReportScreen({super.key});

  List<String> columnsForMissingAdjustment = [
    'Region',
    'Route',
    'Date&Time',
    'Staff Name',
    'Product',
    'Quantity',
    'Amount',
    'Status',
    'Remark',
  ];



  @override
  Widget build(BuildContext context) {
    final sidebarProvider = Provider.of<DashboardScreenProviderForAdmin>(context,listen: false);
    final homeProvider = Provider.of<AdminProviderTwo>(context,listen: false);
    return Scaffold(
      backgroundColor: clFFFFFF,
      body: SingleChildScrollView(
        child: Consumer<ReportsProvider>(
          builder: (context34,adminPro,child) {
            return Container(
              alignment: Alignment.centerLeft,
              padding:
              const EdgeInsets.symmetric(vertical: 18, horizontal: 8),
              decoration: BoxDecoration(
                color: whiteFFFF,
                boxShadow: [
                  BoxShadow(
                    color: cl000000.withValues(alpha: 0.12),
                    spreadRadius: 0,
                    blurRadius: 15,
                    offset: const Offset(1, 4),
                  ),
                ],
              ),
              child: Consumer<AdminWebProvider>(
                builder: (context, filterProvider, child) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.1),
                              spreadRadius: 1,
                              blurRadius: 2,
                              offset:
                                  const Offset(0, 4), // changes position of shadow
                            ),
                          ],
                        ),
                        child: Row(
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
                                : SizedBox(),
                            SizedBox(width: 16),
                            Text_Widget(
                              text: "Company Adjustment Report",
                              fontSize: 22,
                              fontweight: wt500,
                            ),
                          ],
                        ),
                      ),
                      sizedBoxHT10,
                      // Filter Chips

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Row(
                          children: [
                            Container(
                              width: 250,
                              decoration: BoxDecoration(
                                borderRadius: const BorderRadius.all(
                                  Radius.circular(30.0),
                                ),
                                // color: whiteFFFF,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.5),
                                    spreadRadius: 1,
                                    blurRadius: 2,
                                    offset: const Offset(
                                        0, 1), // changes position of shadow
                                  ),
                                ],
                              ),
                              child: const TextField(
                                decoration: InputDecoration(
                                  fillColor: whiteFFFF,
                                  filled: true,
                                  hintText: 'Search Name,ID,Building Name',
                                  prefixIcon: Padding(
                                    padding: EdgeInsets.only(left: 10.0),
                                    child: Icon(Icons.search),
                                  ),
                                  border: OutlineInputBorder(
                                    borderSide: BorderSide(color: grey),
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(30.0),
                                    ),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(color: grey),
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(30.0),
                                    ),
                                  ),
                                  disabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(color: grey),
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(30.0),
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(30.0)),
                                  ),
                                ),
                              ),
                            ),
                            sizedBoxWT10,
                            Expanded(
                              flex: 14,
                              child: Row(
                                children: [
                                  Expanded(
                                    flex: 1,
                                    child: InkWell(
                                      onTap: () {
                                        homeProvider.selectFromDate(context);
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 12),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(30),
                                          color: Colors.white,
                                          border: Border.all(color: Colors.grey),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.grey.withOpacity(0.5),
                                              spreadRadius: 1,
                                              blurRadius: 2,
                                              offset: const Offset(0, 1),
                                            ),
                                          ],
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceAround,
                                          children: [
                                            Text(
                                              homeProvider
                                                  .formattedSelectedFromDate,
                                              style: TextStyle(
                                                fontSize: 15,
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            SizedBox(width: 5),
                                            Icon(
                                              Icons.calendar_month,
                                              color: grey5454,
                                              size: 24,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 16.0),
                                  Expanded(
                                    flex: 1,
                                    child: InkWell(
                                      onTap: () {
                                        homeProvider.selectToDate(context);
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 12),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(30),
                                          color: Colors.white,
                                          border: Border.all(color: Colors.grey),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.grey.withOpacity(0.5),
                                              spreadRadius: 1,
                                              blurRadius: 2,
                                              offset: const Offset(0, 1),
                                            ),
                                          ],
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceAround,
                                          children: [
                                            Text(
                                              homeProvider.formattedSelectedToDate,
                                              style: TextStyle(
                                                fontSize: 15,
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            SizedBox(width: 5),
                                            Icon(
                                              Icons.calendar_month,
                                              color: grey5454,
                                              size: 24,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 16.0),
                                  Expanded(
                                      flex: 1,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(30),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.grey.withOpacity(0.5),
                                              spreadRadius: 1,
                                              blurRadius: 2,
                                              offset: const Offset(0, 1),
                                            ),
                                          ],
                                        ),
                                        child: DropdownButtonExample(
                                          options: [
                                            'Selected Region',
                                            'All',
                                            'Dubai',
                                            'Sharjah',
                                            'Al Ain',
                                            'Ajman',
                                            'Abu Dhabi'
                                          ],
                                          initialValue: 'Selected Region',
                                        ),
                                      )),
                                  SizedBox(width: 16.0),
                                  Expanded(
                                      flex: 1,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(30),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.grey.withOpacity(0.5),
                                              spreadRadius: 1,
                                              blurRadius: 2,
                                              offset: const Offset(0, 1),
                                            ),
                                          ],
                                        ),
                                        child: CustomAutocomplete(
                                          showTitle: false,
                                          title: "",
                                          hintText: "Select Route",
                                          options: const [
                                            '101',
                                            '102',
                                            '103',
                                            '104',
                                            '105',
                                            '106'
                                          ],
                                          onSelected: (String selection) {},
                                          borderRadius: 30,
                                          borderColor: grey,
                                        ),
                                      )),
                                ],
                              ),
                            ),

                            SizedBox(width: 10.0),
                            // Expanded(flex: 2, child: SizedBox()),
                            Row(
                              children: [
                                InkWell(
                                  onTap: (){
                                    adminPro.fetchInitialMissingAdjustment();
                                  },
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                        vertical: 12, horizontal: 15),
                                    decoration: BoxDecoration(
                                        color: blue3F9D,
                                        borderRadius: BorderRadius.circular(27)),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.search,
                                          color: whiteFFFF,
                                        ),
                                        sizedBoxWT5,
                                        Text_Widget(
                                          text: 'Search',
                                          fontSize: 15,
                                          fontweight: FontWeight.w500,
                                          color: whiteF4F4,
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10.0),
                                Container(
                                    height: 50,
                                    width: 50,
                                    padding: EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      border: Border.all(color: grey),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Center(
                                      child: Icon(
                                        Icons.replay,
                                        size: 30,
                                        color: black0000,
                                      ),
                                    )),
                              ],
                            ),
                            sizedBoxWT10,
                            Container(
                              padding: EdgeInsets.symmetric(
                                  vertical: 12, horizontal: 12),
                              decoration: BoxDecoration(
                                  color: whiteFFFF,
                                  borderRadius: BorderRadius.circular(30),
                                  border: Border.all(color: blue3F9D)),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    'assets/icons/excel.png',
                                    scale: 4,
                                    color: blue3F9D,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      sizedBoxHT10,
                      Padding(
                        padding: const EdgeInsets.only(
                            left: 16.0, bottom: 16.0, right: 16.0),
                        child: Row(
                          children: [
                            Row(
                              children: ['Missing Adjustment', 'Lost Adjustment']
                                  .map((filter) {
                                return Padding(
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 4),
                                  child: InkWell(
                                    onTap: () {
                                      filterProvider
                                          .setSelectedCompanyAdjustmentFilter(
                                              filter);
                                    },
                                    child: Container(
                                      height: 45,
                                      // width: 100,
                                      padding: const EdgeInsets.only(
                                          top: 8, bottom: 8, left: 16, right: 16),
                                      decoration: BoxDecoration(
                                        color: filterProvider
                                                    .selectedCompanyAdjustmentFilter ==
                                                filter
                                            ? const Color(0xFF3F9DE0)
                                            : Colors.white,
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(0.2),
                                            blurRadius: 6,
                                            spreadRadius: -0.25,
                                            offset: const Offset(0, 4),
                                          ),
                                        ],
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Text(
                                            filter,
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                              color: filterProvider
                                                          .selectedCompanyAdjustmentFilter ==
                                                      filter
                                                  ? Colors.white
                                                  : Colors.black,
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                            sizedBoxHT10,
                            Expanded(
                                flex: 1,
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(30),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey.withOpacity(0.5),
                                        spreadRadius: 1,
                                        blurRadius: 2,
                                        offset: const Offset(0, 1),
                                      ),
                                    ],
                                  ),
                                  child: DropdownButtonExample(
                                    options: [
                                      'Selected Product',
                                      'All',
                                      'Pet Bottles',
                                      'Five Gallon',
                                      'Hot & Cool Dispenser',
                                      'Bottle Rack',
                                      'Manual Pump',
                                      'Tissue',
                                      'Mini Water Dispenser'
                                    ],
                                    initialValue: 'Selected Product',
                                  ),
                                )),
                            sizedBoxWT10,
                            Expanded(
                                flex: 1,
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(30),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey.withOpacity(0.5),
                                        spreadRadius: 1,
                                        blurRadius: 2,
                                        offset: const Offset(0, 1),
                                      ),
                                    ],
                                  ),
                                  child: TextField(
                                    inputFormatters: [
                                      FilteringTextInputFormatter.digitsOnly
                                    ],
                                    maxLength: 6,
                                    decoration: InputDecoration(
                                      fillColor: whiteFFFF,
                                      filled: true,
                                      hintText: 'Number of Bottles',
                                      counterText: '',
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(30.0),
                                        borderSide: BorderSide(color: Colors.grey),
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(30.0),
                                        borderSide: BorderSide(color: Colors.grey),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(30.0),
                                        borderSide: BorderSide(color: Colors.grey),
                                      ),
                                    ),
                                    keyboardType: TextInputType.phone,
                                  ),
                                )),
                            sizedBoxWT10,
                            Expanded(
                                flex: 1,
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(30),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey.withOpacity(0.5),
                                        spreadRadius: 1,
                                        blurRadius: 2,
                                        offset: const Offset(0, 1),
                                      ),
                                    ],
                                  ),
                                  child: DropdownButtonExample(
                                    options: [
                                      'Customer Type',
                                      'Residence Customer',
                                      'Corporate customer',
                                      'Watch Man',
                                      'Shop',
                                    ],
                                    initialValue: 'Customer Type',
                                  ),
                                )),
                            sizedBoxWT10,
                            Expanded(
                                flex: 1,
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(30),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey.withOpacity(0.5),
                                        spreadRadius: 1,
                                        blurRadius: 2,
                                        offset: const Offset(0, 1),
                                      ),
                                    ],
                                  ),
                                  child: DropdownButtonExample(
                                    options: [
                                      'Service Day',
                                      'Monday',
                                      'Tuesday',
                                      'Wednesday',
                                      'Thursday',
                                      'Saturday',
                                      'Sunday',
                                    ],
                                    initialValue: 'Service Day',
                                  ),
                                )),
                            sizedBoxWT10,
                            Expanded(
                                flex: 1,
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(30),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey.withOpacity(0.5),
                                        spreadRadius: 1,
                                        blurRadius: 2,
                                        offset: const Offset(0, 1),
                                      ),
                                    ],
                                  ),
                                  child: DropdownButtonExample(
                                    options: [
                                      'Salesman',
                                      'George King',
                                      'Sarah Hall',
                                      'Henry Scott',
                                      'Laura Young',
                                      'Irene Baker',
                                      'Kevin Nelson',
                                      'Jackie Perez',
                                      'Louis Turner',
                                      'Karen Roberts',
                                      'Mark Phillips',
                                      'Jackie Evans'
                                    ],
                                    initialValue: 'Salesman',
                                  ),
                                )),
                          ],
                        ),
                      ),
                      _buildDataTable(columnsForMissingAdjustment,
                          convertMissingAdjustmentReportToRows(adminPro.filterMissingAdjustmentList), context),
                      // Data Table
                      // Padding(
                      //   padding: const EdgeInsets.symmetric(horizontal: 16),
                      //   child: _getTableForFilter(
                      //       filterProvider.selectedCompanyAdjustmentFilter,
                      //       context),
                      // ),

                      // Padding(
                      //   padding: const EdgeInsets.all(16),
                      //   child: _buildPagination(
                      //       filterProvider.selectedCompanyAdjustmentFilter ==
                      //               'Missing Adjustment'
                      //           ? rowsForMissingAdjustment
                      //           : rowDataForLostAdjustment),
                      // ),
                    ],
                  );
                },
              ),
            );
          }
        ),
      ),
    );
  }

  Widget _buildDataTable(
      List<String> columns, List<List<String>> rows, BuildContext context) {
    if (rows.isEmpty) {
      return SizedBox(
        width: double.infinity,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text(
                'No Data Found!',
                style: GoogleFonts.poppins(color: black1111, fontWeight: FontWeight.w600,fontSize: 14)
            ),
          ),
        ),
      );
    }

    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints:
          BoxConstraints(minWidth: MediaQuery.of(context).size.width - 32),
          child: Theme(
            data: Theme.of(context).copyWith(
              dataTableTheme: DataTableThemeData(
                headingTextStyle:  GoogleFonts.poppins(color: black1111, fontWeight: FontWeight.w600,fontSize: 14),

                dataTextStyle:  GoogleFonts.poppins(color: black1111, fontWeight: FontWeight.w400,fontSize: 15),
                horizontalMargin: 12,
                columnSpacing: 20,
                dividerThickness: 0.5,
                headingRowColor: MaterialStateProperty.all(blueF3FF),
              ),
            ),
            child: DataTable(
              border: TableBorder.all(
                color: Colors.white,
                width: 1.5,
              ),
              decoration: const BoxDecoration(
                color: Colors.white,
              ),
              columns: [
                ...columns.map((column) => DataColumn(
                  label: Text(
                      column,
                      style: GoogleFonts.poppins(color: black1111, fontWeight: FontWeight.w600,fontSize: 14)
                  ),
                )),
              ],
              rows: List.generate(
                rows.length,
                    (index) => DataRow(
                  color: MaterialStateProperty.all(
                    index.isEven ? clFFFFFF : whiteF7F7,
                  ),
                  cells: [
                    ...rows[index].map((cell) => DataCell(Text(
                        cell,
                        style: GoogleFonts.poppins(color: black1111, fontWeight: FontWeight.w400,fontSize: 15)
                    ))),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }


  List<List<String>> convertMissingAdjustmentReportToRows(
      List<MissingAdjustmentModel> reports,
      ) {
    List<List<String>> rows = [];

    for (var report in reports) {
      if (report.otherProducts.isEmpty) {
        // If no products, still add a row with empty product info
        rows.add([
          report.regionName,
          report.routeNumbers.join(', '),
          DateFormat('dd-MM-yyyy HH:mm').format(report.addedDate),
          report.addedByName,
          '-', // Product
          '-', // Quantity
          '-', // Amount
          report.status,
          report.remark,
        ]);
      } else {
        for (var product in report.otherProducts) {
          rows.add([
            report.regionName,
            report.routeNumbers.join(', '),
            DateFormat('dd-MM-yyyy HH:mm').format(report.addedDate),
            report.addedByName,
            product.productName,
            product.quantity.toString(),
            product.price.toString(),
            report.status,
            report.remark,
          ]);
        }
      }
    }

    return rows;
  }




}
