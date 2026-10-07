import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/Admin(web)/models/phoneOrderModel.dart';
import 'package:riviere/Modules/Admin(web)/models/raiseTicketModel.dart';
import 'package:riviere/Modules/Admin(web)/views/phoneOrders/phone_order_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/phoneOrders/raise_ticket_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/phoneOrders/new_customer_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/phoneOrders/location_shifted_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/phoneOrders/return_product_widgets.dart';
import 'package:riviere/Modules/Customer Care (Web)/modalClass/activityModel.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_filter_widgets.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';

class PhoneOrdersHomeForAdmin extends StatefulWidget {
  const PhoneOrdersHomeForAdmin({super.key});

  @override
  State<PhoneOrdersHomeForAdmin> createState() => _PhoneOrdersHomeForAdminState();
}

class _PhoneOrdersHomeForAdminState extends State<PhoneOrdersHomeForAdmin> {
  int _selectedTaskTabIndex = 0; // 0: Phone Orders, 1: Raise Tickets, 2: New Customer, 3: Location Shifted, 4: Return Product
  PhoneOrderModelAdmin? _selectedOrder;
  RaiseTicketModelAdmin? _selectedTicket;
  ActivityModel? _selectedNewCustomer;
  ActivityModel? _selectedLocationShifted;
  ActivityModel? _selectedReturnProduct;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final adminCtrl = Provider.of<AdminProvider>(context, listen: false);
      if (adminCtrl.allRegionsList.isEmpty &&
          adminCtrl.regionModelList.isEmpty &&
          adminCtrl.regionsList.isEmpty) {
        adminCtrl.fetchAllRegions();
      }
      if (adminCtrl.routeDetailsList.isEmpty) {
        adminCtrl.getRouteDetails();
      }
      if (adminCtrl.allLocationNamesForPhoneOrders.isEmpty) {
        adminCtrl.getLocations();
      }
      if (adminCtrl.phoneOrderStaffList.isEmpty) {
        adminCtrl.fetchStaffForPhoneOrderFilter(regionId: null);
      }
    });
  }

  Widget _taskTabButton({
    required String title,
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        height: 38,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? blue3F9D : greyF3F3,
          borderRadius: BorderRadius.circular(8),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: blue3F9D.withOpacity(0.25),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  )
                ]
              : [],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 16,
              color: isSelected ? Colors.white : grey5454,
            ),
            const SizedBox(width: 8),
            Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 13,
                fontWeight: isSelected ? wt600 : wt500,
                color: isSelected ? Colors.white : grey5454,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Container(
        color: Colors.white,
        child: Consumer<AdminProvider>(builder: (context345, adminCtrl, child) {
          // If a Phone Order is selected, show Phone Order details page
          if (_selectedOrder != null) {
            return Column(
              children: [
                ReportHeaderWidget(
                  title: 'Phone Order Details',
                  isSidebarVisible: sidebarProvider.isReportSidebarVisible,
                  onToggleSidebar: () {
                    sidebarProvider.toggleReportSidebarVisibility();
                  },
                ),
                Expanded(
                  child: PhoneOrderDetailsPageView(
                    order: _selectedOrder!,
                    onBack: () {
                      setState(() {
                        _selectedOrder = null;
                      });
                    },
                  ),
                ),
              ],
            );
          }

          // If a Raise Ticket is selected, show Raise Ticket details page
          if (_selectedTicket != null) {
            return Column(
              children: [
                ReportHeaderWidget(
                  title: 'Ticket Details',
                  isSidebarVisible: sidebarProvider.isReportSidebarVisible,
                  onToggleSidebar: () {
                    sidebarProvider.toggleReportSidebarVisibility();
                  },
                ),
                Expanded(
                  child: RaiseTicketDetailsPageView(
                    ticket: _selectedTicket!,
                    onBack: () {
                      setState(() {
                        _selectedTicket = null;
                      });
                    },
                  ),
                ),
              ],
            );
          }

          // If a New Customer is selected, show New Customer details page
          if (_selectedNewCustomer != null) {
            return Column(
              children: [
                ReportHeaderWidget(
                  title: 'New Customer Details',
                  isSidebarVisible: sidebarProvider.isReportSidebarVisible,
                  onToggleSidebar: () {
                    sidebarProvider.toggleReportSidebarVisibility();
                  },
                ),
                Expanded(
                  child: NewCustomerDetailsPageView(
                    activity: _selectedNewCustomer!,
                    onBack: () {
                      setState(() {
                        _selectedNewCustomer = null;
                      });
                    },
                  ),
                ),
              ],
            );
          }

          // If a Location Shifted is selected, show Location Shifted details page
          if (_selectedLocationShifted != null) {
            return Column(
              children: [
                ReportHeaderWidget(
                  title: 'Location Shifted Details',
                  isSidebarVisible: sidebarProvider.isReportSidebarVisible,
                  onToggleSidebar: () {
                    sidebarProvider.toggleReportSidebarVisibility();
                  },
                ),
                Expanded(
                  child: LocationShiftedDetailsPageView(
                    activity: _selectedLocationShifted!,
                    onBack: () {
                      setState(() {
                        _selectedLocationShifted = null;
                      });
                    },
                  ),
                ),
              ],
            );
          }

          // If a Return Product is selected, show Return Product details page
          if (_selectedReturnProduct != null) {
            return Column(
              children: [
                ReportHeaderWidget(
                  title: 'Return Product Details',
                  isSidebarVisible: sidebarProvider.isReportSidebarVisible,
                  onToggleSidebar: () {
                    sidebarProvider.toggleReportSidebarVisibility();
                  },
                ),
                Expanded(
                  child: ReturnProductDetailsPageView(
                    activity: _selectedReturnProduct!,
                    onBack: () {
                      setState(() {
                        _selectedReturnProduct = null;
                      });
                    },
                  ),
                ),
              ],
            );
          }

          // Main Task List view with Sub-tabs: [ Phone Orders ] | [ Raise Tickets ] | [ New Customer ] | [ Location Shifted ] | [ Return Product ]
          return Column(
            children: [
              ReportHeaderWidget(
                title: _selectedTaskTabIndex == 0
                    ? 'Phone Order'
                    : (_selectedTaskTabIndex == 1
                        ? 'Raise Tickets'
                        : (_selectedTaskTabIndex == 2
                            ? 'New Customer'
                            : (_selectedTaskTabIndex == 3
                                ? 'Location Shifted'
                                : 'Return Product'))),
                isSidebarVisible: sidebarProvider.isReportSidebarVisible,
                onToggleSidebar: () {
                  sidebarProvider.toggleReportSidebarVisibility();
                },
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // TASK SUB-NAVIGATION TABS: [ Phone Orders ] | [ Raise Tickets ] | [ New Customer ]
                      Row(
                        children: [
                          _taskTabButton(
                            title: 'Phone Orders',
                            icon: Icons.phone_callback_outlined,
                            isSelected: _selectedTaskTabIndex == 0,
                            onTap: () {
                              setState(() {
                                _selectedTaskTabIndex = 0;
                              });
                            },
                          ),
                          const SizedBox(width: 10),
                          _taskTabButton(
                            title: 'Raise Tickets',
                            icon: Icons.confirmation_number_outlined,
                            isSelected: _selectedTaskTabIndex == 1,
                            onTap: () {
                              setState(() {
                                _selectedTaskTabIndex = 1;
                              });
                              if (adminCtrl.adminTicketsList.isEmpty &&
                                  adminCtrl.fromDate != null &&
                                  adminCtrl.toDate != null) {
                                adminCtrl.fetchInitialTickets(
                                  toDate: adminCtrl.toDate,
                                  fromDate: adminCtrl.fromDate,
                                  regionQuery: adminCtrl.selectedRegionForDSR,
                                  routeQuery: adminCtrl.selectedRouteNoForReport.isNotEmpty &&
                                          adminCtrl.selectedRouteNoForReport != 'Route' &&
                                          adminCtrl.selectedRouteNoForReport != 'All'
                                      ? adminCtrl.selectedRouteNoForReport
                                      : adminCtrl.routeNumberController.text,
                                  locationQuery:
                                      adminCtrl.selectedLocationForPhoneOrder,
                                  staffQuery: adminCtrl.selectedStaffForPhoneOrder,
                                  queryText:
                                      adminCtrl.searchTicketController.text,
                                  statusQuery: adminCtrl.selectedTicketStatusIndex == 0
                                      ? (adminCtrl.selectedTicketStatus == "ALL"
                                          ? null
                                          : adminCtrl.selectedTicketStatus)
                                      : adminCtrl.selectedTicketStatus,
                                );
                              }
                            },
                          ),
                          const SizedBox(width: 10),
                          _taskTabButton(
                            title: 'New Customer',
                            icon: Icons.person_add_alt_1_outlined,
                            isSelected: _selectedTaskTabIndex == 2,
                            onTap: () {
                              setState(() {
                                _selectedTaskTabIndex = 2;
                              });
                              if (adminCtrl.adminNewCustomersList.isEmpty &&
                                  adminCtrl.fromDate != null &&
                                  adminCtrl.toDate != null) {
                                adminCtrl.fetchInitialNewCustomers(
                                  toDate: adminCtrl.toDate,
                                  fromDate: adminCtrl.fromDate,
                                  regionQuery: adminCtrl.selectedRegionForDSR,
                                  routeQuery: adminCtrl.selectedRouteNoForReport.isNotEmpty &&
                                          adminCtrl.selectedRouteNoForReport != 'Route' &&
                                          adminCtrl.selectedRouteNoForReport != 'All'
                                      ? adminCtrl.selectedRouteNoForReport
                                      : adminCtrl.routeNumberController.text,
                                  locationQuery:
                                      adminCtrl.selectedLocationForPhoneOrder,
                                  staffQuery: adminCtrl.selectedStaffForPhoneOrder,
                                  queryText:
                                      adminCtrl.searchNewCustomerController.text,
                                  statusQuery: adminCtrl.selectedNewCustomerStatusIndex == 0
                                      ? (adminCtrl.selectedNewCustomerStatus == "ALL"
                                          ? null
                                          : adminCtrl.selectedNewCustomerStatus)
                                      : adminCtrl.selectedNewCustomerStatus,
                                );
                              }
                            },
                          ),
                          const SizedBox(width: 10),
                          _taskTabButton(
                            title: 'Location Shifted',
                            icon: Icons.swap_horiz_outlined,
                            isSelected: _selectedTaskTabIndex == 3,
                            onTap: () {
                              setState(() {
                                _selectedTaskTabIndex = 3;
                              });
                              if (adminCtrl.adminLocationShiftedList.isEmpty &&
                                  adminCtrl.fromDate != null &&
                                  adminCtrl.toDate != null) {
                                adminCtrl.fetchInitialLocationShifted(
                                  toDate: adminCtrl.toDate,
                                  fromDate: adminCtrl.fromDate,
                                  regionQuery: adminCtrl.selectedRegionForDSR,
                                  routeQuery: adminCtrl.selectedRouteNoForReport.isNotEmpty &&
                                          adminCtrl.selectedRouteNoForReport != 'Route' &&
                                          adminCtrl.selectedRouteNoForReport != 'All'
                                      ? adminCtrl.selectedRouteNoForReport
                                      : adminCtrl.routeNumberController.text,
                                  locationQuery:
                                      adminCtrl.selectedLocationForPhoneOrder,
                                  staffQuery: adminCtrl.selectedStaffForPhoneOrder,
                                  queryText:
                                      adminCtrl.searchLocationShiftedController.text,
                                  statusQuery: adminCtrl.selectedLocationShiftedStatusIndex == 0
                                      ? (adminCtrl.selectedLocationShiftedStatus == "ALL"
                                          ? null
                                          : adminCtrl.selectedLocationShiftedStatus)
                                      : adminCtrl.selectedLocationShiftedStatus,
                                );
                              }
                            },
                          ),
                          const SizedBox(width: 10),
                          _taskTabButton(
                            title: 'Return Product',
                            icon: Icons.assignment_return_outlined,
                            isSelected: _selectedTaskTabIndex == 4,
                            onTap: () {
                              setState(() {
                                _selectedTaskTabIndex = 4;
                              });
                              if (adminCtrl.adminReturnProductList.isEmpty &&
                                  adminCtrl.fromDate != null &&
                                  adminCtrl.toDate != null) {
                                adminCtrl.fetchInitialReturnProduct(
                                  toDate: adminCtrl.toDate,
                                  fromDate: adminCtrl.fromDate,
                                  regionQuery: adminCtrl.selectedRegionForDSR,
                                  routeQuery: adminCtrl.selectedRouteNoForReport.isNotEmpty &&
                                          adminCtrl.selectedRouteNoForReport != 'Route' &&
                                          adminCtrl.selectedRouteNoForReport != 'All'
                                      ? adminCtrl.selectedRouteNoForReport
                                      : adminCtrl.routeNumberController.text,
                                  locationQuery:
                                      adminCtrl.selectedLocationForPhoneOrder,
                                  staffQuery: adminCtrl.selectedStaffForPhoneOrder,
                                  queryText:
                                      adminCtrl.searchReturnProductController.text,
                                  statusQuery: adminCtrl.selectedReturnProductStatusIndex == 0
                                      ? (adminCtrl.selectedReturnProductStatus == "ALL"
                                          ? null
                                          : adminCtrl.selectedReturnProductStatus)
                                      : adminCtrl.selectedReturnProductStatus,
                                );
                              }
                            },
                          ),
                        ],
                      ),
                      sizedBoxHT10,

                      // =======================================================
                      // VIEW CONTENT: PHONE ORDERS TAB (index 0)
                      // =======================================================
                      if (_selectedTaskTabIndex == 0) ...[
                        // SEARCH + FILTER + ACTION BUTTONS
                        Row(
                          children: [
                            CustomSearchFieldForReports(
                              controller: adminCtrl.searchPhoneOrderController,
                              width: 250,
                              hintText: 'Search here',
                              onSubmitted: (value) {
                                adminCtrl.fetchInitialPhoneOrders(
                                  toDate: adminCtrl.toDate,
                                  fromDate: adminCtrl.fromDate,
                                  regionQuery: adminCtrl.selectedRegionForDSR,
                                  routeQuery: adminCtrl.routeNumberController.text,
                                  locationQuery:
                                      adminCtrl.selectedLocationForPhoneOrder,
                                  staffQuery: adminCtrl.selectedStaffForPhoneOrder,
                                  queryText:
                                      adminCtrl.searchPhoneOrderController.text,
                                  statusQuery:
                                      adminCtrl.selectedPhoneOrderStatusIndex == 0
                                          ? (adminCtrl.selectedStatus.isEmpty
                                              ? null
                                              : adminCtrl.selectedStatus)
                                          : null,
                                );
                              },
                            ),
                            const SizedBox(width: 10),
                            PhoneOrderFilterButton(adminCtrl: adminCtrl),
                            const SizedBox(width: 10),
                            ReportSearchButton(
                              onTap: () {
                                adminCtrl.fetchInitialPhoneOrders(
                                  toDate: adminCtrl.toDate,
                                  fromDate: adminCtrl.fromDate,
                                  regionQuery: adminCtrl.selectedRegionForDSR,
                                  routeQuery: adminCtrl.routeNumberController.text,
                                  locationQuery:
                                      adminCtrl.selectedLocationForPhoneOrder,
                                  staffQuery: adminCtrl.selectedStaffForPhoneOrder,
                                  queryText:
                                      adminCtrl.searchPhoneOrderController.text,
                                  statusQuery:
                                      adminCtrl.selectedPhoneOrderStatusIndex == 0
                                          ? (adminCtrl.selectedStatus.isEmpty
                                              ? null
                                              : adminCtrl.selectedStatus)
                                          : null,
                                );
                              },
                            ),
                            const Spacer(),
                            ReportActionButton(
                              icon: Icons.refresh,
                              onTap: () {
                                adminCtrl.refresh(context);
                              },
                            ),
                            const SizedBox(width: 10),
                            Consumer<AdminProvider>(builder: (_, ctrl, __) {
                              return InkWell(
                                onTap: ctrl.isDownloading
                                    ? null
                                    : () async {
                                        try {
                                          await ctrl
                                              .downloadFilteredPhoneordersAsExcelApi(
                                            toDate: ctrl.toDate,
                                            fromDate: ctrl.fromDate,
                                            regionQuery: ctrl.selectedRegionForDSR,
                                            routeQuery:
                                                ctrl.selectedRouteNoForReport,
                                            locationQuery: ctrl
                                                .selectedLocationForPhoneOrder,
                                            staffQuery:
                                                ctrl.selectedStaffForPhoneOrder,
                                            queryText: ctrl
                                                .searchPhoneOrderController.text,
                                            statusQuery: ctrl.selectedStatus,
                                          );
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            const SnackBar(
                                              content: Text(
                                                  'Excel file downloaded successfully!'),
                                              backgroundColor: Colors.green,
                                              duration: Duration(seconds: 2),
                                            ),
                                          );
                                        } catch (e) {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                  'Error downloading file: $e'),
                                              backgroundColor: Colors.red,
                                              duration:
                                                  const Duration(seconds: 3),
                                            ),
                                          );
                                        }
                                      },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 8),
                                  decoration: BoxDecoration(
                                    color: ctrl.isDownloading
                                        ? Colors.grey
                                        : blue3F9D,
                                    borderRadius: BorderRadius.circular(30),
                                    boxShadow: ctrl.isDownloading
                                        ? []
                                        : [
                                            BoxShadow(
                                                color: cl000000.withOpacity(0.05),
                                                offset: const Offset(0, 4),
                                                blurRadius: 4,
                                                spreadRadius: -1),
                                            BoxShadow(
                                                color: cl000000.withOpacity(0.10),
                                                offset: const Offset(0, 4),
                                                blurRadius: 4,
                                                spreadRadius: -1),
                                          ],
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      if (ctrl.isDownloading)
                                        SizedBox(
                                          width: width / 53.33,
                                          height: width / 53.33,
                                          child: const CircularProgressIndicator(
                                            strokeWidth: 2,
                                            valueColor:
                                                AlwaysStoppedAnimation<Color>(
                                                    whiteFFFF),
                                          ),
                                        )
                                      else
                                        Image.asset(
                                            "assets/web/images/excel icon.png",
                                            width: 24,
                                            height: 24),
                                      const SizedBox(width: 10),
                                      Text_Widget(
                                        text: ctrl.isDownloading
                                            ? "Downloading..."
                                            : "Download",
                                        fontSize: 16,
                                        fontweight: wt500,
                                        color: greyF4F4,
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }),
                          ],
                        ),
                        PhoneOrderAppliedFiltersWidget(adminCtrl: adminCtrl),
                        sizedBoxHT10,
                        Row(
                          children: [
                            Expanded(
                              child: StatusFilterBar(
                                  adminCtrl: adminCtrl, width: width),
                            ),
                            const SizedBox(width: 10),
                          ],
                        ),
                        sizedBoxHT10,
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                                color: clFFFFFF,
                                boxShadow: [
                                  BoxShadow(
                                      color: cl000000.withOpacity(0.12),
                                      spreadRadius: 0,
                                      blurRadius: 15,
                                      offset: const Offset(1, 4))
                                ]),
                            child: Column(
                              children: [
                                buildTableHeader(),
                                sizedBoxHT10,
                                Expanded(
                                  child: OrdersListView(
                                    adminCtrl: adminCtrl,
                                    width: width,
                                    onSelectOrder: (order) {
                                      setState(() {
                                        _selectedOrder = order;
                                      });
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        sizedBoxHT3,
                        if (adminCtrl.filterAdminPhoneOrdersList.isNotEmpty)
                          PaginationBar(
                            adminCtrl: adminCtrl,
                            width: width,
                          ),
                      ],

                      // =======================================================
                      // VIEW CONTENT: RAISE TICKETS TAB (index 1)
                      // =======================================================
                      if (_selectedTaskTabIndex == 1) ...[
                        // SEARCH + FILTER + ACTION BUTTONS
                        Row(
                          children: [
                            CustomSearchFieldForReports(
                              controller: adminCtrl.searchTicketController,
                              width: 250,
                              hintText: 'Search here',
                              onSubmitted: (value) {
                                adminCtrl.fetchInitialTickets(
                                  toDate: adminCtrl.toDate,
                                  fromDate: adminCtrl.fromDate,
                                  regionQuery: adminCtrl.selectedRegionForDSR,
                                  routeQuery: adminCtrl.selectedRouteNoForReport.isNotEmpty &&
                                          adminCtrl.selectedRouteNoForReport != 'Route' &&
                                          adminCtrl.selectedRouteNoForReport != 'All'
                                      ? adminCtrl.selectedRouteNoForReport
                                      : adminCtrl.routeNumberController.text,
                                  locationQuery:
                                      adminCtrl.selectedLocationForPhoneOrder,
                                  staffQuery: adminCtrl.selectedStaffForPhoneOrder,
                                  queryText:
                                      adminCtrl.searchTicketController.text,
                                  statusQuery: adminCtrl.selectedTicketStatusIndex == 0
                                      ? (adminCtrl.selectedTicketStatus == "ALL"
                                          ? null
                                          : adminCtrl.selectedTicketStatus)
                                      : adminCtrl.selectedTicketStatus,
                                );
                              },
                            ),
                            const SizedBox(width: 10),
                            RaiseTicketFilterButton(adminCtrl: adminCtrl),
                            const SizedBox(width: 10),
                            ReportSearchButton(
                              onTap: () {
                                adminCtrl.fetchInitialTickets(
                                  toDate: adminCtrl.toDate,
                                  fromDate: adminCtrl.fromDate,
                                  regionQuery: adminCtrl.selectedRegionForDSR,
                                  routeQuery: adminCtrl.selectedRouteNoForReport.isNotEmpty &&
                                          adminCtrl.selectedRouteNoForReport != 'Route' &&
                                          adminCtrl.selectedRouteNoForReport != 'All'
                                      ? adminCtrl.selectedRouteNoForReport
                                      : adminCtrl.routeNumberController.text,
                                  locationQuery:
                                      adminCtrl.selectedLocationForPhoneOrder,
                                  staffQuery: adminCtrl.selectedStaffForPhoneOrder,
                                  queryText:
                                      adminCtrl.searchTicketController.text,
                                  statusQuery: adminCtrl.selectedTicketStatusIndex == 0
                                      ? (adminCtrl.selectedTicketStatus == "ALL"
                                          ? null
                                          : adminCtrl.selectedTicketStatus)
                                      : adminCtrl.selectedTicketStatus,
                                );
                              },
                            ),
                            const Spacer(),
                            ReportActionButton(
                              icon: Icons.refresh,
                              onTap: () {
                                adminCtrl.refreshTickets(context);
                              },
                            ),
                            const SizedBox(width: 10),
                            Consumer<AdminProvider>(builder: (_, ctrl, __) {
                              return InkWell(
                                onTap: ctrl.isDownloading
                                    ? null
                                    : () async {
                                        try {
                                          await ctrl
                                              .downloadFilteredTicketsAsExcelApi(
                                            toDate: ctrl.toDate,
                                            fromDate: ctrl.fromDate,
                                            regionQuery: ctrl.selectedRegionForDSR,
                                            routeQuery: ctrl.selectedRouteNoForReport.isNotEmpty &&
                                                    ctrl.selectedRouteNoForReport != 'Route' &&
                                                    ctrl.selectedRouteNoForReport != 'All'
                                                ? ctrl.selectedRouteNoForReport
                                                : ctrl.routeNumberController.text,
                                            locationQuery: ctrl
                                                .selectedLocationForPhoneOrder,
                                            staffQuery: ctrl
                                                .selectedStaffForPhoneOrder,
                                            queryText: ctrl
                                                .searchTicketController.text,
                                            statusQuery: ctrl.selectedTicketStatusIndex == 0
                                                ? (ctrl.selectedTicketStatus == "ALL"
                                                    ? null
                                                    : ctrl.selectedTicketStatus)
                                                : ctrl.selectedTicketStatus,
                                          );
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            const SnackBar(
                                              content: Text(
                                                  'Excel file downloaded successfully!'),
                                              backgroundColor: Colors.green,
                                              duration: Duration(seconds: 2),
                                            ),
                                          );
                                        } catch (e) {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                  'Error downloading file: $e'),
                                              backgroundColor: Colors.red,
                                              duration:
                                                  const Duration(seconds: 3),
                                            ),
                                          );
                                        }
                                      },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 8),
                                  decoration: BoxDecoration(
                                    color: ctrl.isDownloading
                                        ? Colors.grey
                                        : blue3F9D,
                                    borderRadius: BorderRadius.circular(30),
                                    boxShadow: ctrl.isDownloading
                                        ? []
                                        : [
                                            BoxShadow(
                                                color: cl000000.withOpacity(0.05),
                                                offset: const Offset(0, 4),
                                                blurRadius: 4,
                                                spreadRadius: -1),
                                            BoxShadow(
                                                color: cl000000.withOpacity(0.10),
                                                offset: const Offset(0, 4),
                                                blurRadius: 4,
                                                spreadRadius: -1),
                                          ],
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      if (ctrl.isDownloading)
                                        SizedBox(
                                          width: width / 53.33,
                                          height: width / 53.33,
                                          child: const CircularProgressIndicator(
                                            strokeWidth: 2,
                                            valueColor:
                                                AlwaysStoppedAnimation<Color>(
                                                    whiteFFFF),
                                          ),
                                        )
                                      else
                                        Image.asset(
                                            "assets/web/images/excel icon.png",
                                            width: 24,
                                            height: 24),
                                      const SizedBox(width: 10),
                                      Text_Widget(
                                        text: ctrl.isDownloading
                                            ? "Downloading..."
                                            : "Download",
                                        fontSize: 16,
                                        fontweight: wt500,
                                        color: greyF4F4,
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }),
                          ],
                        ),
                        TicketAppliedFiltersWidget(adminCtrl: adminCtrl),
                        sizedBoxHT10,
                        Row(
                          children: [
                            Expanded(
                              child: TicketStatusFilterBar(
                                  adminCtrl: adminCtrl, width: width),
                            ),
                            const SizedBox(width: 10),
                          ],
                        ),
                        sizedBoxHT10,
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                                color: clFFFFFF,
                                boxShadow: [
                                  BoxShadow(
                                      color: cl000000.withOpacity(0.12),
                                      spreadRadius: 0,
                                      blurRadius: 15,
                                      offset: const Offset(1, 4))
                                ]),
                            child: Column(
                              children: [
                                buildTicketTableHeader(),
                                sizedBoxHT10,
                                Expanded(
                                  child: TicketsListView(
                                    adminCtrl: adminCtrl,
                                    width: width,
                                    onSelectTicket: (ticket) {
                                      setState(() {
                                        _selectedTicket = ticket;
                                      });
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        sizedBoxHT3,
                        if (adminCtrl.filterAdminTicketsList.isNotEmpty)
                          TicketPaginationBar(
                            adminCtrl: adminCtrl,
                            width: width,
                          ),
                      ],

                      // =======================================================
                      // VIEW CONTENT: NEW CUSTOMER TAB (index 2)
                      // =======================================================
                      if (_selectedTaskTabIndex == 2) ...[
                        // SEARCH + FILTER + ACTION BUTTONS
                        Row(
                          children: [
                            CustomSearchFieldForReports(
                              controller: adminCtrl.searchNewCustomerController,
                              width: 250,
                              hintText: 'Search here',
                              onSubmitted: (value) {
                                adminCtrl.fetchInitialNewCustomers(
                                  toDate: adminCtrl.toDate,
                                  fromDate: adminCtrl.fromDate,
                                  regionQuery: adminCtrl.selectedRegionForDSR,
                                  routeQuery: adminCtrl.selectedRouteNoForReport.isNotEmpty &&
                                          adminCtrl.selectedRouteNoForReport != 'Route' &&
                                          adminCtrl.selectedRouteNoForReport != 'All'
                                      ? adminCtrl.selectedRouteNoForReport
                                      : adminCtrl.routeNumberController.text,
                                  locationQuery:
                                      adminCtrl.selectedLocationForPhoneOrder,
                                  staffQuery: adminCtrl.selectedStaffForPhoneOrder,
                                  queryText:
                                      adminCtrl.searchNewCustomerController.text,
                                  statusQuery: adminCtrl.selectedNewCustomerStatusIndex == 0
                                      ? (adminCtrl.selectedNewCustomerStatus == "ALL"
                                          ? null
                                          : adminCtrl.selectedNewCustomerStatus)
                                      : adminCtrl.selectedNewCustomerStatus,
                                );
                              },
                            ),
                            const SizedBox(width: 10),
                            NewCustomerFilterButton(adminCtrl: adminCtrl),
                            const SizedBox(width: 10),
                            ReportSearchButton(
                              onTap: () {
                                adminCtrl.fetchInitialNewCustomers(
                                  toDate: adminCtrl.toDate,
                                  fromDate: adminCtrl.fromDate,
                                  regionQuery: adminCtrl.selectedRegionForDSR,
                                  routeQuery: adminCtrl.selectedRouteNoForReport.isNotEmpty &&
                                          adminCtrl.selectedRouteNoForReport != 'Route' &&
                                          adminCtrl.selectedRouteNoForReport != 'All'
                                      ? adminCtrl.selectedRouteNoForReport
                                      : adminCtrl.routeNumberController.text,
                                  locationQuery:
                                      adminCtrl.selectedLocationForPhoneOrder,
                                  staffQuery: adminCtrl.selectedStaffForPhoneOrder,
                                  queryText:
                                      adminCtrl.searchNewCustomerController.text,
                                  statusQuery: adminCtrl.selectedNewCustomerStatusIndex == 0
                                      ? (adminCtrl.selectedNewCustomerStatus == "ALL"
                                          ? null
                                          : adminCtrl.selectedNewCustomerStatus)
                                      : adminCtrl.selectedNewCustomerStatus,
                                );
                              },
                            ),
                            const Spacer(),
                            ReportActionButton(
                              icon: Icons.refresh,
                              onTap: () {
                                adminCtrl.refreshNewCustomers(context);
                              },
                            ),
                            const SizedBox(width: 10),
                            Consumer<AdminProvider>(builder: (_, ctrl, __) {
                              return InkWell(
                                onTap: ctrl.isDownloading
                                    ? null
                                    : () async {
                                        try {
                                          await ctrl
                                              .downloadFilteredNewCustomersAsExcelApi(
                                            toDate: ctrl.toDate,
                                            fromDate: ctrl.fromDate,
                                            regionQuery: ctrl.selectedRegionForDSR,
                                            routeQuery: ctrl.selectedRouteNoForReport.isNotEmpty &&
                                                    ctrl.selectedRouteNoForReport != 'Route' &&
                                                    ctrl.selectedRouteNoForReport != 'All'
                                                ? ctrl.selectedRouteNoForReport
                                                : ctrl.routeNumberController.text,
                                            locationQuery: ctrl
                                                .selectedLocationForPhoneOrder,
                                            staffQuery: ctrl
                                                .selectedStaffForPhoneOrder,
                                            queryText: ctrl
                                                .searchNewCustomerController.text,
                                            statusQuery: ctrl.selectedNewCustomerStatusIndex == 0
                                                ? (ctrl.selectedNewCustomerStatus == "ALL"
                                                    ? null
                                                    : ctrl.selectedNewCustomerStatus)
                                                : ctrl.selectedNewCustomerStatus,
                                          );
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            const SnackBar(
                                              content: Text(
                                                  'Excel file downloaded successfully!'),
                                              backgroundColor: Colors.green,
                                              duration: Duration(seconds: 2),
                                            ),
                                          );
                                        } catch (e) {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                  'Error downloading file: $e'),
                                              backgroundColor: Colors.red,
                                              duration:
                                                  const Duration(seconds: 3),
                                            ),
                                          );
                                        }
                                      },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 8),
                                  decoration: BoxDecoration(
                                    color: ctrl.isDownloading
                                        ? Colors.grey
                                        : blue3F9D,
                                    borderRadius: BorderRadius.circular(30),
                                    boxShadow: ctrl.isDownloading
                                        ? []
                                        : [
                                            BoxShadow(
                                                color: cl000000.withOpacity(0.05),
                                                offset: const Offset(0, 4),
                                                blurRadius: 4,
                                                spreadRadius: -1),
                                            BoxShadow(
                                                color: cl000000.withOpacity(0.10),
                                                offset: const Offset(0, 4),
                                                blurRadius: 4,
                                                spreadRadius: -1),
                                          ],
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      if (ctrl.isDownloading)
                                        SizedBox(
                                          width: width / 53.33,
                                          height: width / 53.33,
                                          child: const CircularProgressIndicator(
                                            strokeWidth: 2,
                                            valueColor:
                                                AlwaysStoppedAnimation<Color>(
                                                    whiteFFFF),
                                          ),
                                        )
                                      else
                                        Image.asset(
                                            "assets/web/images/excel icon.png",
                                            width: 24,
                                            height: 24),
                                      const SizedBox(width: 10),
                                      Text_Widget(
                                        text: ctrl.isDownloading
                                            ? "Downloading..."
                                            : "Download",
                                        fontSize: 16,
                                        fontweight: wt500,
                                        color: greyF4F4,
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }),
                          ],
                        ),
                        sizedBoxHT10,
                        Row(
                          children: [
                            Expanded(
                              child: NewCustomerStatusFilterBar(
                                  adminCtrl: adminCtrl, width: width),
                            ),
                            const SizedBox(width: 10),
                          ],
                        ),
                        sizedBoxHT10,
                        Expanded(
                          child: adminCtrl.isLoadingNewCustomers
                              ? const Center(
                                  child: CircularProgressIndicator(
                                    color: blue3F9D,
                                  ),
                                )
                              : SingleChildScrollView(
                                  child: Column(
                                    children: [
                                      NewCustomerCardListView(
                                        customers: adminCtrl.filterAdminNewCustomersList,
                                        onViewDetails: (customer) {
                                          setState(() {
                                            _selectedNewCustomer = customer;
                                          });
                                        },
                                      ),
                                      if (adminCtrl.filterAdminNewCustomersList.isNotEmpty)
                                        NewCustomerPaginationBar(
                                          adminCtrl: adminCtrl,
                                          width: width,
                                        ),
                                    ],
                                  ),
                                ),
                        ),
                      ],

                      // =======================================================
                      // VIEW CONTENT: LOCATION SHIFTED TAB (index 3)
                      // =======================================================
                      if (_selectedTaskTabIndex == 3) ...[
                        // SEARCH + FILTER + ACTION BUTTONS
                        Row(
                          children: [
                            CustomSearchFieldForReports(
                              controller: adminCtrl.searchLocationShiftedController,
                              width: 250,
                              hintText: 'Search here',
                              onSubmitted: (value) {
                                adminCtrl.fetchInitialLocationShifted(
                                  toDate: adminCtrl.toDate,
                                  fromDate: adminCtrl.fromDate,
                                  regionQuery: adminCtrl.selectedRegionForDSR,
                                  routeQuery: adminCtrl.selectedRouteNoForReport.isNotEmpty &&
                                          adminCtrl.selectedRouteNoForReport != 'Route' &&
                                          adminCtrl.selectedRouteNoForReport != 'All'
                                      ? adminCtrl.selectedRouteNoForReport
                                      : adminCtrl.routeNumberController.text,
                                  locationQuery:
                                      adminCtrl.selectedLocationForPhoneOrder,
                                  staffQuery: adminCtrl.selectedStaffForPhoneOrder,
                                  queryText:
                                      adminCtrl.searchLocationShiftedController.text,
                                  statusQuery: adminCtrl.selectedLocationShiftedStatusIndex == 0
                                      ? (adminCtrl.selectedLocationShiftedStatus == "ALL"
                                          ? null
                                          : adminCtrl.selectedLocationShiftedStatus)
                                      : adminCtrl.selectedLocationShiftedStatus,
                                );
                              },
                            ),
                            const SizedBox(width: 10),
                            LocationShiftedFilterButton(adminCtrl: adminCtrl),
                            const SizedBox(width: 10),
                            ReportSearchButton(
                              onTap: () {
                                adminCtrl.fetchInitialLocationShifted(
                                  toDate: adminCtrl.toDate,
                                  fromDate: adminCtrl.fromDate,
                                  regionQuery: adminCtrl.selectedRegionForDSR,
                                  routeQuery: adminCtrl.selectedRouteNoForReport.isNotEmpty &&
                                          adminCtrl.selectedRouteNoForReport != 'Route' &&
                                          adminCtrl.selectedRouteNoForReport != 'All'
                                      ? adminCtrl.selectedRouteNoForReport
                                      : adminCtrl.routeNumberController.text,
                                  locationQuery:
                                      adminCtrl.selectedLocationForPhoneOrder,
                                  staffQuery: adminCtrl.selectedStaffForPhoneOrder,
                                  queryText:
                                      adminCtrl.searchLocationShiftedController.text,
                                  statusQuery: adminCtrl.selectedLocationShiftedStatusIndex == 0
                                      ? (adminCtrl.selectedLocationShiftedStatus == "ALL"
                                          ? null
                                          : adminCtrl.selectedLocationShiftedStatus)
                                      : adminCtrl.selectedLocationShiftedStatus,
                                );
                              },
                            ),
                            const Spacer(),
                            ReportActionButton(
                              icon: Icons.refresh,
                              onTap: () {
                                adminCtrl.refreshLocationShifted(context);
                              },
                            ),
                            const SizedBox(width: 10),
                            Consumer<AdminProvider>(builder: (_, ctrl, __) {
                              return InkWell(
                                onTap: ctrl.isDownloading
                                    ? null
                                    : () async {
                                        try {
                                          await ctrl
                                              .downloadFilteredLocationShiftedAsExcelApi(
                                            toDate: ctrl.toDate,
                                            fromDate: ctrl.fromDate,
                                            regionQuery: ctrl.selectedRegionForDSR,
                                            routeQuery: ctrl.selectedRouteNoForReport.isNotEmpty &&
                                                    ctrl.selectedRouteNoForReport != 'Route' &&
                                                    ctrl.selectedRouteNoForReport != 'All'
                                                ? ctrl.selectedRouteNoForReport
                                                : ctrl.routeNumberController.text,
                                            locationQuery: ctrl
                                                .selectedLocationForPhoneOrder,
                                            staffQuery: ctrl
                                                .selectedStaffForPhoneOrder,
                                            queryText: ctrl
                                                .searchLocationShiftedController.text,
                                            statusQuery: ctrl.selectedLocationShiftedStatusIndex == 0
                                                ? (ctrl.selectedLocationShiftedStatus == "ALL"
                                                    ? null
                                                    : ctrl.selectedLocationShiftedStatus)
                                                : ctrl.selectedLocationShiftedStatus,
                                          );
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            const SnackBar(
                                              content: Text(
                                                  'Excel file downloaded successfully!'),
                                              backgroundColor: Colors.green,
                                              duration: Duration(seconds: 2),
                                            ),
                                          );
                                        } catch (e) {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                  'Error downloading file: $e'),
                                              backgroundColor: Colors.red,
                                              duration:
                                                  const Duration(seconds: 3),
                                            ),
                                          );
                                        }
                                      },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 8),
                                  decoration: BoxDecoration(
                                    color: ctrl.isDownloading
                                        ? Colors.grey
                                        : blue3F9D,
                                    borderRadius: BorderRadius.circular(30),
                                    boxShadow: ctrl.isDownloading
                                        ? []
                                        : [
                                            BoxShadow(
                                                color: cl000000.withOpacity(0.05),
                                                offset: const Offset(0, 4),
                                                blurRadius: 4,
                                                spreadRadius: -1),
                                            BoxShadow(
                                                color: cl000000.withOpacity(0.10),
                                                offset: const Offset(0, 4),
                                                blurRadius: 4,
                                                spreadRadius: -1),
                                          ],
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      if (ctrl.isDownloading)
                                        SizedBox(
                                          width: width / 53.33,
                                          height: width / 53.33,
                                          child: const CircularProgressIndicator(
                                            strokeWidth: 2,
                                            valueColor:
                                                AlwaysStoppedAnimation<Color>(
                                                    whiteFFFF),
                                          ),
                                        )
                                      else
                                        Image.asset(
                                            "assets/web/images/excel icon.png",
                                            width: 24,
                                            height: 24),
                                      const SizedBox(width: 10),
                                      Text_Widget(
                                        text: ctrl.isDownloading
                                            ? "Downloading..."
                                            : "Download",
                                        fontSize: 16,
                                        fontweight: wt500,
                                        color: greyF4F4,
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }),
                          ],
                        ),
                        sizedBoxHT10,
                        Row(
                          children: [
                            Expanded(
                              child: LocationShiftedStatusFilterBar(
                                  adminCtrl: adminCtrl, width: width),
                            ),
                            const SizedBox(width: 10),
                          ],
                        ),
                        sizedBoxHT10,
                        Expanded(
                          child: adminCtrl.isLoadingLocationShifted
                              ? const Center(
                                  child: CircularProgressIndicator(
                                    color: blue3F9D,
                                  ),
                                )
                              : SingleChildScrollView(
                                  child: Column(
                                    children: [
                                      LocationShiftedCardListView(
                                        shiftedTasks: adminCtrl.filterAdminLocationShiftedList,
                                        onViewDetails: (activity) {
                                          setState(() {
                                            _selectedLocationShifted = activity;
                                          });
                                        },
                                      ),
                                      if (adminCtrl.filterAdminLocationShiftedList.isNotEmpty)
                                        LocationShiftedPaginationBar(
                                          adminCtrl: adminCtrl,
                                          width: width,
                                        ),
                                    ],
                                  ),
                                ),
                        ),
                      ],

                      // =======================================================
                      // VIEW CONTENT: RETURN PRODUCT TAB (index 4)
                      // =======================================================
                      if (_selectedTaskTabIndex == 4) ...[
                        // SEARCH + FILTER + ACTION BUTTONS
                        Row(
                          children: [
                            CustomSearchFieldForReports(
                              controller: adminCtrl.searchReturnProductController,
                              width: 250,
                              hintText: 'Search here',
                              onSubmitted: (value) {
                                adminCtrl.fetchInitialReturnProduct(
                                  toDate: adminCtrl.toDate,
                                  fromDate: adminCtrl.fromDate,
                                  regionQuery: adminCtrl.selectedRegionForDSR,
                                  routeQuery: adminCtrl.selectedRouteNoForReport.isNotEmpty &&
                                          adminCtrl.selectedRouteNoForReport != 'Route' &&
                                          adminCtrl.selectedRouteNoForReport != 'All'
                                      ? adminCtrl.selectedRouteNoForReport
                                      : adminCtrl.routeNumberController.text,
                                  locationQuery:
                                      adminCtrl.selectedLocationForPhoneOrder,
                                  staffQuery: adminCtrl.selectedStaffForPhoneOrder,
                                  queryText:
                                      adminCtrl.searchReturnProductController.text,
                                  statusQuery: adminCtrl.selectedReturnProductStatusIndex == 0
                                      ? (adminCtrl.selectedReturnProductStatus == "ALL"
                                          ? null
                                          : adminCtrl.selectedReturnProductStatus)
                                      : adminCtrl.selectedReturnProductStatus,
                                );
                              },
                            ),
                            const SizedBox(width: 10),
                            ReturnProductFilterButton(adminCtrl: adminCtrl),
                            const SizedBox(width: 10),
                            ReportSearchButton(
                              onTap: () {
                                adminCtrl.fetchInitialReturnProduct(
                                  toDate: adminCtrl.toDate,
                                  fromDate: adminCtrl.fromDate,
                                  regionQuery: adminCtrl.selectedRegionForDSR,
                                  routeQuery: adminCtrl.selectedRouteNoForReport.isNotEmpty &&
                                          adminCtrl.selectedRouteNoForReport != 'Route' &&
                                          adminCtrl.selectedRouteNoForReport != 'All'
                                      ? adminCtrl.selectedRouteNoForReport
                                      : adminCtrl.routeNumberController.text,
                                  locationQuery:
                                      adminCtrl.selectedLocationForPhoneOrder,
                                  staffQuery: adminCtrl.selectedStaffForPhoneOrder,
                                  queryText:
                                      adminCtrl.searchReturnProductController.text,
                                  statusQuery: adminCtrl.selectedReturnProductStatusIndex == 0
                                      ? (adminCtrl.selectedReturnProductStatus == "ALL"
                                          ? null
                                          : adminCtrl.selectedReturnProductStatus)
                                      : adminCtrl.selectedReturnProductStatus,
                                );
                              },
                            ),
                            const Spacer(),
                            ReportActionButton(
                              icon: Icons.refresh,
                              onTap: () {
                                adminCtrl.refreshReturnProduct(context);
                              },
                            ),
                            const SizedBox(width: 10),
                            Consumer<AdminProvider>(builder: (_, ctrl, __) {
                              return InkWell(
                                onTap: ctrl.isDownloading
                                    ? null
                                    : () async {
                                        try {
                                          await ctrl
                                              .downloadFilteredReturnProductAsExcelApi(
                                            toDate: ctrl.toDate,
                                            fromDate: ctrl.fromDate,
                                            regionQuery: ctrl.selectedRegionForDSR,
                                            routeQuery: ctrl.selectedRouteNoForReport.isNotEmpty &&
                                                    ctrl.selectedRouteNoForReport != 'Route' &&
                                                    ctrl.selectedRouteNoForReport != 'All'
                                                ? ctrl.selectedRouteNoForReport
                                                : ctrl.routeNumberController.text,
                                            locationQuery: ctrl
                                                .selectedLocationForPhoneOrder,
                                            staffQuery: ctrl
                                                .selectedStaffForPhoneOrder,
                                            queryText: ctrl
                                                .searchReturnProductController.text,
                                            statusQuery: ctrl.selectedReturnProductStatusIndex == 0
                                                ? (ctrl.selectedReturnProductStatus == "ALL"
                                                    ? null
                                                    : ctrl.selectedReturnProductStatus)
                                                : ctrl.selectedReturnProductStatus,
                                          );
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            const SnackBar(
                                              content: Text(
                                                  'Excel file downloaded successfully!'),
                                              backgroundColor: Colors.green,
                                              duration: Duration(seconds: 2),
                                            ),
                                          );
                                        } catch (e) {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                  'Error downloading file: $e'),
                                              backgroundColor: Colors.red,
                                              duration:
                                                  const Duration(seconds: 3),
                                            ),
                                          );
                                        }
                                      },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 8),
                                  decoration: BoxDecoration(
                                    color: ctrl.isDownloading
                                        ? Colors.grey
                                        : blue3F9D,
                                    borderRadius: BorderRadius.circular(30),
                                    boxShadow: ctrl.isDownloading
                                        ? []
                                        : [
                                            BoxShadow(
                                                color: cl000000.withOpacity(0.05),
                                                offset: const Offset(0, 4),
                                                blurRadius: 4,
                                                spreadRadius: -1),
                                            BoxShadow(
                                                color: cl000000.withOpacity(0.10),
                                                offset: const Offset(0, 4),
                                                blurRadius: 4,
                                                spreadRadius: -1),
                                          ],
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      if (ctrl.isDownloading)
                                        SizedBox(
                                          width: width / 53.33,
                                          height: width / 53.33,
                                          child: const CircularProgressIndicator(
                                            strokeWidth: 2,
                                            valueColor:
                                                AlwaysStoppedAnimation<Color>(
                                                    whiteFFFF),
                                          ),
                                        )
                                      else
                                        Image.asset(
                                            "assets/web/images/excel icon.png",
                                            width: 24,
                                            height: 24),
                                      const SizedBox(width: 10),
                                      Text_Widget(
                                        text: ctrl.isDownloading
                                            ? "Downloading..."
                                            : "Download",
                                        fontSize: 16,
                                        fontweight: wt500,
                                        color: greyF4F4,
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }),
                          ],
                        ),
                        sizedBoxHT10,
                        Row(
                          children: [
                            Expanded(
                              child: ReturnProductStatusFilterBar(
                                  adminCtrl: adminCtrl, width: width),
                            ),
                            const SizedBox(width: 10),
                          ],
                        ),
                        sizedBoxHT10,
                        Expanded(
                          child: adminCtrl.isLoadingReturnProduct
                              ? const Center(
                                  child: CircularProgressIndicator(
                                    color: blue3F9D,
                                  ),
                                )
                              : SingleChildScrollView(
                                  child: Column(
                                    children: [
                                      ReturnProductCardListView(
                                        returnTasks: adminCtrl.filterAdminReturnProductList,
                                        onViewDetails: (activity) {
                                          setState(() {
                                            _selectedReturnProduct = activity;
                                          });
                                        },
                                      ),
                                      if (adminCtrl.filterAdminReturnProductList.isNotEmpty)
                                        ReturnProductPaginationBar(
                                          adminCtrl: adminCtrl,
                                          width: width,
                                        ),
                                    ],
                                  ),
                                ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}

/// ---------------------------------------------------------------------------
/// 4. Full Orders List
/// ---------------------------------------------------------------------------
class OrdersListView extends StatelessWidget {
  final AdminProvider adminCtrl;
  final double width;
  final Function(PhoneOrderModelAdmin) onSelectOrder;

  const OrdersListView({
    required this.adminCtrl,
    required this.width,
    required this.onSelectOrder,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (_, value, __) {
        if (value.fromDate == null || value.toDate == null) {
          return const Center(
            child: Text(
              "Please select a date range to view phone orders",
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
                fontWeight: FontWeight.w500,
              ),
            ),
          );
        }
        if (value.isLoadingPhoneOrders) {
          return const Center(
            child: SizedBox(
              height: 40,
              width: 40,
              child: CircularProgressIndicator(
                color: blue3F9D,
              ),
            ),
          );
        }
        if (value.filterAdminPhoneOrdersList.isEmpty) {
          return const Center(
            child: Text(
              "No phone orders found",
              style: TextStyle(
                fontSize: 16,
                color: grey5454,
                fontWeight: FontWeight.w500,
              ),
            ),
          );
        }

        return ListView.builder(
          itemCount: value.filterAdminPhoneOrdersList.length,
          itemBuilder: (_, i) {
            final order = value.filterAdminPhoneOrdersList[i];
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: OrderCard(
                order: order,
                width: width,
                onTap: () => onSelectOrder(order),
              ),
            );
          },
        );
      },
    );
  }
}

/// ---------------------------------------------------------------------------
/// Order Card Widget — Displays ONLY Main Data
/// ---------------------------------------------------------------------------
class OrderCard extends StatelessWidget {
  final PhoneOrderModelAdmin order;
  final double width;
  final VoidCallback onTap;

  const OrderCard({
    required this.order,
    required this.width,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      hoverColor: blueF3FF.withOpacity(0.3),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: whiteEBEB, width: 1),
          boxShadow: [
            BoxShadow(
              color: cl000000.withOpacity(0.03),
              offset: const Offset(0, 2),
              blurRadius: 6,
            )
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── LEFT COLUMN (Main Customer & Location Data) ─────
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Badges: Category & Creator Source
                  Row(
                    children: [
                      customerCategoryBadge(order.customerCategory),
                      const SizedBox(width: 8),
                      _creatorSourceBadge(order.creatorSource),
                      if (order.urgentOrder) ...[
                        const SizedBox(width: 8),
                        _urgentBadge(),
                      ],
                    ],
                  ),
                  sizedBoxHT12,

                  // Customer Name
                  Row(
                    children: [
                      Image.asset(
                        'assets/web/icons/personWithCircle.png',
                        width: 24,
                        height: 24,
                      ),
                      sizedBoxWT8,
                      Expanded(
                        child: Text(
                          order.customerName.isNotEmpty
                              ? order.customerName
                              : 'Unnamed Customer',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: black1111,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // Building Name & Building Number
                  Row(
                    children: [
                      Expanded(
                        child: _infoRow(
                          'assets/icons/buildingblackicon.png',
                          'Building:',
                          order.buildingName.isNotEmpty
                              ? order.buildingName
                              : '-',
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _infoRow(
                          'assets/web/icons/mage_building-b.png',
                          'Building No:',
                          order.buildingNumber.isNotEmpty
                              ? order.buildingNumber
                              : '-',
                        ),
                      ),
                    ],
                  ),
                  sizedBoxHT10,

                  // Phone, Customer Code / ID, Price
                  Wrap(
                    spacing: 16,
                    runSpacing: 8,
                    children: [
                      _infoRow(
                        'assets/icons/call.png',
                        'Phone:',
                        order.customerPhone.isNotEmpty
                            ? order.customerPhone
                            : '-',
                      ),
                      // Customer Code or ID Fallback
                      _infoRow(
                        'assets/web/icons/customer id.png',
                        'Customer ID:',
                        order.displayCustomerCodeOrId,
                      ),
                      _infoRow(
                        'assets/web/icons/price.png',
                        'Price:',
                        'AED ${order.customerPrice.toStringAsFixed(2)}',
                      ),
                    ],
                  ),
                  sizedBoxHT10,

                  // Location details: Region, Route, Floor, Room
                  Wrap(
                    spacing: 16,
                    runSpacing: 8,
                    children: [
                      if (order.dsr > 0)
                        _infoRow(
                          'assets/web/icons/emptyGallonBottleNew.png',
                          'DSR:',
                          order.dsr.toString(),
                        ),
                      _infoRow(
                        'assets/images/location.png',
                        'Region:',
                        order.region.isNotEmpty ? order.region : '-',
                        color: blue8ED0,
                      ),
                      _infoRow(
                        'assets/icons/routeIcon.png',
                        'Route:',
                        order.route.isNotEmpty ? order.route : '-',
                      ),
                      if (order.floor.isNotEmpty)
                        _infoRow(
                          'assets/icons/floor.png',
                          'Floor:',
                          order.floor,
                        ),
                      if (order.roomNumber.isNotEmpty)
                        _infoRow(
                          'assets/images/bed.png',
                          'Room:',
                          order.roomNumber,
                        ),
                    ],
                  ),
                  sizedBoxHT12,

                  // Ordered By / Added By info
                  Row(
                    children: [
                      Text(
                        'Added By: ',
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          color: grey5454,
                          fontWeight: wt400,
                        ),
                      ),
                      Text(
                        order.orderByName.isNotEmpty
                            ? order.orderByName
                            : (order.addedBy.isNotEmpty ? order.addedBy : '-'),
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          color: black1111,
                          fontWeight: wt500,
                        ),
                      ),
                      if (order.orderByDesignation.isNotEmpty &&
                          order.orderByDesignation != '-') ...[
                        Text(
                          ' (${order.orderByDesignation})',
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            color: grey5454,
                            fontWeight: wt400,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(width: 16),

            // ── RIGHT COLUMN (Five Gallon, Status, Date & Actions) ─────
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // Five Gallon & Status Badge
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Five Gallon: ${order.fiveGallonBottle}',
                      style: GoogleFonts.poppins(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: black1111,
                      ),
                    ),
                    const SizedBox(width: 12),
                    _buildStatusBadge(order.phoneOrderStatus),
                  ],
                ),
                sizedBoxHT10,

                // Grand Total (if different or extra products)
                if (order.grandTotal > 0)
                  Text(
                    'Total: AED ${order.grandTotal.toStringAsFixed(2)}',
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: blue3F9D,
                    ),
                  ),

                // Delivery Time
                if (order.deliveryTime.isNotEmpty &&
                    order.deliveryTime != '-') ...[
                  sizedBoxHT6,
                  Text(
                    'Delivery Time: ${order.deliveryTime}',
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      color: black1111,
                      fontWeight: wt400,
                    ),
                  ),
                ],

                sizedBoxHT12,

                // Created Date & Time
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.access_time, size: 14, color: grey5454),
                    const SizedBox(width: 4),
                    Text(
                      DateFormat('dd/MM/yyyy hh:mm a').format(order.dateTime),
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        color: black1111,
                        fontWeight: wt400,
                      ),
                    ),
                  ],
                ),

                // Cancelled Reason (if cancelled)
                if (order.phoneOrderStatus.toLowerCase() == 'cancelled' &&
                    order.cancelReason.isNotEmpty) ...[
                  sizedBoxHT6,
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xffFFECEB),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      'Reason: ${order.cancelReason}',
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: const Color(0xffFF3B30),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],

                // Pending Staff Acknowledgment Badge
                if (order.phoneOrderStatus.toLowerCase() == 'pending' &&
                    order.acknowledgmentStatus.isNotEmpty) ...[
                  sizedBoxHT8,
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: order.acknowledgmentStatus.toLowerCase() ==
                              'accepted'
                          ? const Color(0xffE0FFE5)
                          : order.acknowledgmentStatus.toLowerCase() ==
                                  'rejected'
                              ? const Color(0xffFFECEB)
                              : const Color(0xffFFF5CC),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: order.acknowledgmentStatus.toLowerCase() ==
                                'accepted'
                            ? const Color(0xff0D841F)
                            : order.acknowledgmentStatus.toLowerCase() ==
                                    'rejected'
                                ? const Color(0xffFF3B30)
                                : const Color(0xffE5B800),
                        width: 0.5,
                      ),
                    ),
                    child: Text(
                      'Staff Ack: ${order.acknowledgmentStatus}',
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: order.acknowledgmentStatus.toLowerCase() ==
                                'accepted'
                            ? const Color(0xff0D841F)
                            : order.acknowledgmentStatus.toLowerCase() ==
                                    'rejected'
                                ? const Color(0xffFF3B30)
                                : const Color(0xffE5B800),
                      ),
                    ),
                  ),
                ],

                sizedBoxHT12,

                // Click Action Button
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: blueF3FF,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: blue3F9D.withOpacity(0.3)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'View Details',
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: blue3F9D,
                          fontWeight: wt500,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(Icons.arrow_forward,
                          size: 13, color: blue3F9D),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget customerCategoryBadge(String text) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: blueF3FF,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('assets/images/user.png',
                width: 10, height: 10, color: blue3F9D),
            sizedBoxWT5,
            Text(
              text.isNotEmpty ? text : 'Customer',
              style: GoogleFonts.poppins(
                fontSize: 11,
                color: blue3F9D,
                fontWeight: wt500,
              ),
            ),
          ],
        ),
      );

  Widget _creatorSourceBadge(String source) {
    Color bg = const Color(0xffEBF0FA);
    Color text = const Color(0xff1B53B0);

    if (source.toLowerCase().contains('customer app')) {
      bg = const Color(0xffE0FFE5);
      text = const Color(0xff0D841F);
    } else if (source.toLowerCase().contains('salesman')) {
      bg = const Color(0xffFFF5CC);
      text = const Color(0xffB8860B);
    } else if (source.toLowerCase().contains('driver')) {
      bg = const Color(0xffF3E8FF);
      text = const Color(0xff7E22CE);
    } else if (source.toLowerCase().contains('sales executive')) {
      bg = const Color(0xffFFE4E6);
      text = const Color(0xffE11D48);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        source,
        style: GoogleFonts.poppins(
          fontSize: 11,
          color: text,
          fontWeight: wt500,
        ),
      ),
    );
  }

  Widget _urgentBadge() => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: const Color(0xffFFECEB),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.flash_on, size: 12, color: Color(0xffFF3B30)),
            const SizedBox(width: 2),
            Text(
              'Urgent',
              style: GoogleFonts.poppins(
                fontSize: 11,
                color: const Color(0xffFF3B30),
                fontWeight: wt600,
              ),
            ),
          ],
        ),
      );

  Widget _infoRow(String icon, String label, String value, {Color? color}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(icon, width: 16, height: 16, color: color ?? cl000000),
        const SizedBox(width: 6),
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 13,
            fontWeight: wt400,
            color: grey5454,
          ),
        ),
        const SizedBox(width: 4),
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 13,
            fontWeight: wt600,
            color: black1111,
          ),
        ),
      ],
    );
  }
}

