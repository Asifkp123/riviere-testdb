import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../controllers/admin_controllers.dart';
import '../../models/raiseTicketModel.dart';
import '../../widgets/admin_filter_widget.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_filter_widgets.dart';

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
                    locationQuery: provider.selectedLocationForPhoneOrder,
                    staffQuery: provider.selectedStaffForPhoneOrder,
                    queryText: provider.searchTicketController.text,
                    statusQuery: i == 0 ? 'ALL' : status,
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
            value: provider.selectedTicketStatus.isEmpty
                ? 'ALL'
                : provider.selectedTicketStatus,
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
                provider.setTicketStatus(value == 'ALL' ? '' : value);

                provider.fetchInitialTickets(
                  toDate: provider.toDate,
                  fromDate: provider.fromDate,
                  regionQuery: provider.selectedRegionForDSR,
                  routeQuery: provider.selectedRouteNoForReport.isNotEmpty &&
                          provider.selectedRouteNoForReport != 'Route' &&
                          provider.selectedRouteNoForReport != 'All'
                      ? provider.selectedRouteNoForReport
                      : provider.routeNumberController.text,
                  locationQuery: provider.selectedLocationForPhoneOrder,
                  staffQuery: provider.selectedStaffForPhoneOrder,
                  queryText: provider.searchTicketController.text,
                  statusQuery: provider.selectedTicketStatusIndex == 0
                      ? (provider.selectedTicketStatus == 'ALL'
                          ? null
                          : provider.selectedTicketStatus)
                      : provider.selectedTicketStatus,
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
// 3. RAISE TICKET FILTER BUTTON (Uses AdminFilterWidget)
// =============================================================================
class RaiseTicketFilterButton extends StatelessWidget {
  final AdminProvider adminCtrl;

  const RaiseTicketFilterButton({required this.adminCtrl, super.key});

  Future<void> _openFilterDialog(BuildContext context) async {
    final prov = adminCtrl;

    if (prov.allRegionsList.isEmpty &&
        prov.regionModelList.isEmpty &&
        prov.regionsList.isEmpty) {
      prov.fetchAllRegions();
    }
    if (prov.routeDetailsList.isEmpty) {
      prov.getRouteDetails();
    }
    if (prov.allLocationNamesForPhoneOrders.isEmpty) {
      prov.getLocations();
    }
    if (prov.phoneOrderStaffList.isEmpty) {
      prov.fetchStaffForPhoneOrderFilter(regionId: null);
    }

    String? currentStaffName;
    if (prov.selectedStaffForPhoneOrder != null &&
        prov.selectedStaffForPhoneOrder!.isNotEmpty) {
      try {
        final staff = prov.phoneOrderStaffList.firstWhere(
          (s) => s.staffId == prov.selectedStaffForPhoneOrder,
        );
        currentStaffName = staff.staffName;
      } catch (_) {
        currentStaffName = null;
      }
    }

    final initialFilter = AdminFilterModel(
      dateRange: (prov.fromDate != null && prov.toDate != null)
          ? DateTimeRange(start: prov.fromDate!, end: prov.toDate!)
          : null,
      region: (prov.selectedRegionForDSR.isNotEmpty &&
              prov.selectedRegionForDSR != 'All')
          ? prov.selectedRegionForDSR
          : null,
      route: (prov.selectedRouteNoForReport.isNotEmpty &&
              prov.selectedRouteNoForReport != 'Route' &&
              prov.selectedRouteNoForReport != 'All')
          ? prov.selectedRouteNoForReport
          : null,
      location: (prov.selectedLocationForPhoneOrder.isNotEmpty &&
              prov.selectedLocationForPhoneOrder != 'All')
          ? prov.selectedLocationForPhoneOrder
          : null,
      staff: currentStaffName,
      status: (prov.selectedTicketStatus.isNotEmpty &&
              prov.selectedTicketStatus != 'All' &&
              prov.selectedTicketStatus != 'ALL')
          ? prov.selectedTicketStatus
          : null,
    );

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
              showLocation: true,
              showRoute: true,
              showStaff: true,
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
                currentProv.setSelectedRegionForDSR('All');
                currentProv.setSelectedRegionNameForDSR('All');
                currentProv.setSelectedStaffForPhoneOrder(null);
                currentProv.setSelectedLocationForPhoneOrder('');
                currentProv.setSelectedRouteForCustomerReport('');
                currentProv.routeNumberController.clear();
                currentProv.setTicketStatus('');
                currentProv.setSelectedTicketStatusIndex(0, 'All');
                currentProv.fromDate = null;
                currentProv.toDate = null;
              },
            );
          },
        );
      },
    );

    if (result == null) return;

    if (result.dateRange != null) {
      prov.fromDate = result.dateRange!.start;
      prov.toDate = result.dateRange!.end;
    } else {
      prov.fromDate = null;
      prov.toDate = null;
    }

    if (result.region != null &&
        result.region!.isNotEmpty &&
        result.region != 'All') {
      String? regionId;
      try {
        final regionObj = prov.allRegionsList.firstWhere(
          (r) => r.regionName == result.region,
        );
        regionId = regionObj.regionID;
      } catch (_) {
        try {
          final regionObj = prov.regionModelList.firstWhere(
            (r) => r.regionName == result.region,
          );
          regionId = regionObj.regionId;
        } catch (_) {
          try {
            final regionObj = prov.regionsList.firstWhere(
              (r) => r.regionName == result.region,
            );
            regionId = regionObj.regionId;
          } catch (_) {
            regionId = null;
          }
        }
      }

      if (regionId != null && result.region != null && result.region != 'All') {
        prov.setSelectedRegionForDSR(regionId);
        prov.setSelectedRegionNameForDSR(result.region!);
      } else {
        prov.setSelectedRegionForDSR('All');
        prov.setSelectedRegionNameForDSR('All');
      }
    } else {
      prov.setSelectedRegionForDSR('All');
      prov.setSelectedRegionNameForDSR('All');
    }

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

    prov.setSelectedLocationForPhoneOrder(result.location ?? '');

    if (result.staff != null &&
        result.staff!.isNotEmpty &&
        result.staff != 'All' &&
        result.staff != 'No staff found') {
      try {
        final selectedStaffObj = prov.phoneOrderStaffList.firstWhere(
          (s) => s.staffName == result.staff,
        );
        prov.setSelectedStaffForPhoneOrder(selectedStaffObj.staffId);
      } catch (_) {
        prov.setSelectedStaffForPhoneOrder(null);
      }
    } else {
      prov.setSelectedStaffForPhoneOrder(null);
    }

    if (result.status != null &&
        result.status!.isNotEmpty &&
        result.status != 'All' &&
        result.status != 'ALL') {
      prov.setTicketStatus(result.status!);
    } else {
      prov.setTicketStatus('');
    }

    prov.fetchInitialTickets(
      toDate: prov.toDate,
      fromDate: prov.fromDate,
      regionQuery: prov.selectedRegionForDSR,
      routeQuery: prov.selectedRouteNoForReport.isNotEmpty &&
              prov.selectedRouteNoForReport != 'Route' &&
              prov.selectedRouteNoForReport != 'All'
          ? prov.selectedRouteNoForReport
          : prov.routeNumberController.text,
      locationQuery: prov.selectedLocationForPhoneOrder,
      staffQuery: prov.selectedStaffForPhoneOrder,
      queryText: prov.searchTicketController.text,
      statusQuery: prov.selectedTicketStatusIndex == 0
          ? (prov.selectedTicketStatus == "ALL" ? null : prov.selectedTicketStatus)
          : prov.selectedTicketStatus,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ReportFilterButton(onTap: () => _openFilterDialog(context));
  }
}

