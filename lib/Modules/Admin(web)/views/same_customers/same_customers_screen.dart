import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/widgets/admin_filter_widget.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_filter_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/customersScreen/view_exisiting_customer_details.dart';
import 'package:riviere/Widgets/firestore_pagination_widget.dart';
import '../../../Customer App/Customer Controller/CustomerApp Controller.dart';
import '../../../Sales Executive/models/customerDetailsModel.dart';
import '../../../Salesman/controllers/customerDetailScreenController.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../Sales Executive/controller/salesExecutiveProvider.dart';

class SameCustomersScreen extends StatefulWidget {
  final String adminName;
  final String adminPhone;

  const SameCustomersScreen({
    super.key,
    required this.adminName,
    required this.adminPhone,
  });

  @override
  State<SameCustomersScreen> createState() => _SameCustomersScreenState();
}

class _SameCustomersScreenState extends State<SameCustomersScreen> {
  AdminFilterModel? _appliedFilters;
  int currentPage = 1;
  int rowsPerPage = 50;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final adminPro = Provider.of<AdminProvider>(context, listen: false);
      adminPro.enquiryPageSize = rowsPerPage;
      adminPro.fetchSameCustomersPage(isInitial: true);
    });
  }

  bool _hasActiveFilters(AdminProvider adminPro, AdminWebProvider adminWebPro) {
    return (_appliedFilters != null && _appliedFilters!.hasAnyFilter) ||
        (adminPro.selectedCity.isNotEmpty && adminPro.selectedCity != 'All') ||
        adminPro.routeNumberController.text.isNotEmpty ||
        adminWebPro.selectedEnquiryBy != null ||
        adminWebPro.selectedExecutive != null ||
        adminWebPro.fromEnquiryDate != null ||
        adminWebPro.toEnquiryDate != null;
  }

  void _fetchData(
    AdminProvider adminPro,
    AdminWebProvider adminWebPro, {
    int? page,
    bool isInitial = true,
  }) {
    adminPro.enquiryPageSize = rowsPerPage;
    adminPro.fetchSameCustomersPage(
      isInitial: isInitial,
      page: page ?? currentPage,
      enquiryByQuery: adminWebPro.selectedEnquiryBy,
      executiveQuery: adminWebPro.selectedExecutive,
      toDate: adminWebPro.toEnquiryDate,
      statusQuery: adminPro.selectedSameCustomerStatus,
      queryText: adminPro.searchSameCustomerController.text,
      regionQuery: adminPro.selectedCity != 'All' && adminPro.selectedCity.isNotEmpty
          ? adminPro.selectedCity
          : null,
      fromDate: adminWebPro.fromEnquiryDate,
      routeQuery: adminPro.routeNumberController.text.isNotEmpty
          ? adminPro.routeNumberController.text
          : null,
    );
  }

  void _showRowsPerPageMenu(BuildContext context, TapDownDetails details) {
    final RenderBox overlay =
        Overlay.of(context).context.findRenderObject() as RenderBox;
    final position = RelativeRect.fromRect(
      Rect.fromLTWH(
        details.globalPosition.dx,
        details.globalPosition.dy - 180,
        0,
        0,
      ),
      Offset.zero & overlay.size,
    );

    showMenu<int>(
      context: context,
      position: position,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      color: Colors.white,
      elevation: 4,
      items: [25, 50, 100, 200].map((int value) {
        final isSelected = rowsPerPage == value;
        return PopupMenuItem<int>(
          value: value,
          height: 38,
          child: Row(
            children: [
              Text(
                "$value rows",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  color: isSelected ? const Color(0xFF304BA5) : Colors.black87,
                ),
              ),
              if (isSelected) ...[
                const Spacer(),
                const Icon(Icons.check, size: 16, color: Color(0xFF304BA5)),
              ],
            ],
          ),
        );
      }).toList(),
    ).then((selected) {
      if (selected != null && selected != rowsPerPage) {
        setState(() {
          rowsPerPage = selected;
          currentPage = 1;
        });
        final adminPro = Provider.of<AdminProvider>(context, listen: false);
        final adminWebPro =
            Provider.of<AdminWebProvider>(context, listen: false);
        _fetchData(adminPro, adminWebPro, page: 1, isInitial: true);
      }
    });
  }

  Future<void> _openFilterDialog(
    BuildContext context,
    AdminProvider adminPro,
    AdminWebProvider adminWebPro,
  ) async {
    final regions = adminPro.regionModelList
        .map((e) => e.regionName)
        .where((r) => r.isNotEmpty)
        .toSet()
        .toList();

    final result = await showDialog<AdminFilterModel>(
      context: context,
      barrierColor: Colors.black.withOpacity(0.5),
      builder: (context) {
        return AdminFilterWidget(
          title: 'Filters',
          initialFilter: _appliedFilters,
          showDate: true,
          showRegion: true,
          showRoute: true,
          showStaffType: true,
          staffTypeHeading: 'Enquiry By',
          staffTypes: const [
            "Salesman",
            "Driver",
            "Sales Executive",
          ],
          showStaff: true,
          staffHeading: 'Search Staff Name',
          showLocation: false,
          showBuildingDetails: false,
          showCustomerType: false,
          showStatus: false,
          showProduct: false,
          showResetButton: true,
          regions: regions,
          routes: adminPro.routeDetailsList
              .map((e) => e.routeNo)
              .where((no) => no.isNotEmpty)
              .toSet()
              .toList()
            ..sort(),
          staffs: adminWebPro.executiveList,
          onGetRoutesByRegion: (region) {
            if (region == null || region == 'All' || region.isEmpty) {
              return adminPro.routeDetailsList
                  .map((e) => e.routeNo)
                  .where((no) => no.isNotEmpty)
                  .toSet()
                  .toList()
                ..sort();
            }
            return adminPro.routeDetailsList
                .where((r) => r.region == region)
                .map((e) => e.routeNo)
                .where((no) => no.isNotEmpty)
                .toSet()
                .toList()
              ..sort();
          },
          onFetchStaffs: (staffType, region, route) async {
            await adminWebPro.fetchExecutivesByRegionRoute(
              region ?? '',
              staffType ?? '',
              route ?? '',
            );
            return adminWebPro.executiveList;
          },
          onReset: () {
            setState(() {
              _appliedFilters = null;
              currentPage = 1;
              rowsPerPage = 50;
            });
            adminPro.sameCusRefresh(adminWebPro);
          },
        );
      },
    );

    if (result != null) {
      setState(() {
        _appliedFilters = result;
        currentPage = 1;
      });

      adminPro.setSelectedCity(result.region ?? 'All');
      if (result.route != null && result.route!.isNotEmpty) {
        adminPro.setSelectedRouteForCustomerReport(result.route!);
        adminPro.routeNumberController.text = result.route!;
      } else {
        adminPro.setSelectedRouteForCustomerReport('Route');
        adminPro.routeNumberController.clear();
      }

      adminWebPro.setSelectedEnquiryBy(result.staffType);
      adminWebPro.setSelectedExecutive(result.staff);
      adminWebPro.fromEnquiryDate = result.dateRange?.start;
      adminWebPro.toEnquiryDate = result.dateRange?.end;

      _fetchData(adminPro, adminWebPro);
    }
  }

  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Container(
        color: Colors.white,
        child: Consumer2<AdminProvider, AdminWebProvider>(
          builder: (context46, adminPro, adminWebPro, child) {
            return Column(
              children: [
                ReportHeaderWidget(
                  title: 'Same Customer',
                  isSidebarVisible: sidebarProvider.isReportSidebarVisible,
                  onToggleSidebar: () {
                    sidebarProvider.toggleReportSidebarVisibility();
                  },
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(12, 18, 12, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // SEARCH + FILTER + ACTION BUTTONS
                        Row(
                          children: [
                            CustomSearchFieldForReports(
                              controller: adminPro.searchSameCustomerController,
                              width: 250,
                              hintText: 'Search here',
                              onSubmitted: (_) {
                                setState(() {
                                  currentPage = 1;
                                });
                                _fetchData(adminPro, adminWebPro);
                              },
                            ),
                            const SizedBox(width: 10),
                            ReportFilterButton(
                              onTap: () => _openFilterDialog(context, adminPro, adminWebPro),
                              hasActiveFilters: _hasActiveFilters(adminPro, adminWebPro),
                            ),
                            const SizedBox(width: 10),
                            ReportSearchButton(
                              onTap: () {
                                setState(() {
                                  currentPage = 1;
                                });
                                _fetchData(adminPro, adminWebPro);
                              },
                            ),
                            const Spacer(),
                            ReportActionButton(
                              icon: Icons.refresh,
                              tooltip: 'Refresh',
                              onTap: () {
                                setState(() {
                                  _appliedFilters = null;
                                  currentPage = 1;
                                  rowsPerPage = 50;
                                });
                                adminPro.sameCusRefresh(adminWebPro);
                              },
                            ),
                            const SizedBox(width: 10),
                            ReportActionButton(
                              icon: Icons.table_view_outlined,
                              tooltip: 'Download Excel',
                              onTap: () async {
                                await adminPro.createExcelSameCustomersReportApi(
                                  enquiryByQuery: adminWebPro.selectedEnquiryBy,
                                  executiveQuery: adminWebPro.selectedExecutive,
                                  statusQuery: adminPro.selectedSameCustomerStatus,
                                  queryText: adminPro.searchSameCustomerController.text,
                                  regionQuery: adminPro.selectedCity != 'All' && adminPro.selectedCity.isNotEmpty
                                      ? adminPro.selectedCity
                                      : null,
                                  fromDate: adminWebPro.fromEnquiryDate,
                                  toDate: adminWebPro.toEnquiryDate,
                                  routeQuery: adminPro.routeNumberController.text.isNotEmpty
                                      ? adminPro.routeNumberController.text
                                      : null,
                                );
                              },
                            ),
                          ],
                        ),
                        AdminAppliedFiltersWidget(
                          appliedFilters: _appliedFilters,
                        ),
                        const SizedBox(height: 12),
                        buildStatusTabs(
                          adminPro,
                          adminWebPro,
                          onStatusChanged: () {
                            setState(() {
                              currentPage = 1;
                            });
                          },
                        ),
                        const SizedBox(height: 12),
                        Expanded(
                          child: buildCustomersList(context, adminPro),
                        ),
                        const SizedBox(height: 12),
                        Builder(
                          builder: (context) {
                            final totalCount = adminPro.enquiryDocCount;
                            final totalPages = totalCount == 0
                                ? 1
                                : (totalCount / rowsPerPage).ceil();
                            final currentPg = currentPage.clamp(1, totalPages);

                            return ReportPaginationWidget(
                              currentPage: currentPg,
                              totalPages: totalPages,
                              rowsPerPage: rowsPerPage,
                              onPageChanged: (page) {
                                setState(() {
                                  currentPage = page;
                                });
                                _fetchData(
                                  adminPro,
                                  adminWebPro,
                                  page: page,
                                  isInitial: false,
                                );
                              },
                              onRowsPerPageTap: (details) {
                                _showRowsPerPageMenu(context, details);
                              },
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  // {'icon': 'assets/web/icons/personWithCircle.png', 'text': 'Customer'},
  //   {'icon': 'assets/icons/buildingblackicon.png', 'text': 'Building Name'},
  //   {'icon': 'assets/icons/call.png', 'text': 'Phone'},
  //   {'icon': 'assets/web/icons/emptyGallonBottleNew.png', 'text': 'DSR'},
  //   {'icon': 'assets/icons/floor.png', 'text': 'Floor'},
  //   {'icon': 'assets/images/bed.png', 'text': 'Room'},
  //   {'icon': 'assets/images/location.png', 'text': 'Region'},
  //   {'icon': 'assets/icons/routeIcon.png', 'text': 'Route'},
  //   {'icon': 'assets/web/icons/mage_building-b.png', 'text': 'Building No'},
  //   {'icon': 'assets/web/icons/customer id.png', 'text': 'Customer ID'},
  //   {'icon': 'assets/web/icons/price.png', 'text': 'Price'},
  Widget buildCustomersList(BuildContext context, AdminProvider dbProvider) {
    if (dbProvider.isLoadingEnquiries) {
      return const Center(
        child: SizedBox(
          height: 30,
          width: 30,
          child: CircularProgressIndicator(
            color: blue3F9D,
          ),
        ),
      );
    }

    if (dbProvider.filterEnquiryList.isEmpty) {
      return SizedBox(
        width: double.infinity,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text(
              'No Data Found!',
              style: GoogleFonts.poppins(
                color: black1111,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
        ),
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const ScrollPhysics(),
      separatorBuilder: (context, index) => const SizedBox(height: 16),
      itemCount: dbProvider.filterEnquiryList.length,
      itemBuilder: (context, index) {
        final customer = dbProvider.filterEnquiryList[index];
        String formattedDate = DateFormat("d/M/yyyy hh:mm a").format(customer.addedDate.toDate());
        return Padding(
          padding: const EdgeInsets.all(16),
          child: InkWell(
            borderRadius: BorderRadius.circular(8),
            onTap: () {
              if (customer.isNew) {
                dbProvider.markSameCustomerAsRead(customer.enquiryId, index);
              }
            },
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: whiteEBEB),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Image.asset(
                              'assets/web/icons/personWithCircle.png',
                              width: 25,
                            ),
                            const SizedBox(width: 10),
                            Text(
                              customer.customerName,
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: black0000,
                              ),
                            ),
                            if (customer.isNew) ...[
                              const SizedBox(width: 10),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                  color: const Color(0xffFF3B30),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Text(
                                  'NEW',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Image.asset(
                                'assets/icons/buildingblackicon.png',
                                width: 25,
                              ),
                              const SizedBox(width: 10),
                              Text(
                                customer.buildingName.trim().isEmpty || customer.buildingName.toLowerCase() == 'nil'
                                    ? '-'
                                    : customer.buildingName,
                                style: GoogleFonts.poppins(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: black1111,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Image.asset(
                                'assets/web/icons/mage_building-b.png',
                                width: 25,
                              ),
                              const SizedBox(width: 3),
                              Text(
                                customer.buildingNumber.trim().isEmpty || customer.buildingNumber.toLowerCase() == 'nil'
                                    ? '-'
                                    : customer.buildingNumber,
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  color: black1111,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          IconText(
                            iconPath: "assets/icons/call.png",
                            text: customer.customerPhone,
                            iconWidth: 24,
                          ),
                          IconText(
                            iconPath: "assets/icons/floor.png",
                            text: customer.floor,
                            iconWidth: 24,
                          ),
                          IconText(
                            iconPath: 'assets/images/bed.png',
                            text: "${customer.roomNumber}",
                            iconWidth: 25,
                          ),
                          IconText(
                            iconPath: 'assets/images/location.png',
                            text: "${customer.region}",
                            iconWidth: 25,
                            textColor:
                                blue9CFE, // region text gets different color
                            iconColor: blue9CFE, // region icon also colored
                          ),
                          IconText(
                            iconPath: 'assets/icons/routeIcon.png',
                            text: "${customer.routeNumber}",
                            iconWidth: 25,
                          ),
                          IconText(
                            iconPath: 'assets/web/icons/price.png',
                            text: "${customer.customerPrice}",
                            iconWidth: 25,
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Text.rich(
                        TextSpan(
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            color: grey5454,
                          ),
                          children: [
                            const TextSpan(text: 'Enquiry By: '),
                            TextSpan(
                              text: customer.addedByName,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 14),
                            ),
                            const TextSpan(text: '   '),
                            TextSpan(
                              text: customer.addedAdminType,
                              style:
                                  const TextStyle(fontStyle: FontStyle.italic),
                            ),
                          ],
                        ),
                      ),

                      Text(formattedDate,style: GoogleFonts.poppins(
                        fontSize: 13,
                        color: grey5454,
                      ),),
                    ],
                  ),
                ),
                Column(
                  children: [
                    const SizedBox(height: 10),
                    Consumer3<SalesExecutiveProvider, MainProvider,
                        AdminProvider>(
                      builder: (context15, salesExPro, mainPro, ad, child) {
                        return _actionButtonNew(
                          "View Existing Customer",
                          Colors.black,
                          onPressed: () async {
                            if (customer.isNew) {
                              ad.markSameCustomerAsRead(customer.enquiryId, index);
                            }
                            mainPro.toggleDismiss();
                            mainPro.changeCustomerTabStatus(true);
                            salesExPro.clearPickUpControllers();
                            salesExPro.toggleFOCEdit(false);

                            CustomerDetailsModel? customerDetails;
                            if (customer!.existingCustomerId.isNotEmpty) {
                              customerDetails =
                                  await ad.getCustomerDetailsById(customer.existingCustomerId);
                            }

                            if (customerDetails == null) {
                              final phones =
                                  ad.getCustomerPhonesFromModel(customer);

                              customerDetails =
                                  await ad.getCustomerDetailsByRoomAndPhone(
                                custId: customer.customerId,
                                room: customer.roomNumber,
                                location: customer.location,
                                route: customer.routeNumber,
                                building: customer.buildingName,
                                floor: customer.floor,
                                phones: phones,
                              );
                            }

                            if (customerDetails != null) {
                              final customDetailPro =
                                  Provider.of<CustomerDetailsProvider>(context,
                                      listen: false);
                              final customPro =
                                  Provider.of<CustomerProvider>(context,
                                      listen: false);
                              customPro.calculateNextDay(days: customerDetails.serviceDay.join(','));

                              // await customDetailPro.weeklyAverageConsumption(
                              //   customerDetails.customerId,
                              // );

                              print(customerDetails.customerPhoneNumbers
                                      .toList()
                                      .toString() +
                                  "kehjfsnrldekms");

                              callNext(
                                ViewExisitingCustomerDetails(
                                  exData: customer,
                                  data: customerDetails,
                                  addedById: customerDetails.addedById ?? '',
                                  addedByName:
                                      customerDetails.addedByName ?? '',
                                  addedByPhone:
                                      customerDetails.addedByPhone ?? '',
                                  fromWhere: '', // 🔥 FIXED
                                ),
                                context,
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('No existing customer found'),
                                ),
                              );
                            }
                          },
                        );
                      },
                    ),
                    const SizedBox(height: 25),
                    Row(
                      children: [
                        Image.asset(
                          'assets/mapButton.png',
                          scale: 2.5,
                        ),
                        const SizedBox(width: 8),
                        Image.asset(
                          'assets/whatsAppButton.png',
                          scale: 2.5,
                        ),
                        const SizedBox(width: 8),
                        Image.asset(
                          'assets/callButton.png',
                          scale: 2.5,
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 16,
                    ),
                    Consumer<AdminProvider>(builder: (ctx, v, child) {
                      return customer.sameCustomerStatus == 'REQUESTED'
                          ? Row(
                              children: [
                                _actionButton(
                                  "Reject",
                                  const Color(0xffFF3B30),
                                  onPressed: () {
                                    showConfirmationDialog(
                                      context: context,
                                      title: "Reject Request",
                                      message:
                                          "Are you sure you want to reject this request?",
                                      confirmText: "Reject",
                                      confirmColor: const Color(0xffFF3B30),
                                      onConfirm: () async {
                                        await v.updateSameCustomerStatus(
                                          index: index,
                                          context: context,
                                          sameCustomerDocId: customer.enquiryId,
                                          enquiryId: customer.enquiryId,
                                          isApproved: false,
                                          actionByName: widget.adminName,
                                        );
                                      },
                                    );
                                  },
                                ),
                                const SizedBox(width: 16),
                                _actionButton(
                                  "Approve",
                                  const Color(0xff34C759),
                                  onPressed: () {
                                    showConfirmationDialog(
                                      context: context,
                                      title: "Approve Request",
                                      message:
                                          "Are you sure you want to approve this request?",
                                      confirmText: "Approve",
                                      confirmColor: const Color(0xff34C759),
                                      onConfirm: () async {
                                        await v.updateSameCustomerStatus(
                                          index: index,
                                          sameCustomerDocId: customer.enquiryId,
                                          enquiryId: customer.enquiryId,
                                          isApproved: true,
                                          actionByName: widget.adminName,
                                          context: context,
                                        );
                                      },
                                    );
                                  },
                                ),
                              ],
                            )
                          : SizedBox();
                    })
                  ],
                ),
              ],
            ),
          ),
          ),
        );
      },
    );
  }
}

Future<void> showConfirmationDialog({
  required BuildContext context,
  required String title,
  required String message,
  required String confirmText,
  required Color confirmColor,
  required VoidCallback onConfirm,
}) async {
  return showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: confirmColor,
            ),
            onPressed: () {
              Navigator.pop(context);
              onConfirm();
            },
            child: Text(confirmText),
          ),
        ],
      );
    },
  );
}

Widget buildStatusTabs(
  AdminProvider p,
  AdminWebProvider wp, {
  VoidCallback? onStatusChanged,
}) {
  return Row(
    children: [
      _statusChip("All", p.pendingCount,
          p.selectedSameCustomerStatus == 'ALL', () {
        onStatusChanged?.call();
        p.selectSameCustomerStatus('ALL', wp);
      }),
      _statusChip("Pending", p.pendingCount,
          p.selectedSameCustomerStatus == 'REQUESTED', () {
        onStatusChanged?.call();
        p.selectSameCustomerStatus('REQUESTED', wp);
      }),
      _statusChip(
        "Approved",
        p.approvedCount,
        p.selectedSameCustomerStatus == 'APPROVED',
        () {
          onStatusChanged?.call();
          p.selectSameCustomerStatus('APPROVED', wp);
        },
      ),
      _statusChip(
        "Rejected",
        p.rejectedCount,
        p.selectedSameCustomerStatus == 'REJECTED',
        () {
          onStatusChanged?.call();
          p.selectSameCustomerStatus('REJECTED', wp);
        },
      ),
    ],
  );
}

Widget _statusChip(
  String label,
  int count,
  bool selected,
  VoidCallback onTap,
) {
  return InkWell(
    borderRadius: BorderRadius.circular(20),
    onTap: onTap,
    child: Container(
      margin: const EdgeInsets.only(right: 10),
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 9.5),
      decoration: BoxDecoration(
        color: selected ? blue3F9D : greyF3F3,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        "$label ",
        style: GoogleFonts.poppins(
          fontSize: 13,
          color: selected ? clFFFFFF : black1111,
        ),
      ),
    ),
  );
}

Widget _actionButtonNew(
  String text,
  Color arrowColor, {
  required VoidCallback onPressed,
}) {
  return InkWell(
    onTap: onPressed,
    borderRadius: BorderRadius.circular(30),
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xffF3F3F3), // light grey like image
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            text,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
          const SizedBox(width: 10),
          Icon(
            Icons.arrow_forward_ios,
            size: 14,
            color: Colors.black87, // red arrow like image
          ),
        ],
      ),
    ),
  );
}

