import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';

import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/models/raiseTicketModel.dart';
import 'package:riviere/Modules/Admin(web)/widgets/admin_filter_widget.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/task/widgets/task_copy_helper.dart';
import 'package:riviere/Modules/Admin(web)/views/task/widgets/task_rescheduled_date_helper.dart';

// =============================================================================
// 1. TICKET STATUS FILTER BAR
// =============================================================================
class TicketStatusFilterBar extends StatelessWidget {
  final AdminProvider adminCtrl;
  final double width;

  const TicketStatusFilterBar({
    required this.adminCtrl,
    required this.width,
    super.key,
  });

  static const _statuses = [
    "All",
    "Pending",
    "Completed",
    "Cancelled",
    "Rescheduled"
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 30,
      child: Consumer<AdminProvider>(
        builder: (_, provider, __) {
          return ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: _statuses.length,
            shrinkWrap: true,
            itemBuilder: (_, i) {
              final status = _statuses[i];
              final selected = provider.selectedTicketStatusIndex == i;
              return GestureDetector(
                onTap: () async {
                  provider.setSelectedTicketStatusIndex(i, status);
                  provider.fetchInitialTickets(
                    toDate: provider.toDate,
                    fromDate: provider.fromDate,
                    regionQuery: provider.selectedRegionForDSR,
                    routeQuery: provider.selectedRouteNoForReport.isNotEmpty &&
                        provider.selectedRouteNoForReport != 'Route' &&
                        provider.selectedRouteNoForReport != 'All'
                        ? provider.selectedRouteNoForReport
                        : provider.routeNumberController.text,
                    locationQuery: null,
                    staffQuery: provider.selectedStaffForPhoneOrder,
                    queryText: provider.searchTicketController.text,
                    statusQuery: i == 0 ? null : status.toUpperCase(),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: Container(
                    height: 28,
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: selected ? blue3F9D : greyF3F3,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      status,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: selected ? clFFFFFF : cl000000,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

// =============================================================================
// 2. TICKET STATUS DROPDOWN FILTER
// =============================================================================
class TicketStatusDropdownFilter extends StatelessWidget {
  final AdminProvider adminCtrl;
  final double width;

  const TicketStatusDropdownFilter({
    required this.adminCtrl,
    required this.width,
    super.key,
  });

  static const _statusOptions = [
    'ALL',
    'PENDING',
    'COMPLETED',
    'CANCELLED',
    'RESCHEDULED'
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (_, provider, __) {
        return Container(
          height: 44,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: grey9B9B),
            color: whiteFFFF,
          ),
          child: DropdownButton<String>(
            value: _statusOptions.contains(provider.selectedTicketStatus)
                ? provider.selectedTicketStatus
                : 'ALL',
            underline: const SizedBox(),
            hint: const Text('Select Status'),
            items: _statusOptions.map((status) {
              return DropdownMenuItem(
                value: status,
                child: Text(status),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) {
                provider.setTicketStatus(value == 'ALL' ? 'ALL' : value);

                final String? currentStatus =
                (value == 'ALL' || value.isEmpty) ? null : value;

                provider.fetchInitialTickets(
                  toDate: provider.toDate,
                  fromDate: provider.fromDate,
                  regionQuery: provider.selectedRegionForDSR,
                  routeQuery: provider.selectedRouteNoForReport.isNotEmpty &&
                      provider.selectedRouteNoForReport != 'Route' &&
                      provider.selectedRouteNoForReport != 'All'
                      ? provider.selectedRouteNoForReport
                      : provider.routeNumberController.text,
                  locationQuery: null,
                  staffQuery: provider.selectedStaffForPhoneOrder,
                  queryText: provider.searchTicketController.text,
                  statusQuery: currentStatus,
                );
              }
            },
          ),
        );
      },
    );
  }
}

// =============================================================================
// 3. RAISE TICKET FILTER BUTTON (MODAL POPUP)
// =============================================================================
class RaiseTicketFilterButton extends StatelessWidget {
  final AdminProvider adminCtrl;

  const RaiseTicketFilterButton({required this.adminCtrl, super.key});

  Future<void> _openFilterDialog(BuildContext context) async {
    final prov = adminCtrl;

    if (prov.allRegionsList.isEmpty &&
        prov.regionModelList.isEmpty &&
        prov.regionsList.isEmpty) {
      await prov.fetchAllRegions();
    }
    if (prov.routeDetailsList.isEmpty) {
      await prov.getRouteDetails();
    }
    if (prov.phoneOrderStaffList.isEmpty) {
      await prov.fetchStaffForPhoneOrderFilter(regionId: null);
    }

    String? currentStaffName;
    if (prov.selectedStaffForPhoneOrder != null) {
      try {
        currentStaffName = prov.phoneOrderStaffList
            .firstWhere((s) => s.staffId == prov.selectedStaffForPhoneOrder)
            .staffName;
      } catch (_) {
        currentStaffName = null;
      }
    }

    final now = DateTime.now();
    final defaultStart = DateTime(now.year, now.month, now.day, 0, 0, 0);
    final defaultEnd = DateTime(now.year, now.month, now.day, 23, 59, 59, 999);

    final initialFilter = AdminFilterModel(
      dateRange: (prov.fromDate != null || prov.toDate != null)
          ? DateTimeRange(
        start: prov.fromDate ?? defaultStart,
        end: prov.toDate ?? defaultEnd,
      )
          : DateTimeRange(start: defaultStart, end: defaultEnd),
      region: (prov.selectedRegionNameForDSR != "All" &&
          prov.selectedRegionNameForDSR.isNotEmpty)
          ? prov.selectedRegionNameForDSR
          : null,
      route: (prov.selectedRouteNoForReport.isNotEmpty &&
          prov.selectedRouteNoForReport != 'Route' &&
          prov.selectedRouteNoForReport != 'All')
          ? prov.selectedRouteNoForReport
          : (prov.routeNumberController.text.isNotEmpty &&
          prov.routeNumberController.text != 'Route' &&
          prov.routeNumberController.text != 'All'
          ? prov.routeNumberController.text
          : null),
      staff: currentStaffName,
      status: (prov.selectedTicketStatus.isNotEmpty &&
          prov.selectedTicketStatus != 'ALL' &&
          prov.selectedTicketStatus != 'All' &&
          prov.selectedTicketStatus != 'Select Status')
          ? prov.selectedTicketStatus
          : null,
    );

    if (!context.mounted) return;

    final result = await showDialog<AdminFilterModel>(
      context: context,
      barrierColor: Colors.black.withOpacity(0.5),
      builder: (dialogContext) {
        return Consumer<AdminProvider>(
          builder: (ctx, currentProv, _) {
            final regionsList = [
              ...{
                ...currentProv.allRegionsList.map((e) => e.regionName),
                ...currentProv.regionModelList.map((e) => e.regionName),
                ...currentProv.regionsList.map((e) => e.regionName),
                ...currentProv.regionListForRepost.where((e) => e != 'Region'),
              }.where((r) => r.isNotEmpty && r != 'All'),
            ];

            return AdminFilterWidget(
              title: 'Filters',
              initialFilter: initialFilter,
              showDate: true,
              showRegion: true,
              showLocation: false,
              showRoute: true,
              showStaff: false,
              showStaffType: false,
              showBuildingDetails: false,
              showCustomerType: false,
              showStatus: true,
              showProduct: false,
              showResetButton: true,
              statusList: const ['PENDING', 'COMPLETED', 'CANCELLED', 'RESCHEDULED'],
              regions: regionsList,
              routes: currentProv.getRouteNumbersForRegion(
                currentProv.selectedRegionNameForDSR,
              ),
              locations: currentProv.getLocationNamesByRegion(
                currentProv.selectedRegionNameForDSR,
              ),
              staffs: currentProv.getStaffNamesByRegion(
                currentProv.selectedRegionNameForDSR,
              ),
              onGetRoutesByRegion: (region) {
                return currentProv.getRouteNumbersForRegion(region ?? 'All');
              },
              onGetLocationsByRegion: (region) {
                return currentProv.getLocationNamesByRegion(region ?? 'All');
              },
              onFetchStaffs: (staffType, region, route) async {
                if (currentProv.phoneOrderStaffList.isEmpty) {
                  await currentProv.fetchStaffForPhoneOrderFilter(
                    regionId: null,
                  );
                }
                return currentProv.getStaffNamesByRegion(region ?? 'All');
              },
              onRegionChanged: (region) {
                String? regionId;
                try {
                  final regObj = currentProv.allRegionsList.firstWhere(
                        (e) => e.regionName == region,
                  );
                  regionId = regObj.regionID;
                } catch (_) {
                  try {
                    final regObj = currentProv.regionModelList.firstWhere(
                          (e) => e.regionName == region,
                    );
                    regionId = regObj.regionId;
                  } catch (_) {
                    try {
                      final regObj = currentProv.regionsList.firstWhere(
                            (e) => e.regionName == region,
                      );
                      regionId = regObj.regionId;
                    } catch (_) {
                      regionId = null;
                    }
                  }
                }
                if (regionId != null && region != null && region != 'All') {
                  currentProv.setSelectedRegionForDSR(regionId);
                  currentProv.setSelectedRegionNameForDSR(region);
                } else {
                  currentProv.setSelectedRegionForDSR('All');
                  currentProv.setSelectedRegionNameForDSR('All');
                }
              },
              onReset: () {
                final rNow = DateTime.now();
                currentProv.setSelectedRegionForDSR('All');
                currentProv.setSelectedRegionNameForDSR('All');
                currentProv.setSelectedStaffForPhoneOrder(null);
                currentProv.setSelectedLocationForPhoneOrder('');
                currentProv.setSelectedRouteForCustomerReport('');
                currentProv.routeNumberController.clear();
                currentProv.setTicketStatus('ALL');
                currentProv.fromDate = DateTime(rNow.year, rNow.month, rNow.day, 0, 0, 0);
                currentProv.toDate = DateTime(rNow.year, rNow.month, rNow.day, 23, 59, 59, 999);
              },
            );
          },
        );
      },
    );

    if (result != null) {
      if (result.region != null &&
          result.region!.isNotEmpty &&
          result.region != 'All') {
        String? regionId;
        try {
          final regObj = prov.allRegionsList.firstWhere(
                (e) => e.regionName == result.region,
          );
          regionId = regObj.regionID;
        } catch (_) {
          try {
            final regObj = prov.regionModelList.firstWhere(
                  (e) => e.regionName == result.region,
            );
            regionId = regObj.regionId;
          } catch (_) {
            try {
              final regObj = prov.regionsList.firstWhere(
                    (e) => e.regionName == result.region,
              );
              regionId = regObj.regionId;
            } catch (_) {
              regionId = null;
            }
          }
        }

        if (regionId != null && regionId.isNotEmpty) {
          prov.setSelectedRegionForDSR(regionId);
          prov.setSelectedRegionNameForDSR(result.region!);
        } else {
          prov.setSelectedRegionForDSR(result.region!);
          prov.setSelectedRegionNameForDSR(result.region!);
        }
      } else {
        prov.setSelectedRegionForDSR('All');
        prov.setSelectedRegionNameForDSR('All');
      }

      prov.setSelectedLocationForPhoneOrder('');

      if (result.route != null &&
          result.route!.isNotEmpty &&
          result.route != 'All' &&
          result.route != 'Route') {
        prov.setSelectedRouteForCustomerReport(result.route!);
        prov.routeNumberController.text = result.route!;
      } else {
        prov.setSelectedRouteForCustomerReport('');
        prov.routeNumberController.clear();
      }

      if (result.status != null &&
          result.status!.isNotEmpty &&
          result.status != 'All' &&
          result.status != 'ALL') {
        prov.setTicketStatus(result.status!);
      } else {
        prov.setTicketStatus('ALL');
      }

      String? selectedStaffId;
      if (result.staff != null &&
          result.staff!.isNotEmpty &&
          result.staff != 'All' &&
          result.staff != 'No staff found') {
        try {
          selectedStaffId = prov.phoneOrderStaffList
              .firstWhere((s) => s.staffName == result.staff)
              .staffId;
        } catch (_) {
          selectedStaffId = null;
        }
      } else {
        selectedStaffId = null;
      }
      prov.setSelectedStaffForPhoneOrder(selectedStaffId);

      prov.fromDate = result.dateRange?.start ?? defaultStart;
      prov.toDate = result.dateRange?.end ?? defaultEnd;

      prov.fetchInitialTickets(
        toDate: prov.toDate,
        fromDate: prov.fromDate,
        regionQuery: prov.selectedRegionForDSR,
        routeQuery: prov.selectedRouteNoForReport.isNotEmpty &&
            prov.selectedRouteNoForReport != 'Route' &&
            prov.selectedRouteNoForReport != 'All'
            ? prov.selectedRouteNoForReport
            : prov.routeNumberController.text,
        locationQuery: null,
        staffQuery: prov.selectedStaffForPhoneOrder,
        queryText: prov.searchTicketController.text,
        statusQuery: prov.selectedTicketStatus == "ALL" ? null : prov.selectedTicketStatus,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasActiveFilters = (adminCtrl.selectedRegionNameForDSR != "All" &&
        adminCtrl.selectedRegionNameForDSR.isNotEmpty) ||
        (adminCtrl.selectedTicketStatus.isNotEmpty &&
            adminCtrl.selectedTicketStatus != 'ALL' &&
            adminCtrl.selectedTicketStatus != 'All') ||
        (adminCtrl.routeNumberController.text.isNotEmpty &&
            adminCtrl.routeNumberController.text != 'Route' &&
            adminCtrl.routeNumberController.text != 'All') ||
        (adminCtrl.selectedRouteNoForReport.isNotEmpty &&
            adminCtrl.selectedRouteNoForReport != 'Route' &&
            adminCtrl.selectedRouteNoForReport != 'All') ||
        adminCtrl.fromDate != null ||
        adminCtrl.toDate != null ||
        adminCtrl.selectedStaffForPhoneOrder != null;

    return ReportFilterButton(
      onTap: () => _openFilterDialog(context),
      hasActiveFilters: hasActiveFilters,
    );
  }
}

// =============================================================================
// 4. APPLIED FILTERS CHIPS FOR TICKETS
// =============================================================================
class TicketAppliedFiltersWidget extends StatelessWidget {
  final AdminProvider adminCtrl;

  const TicketAppliedFiltersWidget({required this.adminCtrl, super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> activeFilters = [];

    if (adminCtrl.selectedRegionNameForDSR != "All" && adminCtrl.selectedRegionNameForDSR.isNotEmpty) {
      activeFilters.add('Region: ${adminCtrl.selectedRegionNameForDSR}');
    }


    if (adminCtrl.routeNumberController.text.isNotEmpty &&
        adminCtrl.routeNumberController.text != 'Route' &&
        adminCtrl.routeNumberController.text != 'All') {
      activeFilters.add('Route: ${adminCtrl.routeNumberController.text}');
    } else if (adminCtrl.selectedRouteNoForReport != 'Route' &&
        adminCtrl.selectedRouteNoForReport != 'All' &&
        adminCtrl.selectedRouteNoForReport.isNotEmpty) {
      activeFilters.add('Route: ${adminCtrl.selectedRouteNoForReport}');
    }

    if (adminCtrl.selectedStaffForPhoneOrder != null) {
      String? staffName;
      try {
        staffName = adminCtrl.phoneOrderStaffList
            .firstWhere((s) => s.staffId == adminCtrl.selectedStaffForPhoneOrder)
            .staffName;
      } catch (_) {
        staffName = null;
      }
      if (staffName != null && staffName.isNotEmpty) {
        activeFilters.add('Staff: $staffName');
      }
    }

    if (adminCtrl.selectedTicketStatus.isNotEmpty &&
        adminCtrl.selectedTicketStatus != 'All' &&
        adminCtrl.selectedTicketStatus != 'ALL') {
      activeFilters.add('Status: ${adminCtrl.selectedTicketStatus}');
    }

    if (adminCtrl.fromDate != null && adminCtrl.toDate != null) {
      final start = adminCtrl.fromDate!;
      final end = adminCtrl.toDate!;
      final startDay = start.day.toString().padLeft(2, '0');
      final startMonth = start.month.toString().padLeft(2, '0');
      final startYear = start.year.toString();
      final endDay = end.day.toString().padLeft(2, '0');
      final endMonth = end.month.toString().padLeft(2, '0');
      final endYear = end.year.toString();
      activeFilters.add('Date: $startDay/$startMonth/$startYear - $endDay/$endMonth/$endYear');
    }

    if (activeFilters.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            ...activeFilters.map((filter) {
              return Container(
                margin: const EdgeInsets.only(right: 6),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: blueF3FF,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: blue3F9D.withOpacity(0.4)),
                ),
                child: Text(
                  filter,
                  style: GoogleFonts.poppins(
                    fontSize: 10.5,
                    fontWeight: wt500,
                    color: blue3F9D,
                  ),
                ),
              );
            }),

          ],
        ),
      ),
    );
  }
}

Widget buildTicketTableHeader() {
  final headers = [
    {'icon': 'assets/web/icons/personWithCircle.png', 'text': 'Customer'},
    {'icon': 'assets/icons/buildingblackicon.png', 'text': 'Building Name'},
    {'icon': 'assets/icons/call.png', 'text': 'Phone'},
    {'icon': 'assets/web/icons/emptyGallonBottleNew.png', 'text': 'DSR'},
    {'icon': 'assets/icons/floor.png', 'text': 'Floor'},
    {'icon': 'assets/images/bed.png', 'text': 'Room'},
    {'icon': 'assets/images/location.png', 'text': 'Region'},
    {'icon': 'assets/icons/routeIcon.png', 'text': 'Route'},
    {'icon': 'assets/web/icons/mage_building-b.png', 'text': 'Building No'},
    {'icon': 'assets/web/icons/customer id.png', 'text': 'Customer ID'},
    {'icon': 'assets/web/icons/price.png', 'text': 'Price'},
  ];

  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
    decoration: BoxDecoration(
      color: clFFFFFF,
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: whiteEBEB),
    ),
    child: SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: headers
            .map((header) => Padding(
          padding: const EdgeInsets.only(right: 10),
          child: Row(
            children: [
              Image.asset(header['icon']!, width: 24),
              const SizedBox(width: 5),
              Text(
                header['text']!,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: cl000000,
                ),
              ),
              const SizedBox(width: 8),
            ],
          ),
        ))
            .toList(),
      ),
    ),
  );
}

