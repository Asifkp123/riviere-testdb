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
import 'package:riviere/Modules/Admin(web)/views/phoneOrders/widgets/phone_order_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/phoneOrders/widgets/raise_ticket_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/phoneOrders/widgets/service_request_task_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/phoneOrders/widgets/new_customer_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/phoneOrders/widgets/existing_customer_task_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/phoneOrders/widgets/location_shifted_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/phoneOrders/widgets/return_product_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/phoneOrders/widgets/new_connection_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/phoneOrders/widgets/other_task_widgets.dart';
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
  int _selectedTaskTabIndex = 0; // 0: Phone Order, 1: Ticket Raised, 2: Shift Location, 3: Return Product, 4: Service Request, 5: New Customer, 6: New Connection, 7: Existing Customer, 8: Other
  PhoneOrderModelAdmin? _selectedOrder;
  RaiseTicketModelAdmin? _selectedTicket;
  ActivityModel? _selectedServiceRequest;
  ActivityModel? _selectedNewCustomer;
  ActivityModel? _selectedExistingCustomer;
  ActivityModel? _selectedLocationShifted;
  ActivityModel? _selectedReturnProduct;
  ActivityModel? _selectedNewConnection;
  ActivityModel? _selectedOtherTask;


  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final adminCtrl = Provider.of<AdminProvider>(context, listen: false);
      final now = DateTime.now();
      adminCtrl.fromDate ??= DateTime(now.year, now.month, now.day, 0, 0, 0);
      adminCtrl.toDate ??= DateTime(now.year, now.month, now.day, 23, 59, 59, 999);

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

      adminCtrl.fetchInitialPhoneOrders(
        toDate: adminCtrl.toDate,
        fromDate: adminCtrl.fromDate,
        regionQuery: adminCtrl.selectedRegionForDSR,
        routeQuery: adminCtrl.routeNumberController.text,
        locationQuery: adminCtrl.selectedLocationForPhoneOrder,
        staffQuery: adminCtrl.selectedStaffForPhoneOrder,
        queryText: adminCtrl.searchPhoneOrderController.text,
      );
    });
  }

  String _getTaskTabTitle() {
    switch (_selectedTaskTabIndex) {
      case 0:
        return 'Phone Order';
      case 1:
        return 'Ticket Raised';
      case 2:
        return 'Shift Location';
      case 3:
        return 'Return Product';
      case 4:
        return 'Service Request';
      case 5:
        return 'New Customer';
      case 6:
        return 'New Connection';
      case 7:
        return 'Existing Customer';
      case 8:
      default:
        return 'Other';
    }
  }


  Widget _taskTabButton({
    required String title,
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        height: 28,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: isSelected ? blue3F9D : greyF3F3,
          borderRadius: BorderRadius.circular(6),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: blue3F9D.withValues(alpha: 0.2),
                    blurRadius: 4,
                    offset: const Offset(0, 1),
                  )
                ]
              : [],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 13,
              color: isSelected ? Colors.white : grey5454,
            ),
            const SizedBox(width: 5),
            Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 11.5,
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

          // If a Service Request is selected, show Service Request details page
          if (_selectedServiceRequest != null) {
            return Column(
              children: [
                ReportHeaderWidget(
                  title: 'Service Request Details',
                  isSidebarVisible: sidebarProvider.isReportSidebarVisible,
                  onToggleSidebar: () {
                    sidebarProvider.toggleReportSidebarVisibility();
                  },
                ),
                Expanded(
                  child: ServiceRequestDetailsPageView(
                    activity: _selectedServiceRequest!,
                    onBack: () {
                      setState(() {
                        _selectedServiceRequest = null;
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

          // If an Existing Customer is selected, show Existing Customer details page
          if (_selectedExistingCustomer != null) {
            return Column(
              children: [
                ReportHeaderWidget(
                  title: 'Existing Customer Details',
                  isSidebarVisible: sidebarProvider.isReportSidebarVisible,
                  onToggleSidebar: () {
                    sidebarProvider.toggleReportSidebarVisibility();
                  },
                ),
                Expanded(
                  child: ExistingCustomerDetailsPageView(
                    activity: _selectedExistingCustomer!,
                    onBack: () {
                      setState(() {
                        _selectedExistingCustomer = null;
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

          // If a New Connection is selected, show New Connection details page
          if (_selectedNewConnection != null) {
            return Column(
              children: [
                ReportHeaderWidget(
                  title: 'New Connection Details',
                  isSidebarVisible: sidebarProvider.isReportSidebarVisible,
                  onToggleSidebar: () {
                    sidebarProvider.toggleReportSidebarVisibility();
                  },
                ),
                Expanded(
                  child: NewConnectionDetailsPageView(
                    activity: _selectedNewConnection!,
                    onBack: () {
                      setState(() {
                        _selectedNewConnection = null;
                      });
                    },
                  ),
                ),
              ],
            );
          }

          // If an Other Task is selected, show Other Task details page
          if (_selectedOtherTask != null) {
            return Column(
              children: [
                ReportHeaderWidget(
                  title: 'Other Task Details',
                  isSidebarVisible: sidebarProvider.isReportSidebarVisible,
                  onToggleSidebar: () {
                    sidebarProvider.toggleReportSidebarVisibility();
                  },
                ),
                Expanded(
                  child: OtherTaskDetailsPageView(
                    activity: _selectedOtherTask!,
                    onBack: () {
                      setState(() {
                        _selectedOtherTask = null;
                      });
                    },
                  ),
                ),
              ],
            );
          }

          // Main Task List view with Sub-tabs: [ Phone Orders ] | [ Raise Tickets ] | [ Service Request ] | [ New Customer ] | [ Location Shifted ] | [ Return Product ] | [ New Connection ] | [ Other ]
          return Column(
            children: [
              ReportHeaderWidget(
                title: _getTaskTabTitle(),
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
                      // TASK SUB-NAVIGATION TABS: [ Phone Orders ] | [ Raise Tickets ] | [ Service Request ] | [ New Customer ] | [ Location Shifted ] | [ Return Product ] | [ New Connection ] | [ Other ]
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            // 0: Phone Order
                            _taskTabButton(
                              title: 'Phone Order',
                              icon: Icons.phone_callback_outlined,
                              isSelected: _selectedTaskTabIndex == 0,
                              onTap: () {
                                setState(() {
                                  _selectedTaskTabIndex = 0;
                                });
                                final now = DateTime.now();
                                adminCtrl.fromDate ??= DateTime(now.year, now.month, now.day, 0, 0, 0);
                                adminCtrl.toDate ??= DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
                                if (adminCtrl.adminPhoneOrdersList.isEmpty) {
                                  adminCtrl.fetchInitialPhoneOrders(
                                    toDate: adminCtrl.toDate,
                                    fromDate: adminCtrl.fromDate,
                                    regionQuery: adminCtrl.selectedRegionForDSR,
                                    routeQuery: adminCtrl.routeNumberController.text,
                                    locationQuery: adminCtrl.selectedLocationForPhoneOrder,
                                    staffQuery: adminCtrl.selectedStaffForPhoneOrder,
                                    queryText: adminCtrl.searchPhoneOrderController.text,
                                  );
                                }
                              },
                            ),
                            const SizedBox(width: 6),

                            // 1: Ticket Raised
                            _taskTabButton(
                              title: 'Ticket Raised',
                              icon: Icons.confirmation_number_outlined,
                              isSelected: _selectedTaskTabIndex == 1,
                              onTap: () {
                                setState(() {
                                  _selectedTaskTabIndex = 1;
                                });
                                final now = DateTime.now();
                                adminCtrl.fromDate ??= DateTime(now.year, now.month, now.day, 0, 0, 0);
                                adminCtrl.toDate ??= DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
                                if (adminCtrl.adminTicketsList.isEmpty) {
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
                            const SizedBox(width: 6),

                            // 2: Shift Location
                            _taskTabButton(
                              title: 'Shift Location',
                              icon: Icons.swap_horiz_outlined,
                              isSelected: _selectedTaskTabIndex == 2,
                              onTap: () {
                                setState(() {
                                  _selectedTaskTabIndex = 2;
                                });
                                final now = DateTime.now();
                                adminCtrl.fromDate ??= DateTime(now.year, now.month, now.day, 0, 0, 0);
                                adminCtrl.toDate ??= DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
                                if (adminCtrl.adminLocationShiftedList.isEmpty) {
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
                            const SizedBox(width: 6),

                            // 3: Return Product
                            _taskTabButton(
                              title: 'Return Product',
                              icon: Icons.assignment_return_outlined,
                              isSelected: _selectedTaskTabIndex == 3,
                              onTap: () {
                                setState(() {
                                  _selectedTaskTabIndex = 3;
                                });
                                final now = DateTime.now();
                                adminCtrl.fromDate ??= DateTime(now.year, now.month, now.day, 0, 0, 0);
                                adminCtrl.toDate ??= DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
                                if (adminCtrl.adminReturnProductList.isEmpty) {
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
                            const SizedBox(width: 6),

                            // 4: Service Request
                            _taskTabButton(
                              title: 'Service Request',
                              icon: Icons.build_outlined,
                              isSelected: _selectedTaskTabIndex == 4,
                              onTap: () {
                                setState(() {
                                  _selectedTaskTabIndex = 4;
                                });
                                final now = DateTime.now();
                                adminCtrl.fromDate ??= DateTime(now.year, now.month, now.day, 0, 0, 0);
                                adminCtrl.toDate ??= DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
                                if (adminCtrl.adminServiceRequestList.isEmpty) {
                                  adminCtrl.fetchInitialServiceRequest(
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
                                        adminCtrl.searchServiceRequestController.text,
                                    statusQuery: adminCtrl.selectedServiceRequestStatusIndex == 0
                                        ? (adminCtrl.selectedServiceRequestTaskStatus == "ALL"
                                            ? null
                                            : adminCtrl.selectedServiceRequestTaskStatus)
                                        : adminCtrl.selectedServiceRequestTaskStatus,
                                  );
                                }
                              },
                            ),
                            const SizedBox(width: 6),

                            // 5: New Customer
                            _taskTabButton(
                              title: 'New Customer',
                              icon: Icons.person_add_alt_1_outlined,
                              isSelected: _selectedTaskTabIndex == 5,
                              onTap: () {
                                setState(() {
                                  _selectedTaskTabIndex = 5;
                                });
                                final now = DateTime.now();
                                adminCtrl.fromDate ??= DateTime(now.year, now.month, now.day, 0, 0, 0);
                                adminCtrl.toDate ??= DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
                                if (adminCtrl.adminNewCustomersList.isEmpty) {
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
                            const SizedBox(width: 6),

                            // 6: New Connection
                            _taskTabButton(
                              title: 'New Connection',
                              icon: Icons.cable_outlined,
                              isSelected: _selectedTaskTabIndex == 6,
                              onTap: () {
                                setState(() {
                                  _selectedTaskTabIndex = 6;
                                });
                                final now = DateTime.now();
                                adminCtrl.fromDate ??= DateTime(now.year, now.month, now.day, 0, 0, 0);
                                adminCtrl.toDate ??= DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
                                if (adminCtrl.adminNewConnectionList.isEmpty) {
                                  adminCtrl.fetchInitialNewConnection(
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
                                        adminCtrl.searchNewConnectionController.text,
                                    statusQuery: adminCtrl.selectedNewConnectionStatusIndex == 0
                                        ? (adminCtrl.selectedNewConnectionStatus == "ALL"
                                            ? null
                                            : adminCtrl.selectedNewConnectionStatus)
                                        : adminCtrl.selectedNewConnectionStatus,
                                  );
                                }
                              },
                            ),
                            const SizedBox(width: 6),

                            // 7: Existing Customer
                            _taskTabButton(
                              title: 'Existing Customer',
                              icon: Icons.person_outline,
                              isSelected: _selectedTaskTabIndex == 7,
                              onTap: () {
                                setState(() {
                                  _selectedTaskTabIndex = 7;
                                });
                                final now = DateTime.now();
                                adminCtrl.fromDate ??= DateTime(now.year, now.month, now.day, 0, 0, 0);
                                adminCtrl.toDate ??= DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
                                if (adminCtrl.adminExistingCustomersList.isEmpty) {
                                  adminCtrl.fetchInitialExistingCustomers(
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
                                        adminCtrl.searchExistingCustomerController.text,
                                    statusQuery: adminCtrl.selectedExistingCustomerStatusIndex == 0
                                        ? (adminCtrl.selectedExistingCustomerStatus == "ALL"
                                            ? null
                                            : adminCtrl.selectedExistingCustomerStatus)
                                        : adminCtrl.selectedExistingCustomerStatus,
                                  );
                                }
                              },
                            ),
                            const SizedBox(width: 6),

                            // 8: Other
                            _taskTabButton(
                              title: 'Other',
                              icon: Icons.more_horiz_outlined,
                              isSelected: _selectedTaskTabIndex == 8,
                              onTap: () {
                                setState(() {
                                  _selectedTaskTabIndex = 8;
                                });
                                final now = DateTime.now();
                                adminCtrl.fromDate ??= DateTime(now.year, now.month, now.day, 0, 0, 0);
                                adminCtrl.toDate ??= DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
                                if (adminCtrl.adminOtherTaskList.isEmpty) {
                                  adminCtrl.fetchInitialOtherTask(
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
                                        adminCtrl.searchOtherTaskController.text,
                                    statusQuery: adminCtrl.selectedOtherTaskStatusIndex == 0
                                        ? (adminCtrl.selectedOtherTaskStatus == "ALL"
                                            ? null
                                            : adminCtrl.selectedOtherTaskStatus)
                                        : adminCtrl.selectedOtherTaskStatus,
                                  );
                                }
                              },
                            ),
                          ],
                        ),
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
                      // VIEW CONTENT: SERVICE REQUEST TAB (index 4)
                      // =======================================================
                      if (_selectedTaskTabIndex == 4) ...[
                        // SEARCH + FILTER + ACTION BUTTONS
                        Row(
                          children: [
                            CustomSearchFieldForReports(
                              controller: adminCtrl.searchServiceRequestController,
                              width: 250,
                              hintText: 'Search here',
                              onSubmitted: (value) {
                                adminCtrl.fetchInitialServiceRequest(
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
                                      adminCtrl.searchServiceRequestController.text,
                                  statusQuery: adminCtrl.selectedServiceRequestStatusIndex == 0
                                      ? (adminCtrl.selectedServiceRequestTaskStatus == "ALL"
                                          ? null
                                          : adminCtrl.selectedServiceRequestTaskStatus)
                                      : adminCtrl.selectedServiceRequestTaskStatus,
                                );
                              },
                            ),
                            const SizedBox(width: 10),
                            ServiceRequestFilterButton(adminCtrl: adminCtrl),
                            const SizedBox(width: 10),
                            ReportSearchButton(
                              onTap: () {
                                adminCtrl.fetchInitialServiceRequest(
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
                                      adminCtrl.searchServiceRequestController.text,
                                  statusQuery: adminCtrl.selectedServiceRequestStatusIndex == 0
                                      ? (adminCtrl.selectedServiceRequestTaskStatus == "ALL"
                                          ? null
                                          : adminCtrl.selectedServiceRequestTaskStatus)
                                      : adminCtrl.selectedServiceRequestTaskStatus,
                                );
                              },
                            ),
                            const Spacer(),
                            ReportActionButton(
                              icon: Icons.refresh,
                              onTap: () {
                                adminCtrl.refreshServiceRequest(context);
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
                                              .downloadFilteredServiceRequestAsExcelApi(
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
                                                .searchServiceRequestController.text,
                                            statusQuery: ctrl.selectedServiceRequestStatusIndex == 0
                                                ? (ctrl.selectedServiceRequestTaskStatus == "ALL"
                                                    ? null
                                                    : ctrl.selectedServiceRequestTaskStatus)
                                                : ctrl.selectedServiceRequestTaskStatus,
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
                              child: ServiceRequestStatusFilterBar(
                                  adminCtrl: adminCtrl, width: width),
                            ),
                            const SizedBox(width: 10),
                          ],
                        ),
                        sizedBoxHT10,
                        Expanded(
                          child: adminCtrl.isLoadingServiceRequestTask
                              ? const Center(
                                  child: CircularProgressIndicator(
                                    color: blue3F9D,
                                  ),
                                )
                              : SingleChildScrollView(
                                  child: Column(
                                    children: [
                                      ServiceRequestCardListView(
                                        serviceRequests:
                                            adminCtrl.filterAdminServiceRequestList,
                                        onViewDetails: (serviceRequest) {
                                          setState(() {
                                            _selectedServiceRequest = serviceRequest;
                                          });
                                        },
                                      ),
                                      if (adminCtrl.filterAdminServiceRequestList.isNotEmpty)
                                        ServiceRequestPaginationBar(
                                          adminCtrl: adminCtrl,
                                          width: width,
                                        ),
                                    ],
                                  ),
                                ),
                        ),
                      ],

                      // =======================================================
                      // VIEW CONTENT: NEW CUSTOMER TAB (index 5)
                      // =======================================================
                      if (_selectedTaskTabIndex == 5) ...[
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
                      // VIEW CONTENT: EXISTING CUSTOMER TAB (index 7)
                      // =======================================================
                      if (_selectedTaskTabIndex == 7) ...[
                        // SEARCH + FILTER + ACTION BUTTONS
                        Row(
                          children: [
                            CustomSearchFieldForReports(
                              controller: adminCtrl.searchExistingCustomerController,
                              width: 250,
                              hintText: 'Search here',
                              onSubmitted: (value) {
                                adminCtrl.fetchInitialExistingCustomers(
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
                                      adminCtrl.searchExistingCustomerController.text,
                                  statusQuery: adminCtrl.selectedExistingCustomerStatusIndex == 0
                                      ? (adminCtrl.selectedExistingCustomerStatus == "ALL"
                                          ? null
                                          : adminCtrl.selectedExistingCustomerStatus)
                                      : adminCtrl.selectedExistingCustomerStatus,
                                );
                              },
                            ),
                            const SizedBox(width: 10),
                            ExistingCustomerFilterButton(adminCtrl: adminCtrl),
                            const SizedBox(width: 10),
                            ReportSearchButton(
                              onTap: () {
                                adminCtrl.fetchInitialExistingCustomers(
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
                                      adminCtrl.searchExistingCustomerController.text,
                                  statusQuery: adminCtrl.selectedExistingCustomerStatusIndex == 0
                                      ? (adminCtrl.selectedExistingCustomerStatus == "ALL"
                                          ? null
                                          : adminCtrl.selectedExistingCustomerStatus)
                                      : adminCtrl.selectedExistingCustomerStatus,
                                );
                              },
                            ),
                            const Spacer(),
                            ReportActionButton(
                              icon: Icons.refresh,
                              onTap: () {
                                adminCtrl.refreshExistingCustomers(context);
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
                                              .downloadFilteredExistingCustomersAsExcelApi(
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
                                                .searchExistingCustomerController.text,
                                            statusQuery: ctrl.selectedExistingCustomerStatusIndex == 0
                                                ? (ctrl.selectedExistingCustomerStatus == "ALL"
                                                    ? null
                                                    : ctrl.selectedExistingCustomerStatus)
                                                : ctrl.selectedExistingCustomerStatus,
                                          );
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            const SnackBar(
                                              content: Text(
                                                  'Existing Customers report downloaded successfully'),
                                              backgroundColor:
                                                  Colors.green,
                                            ),
                                          );
                                        } catch (e) {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                  'Failed to download report: $e'),
                                              backgroundColor: Colors.red,
                                            ),
                                          );
                                        }
                                      },
                                child: Container(
                                  height: 38,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 14),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF107C41),
                                    borderRadius:
                                        BorderRadius.circular(8),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      if (ctrl.isDownloading)
                                        const SizedBox(
                                          width: 14,
                                          height: 14,
                                          child:
                                              CircularProgressIndicator(
                                            strokeWidth: 2,
                                            valueColor:
                                                AlwaysStoppedAnimation<
                                                    Color>(
                                                    Colors.white),
                                          ),
                                        )
                                      else
                                        const Icon(
                                          Icons.file_download_outlined,
                                          color: Colors.white,
                                          size: 16,
                                        ),
                                      const SizedBox(width: 6),
                                      Text(
                                        ctrl.isDownloading
                                            ? 'Downloading...'
                                            : 'Export Excel',
                                        style: GoogleFonts.poppins(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }),
                          ],
                        ),
                        sizedBoxHT10,

                        // STATUS FILTER BAR
                        Row(
                          children: [
                            Expanded(
                              child: ExistingCustomerStatusFilterBar(
                                adminCtrl: adminCtrl,
                                width: width,
                              ),
                            ),
                          ],
                        ),
                        sizedBoxHT10,

                        // CONTENT / LIST
                        Expanded(
                          child: adminCtrl.isLoadingExistingCustomers
                              ? const Center(
                                  child: CircularProgressIndicator(),
                                )
                              : SingleChildScrollView(
                                  child: Column(
                                    children: [
                                      ExistingCustomerCardListView(
                                        customers: adminCtrl.filterAdminExistingCustomersList,
                                        onViewDetails: (customer) {
                                          setState(() {
                                            _selectedExistingCustomer = customer;
                                          });
                                        },
                                      ),
                                      if (adminCtrl.filterAdminExistingCustomersList.isNotEmpty)
                                        ExistingCustomerPaginationBar(
                                          adminCtrl: adminCtrl,
                                          width: width,
                                        ),
                                    ],
                                  ),
                                ),
                        ),
                      ],

                      // =======================================================
                      // VIEW CONTENT: SHIFT LOCATION TAB (index 2)
                      // =======================================================
                      if (_selectedTaskTabIndex == 2) ...[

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
                      // VIEW CONTENT: RETURN PRODUCT TAB (index 3)
                      // =======================================================
                      if (_selectedTaskTabIndex == 3) ...[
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

                      // =======================================================
                      // VIEW CONTENT: NEW CONNECTION TAB (index 6)
                      // =======================================================
                      if (_selectedTaskTabIndex == 6) ...[
                        // SEARCH + FILTER + ACTION BUTTONS
                        Row(
                          children: [
                            CustomSearchFieldForReports(
                              controller: adminCtrl.searchNewConnectionController,
                              width: 250,
                              hintText: 'Search here',
                              onSubmitted: (value) {
                                adminCtrl.fetchInitialNewConnection(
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
                                      adminCtrl.searchNewConnectionController.text,
                                  statusQuery: adminCtrl.selectedNewConnectionStatusIndex == 0
                                      ? (adminCtrl.selectedNewConnectionStatus == "ALL"
                                          ? null
                                          : adminCtrl.selectedNewConnectionStatus)
                                      : adminCtrl.selectedNewConnectionStatus,
                                );
                              },
                            ),
                            const SizedBox(width: 10),
                            NewConnectionFilterButton(adminCtrl: adminCtrl),
                            const SizedBox(width: 10),
                            ReportSearchButton(
                              onTap: () {
                                adminCtrl.fetchInitialNewConnection(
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
                                      adminCtrl.searchNewConnectionController.text,
                                  statusQuery: adminCtrl.selectedNewConnectionStatusIndex == 0
                                      ? (adminCtrl.selectedNewConnectionStatus == "ALL"
                                          ? null
                                          : adminCtrl.selectedNewConnectionStatus)
                                      : adminCtrl.selectedNewConnectionStatus,
                                );
                              },
                            ),
                            const Spacer(),
                            ReportActionButton(
                              icon: Icons.refresh,
                              onTap: () {
                                adminCtrl.refreshNewConnection(context);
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
                                              .downloadFilteredNewConnectionAsExcelApi(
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
                                                .searchNewConnectionController.text,
                                            statusQuery: ctrl.selectedNewConnectionStatusIndex == 0
                                                ? (ctrl.selectedNewConnectionStatus == "ALL"
                                                    ? null
                                                    : ctrl.selectedNewConnectionStatus)
                                                : ctrl.selectedNewConnectionStatus,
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
                              child: NewConnectionStatusFilterBar(
                                  adminCtrl: adminCtrl, width: width),
                            ),
                            const SizedBox(width: 10),
                          ],
                        ),
                        sizedBoxHT10,
                        Expanded(
                          child: adminCtrl.isLoadingNewConnection
                              ? const Center(
                                  child: CircularProgressIndicator(
                                    color: blue3F9D,
                                  ),
                                )
                              : SingleChildScrollView(
                                  child: Column(
                                    children: [
                                      NewConnectionCardListView(
                                        connectionTasks: adminCtrl.filterAdminNewConnectionList,
                                        onViewDetails: (activity) {
                                          setState(() {
                                            _selectedNewConnection = activity;
                                          });
                                        },
                                      ),
                                      if (adminCtrl.filterAdminNewConnectionList.isNotEmpty)
                                        NewConnectionPaginationBar(
                                          adminCtrl: adminCtrl,
                                          width: width,
                                        ),
                                    ],
                                  ),
                                ),
                        ),
                      ],

                      // =======================================================
                      // VIEW CONTENT: OTHER TASK TAB (index 8)
                      // =======================================================
                      if (_selectedTaskTabIndex == 8) ...[
                        // SEARCH + FILTER + ACTION BUTTONS
                        Row(
                          children: [
                            CustomSearchFieldForReports(
                              controller: adminCtrl.searchOtherTaskController,
                              width: 250,
                              hintText: 'Search here',
                              onSubmitted: (value) {
                                adminCtrl.fetchInitialOtherTask(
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
                                      adminCtrl.searchOtherTaskController.text,
                                  statusQuery: adminCtrl.selectedOtherTaskStatusIndex == 0
                                      ? (adminCtrl.selectedOtherTaskStatus == "ALL"
                                          ? null
                                          : adminCtrl.selectedOtherTaskStatus)
                                      : adminCtrl.selectedOtherTaskStatus,
                                );
                              },
                            ),
                            const SizedBox(width: 10),
                            OtherTaskFilterButton(adminCtrl: adminCtrl),
                            const SizedBox(width: 10),
                            ReportSearchButton(
                              onTap: () {
                                adminCtrl.fetchInitialOtherTask(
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
                                      adminCtrl.searchOtherTaskController.text,
                                  statusQuery: adminCtrl.selectedOtherTaskStatusIndex == 0
                                      ? (adminCtrl.selectedOtherTaskStatus == "ALL"
                                          ? null
                                          : adminCtrl.selectedOtherTaskStatus)
                                      : adminCtrl.selectedOtherTaskStatus,
                                );
                              },
                            ),
                            const Spacer(),
                            ReportActionButton(
                              icon: Icons.refresh,
                              onTap: () {
                                adminCtrl.refreshOtherTask(context);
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
                                              .downloadFilteredOtherTaskAsExcelApi(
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
                                                .searchOtherTaskController.text,
                                            statusQuery: ctrl.selectedOtherTaskStatusIndex == 0
                                                ? (ctrl.selectedOtherTaskStatus == "ALL"
                                                    ? null
                                                    : ctrl.selectedOtherTaskStatus)
                                                : ctrl.selectedOtherTaskStatus,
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
                              child: OtherTaskStatusFilterBar(
                                  adminCtrl: adminCtrl, width: width),
                            ),
                            const SizedBox(width: 10),
                          ],
                        ),
                        sizedBoxHT10,
                        Expanded(
                          child: adminCtrl.isLoadingOtherTask
                              ? const Center(
                                  child: CircularProgressIndicator(
                                    color: blue3F9D,
                                  ),
                                )
                              : SingleChildScrollView(
                                  child: Column(
                                    children: [
                                      OtherTaskCardListView(
                                        otherTasks: adminCtrl.filterAdminOtherTaskList,
                                        onViewDetails: (activity) {
                                          setState(() {
                                            _selectedOtherTask = activity;
                                          });
                                        },
                                      ),
                                      if (adminCtrl.filterAdminOtherTaskList.isNotEmpty)
                                        OtherTaskPaginationBar(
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