// =============================================================================
// 4. APPLIED FILTERS CHIPS WIDGET
// =============================================================================
class TicketAppliedFiltersWidget extends StatelessWidget {
  final AdminProvider adminCtrl;

  const TicketAppliedFiltersWidget({required this.adminCtrl, super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, prov, _) {
        final List<Widget> chips = [];

        if (prov.fromDate != null && prov.toDate != null) {
          final fromStr = DateFormat('dd/MM/yyyy').format(prov.fromDate!);
          final toStr = DateFormat('dd/MM/yyyy').format(prov.toDate!);
          chips.add(_buildFilterChip(
            label: 'Date: $fromStr - $toStr',
            onRemove: () {
              prov.fromDate = null;
              prov.toDate = null;
              _refetch(prov);
            },
          ));
        }

        if (prov.selectedRegionForDSR.isNotEmpty &&
            prov.selectedRegionForDSR != 'All') {
          final regionName = prov.selectedRegionNameForDSR.isNotEmpty
              ? prov.selectedRegionNameForDSR
              : prov.selectedRegionForDSR;
          chips.add(_buildFilterChip(
            label: 'Region: $regionName',
            onRemove: () {
              prov.selectedRegionForDSR = 'All';
              prov.selectedRegionNameForDSR = 'All';
              _refetch(prov);
            },
          ));
        }

        if (prov.selectedRouteNoForReport.isNotEmpty &&
            prov.selectedRouteNoForReport != 'Route' &&
            prov.selectedRouteNoForReport != 'All') {
          chips.add(_buildFilterChip(
            label: 'Route: ${prov.selectedRouteNoForReport}',
            onRemove: () {
              prov.setSelectedRouteForCustomerReport('');
              prov.routeNumberController.clear();
              _refetch(prov);
            },
          ));
        }

        if (prov.selectedLocationForPhoneOrder.isNotEmpty &&
            prov.selectedLocationForPhoneOrder != 'All') {
          chips.add(_buildFilterChip(
            label: 'Location: ${prov.selectedLocationForPhoneOrder}',
            onRemove: () {
              prov.setSelectedLocationForPhoneOrder('');
              _refetch(prov);
            },
          ));
        }

        if (prov.selectedStaffForPhoneOrder != null &&
            prov.selectedStaffForPhoneOrder!.isNotEmpty &&
            prov.selectedStaffForPhoneOrder != 'All') {
          String staffDisplayName = prov.selectedStaffForPhoneOrder!;
          try {
            final staffObj = prov.phoneOrderStaffList.firstWhere(
              (s) => s.staffId == prov.selectedStaffForPhoneOrder,
            );
            staffDisplayName = staffObj.staffName;
          } catch (_) {}
          chips.add(_buildFilterChip(
            label: 'Staff: $staffDisplayName',
            onRemove: () {
              prov.setSelectedStaffForPhoneOrder(null);
              _refetch(prov);
            },
          ));
        }

        if (prov.selectedTicketStatus.isNotEmpty &&
            prov.selectedTicketStatus != 'All' &&
            prov.selectedTicketStatus != 'ALL') {
          chips.add(_buildFilterChip(
            label: 'Status: ${prov.selectedTicketStatus}',
            onRemove: () {
              prov.setTicketStatus('');
              prov.setSelectedTicketStatusIndex(0, 'All');
              _refetch(prov);
            },
          ));
        }

        if (prov.searchTicketController.text.trim().isNotEmpty) {
          chips.add(_buildFilterChip(
            label: 'Search: "${prov.searchTicketController.text.trim()}"',
            onRemove: () {
              prov.searchTicketController.clear();
              _refetch(prov);
            },
          ));
        }

        if (chips.isEmpty) return const SizedBox.shrink();

        return Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              ...chips,
              InkWell(
                onTap: () {
                  prov.fromDate = null;
                  prov.toDate = null;
                  prov.selectedRegionForDSR = 'All';
                  prov.selectedRegionNameForDSR = 'All';
                  prov.setSelectedRouteForCustomerReport('');
                  prov.routeNumberController.clear();
                  prov.setSelectedLocationForPhoneOrder('');
                  prov.setSelectedStaffForPhoneOrder(null);
                  prov.setTicketStatus('');
                  prov.setSelectedTicketStatusIndex(0, 'All');
                  prov.searchTicketController.clear();
                  _refetch(prov);
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.red.withOpacity(0.3)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.clear_all,
                          size: 14, color: Colors.red),
                      const SizedBox(width: 4),
                      Text(
                        'Clear All',
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: Colors.red,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _refetch(AdminProvider prov) {
    prov.fetchInitialTickets(
      toDate: prov.toDate,
      fromDate: prov.fromDate,
      regionQuery: prov.selectedRegionForDSR,
      routeQuery: prov.selectedRouteNoForReport.isNotEmpty &&
              prov.selectedRouteNoForReport != 'Route' &&
              prov.selectedRouteNoForReport != 'All'
          ? prov.selectedRouteNoForReport
          : prov.routeNumberController.text,
      locationQuery: prov.selectedLocationForPhoneOrder,
      staffQuery: prov.selectedStaffForPhoneOrder,
      queryText: prov.searchTicketController.text,
      statusQuery: prov.selectedTicketStatusIndex == 0
          ? (prov.selectedTicketStatus == "ALL" ? null : prov.selectedTicketStatus)
          : prov.selectedTicketStatus,
    );
  }

  Widget _buildFilterChip({
    required String label,
    required VoidCallback onRemove,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: blueF3FF,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: blue3F9D.withOpacity(0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: blue3F9D,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(width: 4),
          InkWell(
            onTap: onRemove,
            child: const Icon(Icons.close, size: 14, color: blue3F9D),
          ),
        ],
      ),
    );
  }
}

// =============================================================================
// 5. TABLE HEADER
// =============================================================================
Widget buildTicketTableHeader() {
  final headers = [
    {'icon': 'assets/web/icons/personWithCircle.png', 'text': 'Customer'},
    {'icon': 'assets/icons/buildingblackicon.png', 'text': 'Building'},
    {'icon': 'assets/icons/call.png', 'text': 'Phone'},
    {'icon': 'assets/images/location.png', 'text': 'Region'},
    {'icon': 'assets/icons/routeIcon.png', 'text': 'Route'},
    {'icon': 'assets/web/icons/customer id.png', 'text': 'Code / ID'},
    {'icon': 'assets/web/icons/personWithCircle.png', 'text': 'Main Issue'},
    {'icon': 'assets/icons/floor.png', 'text': 'Floor / Room'},
    {'icon': 'assets/web/icons/mage_building-b.png', 'text': 'Added By'},
    {'icon': 'assets/web/icons/price.png', 'text': 'Status'},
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
                  padding: const EdgeInsets.only(right: 12),
                  child: Row(
                    children: [
                      Image.asset(header['icon']!, width: 22),
                      const SizedBox(width: 5),
                      Text(
                        header['text']!,
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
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
// 6. TICKETS LIST VIEW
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
          return const Center(
            child: Text(
              "No raise tickets found",
              style: TextStyle(
                fontSize: 16,
                color: grey5454,
                fontWeight: FontWeight.w500,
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
// 7. TICKET CARD WIDGET — Displays ONLY Main Data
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
            // ── LEFT COLUMN (Main Customer & Complaint Data) ─────
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Badges: Category & Creator Source
                  Row(
                    children: [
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

                  // Customer Name + Code/ID Fallback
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
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: greyF3F3,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          '${ticket.customerCodeOrIdLabel}: ${ticket.displayCustomerCodeOrId}',
                          style: GoogleFonts.poppins(
                            fontSize: 11,
                            color: grey5454,
                            fontWeight: wt500,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Building, Region, Route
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

                  // Main Issue & Sub Issue
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: const Color(0xffFFF3E0),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                              color: const Color(0xffFF9800).withOpacity(0.4)),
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

                  // Added By / Creator & Created Date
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
                        DateFormat('dd/MM/yyyy hh:mm a').format(ticket.dateTime),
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

                  // Snippets: Cancel Reason / Rescheduled / Rejection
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

            // ── RIGHT COLUMN (Status Badge & View Details Action) ─────
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _buildTicketStatusBadge(ticket.ticketStatus),
                const SizedBox(height: 12),
                if (ticket.customerPhone.isNotEmpty)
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
                    ],
                  ),
                const SizedBox(height: 16),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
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
// 8. TICKET PAGINATION BAR
// =============================================================================
class TicketPaginationBar extends StatelessWidget {
  final AdminProvider adminCtrl;
  final double width;

  const TicketPaginationBar({
    required this.adminCtrl,
    required this.width,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final currentIdx = adminCtrl.ticketCurrentPageIndex;
    final totalPages =
        (adminCtrl.ticketDocCount / adminCtrl.ticketPageSize).ceil();

    if (totalPages <= 1) return const SizedBox.shrink();

    final pages = _visiblePages(currentIdx + 1, totalPages);

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _pageBtn(
            icon: Icons.chevron_left,
            enabled: currentIdx > 0,
            onTap: () => adminCtrl.fetchTicketsAtPage(currentIdx - 1),
          ),
          ...pages.map((p) => _pageBtn(
                text: '$p',
                selected: p == currentIdx + 1,
                onTap: () => adminCtrl.fetchTicketsAtPage(p - 1),
              )),
          _pageBtn(
            icon: Icons.chevron_right,
            enabled: currentIdx < totalPages - 1,
            onTap: () => adminCtrl.fetchTicketsAtPage(currentIdx + 1),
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

// =============================================================================
// 9. FULL RAISE TICKET DETAILS PAGE VIEW (No Dialog — Full Page with Back Navigation)
// =============================================================================
class RaiseTicketDetailsPageView extends StatelessWidget {
  final RaiseTicketModelAdmin ticket;
  final VoidCallback onBack;

  const RaiseTicketDetailsPageView({
    required this.ticket,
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
                const SizedBox(width: 16),
                Text(
                  'Ticket #${ticket.orderNumber.isNotEmpty ? ticket.orderNumber : ticket.ticketId}',
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: black1111,
                  ),
                ),
                const Spacer(),
                _creatorSourceBadge(ticket.creatorSource),
                const SizedBox(width: 10),
                _buildTicketStatusBadge(ticket.ticketStatus),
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

                  // 3. COMPLAINT & TICKET DETAILS
                  _buildComplaintAndTicketDetailsCard(context),
                  const SizedBox(height: 16),

                  // 4. ADDED BY / CREATOR & ASSIGNMENT DETAILS
                  _buildCreatorAndAssignmentCard(context),
                  const SizedBox(height: 16),

                  // 5. DELIVERY / RESOLUTION & ACKNOWLEDGMENT DETAILS
                  _buildDeliveryAndAcknowledgmentCard(context),
                  const SizedBox(height: 16),

                  // 6. CANCELLED DETAILS (IF CANCELLED OR CANCEL DATA PRESENT)
                  if (ticket.ticketStatus.toLowerCase() == 'cancelled' ||
                      ticket.cancelReason.isNotEmpty ||
                      ticket.cancelledByName.isNotEmpty) ...[
                    _buildCancelledDetailsCard(context),
                    const SizedBox(height: 16),
                  ],

                  // 7. RESCHEDULED DETAILS (IF RESCHEDULED OR RESCHEDULE DATA PRESENT)
                  if (ticket.ticketStatus.toLowerCase() == 'rescheduled' ||
                      ticket.rescheduledRemark.isNotEmpty ||
                      ticket.rescheduledDate != null ||
                      ticket.rescheduledByName.isNotEmpty) ...[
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

  // ───────────────────────────────────────────────────────────────────────────
  // 1. SUMMARY HEADER CARD
  // ───────────────────────────────────────────────────────────────────────────
  Widget _buildSummaryHeaderCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: whiteEBEB),
        boxShadow: [
          BoxShadow(
            color: cl000000.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: blueF3FF,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.confirmation_number_outlined,
                size: 32, color: blue3F9D),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      ticket.customerName.isNotEmpty
                          ? ticket.customerName
                          : 'Customer Ticket',
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        fontWeight: wt600,
                        color: black1111,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: greyF3F3,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        '${ticket.customerCodeOrIdLabel}: ${ticket.displayCustomerCodeOrId}',
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: grey5454,
                          fontWeight: wt600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 20,
                  runSpacing: 6,
                  children: [
                    _headerMetaItem('Ticket ID:',
                        ticket.ticketId.isNotEmpty ? ticket.ticketId : '-'),
                    _headerMetaItem(
                        'Order #:',
                        ticket.orderNumber.isNotEmpty
                            ? ticket.orderNumber
                            : '-'),
                    _headerMetaItem(
                      'Created Date:',
                      DateFormat('dd/MM/yyyy hh:mm a').format(ticket.dateTime),
                    ),
                    _headerMetaItem(
                        'Channel:',
                        ticket.selectedChannel.isNotEmpty
                            ? ticket.selectedChannel
                            : '-'),
                    _headerMetaItem(
                      'Creator Source:',
                      ticket.creatorSource,
                      highlightColor: blue3F9D,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ───────────────────────────────────────────────────────────────────────────
  // 2. CUSTOMER DETAILS CARD
  // ───────────────────────────────────────────────────────────────────────────
  Widget _buildCustomerDetailsCard(BuildContext context) {
    return _cardWrapper(
      title: 'Customer Details',
      icon: Icons.person_outline,
      child: Column(
        children: [
          _detailRow('Customer Name', ticket.customerName),
          _detailRow(ticket.customerCodeOrIdLabel, ticket.displayCustomerCodeOrId),
          _detailRow('Mobile Number', ticket.customerPhone),
          if (ticket.customerPhoneNumbers.isNotEmpty &&
              ticket.customerPhoneNumbers != ticket.customerPhone)
            _detailRow('Alternate Phone', ticket.customerPhoneNumbers),
          if (ticket.customerWhatsapp.isNotEmpty)
            _detailRow('WhatsApp', ticket.customerWhatsapp),
          if (ticket.customerEmail.isNotEmpty)
            _detailRow('Email ID', ticket.customerEmail),
          _detailRow('Customer Category', ticket.customerCategory),
          if (ticket.customerStatus.isNotEmpty)
            _detailRow('Customer Status', ticket.customerStatus),
          if (ticket.dndStatus.isNotEmpty)
            _detailRow('DND Status', ticket.dndStatus),
          if (ticket.deliveryDay != null &&
              ticket.deliveryDay.toString().isNotEmpty)
            _detailRow('Delivery Day', ticket.deliveryDay.toString()),
          if (ticket.customerMessage.isNotEmpty)
            _detailRow('Customer Message', ticket.customerMessage,
                fullWidth: true),
          if (ticket.remarks.isNotEmpty)
            _detailRow('Remarks', ticket.remarks, fullWidth: true),
        ],
      ),
    );
  }

  // ───────────────────────────────────────────────────────────────────────────
  // 3. LOCATION & ADDRESS DETAILS CARD
  // ───────────────────────────────────────────────────────────────────────────
  Widget _buildLocationDetailsCard(BuildContext context) {
    return _cardWrapper(
      title: 'Location & Address',
      icon: Icons.location_on_outlined,
      child: Column(
        children: [
          _detailRow('Region', ticket.region),
          if (ticket.regionId.isNotEmpty)
            _detailRow('Region ID', ticket.regionId),
          _detailRow('Route Number', ticket.route),
          if (ticket.assignedRoute.isNotEmpty &&
              ticket.assignedRoute != ticket.route)
            _detailRow('Assigned Route', ticket.assignedRoute),
          _detailRow('Building Name', ticket.buildingName),
          if (ticket.buildingNumber.isNotEmpty)
            _detailRow('Building Number', ticket.buildingNumber),
          _detailRow('Floor Number', ticket.floor),
          _detailRow('Room Number', ticket.roomNumber),
          if (ticket.customerLocation.isNotEmpty)
            _detailRow('Location / Area', ticket.customerLocation),
          if (ticket.customerStreet.isNotEmpty)
            _detailRow('Street Name', ticket.customerStreet),
          if (ticket.customerMainRoad.isNotEmpty)
            _detailRow('Main Road', ticket.customerMainRoad),
          if (ticket.landMark.isNotEmpty)
            _detailRow('Landmark', ticket.landMark),
        ],
      ),
    );
  }

  // ───────────────────────────────────────────────────────────────────────────
  // 4. COMPLAINT & TICKET DETAILS CARD
  // ───────────────────────────────────────────────────────────────────────────
  Widget _buildComplaintAndTicketDetailsCard(BuildContext context) {
    return _cardWrapper(
      title: 'Complaint & Ticket Information',
      icon: Icons.report_problem_outlined,
      child: Column(
        children: [
          _detailRow('Main Issue', ticket.mainIssue),
          if (ticket.subIssue.isNotEmpty)
            _detailRow('Sub Issue', ticket.subIssue),
          if (ticket.subDetailIssue.isNotEmpty)
            _detailRow('Sub Detail Issue', ticket.subDetailIssue),
          _detailRow('Complaint Details', ticket.complaintBrief, fullWidth: true),
          if (ticket.replacementBottleCount > 0)
            _detailRow('Replacement Bottles',
                ticket.replacementBottleCount.toString()),
          if (ticket.selectedChannel.isNotEmpty)
            _detailRow('Channel', ticket.selectedChannel),
          _detailRow('Urgent Ticket', ticket.urgentOrder ? 'Yes (Urgent)' : 'No'),
          if (ticket.complaintImageUrl.isNotEmpty || ticket.complaintImageBytes != null) ...[
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerLeft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Attached Complaint Image:',
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: wt500,
                      color: grey5454,
                    ),
                  ),
                  const SizedBox(height: 8),
                  InkWell(
                    onTap: () {
                      _showImageDialog(context, ticket);
                    },
                    borderRadius: BorderRadius.circular(8),
                    child: Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: ticket.complaintImageBytes != null
                              ? Image.memory(
                                  ticket.complaintImageBytes!,
                                  height: 160,
                                  width: 240,
                                  fit: BoxFit.cover,
                                )
                              : Image.network(
                                  ticket.complaintImageUrl,
                                  height: 160,
                                  width: 240,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => Container(
                                    height: 100,
                                    width: 150,
                                    color: greyF3F3,
                                    alignment: Alignment.center,
                                    child: const Text('Image unavailable'),
                                  ),
                                ),
                        ),
                        Positioned(
                          right: 8,
                          bottom: 8,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.7),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.zoom_in,
                                    size: 14, color: Colors.white),
                                const SizedBox(width: 4),
                                Text(
                                  'View',
                                  style: GoogleFonts.poppins(
                                    fontSize: 11,
                                    color: Colors.white,
                                    fontWeight: wt500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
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

  // ───────────────────────────────────────────────────────────────────────────
  // 5. ADDED BY / CREATOR & ASSIGNMENT DETAILS CARD
  // ───────────────────────────────────────────────────────────────────────────
  Widget _buildCreatorAndAssignmentCard(BuildContext context) {
    return _cardWrapper(
      title: 'Added By / Creator & Assignment Details',
      icon: Icons.badge_outlined,
      child: Column(
        children: [
          _detailRow('Source Channel', ticket.creatorSource),
          _detailRow(
              'Creator Name',
              ticket.orderByName.isNotEmpty
                  ? ticket.orderByName
                  : (ticket.addedBy.isNotEmpty ? ticket.addedBy : '-')),
          if (ticket.orderByDesignation.isNotEmpty ||
              ticket.addedAdminType.isNotEmpty)
            _detailRow(
                'Creator Role / Designation',
                ticket.orderByDesignation.isNotEmpty
                    ? ticket.orderByDesignation
                    : ticket.addedAdminType),
          if (ticket.orderById.isNotEmpty)
            _detailRow('Creator ID', ticket.orderById),
          if (ticket.orderByPhone.isNotEmpty)
            _detailRow('Creator Phone', ticket.orderByPhone),
          _detailRow('Created Date & Time',
              DateFormat('dd/MM/yyyy hh:mm a').format(ticket.dateTime)),
          const Divider(height: 24),
          _detailRow('Assigned To (Role)', ticket.assignedTo),
          if (ticket.assignedStaffName.isNotEmpty)
            _detailRow('Assigned Staff', ticket.assignedStaffName.join(', ')),
          if (ticket.assignedStaffId.isNotEmpty)
            _detailRow('Assigned Staff ID', ticket.assignedStaffId.join(', ')),
          if (ticket.assignedExecutiveStaffName.isNotEmpty)
            _detailRow('Assigned Executive Staff',
                ticket.assignedExecutiveStaffName.join(', ')),
          if (ticket.assignedExecutiveStaffId.isNotEmpty)
            _detailRow('Assigned Executive ID',
                ticket.assignedExecutiveStaffId.join(', ')),
        ],
      ),
    );
  }

  // ───────────────────────────────────────────────────────────────────────────
  // 6. DELIVERY / RESOLUTION & ACKNOWLEDGMENT DETAILS CARD
  // ───────────────────────────────────────────────────────────────────────────
  Widget _buildDeliveryAndAcknowledgmentCard(BuildContext context) {
    return _cardWrapper(
      title: 'Delivery / Resolution & Staff Acknowledgment',
      icon: Icons.local_shipping_outlined,
      child: Column(
        children: [
          _detailRow('Current Ticket Status', ticket.ticketStatus),
          if (ticket.deliveryDate != null)
            _detailRow('Delivery / Effective Date',
                DateFormat('dd/MM/yyyy').format(ticket.deliveryDate!)),
          if (ticket.deliveryTime.isNotEmpty)
            _detailRow('Delivery Time', ticket.deliveryTime),
          if (ticket.acknowledgmentStatus.isNotEmpty)
            _detailRow(
                'Acknowledgment Status', ticket.acknowledgmentStatus),
          if (ticket.acknowledgedBy.isNotEmpty ||
              ticket.acknowledgedStaffName.isNotEmpty)
            _detailRow('Acknowledged By',
                ticket.acknowledgedStaffName.isNotEmpty
                    ? ticket.acknowledgedStaffName
                    : ticket.acknowledgedBy),
          if (ticket.acknowledgedAt.isNotEmpty)
            _detailRow('Acknowledged At', ticket.acknowledgedAt),
          if (ticket.rejectedBy.isNotEmpty ||
              ticket.rejectedStaffName.isNotEmpty)
            _detailRow('Rejected By',
                ticket.rejectedStaffName.isNotEmpty
                    ? ticket.rejectedStaffName
                    : ticket.rejectedBy),
          if (ticket.rejectedAt.isNotEmpty)
            _detailRow('Rejected At', ticket.rejectedAt),
          if (ticket.rejectionRemark.isNotEmpty)
            _detailRow('Rejection Remark', ticket.rejectionRemark,
                fullWidth: true),
          if (ticket.completedByName.isNotEmpty ||
              ticket.completedBy.isNotEmpty)
            _detailRow('Completed By',
                ticket.completedByName.isNotEmpty
                    ? ticket.completedByName
                    : ticket.completedBy),
          if (ticket.completedByDesignation.isNotEmpty)
            _detailRow('Completed By Designation',
                ticket.completedByDesignation),
          if (ticket.completedByDate != null)
            _detailRow('Completed Date',
                DateFormat('dd/MM/yyyy hh:mm a').format(ticket.completedByDate!)),
          if (ticket.completionRemark.isNotEmpty)
            _detailRow('Completion Remark', ticket.completionRemark,
                fullWidth: true),
        ],
      ),
    );
  }

  // ───────────────────────────────────────────────────────────────────────────
  // 7. CANCELLED DETAILS CARD
  // ───────────────────────────────────────────────────────────────────────────
  Widget _buildCancelledDetailsCard(BuildContext context) {
    return _cardWrapper(
      title: 'Cancelled Details',
      icon: Icons.cancel_outlined,
      iconColor: const Color(0xffE11D48),
      child: Column(
        children: [
          _detailRow('Cancelled Status', 'Cancelled'),
          if (ticket.cancelType.isNotEmpty)
            _detailRow('Cancellation Type', ticket.cancelType),
          if (ticket.cancelReason.isNotEmpty)
            _detailRow('Cancellation Reason', ticket.cancelReason,
                fullWidth: true),
          if (ticket.cancelledByName.isNotEmpty)
            _detailRow('Cancelled By', ticket.cancelledByName),
          if (ticket.cancelledByDesignation.isNotEmpty)
            _detailRow('Cancelled By Designation',
                ticket.cancelledByDesignation),
          if (ticket.cancelledDate != null)
            _detailRow('Cancelled Date',
                DateFormat('dd/MM/yyyy hh:mm a').format(ticket.cancelledDate!)),
        ],
      ),
    );
  }

  // ───────────────────────────────────────────────────────────────────────────
  // 8. RESCHEDULED DETAILS CARD
  // ───────────────────────────────────────────────────────────────────────────
  Widget _buildRescheduledDetailsCard(BuildContext context) {
    return _cardWrapper(
      title: 'Rescheduled Details',
      icon: Icons.update_outlined,
      iconColor: const Color(0xffB8860B),
      child: Column(
        children: [
          _detailRow('Rescheduled Status', 'Rescheduled'),
          if (ticket.rescheduledDate != null)
            _detailRow('Rescheduled Date',
                DateFormat('dd/MM/yyyy').format(ticket.rescheduledDate!)),
          if (ticket.rescheduledRemark.isNotEmpty)
            _detailRow('Reschedule Remark', ticket.rescheduledRemark,
                fullWidth: true),
          if (ticket.rescheduledByName.isNotEmpty)
            _detailRow('Rescheduled By', ticket.rescheduledByName),
          if (ticket.rescheduledByDesignation.isNotEmpty)
            _detailRow('Rescheduled By Designation',
                ticket.rescheduledByDesignation),
          if (ticket.rescheduledActionDate != null)
            _detailRow('Action Date',
                DateFormat('dd/MM/yyyy hh:mm a').format(ticket.rescheduledActionDate!)),
        ],
      ),
    );
  }

  // ───────────────────────────────────────────────────────────────────────────
  // HELPER WIDGETS
  // ───────────────────────────────────────────────────────────────────────────
  Widget _cardWrapper({
    required String title,
    required IconData icon,
    required Widget child,
    Color? iconColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: whiteEBEB),
        boxShadow: [
          BoxShadow(
            color: cl000000.withOpacity(0.03),
            blurRadius: 6,
            offset: const Offset(0, 2),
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
                  fontWeight: wt600,
                  color: black1111,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(height: 1),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  Widget _detailRow(String label, String value, {bool fullWidth = false}) {
    final displayValue = value.trim().isNotEmpty ? value.trim() : '-';
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: fullWidth ? 160 : 180,
            child: Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 13,
                fontWeight: wt400,
                color: grey5454,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              displayValue,
              style: GoogleFonts.poppins(
                fontSize: 13,
                fontWeight: wt600,
                color: black1111,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _headerMetaItem(String label, String value, {Color? highlightColor}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 12,
            color: grey5454,
            fontWeight: wt400,
          ),
        ),
        const SizedBox(width: 4),
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 12,
            color: highlightColor ?? black1111,
            fontWeight: wt600,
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
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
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

  void _showImageDialog(BuildContext context, RaiseTicketModelAdmin ticket) {
    showDialog(
      context: context,
      builder: (dialogCtx) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.all(24),
        child: Container(
          constraints: const BoxConstraints(maxWidth: 800, maxHeight: 700),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                decoration: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: Color(0xFFEBEBEB), width: 1),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Complaint Image — #${ticket.orderNumber.isNotEmpty ? ticket.orderNumber : ticket.ticketId}',
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF111111),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, size: 20),
                      onPressed: () => Navigator.of(dialogCtx).pop(),
                    ),
                  ],
                ),
              ),
              Flexible(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: ticket.complaintImageBytes != null
                        ? Image.memory(
                            ticket.complaintImageBytes!,
                            fit: BoxFit.contain,
                          )
                        : Image.network(
                            ticket.complaintImageUrl,
                            fit: BoxFit.contain,
                            errorBuilder: (_, __, ___) => Container(
                              height: 200,
                              color: const Color(0xFFF3F3F3),
                              alignment: Alignment.center,
                              child: const Text('Image unavailable'),
                            ),
                          ),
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