// =============================================================================
// 5. TICKETS LIST VIEW
// =============================================================================
class TicketsListView extends StatelessWidget {
  final AdminProvider adminCtrl;
  final double width;
  final Function(RaiseTicketModelAdmin) onSelectTicket;

  const TicketsListView({
    required this.adminCtrl,
    required this.width,
    required this.onSelectTicket,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (_, value, __) {
        if (value.fromDate == null || value.toDate == null) {
          return const Center(
            child: Text(
              "Please select a date range to view raise tickets",
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
                fontWeight: FontWeight.w500,
              ),
            ),
          );
        }
        if (value.isLoadingTickets) {
          return const Center(
            child: SizedBox(
              height: 40,
              width: 40,
              child: CircularProgressIndicator(color: blue3F9D),
            ),
          );
        }
        if (value.filterAdminTicketsList.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 40),
              child: Text(
                'No data found for the selected filters.',
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: grey5454,
                ),
              ),
            ),
          );
        }

        return ListView.builder(
          itemCount: value.filterAdminTicketsList.length,
          itemBuilder: (_, i) {
            final ticket = value.filterAdminTicketsList[i];
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: TicketCard(
                ticket: ticket,
                width: width,
                onTap: () => onSelectTicket(ticket),
              ),
            );
          },
        );
      },
    );
  }
}