Widget _buildStatusBadge(String status) {
  Color bg = const Color(0xffE0FFE5);
  Color text = const Color(0xff0D841F);

  switch (status.trim().toUpperCase()) {
    case 'COMPLETED':
      bg = const Color(0xffE0FFE5);
      text = const Color(0xff0D841F);
      break;
    case 'PENDING':
      bg = const Color(0xffFFF5CC);
      text = const Color(0xffE5B800);
      break;
    case 'CANCELLED':
      bg = const Color(0xffFFECEB);
      text = const Color(0xffFF3B30);
      break;
    case 'RESCHEDULED':
      bg = const Color(0xffEBF0FA);
      text = const Color(0xff1B53B0);
      break;
    default:
      bg = const Color(0xffE0FFE5);
      text = const Color(0xff0D841F);
  }

  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(42),
    ),
    alignment: Alignment.center,
    child: Text(
      status.isNotEmpty ? status.toUpperCase() : 'PENDING',
      style: GoogleFonts.poppins(
        fontSize: 12,
        color: text,
        fontWeight: wt600,
      ),
    ),
  );
}


/// ---------------------------------------------------------------------------
/// Pagination Bar
/// ---------------------------------------------------------------------------
class PaginationBar extends StatelessWidget {
  final AdminProvider adminCtrl;
  final double width;

