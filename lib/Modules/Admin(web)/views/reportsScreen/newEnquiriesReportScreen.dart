import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/serviceAgreementReportScreen.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../Constants/report_section_widgets.dart';
import '../../../Customer Care Manager(web)/views/widgets/customDropDouwnButton.dart';
import '../../controllers/admin_controllers.dart';
import '../../controllers/admin_web_controller.dart';
import '../../models/new_enquiry_report_model.dart';
import '../../widgets/custom_dropdown_widget.dart';
import 'allCustomersScreen.dart';

class NewEnquiriesReportScreen extends StatelessWidget {
  NewEnquiriesReportScreen({super.key});


  List<String> headingsForCustomerConsumption = [
    "SL",
    'Region',
    'Route',
    'Date&Time',
    'Staff Type',
    'Staff Name',
    'Customer Type',
    'Customer Name',
    'Customer ID',
    'Phone Number',
    'Service Day',
    'DSR Bottles',
    'Foc',
    'M-Foc',
    'Address',
    'Building Name',
    'Building Number',
    'Floor',
    'Room Number',
  ];



  @override
  Widget build(BuildContext context) {
    final sidebarProvider = Provider.of<DashboardScreenProviderForAdmin>(context, listen: false);
    return Scaffold(
      backgroundColor: clFFFFFF,
      body: Column(
        children: [
          Container(
            alignment: Alignment.centerLeft,
            padding:
            const EdgeInsets.symmetric(vertical: 18, horizontal: 8),
            decoration: BoxDecoration(
              color: whiteFFFF,
              boxShadow: [
                BoxShadow(
                  color: cl000000.withOpacity(0.12),
                  spreadRadius: 0,
                  blurRadius: 15,
                  offset: const Offset(1, 4),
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
                          'assets/web/arrow-right-double.png',
                          scale: 4,
                        )),
                  ),
                )
                    : const SizedBox(),
                sizedBoxWT16,
                Text_Widget(
                  text: "New Enquiries Report",
                  fontSize: 22,
                  fontweight: wt500,
                ),
              ],
            ),
          ),
          sizedBoxHT10,
          Expanded(
            child: SingleChildScrollView(
              child: Container(
                decoration: const BoxDecoration(
                  color: clFFFFFF,

                ),
                child: Consumer<AdminProvider>(
                  builder: (context1, adminPro, child) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 16),
                          child: LayoutBuilder(
                            builder: (context, constraints) {
                              final width = constraints.maxWidth;
                              return Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Wrap(
                                      spacing: 12,
                                      runSpacing: 12,
                                      children: [
                                        CustomSearchField(
                                          controller:adminPro.enquirySearchController,
                                          hintText: 'Search Name, ID, Building Name',
                                        ),
                                        CustomFilterButton(
                                          text:   adminPro.fromEnquiryReportDate != null && adminPro.toEnquiryReportDate != null
                                              ? (DateFormat('dd/MM/yyyy').format(adminPro.fromEnquiryReportDate!) == DateFormat('dd/MM/yyyy').format(adminPro.toEnquiryReportDate!)
                                              ? DateFormat('dd/MM/yyyy').format(adminPro.fromEnquiryReportDate!)
                                              : '${DateFormat('dd/MM/yyyy').format(adminPro.fromEnquiryReportDate!)} - ${DateFormat('dd/MM/yyyy').format(adminPro.toEnquiryReportDate!)}')
                                              : 'Select Date Range',
                                          onTap: () {
                                            adminPro.selectDateRangeEnquiryReport(context);
                                          },
                                          trailingIcon: Icons.calendar_month,
                                          iconColor: const Color(0xff545454),
                                          width: 250,
                                        ),
                                        CustomDropdownButton(
                                          onChanged: (v) => adminPro
                                              .onRegionNewEnquiryChanged(
                                              v),
                                          options: adminPro.regionListForRepost,
                                          initialValue: adminPro
                                              .selectedRegionForCustomerReport,
                                          hintText: "Region",
                                          width: 120,
                                          onSelected: (String value) =>
                                              adminPro.onRegionNewEnquiryChanged(value),
                                        ),
                                        CustomDropdownButton(
                                          width:110,
                                          key: ValueKey(adminPro.selectedRegionForCustomerReport),
                                          onChanged: (v) => adminPro
                                              .setSelectedRouteForCustomerReport(
                                              v ?? 'Route'),
                                          hintText: "Route",
                                          options: adminPro.getRoutesByRegion(
                                              context,
                                              adminPro
                                                  .selectedRegionForCustomerReport),
                                          onSelected: (String? selection) {
                                            if (selection != null) {
                                              adminPro
                                                  .setSelectedRouteForCustomerReport(
                                                  selection);
                                            }
                                          },
                                        ),
                                        CustomDropdownButton(
                                          options:const [
                                            'Residence Customer',
                                            'Corporate customer',
                                            'Watch Man',
                                            'Shop',
                                          ],
                                          initialValue: adminPro.selectedCustomerTypeForReport,
                                          hintText: "Customer Type",
                                          width: 160,
                                          onSelected: (String? selection) {
                                            if (selection != null) {
                                              adminPro.setSelecteedCustomerTypeForCustomerReport(
                                                  selection);
                                              print('Selected type: $selection');
                                            }},

                                        ),

                                        // CustomDropdownButton(
                                        //   options:adminPro.staffTypes,
                                        //
                                        //   initialValue: adminPro.selectedStaffTypeReport,
                                        //   hintText: "Staff Type",
                                        //   width: 160,
                                        //   onSelected: (String? selection) {
                                        //     if (selection != null) {
                                        //       adminPro.setSelectedStaffTypeReport(
                                        //           selection);
                                        //       adminPro.fetchExecutivesByRegion(adminPro.selectedRegionForCustomerReport,selection);
                                        //       print('Selected type: $selection');
                                        //     }},
                                        //
                                        // ),
                                        Consumer<AdminProvider>(
                                            builder: (context, adminController, _) {
                                            return SizedBox(
                                              width: 210,
                                              height: 50,
                                              child: CustomDropdownWidget(
                                                title: '',
                                                showTitle: false,
                                                borderColor: grey9B9B,
                                                borderRadius: 30,
                                                width: 250,
                                                label: 'Staff Type',
                                                textColor: black1B1F,
                                                fontSize: 13,
                                                fontWeight: wt400,
                                                selectedValue:
                                                adminController.selectedStaffTypeReport,
                                                onChanged: (val) {
                                                  adminController.setSelectedStaffTypeReport(val!);
                                                  adminController.setSelectedExecutive('');
                                                },
                                                items: const [
                                                  'Sales Executive',
                                                  'Customer Care',
                                                  'Salesman',
                                                  'Driver'
                                                ],
                                                showShadow: true,
                                              ),
                                            );
                                          }
                                        ),
                                        Consumer<AdminProvider>(
                                          builder: (context, adminController, _) {
                                            return SizedBox(
                                              width: 220,
                                              height: 50,
                                              child: CustomAutocompleteForRoute(
                                                title: '',
                                                showTitle: false,
                                                borderColor: grey9B9B,
                                                borderRadius: 30,
                                                width: 250,
                                                hintText: 'Customer Name',
                                                hintTextColor: grey5454,
                                                hintTextSize: 16,
                                                hintTextWeight: wt400,
                                                options: adminController.newEnquiryReportCustomerNameList,
                                                controller: adminController.newEnquiryCustomerNameFilterCT,
                                                onSelected: (val) {
                                                  adminController.setSelectedNewEnquiryCustomerName(val);
                                                },
                                                onChanged: (val) {
                                                  if (val.isEmpty) {
                                                    adminController.setSelectedNewEnquiryCustomerName(null);
                                                  }
                                                },
                                                showShadow: true,
                                              ),
                                            );
                                          }
                                        ),
                                        Consumer<AdminProvider>(
                                            builder: (context,adminController,_) {
                                            return SizedBox(
                                              width: 210,
                                              height: 50,
                                              child: CustomAutocompleteForRoute(
                                                title: '',
                                                showTitle: false,
                                                borderColor: grey9B9B,
                                                borderRadius: 30,
                                                width: 250,
                                                hintText: 'Location',
                                                hintTextColor: grey5454,
                                                hintTextSize: 16,
                                                hintTextWeight: wt400,
                                                options: adminController.NewEnquiryReportLocationList,
                                                controller:
                                                adminController.NewEnquiryReportLocationFilterCT,
                                                onSelected: (val) {
                                                  adminController.setSelectedNewEnquiryLocation(val);
                                                },
                                                onChanged: (val) {
                                                  if (val.isEmpty) {
                                                    adminController.setSelectedNewEnquiryLocation(null);
                                                  }
                                                },
                                                showShadow: true,
                                              ),
                                            );
                                          }
                                        ),
                                        GestureDetector(
                                          onTap: () {
                                            adminPro.toggleFoc();

                                            adminPro.fetchInitialNewEnquiryReport(
                                              fromPetBottle: adminPro.isPetBottleFilterClicked?"Yes":null,
                                              fromPetBottleFoc: adminPro.isPetBottleFocFilterClicked?"All":null,
                                              foc: adminPro.selectedFocForReport,
                                              mFoc: adminPro.selectedMFocForReport,
                                              staffType: adminPro.selectedStaffTypeReport,
                                              salesExecutiveQuery: adminPro.selectedExecutive,
                                              fromDate: adminPro.fromEnquiryReportDate,
                                              toDate: adminPro.toEnquiryReportDate,
                                              queryText: adminPro.enquirySearchController.text,
                                              regionQuery:adminPro.selectedRegionForCustomerReport,
                                              routeNumber: adminPro.selectedRouteNoForReport,
                                              customerTypeQuery:adminPro.selectedCustomerTypeForReport,
                                              locationQuery: adminPro.selectedNewEnquiryLocation,
                                              customerNameQuery: adminPro.selectedNewEnquiryCustomerName,

                                            );
                                          },
                                          child: Container(
                                            width: 140,
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 10,
                                              vertical: 15,
                                            ),
                                            decoration: BoxDecoration(
                                              color: adminPro.isFocSelected
                                                  ? blue3F9D
                                                  : whiteFFFF,
                                              borderRadius: BorderRadius.circular(26),
                                              border: Border.all(color: grey9B9B),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.grey.withOpacity(0.5),
                                                  spreadRadius: 1,
                                                  blurRadius: 2,
                                                  offset: const Offset(0, 1),
                                                ),
                                              ],
                                            ),
                                            child: Center(
                                              child: Text_Widget(
                                                text: 'FOC',
                                                fontSize: 12,
                                                color: adminPro.isFocSelected
                                                    ? whiteFFFF
                                                    : Colors.black,
                                              ),
                                            ),
                                          ),
                                        ),
                                        GestureDetector(
                                          onTap: () {
                                            adminPro.toggleMFoc();

                                            adminPro.fetchInitialNewEnquiryReport(
                                              fromPetBottle: adminPro.isPetBottleFilterClicked?"Yes":null,
                                              fromPetBottleFoc: adminPro.isPetBottleFocFilterClicked?"All":null,
                                              foc: adminPro.selectedFocForReport,
                                              mFoc: adminPro.selectedMFocForReport,
                                              staffType: adminPro.selectedStaffTypeReport,
                                              salesExecutiveQuery: adminPro.selectedExecutive,
                                              fromDate: adminPro.fromEnquiryReportDate,
                                              toDate: adminPro.toEnquiryReportDate,
                                              queryText: adminPro.enquirySearchController.text,
                                              regionQuery:adminPro.selectedRegionForCustomerReport,
                                              routeNumber: adminPro.selectedRouteNoForReport,
                                              customerTypeQuery:adminPro.selectedCustomerTypeForReport,
                                              locationQuery: adminPro.selectedNewEnquiryLocation,
                                              customerNameQuery: adminPro.selectedNewEnquiryCustomerName,

                                            );
                                          },
                                          child: Container(
                                            width: 140,
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 10,
                                              vertical: 15,
                                            ),
                                            decoration: BoxDecoration(
                                              color: adminPro.isMFocSelected
                                                  ? blue3F9D
                                                  : whiteFFFF,
                                              borderRadius: BorderRadius.circular(26),
                                              border: Border.all(color: grey9B9B),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.grey.withOpacity(0.5),
                                                  spreadRadius: 1,
                                                  blurRadius: 2,
                                                  offset: const Offset(0, 1),
                                                ),
                                              ],
                                            ),
                                            child: Center(
                                              child: Text_Widget(
                                                text: 'MFOC',
                                                fontSize: 12,
                                                color: adminPro.isMFocSelected
                                                    ? whiteFFFF
                                                    : Colors.black,
                                              ),
                                            ),
                                          ),
                                        ),
                                        Consumer<AdminProvider>(
                                            builder: (context, adminPro, _) {
                                              return GestureDetector(
                                                onTap: () {
                                                  adminPro.setPetBottle();
                                                  adminPro.fetchInitialNewEnquiryReport(
                                                    fromPetBottle: adminPro.isPetBottleFilterClicked?"Yes":null,
                                                    fromPetBottleFoc: adminPro.isPetBottleFocFilterClicked?"All":null,
                                                    foc: adminPro.selectedFocForReport,
                                                    mFoc: adminPro.selectedMFocForReport,
                                                    staffType: adminPro.selectedStaffTypeReport,
                                                    salesExecutiveQuery: adminPro.selectedExecutive,
                                                    fromDate: adminPro.fromEnquiryReportDate,
                                                    toDate: adminPro.toEnquiryReportDate,
                                                    queryText: adminPro.enquirySearchController.text,
                                                    regionQuery:adminPro.selectedRegionForCustomerReport,
                                                    routeNumber: adminPro.selectedRouteNoForReport,
                                                    customerTypeQuery:adminPro.selectedCustomerTypeForReport,
                                                    locationQuery: adminPro.selectedNewEnquiryLocation,
                                                    customerNameQuery: adminPro.selectedNewEnquiryCustomerName,

                                                  );
                                                  },
                                                child: Container(
                                                  width:180,
                                                  padding: const EdgeInsets.symmetric(
                                                      horizontal: 10, vertical: 15),
                                                  decoration: BoxDecoration(
                                                    color: adminPro.isPetBottleFilterClicked
                                                        ? blue3F9D
                                                        : whiteFFFF,
                                                    borderRadius: BorderRadius.circular(26),
                                                    border: Border.all(color: grey9B9B),
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: Colors.grey.withOpacity(0.5),
                                                        spreadRadius: 1,
                                                        blurRadius: 2,
                                                        offset: const Offset(0, 1),
                                                      ),
                                                    ],
                                                  ),
                                                  child: Center(
                                                    child: Text_Widget(
                                                      text: 'Pet bottle customers',
                                                      fontSize: 12,
                                                      color: adminPro.isPetBottleFilterClicked
                                                          ? whiteFFFF
                                                          : grey5454,
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }
                                        ),
                                        Consumer<AdminProvider>(
                                            builder: (context, adminPro, child) {

                                              return GestureDetector(
                                                onTap: () {
                                                  adminPro.setPetBottleFoc();
                                                  adminPro.fetchInitialNewEnquiryReport(
                                                    fromPetBottle: adminPro.isPetBottleFilterClicked?"Yes":null,
                                                    fromPetBottleFoc: adminPro.isPetBottleFocFilterClicked?"All":null,
                                                    foc: adminPro.selectedFocForReport,
                                                    mFoc: adminPro.selectedMFocForReport,
                                                    staffType: adminPro.selectedStaffTypeReport,
                                                    salesExecutiveQuery: adminPro.selectedExecutive,
                                                    fromDate: adminPro.fromEnquiryReportDate,
                                                    toDate: adminPro.toEnquiryReportDate,
                                                    queryText: adminPro.enquirySearchController.text,
                                                    regionQuery:adminPro.selectedRegionForCustomerReport,
                                                    routeNumber: adminPro.selectedRouteNoForReport,
                                                    customerTypeQuery:adminPro.selectedCustomerTypeForReport,
                                                    locationQuery: adminPro.selectedNewEnquiryLocation,
                                                    customerNameQuery: adminPro.selectedNewEnquiryCustomerName,

                                                  );
                                                },
                                                child: Container(
                                                  width:180,
                                                  padding: const EdgeInsets.symmetric(
                                                      horizontal: 10, vertical: 15),
                                                  decoration: BoxDecoration(
                                                    color: adminPro.isPetBottleFocFilterClicked
                                                        ? blue3F9D
                                                        : whiteFFFF,
                                                    borderRadius: BorderRadius.circular(26),
                                                    border: Border.all(color: grey9B9B),
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: Colors.grey.withOpacity(0.5),
                                                        spreadRadius: 1,
                                                        blurRadius: 2,
                                                        offset: const Offset(0, 1),
                                                      ),
                                                    ],
                                                  ),
                                                  child: Center(
                                                    child: Text_Widget(
                                                      text: 'Pet bottle foc',
                                                      fontSize: 12,
                                                      color: adminPro.isPetBottleFocFilterClicked
                                                          ? whiteFFFF
                                                          : Colors.black,
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }
                                        ),

                                      ],
                                    ),
                                  ),
                                  sizedBoxWT12,
                                  Row(
                                    children: [
                                      SearchButton(
                                        onTap: () =>
                                            adminPro.fetchInitialNewEnquiryReport(
                                              fromPetBottle: adminPro.isPetBottleFilterClicked?"Yes":null,
                                              fromPetBottleFoc: adminPro.isPetBottleFocFilterClicked?"All":null,

                                              foc: adminPro.selectedFocForReport,
                                              mFoc: adminPro.selectedMFocForReport,
                                              staffType: adminPro.selectedStaffTypeReport,
                                              salesExecutiveQuery: adminPro.selectedExecutive,
                                              fromDate: adminPro.fromEnquiryReportDate,
                                              toDate: adminPro.toEnquiryReportDate,
                                              queryText: adminPro.enquirySearchController.text,
                                              regionQuery:adminPro.selectedRegionForCustomerReport,
                                              routeNumber: adminPro.selectedRouteNoForReport,
                                              customerTypeQuery:adminPro.selectedCustomerTypeForReport,
                                              locationQuery: adminPro.selectedNewEnquiryLocation,
                                              customerNameQuery: adminPro.selectedNewEnquiryCustomerName,
                                            ),
                                      ),
                                      sizedBoxWT12,
                                      RefreshButton(onTap: adminPro.refreshNewEnquiryReport),
                                      sizedBoxWT12,
                                      ExcelDownloadButton(onTap: (){
                                        adminPro.downloadFilteredNewEnquiryAsExcelWebApi(
                                          fromPetBottle: adminPro.isPetBottleFilterClicked?"Yes":null,
                                          fromPetBottleFoc: adminPro.isPetBottleFocFilterClicked?"All":null,
                                          foc: adminPro.selectedFocForReport,
                                          mFoc: adminPro.selectedMFocForReport,
                                          staffType: adminPro.selectedStaffTypeReport,
                                          salesExecutiveQuery: adminPro.selectedExecutive,
                                          fromDate: adminPro.fromEnquiryReportDate,
                                          toDate: adminPro.toEnquiryReportDate,
                                          queryText: adminPro.enquirySearchController.text,
                                          regionQuery:adminPro.selectedRegionForCustomerReport,
                                          routeNumber: adminPro.selectedRouteNoForReport,
                                          customerTypeQuery:adminPro.selectedCustomerTypeForReport,
                                          locationQuery: adminPro.selectedNewEnquiryLocation,
                                          customerNameQuery: adminPro.selectedNewEnquiryCustomerName,
                                        );

                                      }),
                                    ],
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                        Consumer<AdminProvider>(
                          builder: (context,adminPro,child) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              child: _buildDataTable(headingsForCustomerConsumption,
                                  convertEnquiryReportToRows(adminPro.filterNewEnquiryReportList), context),
                            );
                          }
                        ),

                      ],
                    );
                  },
                ),
              ),
            ),
          ),
          Consumer<AdminProvider>(
              builder: (context,va,child) {
                return Padding(
                    padding: const EdgeInsets.all(16),
                    child:  va.isLoadingEnquiry?const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(color: blue0DED,
                        // constraints: BoxConstraints(minHeight: 24,minWidth: 24),
                      ),
                    )
                        :PaginationEnquiryWidget()
                );
              }
          ),
        ],
      ),
    );
  }
  List<List<String>> convertEnquiryReportToRows(List<NewEnquiryReportModel> reports,) {

    return reports.map((report) {
      return [
        report.serialNo?.toString() ?? '-',
        report.region,
        report.route,
        report.dateTime != null ? DateFormat('dd-MM-yyyy hh:mm a').format(report.dateTime!) : '-',
        report.staff,
        report.salesExecutive,
        report.customerType,
        report.customerName,
        report.customerId,
        report.phoneNumber,
        report.serviceDay.join(', '),
        report.dsrBottles.toString(),
        report.foc.toString(),
        report.mFoc.toString(),
        report.address,
        report.buildingName,
        report.buildingNumber,
        report.floor,
        report.roomNumber,

      ];
    }).toList();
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

}
class PaginationEnquiryWidget extends StatelessWidget {
  const PaginationEnquiryWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, provider, child) {
        return FirestorePaginationWidget(
          totalDocCount: provider.newEnquiryDocCount,
          pageSize: provider.newEnquiryPageSize,
          currentPageIndex: provider.newEnquiryCurrentPageIndex,
          isLoading: provider.isLoadingEnquiry,
          callType: '',
          onPageSelected: (pageIndex, callType) {
            provider.fetchNewEnquiryReportAtPage(
              fromPetBottle: provider.isPetBottleFilterClicked?"Yes":null,
              fromPetBottleFoc: provider.isPetBottleFocFilterClicked?"All":null,


              pageIndex,
              staffType: provider.selectedStaffTypeReport,
              foc: provider.selectedFocForReport,
              mFoc: provider.selectedMFocForReport,
              salesExecutiveQuery: provider.selectedExecutive,
              fromDate: provider.fromEnquiryReportDate,
              toDate: provider.toEnquiryReportDate,
              queryText: provider.enquirySearchController.text,
              regionQuery:provider.selectedRegionForCustomerReport,
              routeNumber: provider.selectedRouteNoForReport,
              customerTypeQuery:provider.selectedCustomerTypeForReport,
              locationQuery: provider.selectedNewEnquiryLocation,
              customerNameQuery: provider.selectedNewEnquiryCustomerName,


            );
          },
          onPreviousPage: () {
            provider.fetchNewEnquiryReportAtPage(
              provider.newEnquiryCurrentPageIndex - 1,
              fromPetBottle: provider.isPetBottleFilterClicked?"Yes":null,
              fromPetBottleFoc: provider.isPetBottleFocFilterClicked?"All":null,


              staffType: provider.selectedStaffTypeReport,
              foc: provider.selectedFocForReport,
              mFoc: provider.selectedMFocForReport,
              salesExecutiveQuery: provider.selectedExecutive,
              fromDate: provider.fromEnquiryReportDate,
              toDate: provider.toEnquiryReportDate,
              queryText: provider.enquirySearchController.text,
              regionQuery:provider.selectedRegionForCustomerReport,
              routeNumber: provider.selectedRouteNoForReport,
              customerTypeQuery:provider.selectedCustomerTypeForReport,
              locationQuery: provider.selectedNewEnquiryLocation,
              customerNameQuery: provider.selectedNewEnquiryCustomerName,

            );
          },
          onNextPage: (callType) {
            provider.fetchNewEnquiryReportAtPage(
              provider.newEnquiryCurrentPageIndex + 1,
              fromPetBottle: provider.isPetBottleFilterClicked?"Yes":null,
              fromPetBottleFoc: provider.isPetBottleFocFilterClicked?"All":null,
              staffType: provider.selectedStaffTypeReport,
              foc: provider.selectedFocForReport,
              mFoc: provider.selectedMFocForReport,
              salesExecutiveQuery: provider.selectedExecutive,
              fromDate: provider.fromEnquiryReportDate,
              toDate: provider.toEnquiryReportDate,
              queryText: provider.enquirySearchController.text,
              regionQuery:provider.selectedRegionForCustomerReport,
              routeNumber: provider.selectedRouteNoForReport,
              customerTypeQuery:provider.selectedCustomerTypeForReport,
              locationQuery: provider.selectedNewEnquiryLocation,
              customerNameQuery: provider.selectedNewEnquiryCustomerName,

            );
          },
          selectedColor: const Color(0xFF3F9DFF),
          unselectedColor: Colors.white,
          borderColor: const Color(0xFF9B9B9B),
          textColor: const Color(0xFF111111),
          selectedTextColor: Colors.white,
        );
      },
    );
  }
}