// =============================================================================
// 6. TICKET CARD WIDGET
// =============================================================================
class TicketCard extends StatelessWidget {
  final RaiseTicketModelAdmin ticket;
  final double width;
  final VoidCallback onTap;

  const TicketCard({
    required this.ticket,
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
            // LEFT COLUMN
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xffFFF3E0),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Image.asset(
                              'assets/web/icons/ticketRaiseBlackColor.png',
                              width: 14,
                              height: 14,
                              fit: BoxFit.contain,
                              errorBuilder: (_, __, ___) => Image.asset(
                                'assets/web/icons/ticketRaisedWhite.png',
                                width: 14,
                                height: 14,
                                color: const Color(0xffE65100),
                                colorBlendMode: BlendMode.srcIn,
                              ),
                            ),
                            const SizedBox(width: 5),
                            Text(
                              'Ticket Raised',
                              style: GoogleFonts.poppins(
                                fontSize: 11,
                                fontWeight: wt600,
                                color: const Color(0xffE65100),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      customerCategoryBadge(ticket.customerCategory),
                      const SizedBox(width: 8),
                      _creatorSourceBadge(ticket.creatorSource),
                      if (ticket.urgentOrder) ...[
                        const SizedBox(width: 8),
                        _urgentBadge(),
                      ],
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Text(
                        ticket.customerName.isNotEmpty
                            ? ticket.customerName
                            : 'Unknown Customer',
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: wt600,
                          color: black1111,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: greyF3F3,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Customer ID: ${ticket.displayCustomerCodeOrId}',
                              style: GoogleFonts.poppins(
                                fontSize: 11,
                                color: grey5454,
                                fontWeight: wt500,
                              ),
                            ),
                            if (canCopyTaskValue(ticket.displayCustomerCodeOrId)) ...[
                              const SizedBox(width: 4),
                              buildTaskCopyIcon(
                                context: context,
                                textToCopy: ticket.displayCustomerCodeOrId,
                                copyMessage: 'Customer Code copied',
                                iconSize: 13,
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 16,
                    runSpacing: 6,
                    children: [
                      _infoRow('assets/icons/buildingblackicon.png', 'Building:',
                          ticket.buildingName.isNotEmpty ? ticket.buildingName : '-'),
                      _infoRow('assets/images/location.png', 'Region:',
                          ticket.region.isNotEmpty ? ticket.region : '-'),
                      _infoRow('assets/icons/routeIcon.png', 'Route:',
                          ticket.route.isNotEmpty ? ticket.route : '-'),
                      if (ticket.floor.isNotEmpty || ticket.roomNumber.isNotEmpty)
                        _infoRow(
                            'assets/icons/floor.png',
                            'Floor/Room:',
                            '${ticket.floor.isNotEmpty ? ticket.floor : '-'}/${ticket.roomNumber.isNotEmpty ? ticket.roomNumber : '-'}'),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: const Color(0xffFFF3E0),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: const Color(0xffFF9800).withOpacity(0.4)),
                        ),
                        child: Text(
                          ticket.mainIssue.isNotEmpty
                              ? ticket.mainIssue
                              : 'General Complaint',
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: wt600,
                            color: const Color(0xffE65100),
                          ),
                        ),
                      ),
                      if (ticket.subIssue.isNotEmpty) ...[
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            ticket.subIssue,
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: grey5454,
                              fontWeight: wt500,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 16,
                    runSpacing: 4,
                    children: [
                      _infoRow(
                        'assets/web/icons/personWithCircle.png',
                        'Added By:',
                        ticket.creatorDisplay,
                        color: blue3F9D,
                      ),
                      _infoRow(
                        'assets/web/images/sort icon.png',
                        'Date:',
                        DateFormat('dd/MM/yyyy hh:mm a')
                            .format(ticket.dateTime.toUtc().add(const Duration(hours: 4))),
                      ),
                      if (ticket.assignedTo.isNotEmpty)
                        _infoRow(
                          'assets/icons/person.png',
                          'Assigned:',
                          ticket.assignedStaffName.isNotEmpty
                              ? '${ticket.assignedTo} (${ticket.assignedStaffName.join(', ')})'
                              : ticket.assignedTo,
                        ),
                    ],
                  ),
                  buildTicketRescheduledDateBadge(ticket),
                  if (ticket.ticketStatus.toLowerCase() == 'cancelled' &&
                      ticket.cancelReason.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text(
                      'Cancel Reason: ${ticket.cancelReason}',
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: const Color(0xffE11D48),
                        fontWeight: wt500,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                  if (ticket.ticketStatus.toLowerCase() == 'rescheduled' &&
                      ticket.rescheduledRemark.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text(
                      'Rescheduled: ${ticket.rescheduledRemark}',
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: const Color(0xffB8860B),
                        fontWeight: wt500,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 16),
            // RIGHT COLUMN
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _buildTicketStatusBadge(ticket.ticketStatus),
                if (ticket.customerPhone.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset('assets/icons/call.png', width: 14, height: 14),
                      const SizedBox(width: 4),
                      Text(
                        ticket.customerPhone,
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          fontWeight: wt500,
                          color: black1111,
                        ),
                      ),
                      if (canCopyTaskValue(ticket.customerPhone)) ...[
                        const SizedBox(width: 6),
                        buildTaskCopyIcon(
                          context: context,
                          textToCopy: ticket.customerPhone,
                          copyMessage: 'Phone Number copied',
                          iconSize: 14,
                        ),
                      ],
                    ],
                  ),
                ],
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
        Image.asset('assets/images/user.png', width: 10, height: 10, color: blue3F9D),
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

Widget _buildTicketStatusBadge(String status) {
  Color bg = const Color(0xffE0FFE5);
  Color text = const Color(0xff0D841F);

  switch (status.trim().toUpperCase()) {
    case 'COMPLETED':
    case 'RESOLVED':
      bg = const Color(0xffE0FFE5);
      text = const Color(0xff0D841F);
      break;
    case 'PENDING':
    case 'REQUESTED':
      bg = const Color(0xffFFF5CC);
      text = const Color(0xffE5B800);
      break;
    case 'CANCELLED':
      bg = const Color(0xffFFE5E5);
      text = const Color(0xffFF3B30);
      break;
    case 'RESCHEDULED':
      bg = const Color(0xffE5F0FF);
      text = const Color(0xff0066FF);
      break;
    default:
      bg = const Color(0xffF0F0F0);
      text = const Color(0xff666666);
  }

  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(16),
    ),
    child: Text(
      status.isNotEmpty ? status : 'Pending',
      style: GoogleFonts.poppins(
        fontSize: 12,
        color: text,
        fontWeight: wt600,
      ),
    ),
  );
}

// =============================================================================
// 7. TICKET PAGINATION BAR
// =============================================================================
class TicketPaginationBar extends StatelessWidget {
  final AdminProvider? adminCtrl;
  final double? width;