  const PaginationBar(
      {required this.adminCtrl, required this.width, super.key});

  @override
  Widget build(BuildContext context) {
    final totalItems = adminCtrl.phoneOrderDocCount;
    final itemsPerPage = adminCtrl.phoneOrderPageSize;
    final totalPages = totalItems > 0 ? (totalItems / itemsPerPage).ceil() : 1;
    final currentIdx = adminCtrl.phoneOrderCurrentPageIndex;
    final currentPage = currentIdx + 1;

    return Container(
      constraints:
          BoxConstraints(maxWidth: MediaQuery.of(context).size.width - 32),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // ◀ Previous
          _pageBtn(
            icon: Icons.chevron_left,
            enabled: currentIdx > 0,
            onTap: () => adminCtrl.fetchPhoneOrdersAtPage(currentIdx - 1),
          ),

          // Page numbers
          ..._visiblePages(currentPage, totalPages).map((p) => _pageBtn(
                text: p.toString(),
                selected: p == currentPage,
                onTap: () => adminCtrl.fetchPhoneOrdersAtPage(p - 1),
              )),

          // ▶ Next
          _pageBtn(
            icon: Icons.chevron_right,
            enabled: currentIdx < totalPages - 1,
            onTap: () => adminCtrl.fetchPhoneOrdersAtPage(currentIdx + 1),
          ),
        ],
      ),
    );
  }

  List<int> _visiblePages(int current, int total) {
    const max = 5;
    int start = current > 3 ? current - 2 : 1;
    if (start + max - 1 > total) start = (total - max + 1).clamp(1, total);
    return List.generate(total < max ? total : max, (i) => start + i);
  }

  Widget _pageBtn({
    IconData? icon,
    String? text,
    bool selected = false,
    bool enabled = true,
    VoidCallback? onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: GestureDetector(
        onTap: enabled ? onTap : null,
        child: Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: selected ? blue3F9D : Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: selected ? blue3F9D : grey9B9B),
          ),
          child: Center(
            child: text != null
                ? Text(
                    text,
                    style: TextStyle(
                      color: selected ? Colors.white : black1111,
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                    ),
                  )
                : Icon(icon,
                    size: 20,
                    color: enabled
                        ? (selected ? Colors.white : black1111)
                        : Colors.grey),
          ),
        ),
      ),
    );
  }
}