Widget _actionButton(String text, Color color,
    {required void Function()? onPressed}) {
  return OutlinedButton(
    style: OutlinedButton.styleFrom(
      foregroundColor: color,
      side: BorderSide(color: color),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    ),
    onPressed: onPressed,
    child: Text(text),
  );
}

class PaginationSameCustomerDetailsWidget extends StatelessWidget {
  const PaginationSameCustomerDetailsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<AdminProvider, AdminWebProvider>(
      builder: (context, provider, adminController, child) {
        return FirestorePaginationWidget(
          totalDocCount: provider.enquiryDocCount,
          pageSize: provider.enquiryPageSize,
          currentPageIndex: provider.enquiryCurrentPageIndex,
          isLoading: provider.isLoadingEnquiries,
          callType: '',
          onPageSelected: (pageIndex, callType) {
            provider.fetchSameCustomersPage(
              page: pageIndex+1,
              regionQuery: provider.selectedCity,
              enquiryByQuery: adminController.selectedEnquiryBy,
              executiveQuery: adminController.selectedExecutive,
              toDate: adminController.toEnquiryDate,
              fromDate: adminController.fromEnquiryDate,
              statusQuery: provider.selectedSameCustomerStatus,
              queryText: provider.searchSameCustomerController.text,
              routeQuery: provider.selectedRouteNoForReport != "Route"
                  ? provider.selectedRouteNoForReport
                  : null,
            );
          },
          onPreviousPage: () {
            provider.fetchSameCustomersPage(
              page:provider.enquiryCurrentPageIndex,
              regionQuery: provider.selectedCity,
              enquiryByQuery: adminController.selectedEnquiryBy,
              executiveQuery: adminController.selectedExecutive,
              toDate: adminController.toEnquiryDate,
              fromDate: adminController.fromEnquiryDate,
              statusQuery: provider.selectedSameCustomerStatus,
              queryText: provider.searchSameCustomerController.text,
              routeQuery: provider.selectedRouteNoForReport != "Route"
                  ? provider.selectedRouteNoForReport
                  : null,
            );
          },
          onNextPage: (callType) {
            provider.fetchSameCustomersPage(
              page:provider.enquiryCurrentPageIndex + 2,
              regionQuery: provider.selectedCity,
              enquiryByQuery: adminController.selectedEnquiryBy,
              executiveQuery: adminController.selectedExecutive,
              toDate: adminController.toEnquiryDate,
              fromDate: adminController.fromEnquiryDate,
              statusQuery: provider.selectedSameCustomerStatus,
              queryText: provider.searchSameCustomerController.text,
              routeQuery: provider.selectedRouteNoForReport != "Route"
                  ? provider.selectedRouteNoForReport
                  : null,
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

// Reusable row showing an icon and text with spacing
class IconText extends StatelessWidget {
  final String iconPath;
  final String text;
  final double iconWidth;
  final Color? textColor;
  final Color? iconColor;

  const IconText({
    super.key,
    required this.iconPath,
    required this.text,
    this.iconWidth = 24,
    this.textColor,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset(
          iconPath,
          width: iconWidth,
          color: iconColor,
        ),
        const SizedBox(width: 8),
        Text(
          text,
          style: GoogleFonts.poppins(
            fontSize: 16,
            color: textColor ?? black1111,
          ),
        ),
        const SizedBox(width: 16),
      ],
    );
  }
}