  const TicketPaginationBar({
    this.adminCtrl,
    this.width,
    super.key,
  });

  void _showRowsPerPageMenu(
      BuildContext context, TapDownDetails details, AdminProvider provider) {
    final RenderBox overlay =
    Overlay.of(context).context.findRenderObject() as RenderBox;
    final position = RelativeRect.fromRect(
      Rect.fromLTWH(
          details.globalPosition.dx, details.globalPosition.dy - 160, 0, 0),
      Offset.zero & overlay.size,
    );

    showMenu<int>(
      context: context,
      position: position,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      color: Colors.white,
      elevation: 4,
      items: [20, 50, 100, 200].map((int value) {
        final isSelected = provider.ticketPageSize == value;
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
    ).then((int? newValue) {
      if (newValue != null && newValue != provider.ticketPageSize) {
        provider.ticketPageSize = newValue;
        provider.fetchInitialTickets(
          toDate: provider.toDate,
          fromDate: provider.fromDate,
          regionQuery: provider.selectedRegionForDSR,
          routeQuery: provider.selectedRouteNoForReport.isNotEmpty &&
              provider.selectedRouteNoForReport != 'Route' &&
              provider.selectedRouteNoForReport != 'All'
              ? provider.selectedRouteNoForReport
              : provider.routeNumberController.text,
          locationQuery: null,
          staffQuery: provider.selectedStaffForPhoneOrder,
          queryText: provider.searchTicketController.text,
          statusQuery: provider.selectedTicketStatus == "ALL" || provider.selectedTicketStatus.isEmpty
              ? null
              : provider.selectedTicketStatus,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, provider, child) {
        final totalItems = provider.ticketDocCount;
        final rowsPerPage = provider.ticketPageSize;
        final totalPages =
        totalItems > 0 ? (totalItems / rowsPerPage).ceil() : 1;
        final currentPg =
        (provider.ticketCurrentPageIndex + 1).clamp(1, totalPages);

        return ReportPaginationWidget(
          currentPage: currentPg,
          totalPages: totalPages,
          rowsPerPage: rowsPerPage,
          onPageChanged: (page) {
            provider.fetchTicketsAtPage(page - 1);
          },
          onRowsPerPageTap: (details) {
            _showRowsPerPageMenu(context, details, provider);
          },
        );
      },
    );
  }
}

// =============================================================================
// 8. FULL RAISE TICKET DETAILS PAGE VIEW (Following Location Shifted / Return Product style)
// =============================================================================
class RaiseTicketDetailsPageView extends StatelessWidget {
  final RaiseTicketModelAdmin ticket;
  final VoidCallback onBack;

  const RaiseTicketDetailsPageView({
    required this.ticket,
    required this.onBack,
    super.key,
  });

  String _formatDeliveryDays(dynamic days) {
    if (days == null) return '-';
    if (days is List) return days.isEmpty ? '-' : days.join(', ');
    if (days is String) return days.isEmpty ? '-' : days;
    return days.toString();
  }

  DateTime _toUaeTime(DateTime dt) => dt.toUtc().add(const Duration(hours: 4));

  String _formatUaeDateTime(DateTime? dt, {String pattern = 'dd/MM/yyyy hh:mm a'}) {
    if (dt == null) return '-';
    return DateFormat(pattern).format(_toUaeTime(dt));
  }

  String _formatUaeDate(DateTime? dt) => _formatUaeDateTime(dt, pattern: 'dd/MM/yyyy');

  void _showImageViewer(BuildContext context, Uint8List imageBytes, String ticketId) {
    final double dialogWidth = MediaQuery.of(context).size.width * 0.75;
    final double dialogHeight = MediaQuery.of(context).size.height * 0.8;

    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.all(20),
          child: Container(
            width: dialogWidth < 500 ? 500 : dialogWidth,
            height: dialogHeight < 500 ? 500 : dialogHeight,
            constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * 0.9,
              maxHeight: MediaQuery.of(context).size.height * 0.9,
            ),
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.5),
                  blurRadius: 15,
                  spreadRadius: 3,
                ),
              ],
            ),
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Center(
                    child: InteractiveViewer(
                      panEnabled: true,
                      boundaryMargin: const EdgeInsets.all(20),
                      minScale: 0.8,
                      maxScale: 4.0,
                      child: SizedBox(
                        width: double.infinity,
                        height: double.infinity,
                        child: Image.memory(
                          imageBytes,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) {
                            return Center(
                              child: Text(
                                'Failed to load image',
                                style: GoogleFonts.poppins(color: Colors.white, fontSize: 16),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 15,
                  right: 15,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.6),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.close, color: Colors.white, size: 24),
                      onPressed: () => Navigator.of(context).pop(),
                      tooltip: 'Close',
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDetailItem(
    String label,
    String value, {
    Color? valueColor,
    bool showCopy = false,
    String? copyMessage,
    BuildContext? context,
  }) {
    final displayValue = value.isNotEmpty ? value : '-';
    final canCopy = showCopy && canCopyTaskValue(displayValue);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: grey5454,
          ),
        ),
        const SizedBox(height: 4),
        if (canCopy)
          Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Flexible(
                child: Text(
                  displayValue,
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: valueColor ?? black1111,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 6),
              buildTaskCopyIcon(
                context: context,
                textToCopy: displayValue,
                copyMessage: copyMessage ?? '$label copied',
                iconSize: 15,
              ),
            ],
          )
        else
          Text(
            displayValue,
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: valueColor ?? black1111,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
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
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        source.isNotEmpty ? source : 'Raise Ticket',
        style: GoogleFonts.poppins(
          fontSize: 12,
          color: text,
          fontWeight: wt600,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ticketNum = ticket.orderNumber.isNotEmpty ? ticket.orderNumber : ticket.ticketId;

    return Container(
      color: const Color(0xFFF7F8FA),
      child: Column(
        children: [
          // ── TOP BACK NAVIGATION BAR ─────
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(bottom: BorderSide(color: whiteEBEB, width: 1)),
            ),
            child: Row(
              children: [
                InkWell(
                  onTap: onBack,
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: grey9B9B.withOpacity(0.5)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.arrow_back, size: 18, color: black1111),
                        const SizedBox(width: 8),
                        Text(
                          'Back to Raise Tickets',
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


              ],
            ),
          ),

          // ── SCROLLABLE BODY (MATCHES LOCATION SHIFTED & RETURN PRODUCT DESIGN) ─────
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: whiteEBEB),
                ),
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    //TICKET & COMPLAINT DETAILS (5-COLUMN GRID)
                    _buildTicketDetailsSection(context),

                    //CANCELLED DETAILS (IF APPLICABLE)
                    if (ticket.ticketStatus.toLowerCase() == 'cancelled' ||
                        ticket.cancelReason.isNotEmpty ||
                        ticket.cancelledByName.isNotEmpty) ...[
                      const Divider(color: Color(0xFFEBEBEB), height: 32),
                      _buildCancelledDetailsSection(context),
                    ],
                    //RESCHEDULED DETAILS (IF APPLICABLE)
                    if (ticket.ticketStatus.toLowerCase() == 'rescheduled' ||
                        ticket.rescheduledRemark.isNotEmpty ||
                        ticket.rescheduledByName.isNotEmpty ||
                        ticket.rescheduledDate != null) ...[
                      const Divider(color: Color(0xFFEBEBEB), height: 32),
                      _buildRescheduledDetailsSection(context),
                    ],

                    //COMPLAINT IMAGE PROOF SECTION (IF PRESENT)
                    if (ticket.complaintImageBytes != null ||
                        (ticket.complaintImageUrl.isNotEmpty && ticket.complaintImageUrl != '-')) ...[
                      const Divider(color: Color(0xFFEBEBEB), height: 32),
                      _buildComplaintImageSection(context),

                    ],
                    const Divider(color: Color(0xFFEBEBEB), height: 32),
                    //CUSTOMER DETAILS 
                    _buildCustomerDetailsSection(context),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ───────────────────────────────────────────────────────────────────────────
  // 1. CUSTOMER DETAILS SECTION (5-COLUMN GRID)
  // ───────────────────────────────────────────────────────────────────────────
  Widget _buildCustomerDetailsSection(BuildContext context) {
    final region = ticket.region.isNotEmpty ? ticket.region : '-';
    final route = ticket.route.isNotEmpty ? ticket.route : '-';
    final location = ticket.customerLocation.isNotEmpty ? ticket.customerLocation : '-';
    final customerType = ticket.customerCategory.isNotEmpty ? ticket.customerCategory : '-';
    final customerName = ticket.customerName.isNotEmpty ? ticket.customerName : '-';

    final mobileNumber = ticket.customerPhone.isNotEmpty
        ? ticket.customerPhone
        : (ticket.customerPhoneNumbers.isNotEmpty ? ticket.customerPhoneNumbers : '-');
    final whatsappNumber = ticket.customerWhatsapp.isNotEmpty ? ticket.customerWhatsapp : '-';
    final serviceDay = _formatDeliveryDays(ticket.deliveryDay);
    final dsrBottles = ticket.dsr > 0 ? ticket.dsr.toString() : '-';
    final buildingName = ticket.buildingName.isNotEmpty ? ticket.buildingName : '-';

    final buildingNumber = ticket.buildingNumber.isNotEmpty ? ticket.buildingNumber : '-';
    final floorNumber = ticket.floor.isNotEmpty ? ticket.floor : '-';
    final roomNumber = ticket.roomNumber.isNotEmpty ? ticket.roomNumber : '-';
    final buildingLocation = location;
    final streetName = ticket.customerStreet.isNotEmpty
        ? ticket.customerStreet
        : (ticket.landMark.isNotEmpty ? ticket.landMark : '-');

    final email = ticket.customerEmail.isNotEmpty ? ticket.customerEmail : '-';
    final dndStatus = ticket.dndStatus.isNotEmpty ? ticket.dndStatus : 'No';
    final customerId = ticket.displayCustomerCodeOrId;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Customer Details',
          style: GoogleFonts.poppins(
            color: black1111,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 16),
        // Row 1: Region, Route, Location, Customer Type, Customer Name
        Row(
          children: [
            Expanded(child: _buildDetailItem('Region', region)),
            Expanded(child: _buildDetailItem('Route', route)),
            Expanded(child: _buildDetailItem('Location', location)),
            Expanded(child: _buildDetailItem('Customer Type', customerType)),
            Expanded(child: _buildDetailItem('Customer Name', customerName)),
          ],
        ),
        const SizedBox(height: 16),
        // Row 2: Mobile Number, Whatsapp Number, Service Day, DSR Bottles, Building Name
        Row(
          children: [
            Expanded(
              child: _buildDetailItem(
                'Mobile Number',
                mobileNumber,
                showCopy: true,
                copyMessage: 'Phone Number copied',
                context: context,
              ),
            ),
            Expanded(child: _buildDetailItem('Whatsapp Number', whatsappNumber)),
            Expanded(child: _buildDetailItem('Service Day', serviceDay)),
            Expanded(child: _buildDetailItem('DSR Bottles', dsrBottles)),
            Expanded(child: _buildDetailItem('Building Name', buildingName)),
          ],
        ),
        const SizedBox(height: 16),
        // Row 3: Building Number, Floor Number, Room Number, Building Location, Street Name
        Row(
          children: [
            Expanded(child: _buildDetailItem('Building Number', buildingNumber)),
            Expanded(child: _buildDetailItem('Floor Number', floorNumber)),
            Expanded(child: _buildDetailItem('Room Number', roomNumber)),
            Expanded(child: _buildDetailItem('Building Location', buildingLocation)),
            Expanded(child: _buildDetailItem('Street Name', streetName)),
          ],
        ),
        const SizedBox(height: 16),
        // Row 4: Email, DND Status, Customer ID, empty x 2
        Row(
          children: [
            Expanded(child: _buildDetailItem('Email', email)),
            Expanded(child: _buildDetailItem('DND Status', dndStatus)),
            Expanded(
              child: _buildDetailItem(
                'Customer ID',
                customerId,
                showCopy: true,
                copyMessage: 'Customer Code copied',
                context: context,
              ),
            ),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
          ],
        ),
      ],
    );
  }

  // ───────────────────────────────────────────────────────────────────────────
  // 2. TICKET & COMPLAINT DETAILS SECTION (5-COLUMN GRID)
  // ───────────────────────────────────────────────────────────────────────────
  Widget _buildTicketDetailsSection(BuildContext context) {
    final ticketStatus = ticket.ticketStatus.isNotEmpty ? ticket.ticketStatus : 'PENDING';
    final complaintCategory = ticket.mainIssue.isNotEmpty ? ticket.mainIssue : '-';
    final qualityType = ticket.subIssue.isNotEmpty ? ticket.subIssue : '-';
    final waterQualityIssue = ticket.subDetailIssue.isNotEmpty ? ticket.subDetailIssue : '-';
    final assignedTo = ticket.assignedStaffName.isNotEmpty
        ? ticket.assignedStaffName.join(', ')
        : (ticket.assignedTo.isNotEmpty ? ticket.assignedTo : '-');

    const bookingAgent = '-';
    final bookingDateTime = _formatUaeDateTime(ticket.dateTime);
    final rescheduledDate = _formatUaeDate(ticket.rescheduledDate);
    final effectiveDate = _formatUaeDate(ticket.deliveryDate);
    final addedBy = ticket.addedBy.isNotEmpty
        ? ticket.addedBy
        : (ticket.orderByName.isNotEmpty ? ticket.orderByName : '-');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Ticket Details',
          style: GoogleFonts.poppins(
            color: black1111,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: _buildDetailItem('Ticket Status', ticketStatus)),
            Expanded(child: _buildDetailItem('Complaint Category', complaintCategory)),
            Expanded(child: _buildDetailItem('Quality Type', qualityType)),
            Expanded(child: _buildDetailItem('Water Quality Issue', waterQualityIssue)),
            Expanded(child: _buildDetailItem('Assigned To', assignedTo)),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: _buildDetailItem('Booking Agent', bookingAgent)),
            Expanded(child: _buildDetailItem('Booking Date & Time', bookingDateTime)),
            Expanded(child: _buildDetailItem('Rescheduled Date', rescheduledDate)),
            Expanded(child: _buildDetailItem('Effective Date', effectiveDate)),
            Expanded(child: _buildDetailItem('Added By', addedBy)),
          ],
        ),
      ],
    );
  }

  // ───────────────────────────────────────────────────────────────────────────
  // 3. CANCELLED DETAILS SECTION (5-COLUMN GRID)
  // ───────────────────────────────────────────────────────────────────────────
  Widget _buildCancelledDetailsSection(BuildContext context) {
    final cancelReason = ticket.cancelReason.isNotEmpty ? ticket.cancelReason : '-';
    final cancelType = ticket.cancelType.isNotEmpty ? ticket.cancelType : '-';
    final cancelledBy = ticket.cancelledByName.isNotEmpty ? ticket.cancelledByName : '-';
    final cancelledDesig = ticket.cancelledByDesignation.isNotEmpty ? ticket.cancelledByDesignation : '-';
    final cancelledDate = _formatUaeDateTime(ticket.cancelledDate);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Cancellation Details',
          style: GoogleFonts.poppins(
            color: const Color(0xffFF3B30),
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: _buildDetailItem('Cancel Reason', cancelReason, valueColor: const Color(0xffFF3B30))),
            Expanded(child: _buildDetailItem('Cancel Type', cancelType)),
            Expanded(child: _buildDetailItem('Cancelled By', cancelledBy)),
            Expanded(child: _buildDetailItem('Designation', cancelledDesig)),
            Expanded(child: _buildDetailItem('Cancelled Date', cancelledDate)),
          ],
        ),
      ],
    );
  }

  // ───────────────────────────────────────────────────────────────────────────
  // 4. RESCHEDULED DETAILS SECTION (5-COLUMN GRID)
  // ───────────────────────────────────────────────────────────────────────────
  Widget _buildRescheduledDetailsSection(BuildContext context) {
    final rescheduleRemark = ticket.rescheduledRemark.isNotEmpty ? ticket.rescheduledRemark : '-';
    final rescheduledBy = ticket.rescheduledByName.isNotEmpty ? ticket.rescheduledByName : '-';
    final rescheduledDesig = ticket.rescheduledByDesignation.isNotEmpty ? ticket.rescheduledByDesignation : '-';
    final newRescheduleDate = _formatUaeDate(ticket.rescheduledDate);
    final rescheduleActionDate = _formatUaeDateTime(ticket.rescheduledActionDate);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Rescheduled Details',
          style: GoogleFonts.poppins(
            color: const Color(0xff1B53B0),
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: _buildDetailItem('Rescheduled Remark', rescheduleRemark)),
            Expanded(child: _buildDetailItem('New Rescheduled Date', newRescheduleDate, valueColor: blue3F9D)),
            Expanded(child: _buildDetailItem('Rescheduled By', rescheduledBy)),
            Expanded(child: _buildDetailItem('Designation', rescheduledDesig)),
            Expanded(child: _buildDetailItem('Action Date', rescheduleActionDate)),
          ],
        ),
      ],
    );
  }

  // ───────────────────────────────────────────────────────────────────────────
  // 5. COMPLAINT IMAGE PROOF SECTION
  // ───────────────────────────────────────────────────────────────────────────
  Widget _buildComplaintImageSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Complaint Image / Uploaded Proof',
          style: GoogleFonts.poppins(
            color: black1111,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 16),
        if (ticket.complaintImageBytes != null)
          InkWell(
            onTap: () => _showImageViewer(
              context,
              ticket.complaintImageBytes!,
              ticket.ticketId,
            ),
            child: Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: whiteEBEB),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.memory(
                      ticket.complaintImageBytes!,
                      fit: BoxFit.cover,
                    ),
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Container(
                        color: Colors.black54,
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        alignment: Alignment.center,
                        child: Text(
                          'Click to View',
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: wt500,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
        else if (ticket.complaintImageUrl.isNotEmpty && ticket.complaintImageUrl != '-')
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: blueF3FF,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: blue3F9D.withOpacity(0.3)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.image_outlined, size: 18, color: blue3F9D),
                const SizedBox(width: 8),
                Text(
                  'Proof Image Attached (URL)',
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    fontWeight: wt500,
                    color: blue3F9D,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