/// ---------------------------------------------------------------------------
/// FULL DETAILS PAGE VIEW (No Dialog — Full Page with Back Navigation)
/// ---------------------------------------------------------------------------
class PhoneOrderDetailsPageView extends StatelessWidget {
  final PhoneOrderModelAdmin order;
  final VoidCallback onBack;

  const PhoneOrderDetailsPageView({
    required this.order,
    required this.onBack,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF7F8FA),
      child: Column(
        children: [
          // ── TOP BACK NAVIGATION BAR ─────
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(
                bottom: BorderSide(color: whiteEBEB, width: 1),
              ),
            ),
            child: Row(
              children: [
                InkWell(
                  onTap: onBack,
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: grey9B9B.withOpacity(0.5)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.arrow_back,
                            size: 18, color: black1111),
                        const SizedBox(width: 8),
                        Text(
                          'Back to Phone Orders',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: black1111,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Text(
                  order.orderNumber.isNotEmpty
                      ? 'Order #${order.orderNumber}'
                      : 'Order Details',
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: black1111,
                  ),
                ),
                const Spacer(),
                _creatorSourceBadge(order.creatorSource),
                const SizedBox(width: 10),
                _buildStatusBadge(order.phoneOrderStatus),
              ],
            ),
          ),

          // ── SCROLLABLE BODY WITH ALL DETAILS ─────
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. TOP SUMMARY CARD
                  _buildSummaryHeaderCard(context),
                  const SizedBox(height: 16),

                  // 2. CUSTOMER DETAILS & LOCATION DETAILS
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: _buildCustomerDetailsCard(context)),
                      const SizedBox(width: 16),
                      Expanded(child: _buildLocationDetailsCard(context)),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // 3. ORDER & PAYMENT DETAILS
                  _buildOrderAndPaymentDetailsCard(context),
                  const SizedBox(height: 16),

