import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/serviceAgreementReportScreen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../Constants/report_section_widgets.dart';
import '../../../Branch Manager (web)/views/CRM/views/agentScreen/widgets/DropDouwnButtonExapmle.dart';
import '../../controllers/admin_controllers.dart';
import '../../models/adminModels.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';

class AllCustomersScreen extends StatefulWidget {
  const AllCustomersScreen({super.key});

  @override
  State<AllCustomersScreen> createState() => _AllCustomersScreenState();
}

class _AllCustomersScreenState extends State<AllCustomersScreen> {
  List<String> headingsForCustomerConsumption = [
    'SL',
    'Added Date',
    'Region',
    'Route',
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
    'Sales Executive',
    'Active Date',
    'Products',
    // 'Deposit Gallon Bottle',
    // 'Facility Gallon Bottle',
    // 'Facility Hot & Cool Dispenser',
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final adminPro = Provider.of<AdminProvider>(context, listen: false);
      adminPro.fetchAndAddSalesExecutiveNames();
      adminPro.fetchAndAddSalesManNames();
      adminPro.fetchStaffForPhoneOrderFilter();
      adminPro.fetchInitialCustomersReport(
        fromPetBottle: adminPro.isPetBottleFilterClicked ? "Yes" : null,
        fromPetBottleFoc: adminPro.isPetBottleFocFilterClicked ? "All" : null,
        foc: adminPro.selectedFocForReport,
        mFoc: adminPro.selectedMFocForReport,
        statusQuery: adminPro.selectedCustomerStatus,
        salesExecutiveQuery: adminPro.selectedValueforreport,
        routeNumber: adminPro.selectedRouteNoForReport,
        customerTypeQuery: adminPro.selectedCustomerTypeForReport,
        serviceDayQuery: adminPro.selectedServiceDayForReport,
        regionQuery: adminPro.selectedRegionForCustomerReport,
        queryText: adminPro.searchControllerforCustomerReport.text,
        fromDate: adminPro.fromCustomerReportDate,
        toDate: adminPro.toCustomerReportDate,
        dsrBottlesQuery: adminPro.dsrbottlecontroller.text,
        staffTypeQuery: adminPro.selectedStaffTypeReport,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: clFFFFFF,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Consumer<DashboardScreenProviderForAdmin>(
              builder: (context32, sidebarProvider, child) {
            return Container(
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 8),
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
                                  'assets/arrow-right-double.png',
                                  scale: 4,
                                )),
                          ),
                        )
                      : const SizedBox(),
                  sizedBoxWT16,
                  Text_Widget(
                    text: "All Customers Report",
                    fontSize: 22,
                    fontweight: wt500,
                  ),
                ],
              ),
            );
          }),
          sizedBoxHT10,
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: clFFFFFF,
              ),
              child: Consumer<AdminProvider>(
                builder: (context1, adminPro, child) {
                  if (adminPro.phoneOrderStaffList.isEmpty &&
                      !adminPro.isStaffLoading) {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      adminPro.fetchStaffForPhoneOrderFilter();
                    });
                  }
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
                                        controller: adminPro
                                            .searchControllerforCustomerReport,
                                        hintText:
                                            'Search Name, ID, Building Name',
                                      ),
                                      Consumer<AdminProvider>(
                                          builder: (context, adPro, _) {
                                        return GestureDetector(
                                          onTap: () async {
                                            adPro
                                                .selectCustomerReportDateFilter(
                                                    context);
                                          },
                                          child: Container(
                                            width: 220,
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 12),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(30),
                                              border: Border.all(
                                                  color: Colors.grey),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.grey
                                                      .withOpacity(0.5),
                                                  spreadRadius: 1,
                                                  blurRadius: 2,
                                                  offset: const Offset(0, 1),
                                                ),
                                              ],
                                              color: Colors.white,
                                            ),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Expanded(
                                                  child: Text(
                                                    adPro.fromCustomerReportDate !=
                                                                null &&
                                                            adPro.toCustomerReportDate !=
                                                                null
                                                        ? (DateFormat('dd/MM/yyyy')
                                                                    .format(adPro
                                                                        .fromCustomerReportDate!) ==
                                                                DateFormat(
                                                                        'dd/MM/yyyy')
                                                                    .format(adPro
                                                                        .toCustomerReportDate!)
                                                            ? DateFormat(
                                                                    'dd/MM/yyyy')
                                                                .format(adPro
                                                                    .fromCustomerReportDate!)
                                                            : '${DateFormat('dd/MM/yyyy').format(adPro.fromCustomerReportDate!)} - ${DateFormat('dd/MM/yyyy').format(adPro.toCustomerReportDate!)}')
                                                        : 'Select Date Range',
                                                    style: const TextStyle(
                                                      fontSize: 14,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: grey5454,
                                                    ),
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    textAlign: TextAlign.center,
                                                  ),
                                                ),
                                                const SizedBox(width: 5),
                                                const Icon(
                                                  Icons.calendar_month,
                                                  color: grey5454,
                                                  size: 20,
                                                ),
                                                const SizedBox(width: 10),
                                              ],
                                            ),
                                          ),
                                        );
                                      }),

                                      CustomDropdownButton(
                                        options: adminPro.regionListForRepost,
                                        initialValue: adminPro
                                            .selectedRegionForCustomerReport,
                                        hintText: "Region",
                                        width: 120,
                                        onSelected: (String value) =>
                                            adminPro.onRegionChanged(value),
                                      ),
                                      CustomDropdownButton(
                                        width: 110,
                                        key: ValueKey(adminPro
                                            .selectedRegionForCustomerReport),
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
                                        options: const [
                                          'Residence Customer',
                                          'Corporate Customer',
                                          'Watchman',
                                          'Shop',
                                        ],
                                        initialValue: adminPro
                                            .selectedCustomerTypeForReport,
                                        hintText: "Customer Type",
                                        width: 160,
                                        onSelected: (String? selection) {
                                          if (selection != null) {
                                            adminPro
                                                .setSelecteedCustomerTypeForCustomerReport(
                                                    selection);
                                            print('Selected type: $selection');
                                          }
                                        },
                                      ),
                                      CustomDropdownButton(
                                        width: 130,
                                        options: const [
                                          'Monday',
                                          'Tuesday',
                                          'Wednesday',
                                          'Thursday',
                                          'Friday',
                                          'Saturday',
                                          'Sunday',
                                        ],
                                        onSelected: (String? selection) {
                                          if (selection != null) {
                                            adminPro
                                                .setSelectedServiceDayForCustomerReport(
                                                    selection);
                                          }
                                        },
                                        initialValue: adminPro
                                            .selectedServiceDayForReport,
                                        hintText: 'Service Day',
                                      ),
                                      CustomDropdownButton(
                                        width: 100,
                                        options: const [
                                          'Active',
                                          'InActive',
                                          'onVacation',
                                        ],
                                        onSelected: (String? selection) {
                                          if (selection != null) {
                                            adminPro.setSelectedCustomerStatus(
                                                selection);
                                          }
                                        },
                                        initialValue:
                                            adminPro.selectedCustomerStatus,
                                        hintText: 'Status',
                                      ),
                                      SizedBox(
                                        width: 180,
                                        child: Container(
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(30),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.grey
                                                    .withOpacity(0.5),
                                                spreadRadius: 1,
                                                blurRadius: 2,
                                                offset: const Offset(0, 1),
                                              ),
                                            ],
                                          ),
                                          child: DropdownServiceAgreement(
                                            options: const [
                                              'Staff Type',
                                              'Sales Man',
                                              'Sales Executive',
                                              'Driver',
                                              'Customer Care',
                                            ],
                                            value: adminPro
                                                .selectedStaffTypeReport,
                                            onChanged: (String? selection) {
                                              if (selection != null) {
                                                adminPro.setSelectedStaffTypeReport(selection);
                                                adminPro.updateSelectedValue('');
                                              }
                                            },
                                          ),
                                        ),
                                      ),

                                      SizedBox(
                                        width: 220,
                                        child: CustomAutocompleteCustomerReport(
                                          initialValue: adminPro
                                              .selectedCustomerNameForReport,
                                          options: adminPro
                                              .filterCustomersReportList
                                              .map((e) => e.customerName)
                                              .where((name) => name.isNotEmpty)
                                              .toSet()
                                              .toList()
                                            ..sort(),
                                          onChanged: (String value) {
                                            adminPro
                                                .setSelectedCustomerNameForReport(
                                                value);
                                          },
                                        ),
                                      ),
                                      Container(
                                        width: width / 8.7,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(30),
                                          boxShadow: [
                                            BoxShadow(
                                              color:
                                                  Colors.grey.withOpacity(0.5),
                                              spreadRadius: 1,
                                              blurRadius: 2,
                                              offset: const Offset(0, 1),
                                            ),
                                          ],
                                        ),
                                        child: DropdownButtonExample(
                                          options: adminPro.focListForReport,
                                          initialValue:
                                              adminPro.selectedFocForReport,
                                          onChanged: (v) =>
                                              adminPro.onFocChanged(v!),
                                        ),
                                      ),
                                      // sizedBoxWT10,
                                      Container(
                                        width: width / 8.7,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(30),
                                          boxShadow: [
                                            BoxShadow(
                                              color:
                                                  Colors.grey.withOpacity(0.5),
                                              spreadRadius: 1,
                                              blurRadius: 2,
                                              offset: const Offset(0, 1),
                                            ),
                                          ],
                                        ),
                                        child: DropdownButtonExample(
                                          options: adminPro.mFocListForReport,
                                          initialValue:
                                              adminPro.selectedMFocForReport,
                                          onChanged: (v) =>
                                              adminPro.onMFocChanged(v!),
                                        ),
                                      ),
                                      Container(
                                        width: 130,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(25.79),
                                          color: clFFFFFF,
                                          border: Border.all(
                                            width: 0.86,
                                            color: const Color(0xff9b9b9b),
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: const Color(0xff0C0C0D)
                                                  .withOpacity(0.05),
                                              spreadRadius: -1,
                                              blurRadius: 4,
                                              offset: const Offset(0, 4),
                                            ),
                                            BoxShadow(
                                              color: const Color(0xff0C0C0D)
                                                  .withOpacity(0.10),
                                              spreadRadius: -1,
                                              blurRadius: 4,
                                              offset: const Offset(0, 4),
                                            ),
                                          ],
                                        ),
                                        child: TextField(
                                          style: GoogleFonts.poppins(
                                            fontWeight: FontWeight.w400,
                                            color: const Color(0xff111111),
                                            fontSize: 12.04,
                                          ),
                                          controller:
                                              adminPro.dsrbottlecontroller,
                                          inputFormatters: [
                                            FilteringTextInputFormatter
                                                .digitsOnly
                                          ],
                                          maxLength: 6,
                                          decoration: InputDecoration(
                                            fillColor: Colors.white,
                                            filled: true,
                                            hintText: 'DSR Bottles',
                                            counterText: '',
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(30.0),
                                              borderSide: BorderSide.none,
                                            ),
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(30.0),
                                              borderSide: BorderSide.none,
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(30.0),
                                              borderSide: BorderSide.none,
                                            ),
                                          ),
                                          keyboardType: TextInputType.phone,
                                        ),
                                      ),
                                      Consumer<AdminProvider>(
                                          builder: (context, adminPro, _) {
                                        return GestureDetector(
                                          onTap: () {
                                            adminPro.setPetBottle();
                                            adminPro
                                                .fetchInitialCustomersReport(
                                              fromPetBottle: adminPro
                                                      .isPetBottleFilterClicked
                                                  ? "Yes"
                                                  : null,
                                              fromPetBottleFoc: adminPro
                                                      .isPetBottleFocFilterClicked
                                                  ? "All"
                                                  : null,
                                              foc:
                                                  adminPro.selectedFocForReport,
                                              mFoc: adminPro
                                                  .selectedMFocForReport,
                                              statusQuery: adminPro
                                                  .selectedCustomerStatus,
                                              salesExecutiveQuery: adminPro
                                                  .selectedValueforreport,
                                              routeNumber: adminPro
                                                  .selectedRouteNoForReport,
                                              customerTypeQuery: adminPro
                                                  .selectedCustomerTypeForReport,
                                              serviceDayQuery: adminPro
                                                  .selectedServiceDayForReport,
                                              regionQuery: adminPro
                                                  .selectedRegionForCustomerReport,
                                              queryText: adminPro
                                                  .searchControllerforCustomerReport
                                                  .text,
                                              fromDate: adminPro
                                                  .fromCustomerReportDate,
                                              toDate:
                                                  adminPro.toCustomerReportDate,
                                              dsrBottlesQuery: adminPro
                                                  .dsrbottlecontroller.text,
                                              staffTypeQuery: adminPro
                                                  .selectedStaffTypeReport,
                                            );
                                          },
                                          child: Container(
                                            width: 180,
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 10, vertical: 15),
                                            decoration: BoxDecoration(
                                              color: adminPro
                                                      .isPetBottleFilterClicked
                                                  ? blue3F9D
                                                  : whiteFFFF,
                                              borderRadius:
                                                  BorderRadius.circular(26),
                                              border:
                                                  Border.all(color: grey9B9B),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.grey
                                                      .withOpacity(0.5),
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
                                                color: adminPro
                                                        .isPetBottleFilterClicked
                                                    ? whiteFFFF
                                                    : grey5454,
                                              ),
                                            ),
                                          ),
                                        );
                                      }),
                                      Consumer<AdminProvider>(
                                          builder: (context, adminPro, child) {
                                        return GestureDetector(
                                          onTap: () {
                                            adminPro.setPetBottleFoc();
                                            adminPro
                                                .fetchInitialCustomersReport(
                                              fromPetBottle: adminPro
                                                      .isPetBottleFilterClicked
                                                  ? "Yes"
                                                  : null,
                                              fromPetBottleFoc: adminPro
                                                      .isPetBottleFocFilterClicked
                                                  ? "All"
                                                  : null,
                                              foc:
                                                  adminPro.selectedFocForReport,
                                              mFoc: adminPro
                                                  .selectedMFocForReport,
                                              statusQuery: adminPro
                                                  .selectedCustomerStatus,
                                              salesExecutiveQuery: adminPro
                                                  .selectedValueforreport,
                                              routeNumber: adminPro
                                                  .selectedRouteNoForReport,
                                              customerTypeQuery: adminPro
                                                  .selectedCustomerTypeForReport,
                                              serviceDayQuery: adminPro
                                                  .selectedServiceDayForReport,
                                              regionQuery: adminPro
                                                  .selectedRegionForCustomerReport,
                                              queryText: adminPro
                                                  .searchControllerforCustomerReport
                                                  .text,
                                              fromDate: adminPro
                                                  .fromCustomerReportDate,
                                              toDate:
                                                  adminPro.toCustomerReportDate,
                                              dsrBottlesQuery: adminPro
                                                  .dsrbottlecontroller.text,
                                              staffTypeQuery: adminPro
                                                  .selectedStaffTypeReport,
                                            );
                                          },
                                          child: Container(
                                            width: 180,
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 10, vertical: 15),
                                            decoration: BoxDecoration(
                                              color: adminPro
                                                      .isPetBottleFocFilterClicked
                                                  ? blue3F9D
                                                  : whiteFFFF,
                                              borderRadius:
                                                  BorderRadius.circular(26),
                                              border:
                                                  Border.all(color: grey9B9B),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.grey
                                                      .withOpacity(0.5),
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
                                                color: adminPro
                                                        .isPetBottleFocFilterClicked
                                                    ? whiteFFFF
                                                    : Colors.black,
                                              ),
                                            ),
                                          ),
                                        );
                                      }),
                                    ],
                                  ),
                                ),
                                sizedBoxWT12,
                                Row(
                                  children: [
                                    SearchButton(
                                      onTap: () =>
                                          adminPro.fetchInitialCustomersReport(
                                        fromPetBottle:
                                            adminPro.isPetBottleFilterClicked
                                                ? "Yes"
                                                : null,
                                        fromPetBottleFoc:
                                            adminPro.isPetBottleFocFilterClicked
                                                ? "All"
                                                : null,
                                        foc: adminPro.selectedFocForReport,
                                        mFoc: adminPro.selectedMFocForReport,
                                        statusQuery:
                                            adminPro.selectedCustomerStatus,
                                        salesExecutiveQuery:
                                            adminPro.selectedValueforreport,
                                        routeNumber:
                                            adminPro.selectedRouteNoForReport,
                                        customerTypeQuery: adminPro
                                            .selectedCustomerTypeForReport,
                                        serviceDayQuery: adminPro
                                            .selectedServiceDayForReport,
                                        regionQuery: adminPro
                                            .selectedRegionForCustomerReport,
                                        queryText: adminPro
                                            .searchControllerforCustomerReport
                                            .text,
                                        fromDate:
                                            adminPro.fromCustomerReportDate,
                                        toDate: adminPro.toCustomerReportDate,
                                        dsrBottlesQuery:
                                            adminPro.dsrbottlecontroller.text,
                                        staffTypeQuery:
                                            adminPro.selectedStaffTypeReport,
                                      ),
                                    ),
                                    sizedBoxWT12,
                                    RefreshButton(
                                        onTap: adminPro.refreshCustomerReport),
                                    sizedBoxWT12,
                                    adminPro.isDownloadingExcel
                                        ? const Center(
                                            child: Padding(
                                            padding: EdgeInsets.all(8.0),
                                            child: CircularProgressIndicator(),
                                          ))
                                        : ExcelDownloadButton(
                                            onTap: () => adminPro
                                                    .downloadFilteredCustomerAllReportAsExcel(
                                                  fromWhere: null,
                                                )),
                                  ],
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                      sizedBoxHT16,
                      Expanded(
                        child: _buildDataTable(
                            headingsForCustomerConsumption,
                            convertCustomerReportToRows(
                                adminPro.selectedCustomerNameForReport.isEmpty
                                    ? adminPro.filterCustomersReportList
                                    : adminPro.filterCustomersReportList
                                        .where((customer) =>
                                            customer.customerName ==
                                            adminPro
                                                .selectedCustomerNameForReport)
                                        .toList()),
                            context),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
          Consumer<AdminProvider>(builder: (context, va, child) {
            return Padding(
                padding: const EdgeInsets.all(16),
                child: va.isLoadingCustomers
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          color: blue0DED,
                          // constraints: BoxConstraints(minHeight: 24,minWidth: 24),
                        ),
                      )
                    : PaginationCustomerWidget());
          }),
        ],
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
            child: Text('No Data Found!',
                style: GoogleFonts.poppins(
                    color: black1111,
                    fontWeight: FontWeight.w600,
                    fontSize: 14)),
          ),
        ),
      );
    }

    final List<double> colWidths = [
      50, // SL
      120, // Added Date
      120, // Region
      100, // Route
      150, // Customer Type
      200, // Customer Name
      120, // Customer ID
      130, // Phone Number
      120, // Service Day
      100, // DSR Bottles
      80, // Foc
      80, // M-Foc
      250, // Address
      150, // Building Name
      120, // Building Number
      80, // Floor
      100, // Room Number
      160, // Sales Executive
      120, // Active Date
      250, // Products
    ];

    double totalWidth =
        colWidths.fold(0.0, (a, b) => a + b) + (columns.length * 20);

    return Container(
      width: double.infinity,
      color: Colors.white,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SizedBox(
          width: totalWidth,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: const BoxDecoration(
                  color: blueF3FF,
                  border: Border(
                    top: BorderSide(color: Colors.white, width: 1.5),
                    bottom: BorderSide(color: Colors.white, width: 1.5),
                  ),
                ),
                child: Row(
                  children: List.generate(columns.length, (index) {
                    return Container(
                      width: colWidths[index] + 20,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 16),
                      decoration: BoxDecoration(
                        border: Border(
                          right:
                              const BorderSide(color: Colors.white, width: 1.5),
                          left: index == 0
                              ? const BorderSide(
                                  color: Colors.white, width: 1.5)
                              : BorderSide.none,
                        ),
                      ),
                      alignment: Alignment.centerLeft,
                      child: Text(
                        columns[index],
                        style: GoogleFonts.poppins(
                            color: black1111,
                            fontWeight: FontWeight.w600,
                            fontSize: 14),
                      ),
                    );
                  }),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: rows.length,
                  itemExtent:
                      70, // Fixed extent for massive optimization, avoids measuring all texts
                  itemBuilder: (context, index) {
                    return Container(
                      decoration: BoxDecoration(
                        color: index.isEven ? clFFFFFF : whiteF7F7,
                        border: const Border(
                          bottom: BorderSide(color: Colors.white, width: 1.5),
                        ),
                      ),
                      child: Row(
                        children: List.generate(columns.length, (colIndex) {
                          return Container(
                            width: colWidths[colIndex] + 20,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 10),
                            decoration: BoxDecoration(
                              border: Border(
                                right: const BorderSide(
                                    color: Colors.white, width: 1.5),
                                left: colIndex == 0
                                    ? const BorderSide(
                                        color: Colors.white, width: 1.5)
                                    : BorderSide.none,
                              ),
                            ),
                            alignment: Alignment.centerLeft,
                            child: SingleChildScrollView(
                              child: Text(
                                rows[index][colIndex],
                                style: GoogleFonts.poppins(
                                    color: black1111,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 15),
                              ),
                            ),
                          );
                        }),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String formatProductsAndCoupons(CustomerReportModel report) {
  List<String> items = [];

  // Format PRODUCTS
  if (report.products != null && report.products!.isNotEmpty) {
    report.products!.forEach((key, value) {
      if (value is Map<String, dynamic>) {
        String name = value['NAME']?.toString() ?? '';
        dynamic quantity = value['QUANTITY'] ?? 0;
        if (name.isNotEmpty && quantity != 0) {
          items.add('$name($quantity)');
        }
      }
    });
  }

  // Format COUPON_DATA
  if (report.couponData != null && report.couponData!.isNotEmpty) {
    report.couponData!.forEach((key, value) {
      if (value is Map<String, dynamic>) {
        String name = value['NAME']?.toString() ?? '';
        dynamic quantity = value['QUANTITY'] ?? 0;
        if (name.isNotEmpty && quantity != 0) {
          items.add('$name($quantity)');
        }
      }
    });
  }

  return items.isEmpty ? '-' : items.join(', ');
}

List<List<String>> convertCustomerReportToRows(
  List<CustomerReportModel> reports,
) {
  return reports.map((report) {
    return [
      report.serialNo?.toString() ?? '-',
      report.addedDate != null
          ? DateFormat('dd-MM-yyyy').format(report.addedDate!)
          : '-',
      report.region,
      report.route,
      report.customerCategory,
      report.customerName,
      report.customerId,
      report.customerPhone,
      report.serviceDay.join(', '),
      report.dsrBottles.toString(),
      report.foc.toString(),
      report.mFoc.toString(),
      report.location,
      report.buildingName,
      report.buildingNumber,
      report.floor,
      report.roomNumber,
      report.salesexecutive,
      report.followUpDate != null
          ? DateFormat('dd-MM-yyyy').format(report.followUpDate!)
          : '-',
      formatProductsAndCoupons(report),
    ];
  }).toList();
}

class PaginationCustomerWidget extends StatelessWidget {
  const PaginationCustomerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, provider, child) {
        return FirestorePaginationWidget(
          totalDocCount: provider.customersDocCount,
          pageSize: provider.customersPageSize,
          currentPageIndex: provider.customersCurrentPageIndex,
          isLoading: provider.isLoadingCustomers,
          callType: '',
          onPageSelected: (pageIndex, callType) {
             provider.fetchCustomersReportAtPage(pageIndex,
                fromPetBottle: provider.isPetBottleFilterClicked ? "Yes" : null,
                fromPetBottleFoc:
                    provider.isPetBottleFocFilterClicked ? "All" : null,
                routeNumber: provider.selectedRouteNoForReport,
                foc: provider.selectedFocForReport,
                mFoc: provider.selectedMFocForReport,
                serviceDayQuery: provider.selectedServiceDayForReport,
                regionQuery: provider.selectedRegionForCustomerReport,
                dsrBottlesQuery: provider.dsrbottlecontroller.text,
                queryText: provider.searchControllerforCustomerReport.text,
                fromDate: provider.fromCustomerReportDate,
                toDate: provider.toCustomerReportDate,
                statusQuery: provider.selectedCustomerStatus,
                customerTypeQuery: provider.selectedCustomerTypeForReport,
                salesExecutiveQuery: provider.selectedValueforreport,
                staffTypeQuery: provider.selectedStaffTypeReport);
          },
          onPreviousPage: () {
            provider.fetchCustomersReportAtPage(
                provider.customersCurrentPageIndex - 1,
                fromPetBottle: provider.isPetBottleFilterClicked ? "Yes" : null,
                fromPetBottleFoc:
                    provider.isPetBottleFocFilterClicked ? "All" : null,
                foc: provider.selectedFocForReport,
                mFoc: provider.selectedMFocForReport,
                routeNumber: provider.selectedRouteNoForReport,
                serviceDayQuery: provider.selectedServiceDayForReport,
                regionQuery: provider.selectedRegionForCustomerReport,
                dsrBottlesQuery: provider.dsrbottlecontroller.text,
                queryText: provider.searchControllerforCustomerReport.text,
                fromDate: provider.fromCustomerReportDate,
                toDate: provider.toCustomerReportDate,
                statusQuery: provider.selectedCustomerStatus,
                customerTypeQuery: provider.selectedCustomerTypeForReport,
                salesExecutiveQuery: provider.selectedValueforreport,
                staffTypeQuery: provider.selectedStaffTypeReport);
          },
          onNextPage: (callType) {
            provider.fetchCustomersReportAtPage(
                provider.customersCurrentPageIndex + 1,
                fromPetBottle: provider.isPetBottleFilterClicked ? "Yes" : null,
                fromPetBottleFoc:
                    provider.isPetBottleFocFilterClicked ? "All" : null,
                foc: provider.selectedFocForReport,
                mFoc: provider.selectedMFocForReport,
                routeNumber: provider.selectedRouteNoForReport,
                serviceDayQuery: provider.selectedServiceDayForReport,
                regionQuery: provider.selectedRegionForCustomerReport,
                dsrBottlesQuery: provider.dsrbottlecontroller.text,
                queryText: provider.searchControllerforCustomerReport.text,
                fromDate: provider.fromCustomerReportDate,
                toDate: provider.toCustomerReportDate,
                statusQuery: provider.selectedCustomerStatus,
                customerTypeQuery: provider.selectedCustomerTypeForReport,
                salesExecutiveQuery: provider.selectedValueforreport,
                staffTypeQuery: provider.selectedStaffTypeReport);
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

class CustomAutocompleteStaffReport extends StatefulWidget {
  final String initialValue;
  final List<String> options;
  final ValueChanged<String>? onChanged;

  const CustomAutocompleteStaffReport({
    super.key,
    required this.initialValue,
    required this.options,
    this.onChanged,
  });

  @override
  State<CustomAutocompleteStaffReport> createState() =>
      _CustomAutocompleteStaffReportState();
}

class _CustomAutocompleteStaffReportState
    extends State<CustomAutocompleteStaffReport> {
  TextEditingController? _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void didUpdateWidget(covariant CustomAutocompleteStaffReport oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialValue != widget.initialValue) {
      _controller?.text = widget.initialValue;
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    _controller = null;
    super.dispose();
  }

  String _getValidDropdownValue(
      List<String> list, String value, String fallback) {
    return list.contains(value) ? value : fallback;
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, dropdownProvider, child) {
        final options = widget.options;

        final validInitialValue = _getValidDropdownValue(
          options,
          dropdownProvider.selectedValueforreport,
          widget.initialValue,
        );

        return Autocomplete<String>(
          optionsMaxHeight: 200,
          initialValue: TextEditingValue(text: validInitialValue),
          optionsBuilder: (TextEditingValue textEditingValue) {
            if (textEditingValue.text.isEmpty) {
              return options;
            }
            return options.where((String option) {
              return option
                  .toLowerCase()
                  .contains(textEditingValue.text.toLowerCase());
            });
          },
          onSelected: (String selection) {
            setState(() {
              _controller?.text = selection;
            });
            dropdownProvider.updateSelectedValue(selection);
            if (widget.onChanged != null) widget.onChanged!(selection);
          },
          fieldViewBuilder:
              (context, controller, focusNode, onEditingComplete) {
            controller.text = _controller?.text ?? '';

            return Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25.79),
                color: clFFFFFF,
                border: Border.all(
                  width: 0.86,
                  color: const Color(0xff9b9b9b),
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xff0C0C0D).withValues(alpha: 0.05),
                    spreadRadius: -1,
                    blurRadius: 4,
                    offset: const Offset(0, 4),
                  ),
                  BoxShadow(
                    color: const Color(0xff0C0C0D).withValues(alpha: 0.10),
                    spreadRadius: -1,
                    blurRadius: 4,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: TextField(
                controller: controller,
                focusNode: focusNode,
                onChanged: widget.onChanged,
                style: GoogleFonts.poppins(
                  fontSize: 12.04,
                  fontWeight: FontWeight.w400,
                  color: black1111,
                ),
                decoration: InputDecoration(
                  suffixIcon: const Icon(Icons.keyboard_arrow_down_rounded),
                  suffixIconConstraints:
                      const BoxConstraints(minWidth: 30, minHeight: 24),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                  hintText: 'Select Staff',
                  hintStyle: GoogleFonts.poppins(
                    fontSize: 12.04,
                    fontWeight: FontWeight.w400,
                    color: black1111,
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25.79),
                      borderSide: BorderSide.none),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25.79),
                      borderSide: BorderSide.none),
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25.79),
                      borderSide: BorderSide.none),
                ),
              ),
            );
          },
          optionsViewBuilder: (context, onSelected, options) => Align(
            alignment: Alignment.topLeft,
            child: Material(
              borderRadius: BorderRadius.circular(25.79),
              elevation: 3,
              child: Container(
                width: 220,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25.79),
                ),
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  itemCount: options.length,
                  itemBuilder: (BuildContext context, int index) {
                    final String option = options.elementAt(index);
                    return InkWell(
                      onTap: () => onSelected(option),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16.0, vertical: 12.0),
                        child: Text(
                          option,
                          style: GoogleFonts.poppins(
                            fontSize: 12.04,
                            fontWeight: FontWeight.w400,
                            color: black1111,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class CustomAutocompleteCustomerReport extends StatefulWidget {
  final String initialValue;
  final List<String> options;
  final ValueChanged<String>? onChanged;

  const CustomAutocompleteCustomerReport({
    super.key,
    required this.initialValue,
    required this.options,
    this.onChanged,
  });

  @override
  State<CustomAutocompleteCustomerReport> createState() =>
      _CustomAutocompleteCustomerReportState();
}

class _CustomAutocompleteCustomerReportState
    extends State<CustomAutocompleteCustomerReport> {
  TextEditingController? _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void didUpdateWidget(covariant CustomAutocompleteCustomerReport oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialValue != widget.initialValue) {
      _controller?.text = widget.initialValue;
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    _controller = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, dropdownProvider, child) {
        final options = widget.options;

        return Autocomplete<String>(
          optionsMaxHeight: 200,
          initialValue: TextEditingValue(text: widget.initialValue),
          optionsBuilder: (TextEditingValue textEditingValue) {
            if (textEditingValue.text.isEmpty) {
              return options;
            }
            return options.where((String option) {
              return option
                  .toLowerCase()
                  .contains(textEditingValue.text.toLowerCase());
            });
          },
          onSelected: (String selection) {
            setState(() {
              _controller?.text = selection;
            });
            if (widget.onChanged != null) widget.onChanged!(selection);
          },
          fieldViewBuilder:
              (context, controller, focusNode, onEditingComplete) {
            controller.text = _controller?.text ?? '';

            return Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25.79),
                color: clFFFFFF,
                border: Border.all(
                  width: 0.86,
                  color: const Color(0xff9b9b9b),
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xff0C0C0D).withValues(alpha: 0.05),
                    spreadRadius: -1,
                    blurRadius: 4,
                    offset: const Offset(0, 4),
                  ),
                  BoxShadow(
                    color: const Color(0xff0C0C0D).withValues(alpha: 0.10),
                    spreadRadius: -1,
                    blurRadius: 4,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: TextField(
                controller: controller,
                focusNode: focusNode,
                style: GoogleFonts.poppins(
                  fontSize: 12.04,
                  fontWeight: FontWeight.w400,
                  color: black1111,
                ),
                decoration: InputDecoration(
                  suffixIcon: _controller?.text.isNotEmpty == true
                      ? IconButton(
                          icon: const Icon(Icons.clear, size: 18),
                          onPressed: () {
                            setState(() {
                              _controller?.clear();
                              controller.clear();
                            });
                            if (widget.onChanged != null) widget.onChanged!('');
                          },
                        )
                      : const Icon(Icons.keyboard_arrow_down_rounded),
                  suffixIconConstraints:
                      const BoxConstraints(minWidth: 30, minHeight: 24),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                  hintText: 'Select staff',
                  hintStyle: GoogleFonts.poppins(
                    fontSize: 12.04,
                    fontWeight: FontWeight.w400,
                    color: black1111,
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25.79),
                      borderSide: BorderSide.none),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25.79),
                      borderSide: BorderSide.none),
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25.79),
                      borderSide: BorderSide.none),
                ),
              ),
            );
          },
          optionsViewBuilder: (context, onSelected, options) => Align(
            alignment: Alignment.topLeft,
            child: Material(
              borderRadius: BorderRadius.circular(25.79),
              elevation: 3,
              child: Container(
                width: 220,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25.79),
                ),
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  itemCount: options.length,
                  itemBuilder: (BuildContext context, int index) {
                    final String option = options.elementAt(index);
                    return InkWell(
                      onTap: () => onSelected(option),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16.0, vertical: 12.0),
                        child: Text(
                          option,
                          style: GoogleFonts.poppins(
                            fontSize: 12.04,
                            fontWeight: FontWeight.w400,
                            color: black1111,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