                  // 4. ADDED BY / CREATOR & ASSIGNMENT DETAILS
                  _buildCreatorAndAssignmentCard(context),
                  const SizedBox(height: 16),

                  // 5. DELIVERY & ACKNOWLEDGMENT DETAILS
                  _buildDeliveryAndAcknowledgmentCard(context),
                  const SizedBox(height: 16),

                  // 6. CANCELLED DETAILS (IF CANCELLED OR CANCEL DATA PRESENT)
                  if (order.phoneOrderStatus.toLowerCase() == 'cancelled' ||
                      order.cancelReason.isNotEmpty ||
                      order.cancelledByName.isNotEmpty) ...[
                    _buildCancelledDetailsCard(context),
                    const SizedBox(height: 16),
                  ],

                  // 7. RESCHEDULED DETAILS (IF RESCHEDULED OR RESCHEDULE DATA PRESENT)
                  if (order.phoneOrderStatus.toLowerCase() == 'rescheduled' ||
                      order.phoneOrderRescheduledRemark.isNotEmpty ||
                      order.rescheduledByName.isNotEmpty ||
                      order.phoneOrderRescheduledDate != null) ...[
                    _buildRescheduledDetailsCard(context),
                    const SizedBox(height: 16),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── 1. Summary Header Card ─────
  Widget _buildSummaryHeaderCard(BuildContext context) {
    return _sectionContainer(
      title: 'Order Overview',
      icon: Icons.receipt_long_outlined,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _dataTile(
                  label: 'Order Status',
                  value: order.phoneOrderStatus,
                  valueColor: _getStatusTextColor(order.phoneOrderStatus),
                ),
              ),
              Expanded(
                child: _dataTile(
                  label: 'Order Source',
                  value: order.creatorSource,
                ),
              ),
              Expanded(
                child: _dataTile(
                  label: 'Created Date & Time',
                  value: DateFormat('dd/MM/yyyy hh:mm a')
                      .format(order.dateTime),
                ),
              ),
            ],
          ),
          const Divider(height: 24, color: whiteEBEB),
          Row(
            children: [
              Expanded(
                child: _dataTile(
                  label: 'Five Gallon Bottles',
                  value: '${order.fiveGallonBottle} Bottles',
                ),
              ),
              Expanded(
                child: _dataTile(
                  label: 'Customer Bottle Price',
                  value: 'AED ${order.customerPrice.toStringAsFixed(2)}',
                ),
              ),
              Expanded(
                child: _dataTile(
                  label: 'Grand Total Amount',
                  value:
                      'AED ${order.grandTotal > 0 ? order.grandTotal.toStringAsFixed(2) : (order.fiveGallonBottle * order.customerPrice).toStringAsFixed(2)}',
                  valueColor: blue3F9D,
                ),
              ),
              Expanded(
                child: _dataTile(
                  label: 'Payment Mode & Status',
                  value:
                      '${order.paymentType.isNotEmpty ? order.paymentType : "-"} (${order.phoneOrderPaymentStatus.isNotEmpty ? order.phoneOrderPaymentStatus : "PENDING"})',
                ),
              ),
            ],
          ),
          if (order.urgentOrder) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xffFFECEB),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xffFF3B30), width: 0.5),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.flash_on,
                      size: 16, color: Color(0xffFF3B30)),
                  const SizedBox(width: 6),
                  Text(
                    'Marked as URGENT ORDER',
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xffFF3B30),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  // ── 2. Customer Details Card ─────
  Widget _buildCustomerDetailsCard(BuildContext context) {
    return _sectionContainer(
      title: 'Customer Details',
      icon: Icons.person_outline,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: _dataTile(
                  label: 'Customer Name',
                  value: order.customerName.isNotEmpty
                      ? order.customerName
                      : '-',
                ),
              ),
              Expanded(
                child: _dataTile(
                  // Fallback: If customerCode is null/empty, show customerId
                  label: 'Customer ID',
                  value: order.displayCustomerCodeOrId,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _dataTile(
                  label: 'Primary Phone',
                  value: order.customerPhone.isNotEmpty
                      ? order.customerPhone
                      : '-',
                ),
              ),
              Expanded(
                child: _dataTile(
                  label: 'Other Phones',
                  value: order.customerPhoneNumbers.isNotEmpty
                      ? order.customerPhoneNumbers
                      : '-',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _dataTile(
                  label: 'WhatsApp Number',
                  value: order.customerWhatsapp.isNotEmpty
                      ? order.customerWhatsapp
                      : '-',
                ),
              ),
              Expanded(
                child: _dataTile(
                  label: 'Email Address',
                  value: order.customerEmail.isNotEmpty
                      ? order.customerEmail
                      : '-',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _dataTile(
                  label: 'Customer Category',
                  value: order.customerCategory.isNotEmpty
                      ? order.customerCategory
                      : '-',
                ),
              ),
              Expanded(
                child: _dataTile(
                  label: 'Customer Status',
                  value: order.customerStatus.isNotEmpty
                      ? order.customerStatus
                      : '-',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _dataTile(
                  label: 'DND Status',
                  value: order.dndStatus.isNotEmpty ? order.dndStatus : 'No',
                ),
              ),
              Expanded(
                child: _dataTile(
                  label: 'DSR Bottles',
                  value: order.dsr.toString(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _dataTile(
            label: 'Delivery Days',
            value: _formatDeliveryDays(order.deliveryDay),
          ),
          if (order.customerMessage.isNotEmpty) ...[
            const SizedBox(height: 12),
            _dataTile(
              label: 'Customer Message / Instructions',
              value: order.customerMessage,
              valueColor: blue3F9D,
            ),
          ],
        ],
      ),
    );
  }

  // ── Location & Address Details Card ─────
  Widget _buildLocationDetailsCard(BuildContext context) {
    return _sectionContainer(
      title: 'Address & Route Details',
      icon: Icons.location_on_outlined,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: _dataTile(
                  label: 'Region',
                  value: order.region.isNotEmpty ? order.region : '-',
                ),
              ),
              Expanded(
                child: _dataTile(
                  label: 'Route',
                  value: order.route.isNotEmpty ? order.route : '-',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _dataTile(
                  label: 'Building Name',
                  value: order.buildingName.isNotEmpty
                      ? order.buildingName
                      : '-',
                ),
              ),
              Expanded(
                child: _dataTile(
                  label: 'Building Number',
                  value: order.buildingNumber.isNotEmpty
                      ? order.buildingNumber
                      : '-',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _dataTile(
                  label: 'Floor',
                  value: order.floor.isNotEmpty ? order.floor : '-',
                ),
              ),
              Expanded(
                child: _dataTile(
                  label: 'Room Number',
                  value: order.roomNumber.isNotEmpty ? order.roomNumber : '-',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _dataTile(
                  label: 'Location / Area',
                  value: order.customerLocation.isNotEmpty
                      ? order.customerLocation
                      : '-',
                ),
              ),
              Expanded(
                child: _dataTile(
                  label: 'Street Name',
                  value: order.customerStreet.isNotEmpty
                      ? order.customerStreet
                      : '-',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _dataTile(
                  label: 'Main Road',
                  value: order.customerMainRoad.isNotEmpty
                      ? order.customerMainRoad
                      : '-',
                ),
              ),
              Expanded(
                child: _dataTile(
                  label: 'Landmark',
                  value: order.landMark.isNotEmpty ? order.landMark : '-',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _dataTile(
            label: 'Assigned Route',
            value: order.assignedRoute.isNotEmpty
                ? order.assignedRoute
                : (order.route.isNotEmpty ? order.route : '-'),
          ),
        ],
      ),
    );
  }

  // ── 3. Order & Payment Details Card ─────
  Widget _buildOrderAndPaymentDetailsCard(BuildContext context) {
    final hasExtraProducts = order.products.isNotEmpty;

    return _sectionContainer(
      title: 'Order & Payment Details',
      icon: Icons.payments_outlined,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: _dataTile(
                  label: 'Five Gallon Bottles',
                  value: '${order.fiveGallonBottle} Bottles',
                ),
              ),
              Expanded(
                child: _dataTile(
                  label: 'Customer Bottle Price',
                  value: 'AED ${order.customerPrice.toStringAsFixed(2)}',
                ),
              ),
              Expanded(
                child: _dataTile(
                  label: 'Payment Mode',
                  value: order.paymentType.isNotEmpty ? order.paymentType : '-',
                ),
              ),
              Expanded(
                child: _dataTile(
                  label: 'Payment Status',
                  value: order.phoneOrderPaymentStatus.isNotEmpty
                      ? order.phoneOrderPaymentStatus
                      : 'PENDING',
                ),
              ),
            ],
          ),

          // Reference code & Bank Transfer / Payment Link details
          if (order.referenceCode.isNotEmpty ||
              order.bankTransferAmount > 0 ||
              order.paymentLinkAmount > 0) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                if (order.referenceCode.isNotEmpty)
                  Expanded(
                    child: _dataTile(
                      label: 'Reference Code',
                      value: order.referenceCode,
                    ),
                  ),
                if (order.bankTransferAmount > 0)
                  Expanded(
                    child: _dataTile(
                      label: 'Bank Transfer Amount',
                      value: 'AED ${order.bankTransferAmount} (${order.bankTransferStatus.isNotEmpty ? order.bankTransferStatus : "Pending"})',
                    ),
                  ),
                if (order.paymentLinkAmount > 0)
                  Expanded(
                    child: _dataTile(
                      label: 'Payment Link Amount',
                      value: 'AED ${order.paymentLinkAmount} (${order.paymentLinkStatus.isNotEmpty ? order.paymentLinkStatus : "Pending"})',
                    ),
                  ),
              ],
            ),
          ],

          // Transaction Image / Slip
          if (order.transactionImage != null &&
              order.transactionImage!.isNotEmpty) ...[
            const SizedBox(height: 16),
            InkWell(
              onTap: () {
                _showTransactionImageDialog(context, order.transactionImage!);
              },
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: blueF3FF,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: blue3F9D.withOpacity(0.3)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.receipt_outlined,
                        size: 18, color: blue3F9D),
                    const SizedBox(width: 8),
                    Text(
                      'View Payment Receipt / Slip',
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: blue3F9D,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],

          // Extra Products Table if present
          if (hasExtraProducts) ...[
            const SizedBox(height: 16),
            Text(
              'Additional Products:',
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: black1111,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: whiteEBEB),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 8),
                    decoration: const BoxDecoration(
                      color: Color(0xFFF9FAFB),
                      borderRadius:
                          BorderRadius.vertical(top: Radius.circular(8)),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Text('Product Name',
                              style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  fontWeight: wt600,
                                  color: grey5454)),
                        ),
                        Expanded(
                          flex: 1,
                          child: Text('Quantity',
                              style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  fontWeight: wt600,
                                  color: grey5454)),
                        ),
                        Expanded(
                          flex: 1,
                          child: Text('Price',
                              style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  fontWeight: wt600,
                                  color: grey5454)),
                        ),
                        Expanded(
                          flex: 1,
                          child: Text('Total',
                              style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  fontWeight: wt600,
                                  color: grey5454)),
                        ),
                      ],
                    ),
                  ),
                  ...order.products.entries.map((entry) {
                    final item = entry.value;
                    String name = entry.key;
                    int qty = 1;
                    double price = 0.0;
                    double total = 0.0;

                    if (item is Map) {
                      name = (item['NAME'] ?? item['PRODUCT_NAME'] ?? entry.key)
                          .toString();
                      qty = int.tryParse((item['QUANTITY'] ?? item['QTY'] ?? 1)
                              .toString()) ??
                          1;
                      price = double.tryParse(
                              (item['PRICE'] ?? 0.0).toString()) ??
                          0.0;
                      total = double.tryParse(
                              (item['TOTAL'] ?? (qty * price)).toString()) ??
                          (qty * price);
                    } else if (item is num) {
                      qty = item.toInt();
                    }

                    return Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      decoration: const BoxDecoration(
                        border: Border(top: BorderSide(color: whiteEBEB)),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 3,
                            child: Text(name,
                                style: GoogleFonts.poppins(
                                    fontSize: 13,
                                    fontWeight: wt500,
                                    color: black1111)),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(qty.toString(),
                                style: GoogleFonts.poppins(
                                    fontSize: 13,
                                    fontWeight: wt500,
                                    color: black1111)),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                                price > 0
                                    ? 'AED ${price.toStringAsFixed(2)}'
                                    : '-',
                                style: GoogleFonts.poppins(
                                    fontSize: 13,
                                    fontWeight: wt500,
                                    color: black1111)),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                                total > 0
                                    ? 'AED ${total.toStringAsFixed(2)}'
                                    : '-',
                                style: GoogleFonts.poppins(
                                    fontSize: 13,
                                    fontWeight: wt600,
                                    color: black1111)),
                          ),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
          ],

          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerRight,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: blueF3FF,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'Grand Total: AED ${order.grandTotal > 0 ? order.grandTotal.toStringAsFixed(2) : (order.fiveGallonBottle * order.customerPrice).toStringAsFixed(2)}',
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: blue3F9D,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── 4. Added By / Creator & Assignment Details Card ─────
  Widget _buildCreatorAndAssignmentCard(BuildContext context) {
    final assignedStaff = order.assignedStaffName.isNotEmpty
        ? order.assignedStaffName.join(', ')
        : (order.assignedTo.isNotEmpty ? order.assignedTo : '-');

    return _sectionContainer(
      title: 'Added By & Assignment Details',
      icon: Icons.person_add_alt_1_outlined,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: _dataTile(
                  label: 'Created By / Source',
                  value: order.creatorSource,
                ),
              ),
              Expanded(
                child: _dataTile(
                  label: 'Creator Name',
                  value: order.orderByName.isNotEmpty
                      ? order.orderByName
                      : (order.addedBy.isNotEmpty ? order.addedBy : '-'),
                ),
              ),
              Expanded(
                child: _dataTile(
                  label: 'Designation',
                  value: order.orderByDesignation.isNotEmpty
                      ? order.orderByDesignation
                      : (order.addedAdminType.isNotEmpty
                          ? order.addedAdminType
                          : '-'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _dataTile(
                  label: 'Creator Phone',
                  value:
                      order.orderByPhone.isNotEmpty ? order.orderByPhone : '-',
                ),
              ),
              Expanded(
                child: _dataTile(
                  label: 'Created Date & Time',
                  value: DateFormat('dd/MM/yyyy hh:mm a')
                      .format(order.dateTime),
                ),
              ),
              Expanded(
                child: _dataTile(
                  label: 'Assigned Staff',
                  value: assignedStaff,
                ),
              ),
              Expanded(
                child: _dataTile(
                  label: 'Assigned Route',
                  value: order.assignedRoute.isNotEmpty
                      ? order.assignedRoute
                      : (order.route.isNotEmpty ? order.route : '-'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ── 5. Delivery & Acknowledgment Details Card ─────
  Widget _buildDeliveryAndAcknowledgmentCard(BuildContext context) {
    return _sectionContainer(
      title: 'Delivery & Acknowledgment Status',
      icon: Icons.local_shipping_outlined,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: _dataTile(
                  label: 'Delivery Status',
                  value: order.phoneOrderStatus,
                  valueColor: _getStatusTextColor(order.phoneOrderStatus),
                ),
              ),
              Expanded(
                child: _dataTile(
                  label: 'Scheduled Delivery Date',
                  value: order.deliveryDate != null
                      ? DateFormat('dd/MM/yyyy hh:mm a')
                          .format(order.deliveryDate!)
                      : (order.formattedDeliveryTime != '-'
                          ? order.formattedDeliveryTime
                          : '-'),
                ),
              ),
              Expanded(
                child: _dataTile(
                  label: 'Delivery Time Slot',
                  value: order.formattedDeliveryTime,
                ),
              ),
              Expanded(
                child: _dataTile(
                  label: 'Staff Acknowledgment',
                  value: order.acknowledgmentStatus.isNotEmpty
                      ? order.acknowledgmentStatus
                      : 'Pending',
                  valueColor: order.acknowledgmentStatus.toLowerCase() ==
                          'accepted'
                      ? const Color(0xff0D841F)
                      : order.acknowledgmentStatus.toLowerCase() == 'rejected'
                          ? const Color(0xffFF3B30)
                          : const Color(0xffE5B800),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _dataTile(
                  label: 'Completed / Delivered By',
                  value: order.completedByName.isNotEmpty
                      ? order.completedByName
                      : (order.completedBy.isNotEmpty
                          ? order.completedBy
                          : '-'),
                ),
              ),
              Expanded(
                child: _dataTile(
                  label: 'Completed Designation',
                  value: order.completedByDesignation.isNotEmpty
                      ? order.completedByDesignation
                      : '-',
                ),
              ),
              Expanded(
                child: _dataTile(
                  label: 'Completed Date & Time',
                  value: order.completedByDate != null
                      ? DateFormat('dd/MM/yyyy hh:mm a')
                          .format(order.completedByDate!)
                      : '-',
                ),
              ),
              Expanded(
                child: _dataTile(
                  label: 'Acknowledged By Staff',
                  value: order.acknowledgedStaffName.isNotEmpty
                      ? '${order.acknowledgedStaffName} (${order.acknowledgedAt})'
                      : (order.acknowledgedBy.isNotEmpty
                          ? order.acknowledgedBy
                          : '-'),
                ),
              ),
            ],
          ),
          if (order.rejectedStaffName.isNotEmpty ||
              order.rejectionRemark.isNotEmpty) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _dataTile(
                    label: 'Rejected By Staff',
                    value:
                        '${order.rejectedStaffName} (${order.rejectedAt})',
                    valueColor: const Color(0xffFF3B30),
                  ),
                ),
                Expanded(
                  child: _dataTile(
                    label: 'Rejection Remark',
                    value: order.rejectionRemark,
                    valueColor: const Color(0xffFF3B30),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  // ── 6. Cancelled Details Card ─────
  Widget _buildCancelledDetailsCard(BuildContext context) {
    return _sectionContainer(
      title: 'Cancellation Details',
      icon: Icons.cancel_outlined,
      iconColor: const Color(0xffFF3B30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: _dataTile(
                  label: 'Cancel Reason',
                  value: order.cancelReason.isNotEmpty
                      ? order.cancelReason
                      : '-',
                  valueColor: const Color(0xffFF3B30),
                ),
              ),
              Expanded(
                child: _dataTile(
                  label: 'Cancellation Type',
                  value:
                      order.cancelType.isNotEmpty ? order.cancelType : '-',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _dataTile(
                  label: 'Cancelled By',
                  value: order.cancelledByName.isNotEmpty
                      ? '${order.cancelledByName} (${order.cancelledByDesignation})'
                      : '-',
                ),
              ),
              Expanded(
                child: _dataTile(
                  label: 'Cancelled Date & Time',
                  value: order.cancelledDate != null
                      ? DateFormat('dd/MM/yyyy hh:mm a')
                          .format(order.cancelledDate!)
                      : '-',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ── 7. Rescheduled Details Card ─────
  Widget _buildRescheduledDetailsCard(BuildContext context) {
    return _sectionContainer(
      title: 'Reschedule Details',
      icon: Icons.update_outlined,
      iconColor: const Color(0xff1B53B0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: _dataTile(
                  label: 'Rescheduled Delivery Date',
                  value: order.phoneOrderRescheduledDate != null
                      ? DateFormat('dd/MM/yyyy hh:mm a')
                          .format(order.phoneOrderRescheduledDate!)
                      : '-',
                  valueColor: const Color(0xff1B53B0),
                ),
              ),
              Expanded(
                child: _dataTile(
                  label: 'Reschedule Remark / Reason',
                  value: order.phoneOrderRescheduledRemark.isNotEmpty
                      ? order.phoneOrderRescheduledRemark
                      : '-',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _dataTile(
                  label: 'Rescheduled By',
                  value: order.rescheduledByName.isNotEmpty
                      ? '${order.rescheduledByName} (${order.rescheduledByDesignation})'
                      : '-',
                ),
              ),
              Expanded(
                child: _dataTile(
                  label: 'Rescheduled Action Date',
                  value: order.rescheduledDate != null
                      ? DateFormat('dd/MM/yyyy hh:mm a')
                          .format(order.rescheduledDate!)
                      : '-',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ── Helpers & Base UI ─────
  Widget _sectionContainer({
    required String title,
    required IconData icon,
    required Widget child,
    Color? iconColor,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: whiteEBEB),
        boxShadow: [
          BoxShadow(
            color: cl000000.withOpacity(0.02),
            offset: const Offset(0, 2),
            blurRadius: 6,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 20, color: iconColor ?? blue3F9D),
              const SizedBox(width: 8),
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: black1111,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }

  Widget _dataTile({
    required String label,
    required String value,
    Color? valueColor,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 12,
            fontWeight: wt400,
            color: grey5454,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          value.isNotEmpty ? value : '-',
          style: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: wt500,
            color: valueColor ?? black1111,
          ),
        ),
      ],
    );
  }

  Widget _creatorSourceBadge(String source) {
    Color bg = const Color(0xffEBF0FA);
    Color text = const Color(0xff1B53B0);

    if (source.toLowerCase().contains('customer app')) {
      bg = const Color(0xffE0FFE5);
      text = const Color(0xff0D841F);
    } else if (source.toLowerCase().contains('salesman')) {
      bg = const Color(0xffFFF5CC);
      text = const Color(0xffB8860B);
    } else if (source.toLowerCase().contains('driver')) {
      bg = const Color(0xffF3E8FF);
      text = const Color(0xff7E22CE);
    } else if (source.toLowerCase().contains('sales executive')) {
      bg = const Color(0xffFFE4E6);
      text = const Color(0xffE11D48);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        source,
        style: GoogleFonts.poppins(
          fontSize: 12,
          color: text,
          fontWeight: wt600,
        ),
      ),
    );
  }

  Color _getStatusTextColor(String status) {
    switch (status.trim().toUpperCase()) {
      case 'COMPLETED':
        return const Color(0xff0D841F);
      case 'PENDING':
        return const Color(0xffE5B800);
      case 'CANCELLED':
        return const Color(0xffFF3B30);
      case 'RESCHEDULED':
        return const Color(0xff1B53B0);
      default:
        return black1111;
    }
  }

  String _formatDeliveryDays(dynamic days) {
    if (days == null) return '-';
    if (days is List) {
      final list = days.map((e) => e.toString()).where((e) => e.isNotEmpty).toList();
      return list.isNotEmpty ? list.join(', ') : '-';
    }
    return days.toString().isNotEmpty ? days.toString() : '-';
  }

  void _showTransactionImageDialog(BuildContext context, Uint8List imageBytes) {
    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.all(20),
        child: Container(
          constraints: const BoxConstraints(maxWidth: 600, maxHeight: 700),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Payment Slip / Receipt',
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: black1111,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.of(ctx).pop(),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1, color: whiteEBEB),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Image.memory(
                    imageBytes,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
