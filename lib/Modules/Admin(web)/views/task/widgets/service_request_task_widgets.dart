import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/widgets/admin_filter_widget.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Modules/Customer Care (Web)/modalClass/activityModel.dart';
import 'package:riviere/Modules/Admin(web)/views/task/widgets/task_copy_helper.dart';
import 'package:riviere/Modules/Admin(web)/views/task/widgets/task_rescheduled_date_helper.dart';

// =============================================================================
// 1. SERVICE REQUEST STATUS FILTER BAR
// =============================================================================
class ServiceRequestStatusFilterBar extends StatelessWidget {
  final AdminProvider adminCtrl;
  final double width;

  const ServiceRequestStatusFilterBar({
    required this.adminCtrl,
    required this.width,
    super.key,
  });

  static const _statuses = [
    "All",
    "Pending",
    "Completed",
    "Cancelled",
    "Rescheduled",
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
              final selected = provider.selectedServiceRequestStatusIndex == i;
              return GestureDetector(
                onTap: () async {
                  provider.setSelectedServiceRequestStatusIndex(i, status);
                  provider.fetchInitialServiceRequest(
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
                    queryText: provider.searchServiceRequestController.text,
                    statusQuery: i == 0 ? null : status,
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: Container(
                    height: 28,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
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
// 2. SERVICE REQUEST STATUS DROPDOWN FILTER
// =============================================================================
class ServiceRequestStatusDropdownFilter extends StatelessWidget {
  final AdminProvider adminCtrl;
  final double width;

  const ServiceRequestStatusDropdownFilter({
    required this.adminCtrl,
    required this.width,
    super.key,
  });

  static const _statusOptions = [
    'ALL',
    'PENDING',
    'COMPLETED',
    'CANCELLED',
    'RESCHEDULED',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _statusOptions.contains(adminCtrl.selectedServiceRequestTaskStatus)
              ? adminCtrl.selectedServiceRequestTaskStatus
              : 'ALL',
          icon: const Icon(Icons.keyboard_arrow_down,
              color: Color(0xFF6B7280), size: 20),
          style: GoogleFonts.poppins(
            fontSize: 13,
            color: const Color(0xFF374151),
            fontWeight: FontWeight.w400,
          ),
          dropdownColor: Colors.white,
          borderRadius: BorderRadius.circular(8),
          items: _statusOptions.map((String status) {
            String label;
            switch (status) {
              case 'PENDING':
                label = 'Pending';
                break;
              case 'COMPLETED':
                label = 'Completed';
                break;
              case 'CANCELLED':
                label = 'Cancelled';
                break;
              case 'RESCHEDULED':
                label = 'Rescheduled';
                break;
              default:
                label = 'Status: All';
            }
            return DropdownMenuItem<String>(
              value: status,
              child: Text(label),
            );
          }).toList(),
          onChanged: (String? newStatus) {
            if (newStatus != null) {
              final idx = _statusOptions.indexOf(newStatus);
              adminCtrl.setSelectedServiceRequestStatusIndex(
                  idx != -1 ? idx : 0, newStatus);
              adminCtrl.fetchInitialServiceRequest(
                toDate: adminCtrl.toDate,
                fromDate: adminCtrl.fromDate,
                regionQuery: adminCtrl.selectedRegionForDSR,
                routeQuery: adminCtrl.selectedRouteNoForReport.isNotEmpty &&
                        adminCtrl.selectedRouteNoForReport != 'Route' &&
                        adminCtrl.selectedRouteNoForReport != 'All'
                    ? adminCtrl.selectedRouteNoForReport
                    : adminCtrl.routeNumberController.text,
                locationQuery: null,
                staffQuery: adminCtrl.selectedStaffForPhoneOrder,
                queryText: adminCtrl.searchServiceRequestController.text,
                statusQuery: newStatus == 'ALL' ? null : newStatus,
              );
            }
          },
        ),
      ),
    );
  }
}

// =============================================================================
// 3. SERVICE REQUEST FILTER BUTTON (Uses AdminFilterWidget)
// =============================================================================
class ServiceRequestFilterButton extends StatelessWidget {
  final AdminProvider adminCtrl;

  const ServiceRequestFilterButton({required this.adminCtrl, super.key});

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
      status: (prov.selectedServiceRequestTaskStatus.isNotEmpty &&
              prov.selectedServiceRequestTaskStatus != 'All' &&
              prov.selectedServiceRequestTaskStatus != 'ALL' &&
              prov.selectedServiceRequestTaskStatus != 'Select Status')
          ? prov.selectedServiceRequestTaskStatus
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
                currentProv.setServiceRequestTaskStatus('');
                currentProv.setSelectedServiceRequestStatusIndex(0, 'All');
                currentProv.fromDate = DateTime(rNow.year, rNow.month, rNow.day, 0, 0, 0);
                currentProv.toDate = DateTime(rNow.year, rNow.month, rNow.day, 23, 59, 59, 999);
              },
            );
          },
        );
      },
    );

    if (result == null) return;

    prov.fromDate = result.dateRange?.start ?? defaultStart;
    prov.toDate = result.dateRange?.end ?? defaultEnd;

    if (result.region != null &&
        result.region!.isNotEmpty &&
        result.region != 'All') {
      String? regionId;
      try {
        final regObj = prov.allRegionsList.firstWhere(
          (r) => r.regionName == result.region,
        );
        regionId = regObj.regionID;
      } catch (_) {
        try {
          final regObj = prov.regionModelList.firstWhere(
            (r) => r.regionName == result.region,
          );
          regionId = regObj.regionId;
        } catch (_) {
          try {
            final regObj = prov.regionsList.firstWhere(
              (r) => r.regionName == result.region,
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

    prov.setSelectedLocationForPhoneOrder('');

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

    final chosenStatus = (result.status != null &&
            result.status!.isNotEmpty &&
            result.status != 'All' &&
            result.status != 'ALL' &&
            result.status != 'Select Status')
        ? result.status!.toUpperCase()
        : 'ALL';

    prov.setServiceRequestTaskStatus(chosenStatus == 'ALL' ? '' : chosenStatus);
    if (chosenStatus == 'PENDING') {
      prov.setSelectedServiceRequestStatusIndex(1, 'Pending');
    } else if (chosenStatus == 'COMPLETED') {
      prov.setSelectedServiceRequestStatusIndex(2, 'Completed');
    } else if (chosenStatus == 'CANCELLED') {
      prov.setSelectedServiceRequestStatusIndex(3, 'Cancelled');
    } else if (chosenStatus == 'RESCHEDULED') {
      prov.setSelectedServiceRequestStatusIndex(4, 'Rescheduled');
    } else if (chosenStatus == 'ALL') {
      prov.setSelectedServiceRequestStatusIndex(0, 'All');
    } else {
      prov.setSelectedServiceRequestStatusIndex(-1, chosenStatus);
    }

    prov.fetchInitialServiceRequest(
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
      queryText: prov.searchServiceRequestController.text,
      statusQuery: chosenStatus == 'ALL' ? null : chosenStatus,
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasActiveFilters = (adminCtrl.selectedRegionNameForDSR != "All" &&
            adminCtrl.selectedRegionNameForDSR.isNotEmpty) ||
        (adminCtrl.routeNumberController.text.isNotEmpty &&
            adminCtrl.routeNumberController.text != 'Route' &&
            adminCtrl.routeNumberController.text != 'All') ||
        (adminCtrl.selectedRouteNoForReport.isNotEmpty &&
            adminCtrl.selectedRouteNoForReport != 'Route' &&
            adminCtrl.selectedRouteNoForReport != 'All') ||
        adminCtrl.fromDate != null ||
        adminCtrl.toDate != null ||
        (adminCtrl.selectedStaffForPhoneOrder != null &&
            adminCtrl.selectedStaffForPhoneOrder!.isNotEmpty &&
            adminCtrl.selectedStaffForPhoneOrder != 'All') ||
        (adminCtrl.selectedServiceRequestTaskStatus.isNotEmpty &&
            adminCtrl.selectedServiceRequestTaskStatus != 'All' &&
            adminCtrl.selectedServiceRequestTaskStatus != 'ALL' &&
            adminCtrl.selectedServiceRequestTaskStatus != 'Select Status');

    return ReportFilterButton(
      onTap: () => _openFilterDialog(context),
      hasActiveFilters: hasActiveFilters,
    );
  }
}

// =============================================================================
// APPLIED FILTERS CHIPS FOR SERVICE REQUEST
// =============================================================================
class ServiceRequestAppliedFiltersWidget extends StatelessWidget {
  final AdminProvider adminCtrl;

  const ServiceRequestAppliedFiltersWidget({required this.adminCtrl, super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> activeFilters = [];

    if (adminCtrl.selectedRegionNameForDSR != "All" &&
        adminCtrl.selectedRegionNameForDSR.isNotEmpty) {
      activeFilters.add('Region: ${adminCtrl.selectedRegionNameForDSR}');
    }

    if (adminCtrl.routeNumberController.text.isNotEmpty &&
        adminCtrl.routeNumberController.text != 'Route' &&
        adminCtrl.routeNumberController.text != 'All') {
      activeFilters.add('Route: ${adminCtrl.routeNumberController.text}');
    } else if (adminCtrl.selectedRouteNoForReport.isNotEmpty &&
        adminCtrl.selectedRouteNoForReport != 'Route' &&
        adminCtrl.selectedRouteNoForReport != 'All') {
      activeFilters.add('Route: ${adminCtrl.selectedRouteNoForReport}');
    }


    if (adminCtrl.selectedStaffForPhoneOrder != null &&
        adminCtrl.selectedStaffForPhoneOrder!.isNotEmpty &&
        adminCtrl.selectedStaffForPhoneOrder != 'All') {
      String staffName = adminCtrl.selectedStaffForPhoneOrder!;
      try {
        staffName = adminCtrl.phoneOrderStaffList
            .firstWhere((s) => s.staffId == adminCtrl.selectedStaffForPhoneOrder)
            .staffName;
      } catch (_) {}
      activeFilters.add('Staff: $staffName');
    }

    if (adminCtrl.selectedServiceRequestTaskStatus.isNotEmpty &&
        adminCtrl.selectedServiceRequestTaskStatus != 'All' &&
        adminCtrl.selectedServiceRequestTaskStatus != 'ALL' &&
        adminCtrl.selectedServiceRequestTaskStatus != 'Select Status') {
      activeFilters.add('Status: ${adminCtrl.selectedServiceRequestTaskStatus}');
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

// =============================================================================
// 4. SERVICE REQUEST CARD LIST VIEW
// =============================================================================
class ServiceRequestCardListView extends StatelessWidget {
  final List<ActivityModel> serviceRequests;
  final Function(ActivityModel) onViewDetails;

  const ServiceRequestCardListView({
    required this.serviceRequests,
    required this.onViewDetails,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    if (serviceRequests.isEmpty) {
      return Center(
        child: Text(
          'No data found for the selected filters.',
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: grey5454,
          ),
        ),
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: serviceRequests.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final task = serviceRequests[index];
        return InkWell(
          onTap: () => onViewDetails(task),
          borderRadius: BorderRadius.circular(8),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFFEBEBEB)),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            child: ServiceRequestCardItem(task: task),
          ),
        );
      },
    );
  }
}

// =============================================================================
// 4. SERVICE REQUEST CARD ITEM WIDGET
// =============================================================================
class ServiceRequestCardItem extends StatelessWidget {
  final ActivityModel task;

  const ServiceRequestCardItem({required this.task, super.key});

  String _getCardBookingDateTime(ActivityModel t) {
    try {
      final dateTs = int.tryParse(t.date.toString());
      final timeTs = int.tryParse(t.time.toString());

      DateTime? dateTime;

      if (dateTs != null) {
        dateTime = dateTs.toString().length == 10
            ? DateTime.fromMillisecondsSinceEpoch(dateTs * 1000)
            : DateTime.fromMillisecondsSinceEpoch(dateTs);
      } else if (timeTs != null) {
        dateTime = timeTs.toString().length == 10
            ? DateTime.fromMillisecondsSinceEpoch(timeTs * 1000)
            : DateTime.fromMillisecondsSinceEpoch(timeTs);
      }

      if (dateTime != null) {
        final uaeDateTime = dateTime.toUtc().add(const Duration(hours: 4));
        return DateFormat('dd MMMM yyyy  hh:mm a').format(uaeDateTime);
      }

      if (t.date.isNotEmpty && t.date != '-') {
        return '${t.date} ${t.time.isNotEmpty && t.time != '-' ? t.time : ''}'.trim();
      }
      if (t.createdAt.isNotEmpty && t.createdAt != '-') {
        try {
          DateTime parsed = DateTime.parse(t.createdAt);
          return DateFormat('dd MMMM yyyy  hh:mm a').format(parsed);
        } catch (_) {
          return t.createdAt;
        }
      }
      return '-';
    } catch (_) {
      return '${t.date} ${t.time}'.trim();
    }
  }

  Widget _buildCardMetaItem(
    IconData icon,
    String value, {
    Color? iconColor,
    bool showCopy = false,
    String? copyMessage,
    BuildContext? context,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: iconColor ?? grey5454),
        const SizedBox(width: 4),
        Text(
          value,
          style: GoogleFonts.poppins(
            color: grey5454,
            fontWeight: FontWeight.w400,
            fontSize: 12,
          ),
        ),
        if (showCopy && canCopyTaskValue(value)) ...[
          const SizedBox(width: 4),
          buildTaskCopyIcon(
            context: context,
            textToCopy: value,
            copyMessage: copyMessage,
            iconSize: 13,
          ),
        ],
      ],
    );
  }

  Widget _buildAcknowledgmentBadge(String status) {
    Color color;
    String label;
    IconData icon;

    switch (status.trim().toUpperCase()) {
      case 'ACCEPTED':
        color = const Color(0xFF4CAF50);
        label = 'Accepted';
        icon = Icons.check_circle_outline;
        break;
      case 'REJECTED':
      case 'CANCELLED':
        color = const Color(0xFFC62828);
        label = status.trim().toUpperCase() == 'REJECTED' ? 'Rejected' : 'Cancelled';
        icon = Icons.cancel_outlined;
        break;
      case 'PENDING':
      default:
        color = const Color(0xFFFFB74D);
        label = 'Pending';
        icon = Icons.hourglass_empty;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: Colors.white),
          const SizedBox(width: 4),
          Text(
            label,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceRequestStatusBadge(ActivityModel t) {
    final status = t.correspondedStatus.isNotEmpty && t.correspondedStatus != '-'
        ? t.correspondedStatus
        : (t.calledStatus.isNotEmpty && t.calledStatus != '-'
            ? t.calledStatus
            : (t.customerStatus.isNotEmpty && t.customerStatus != '-'
                ? t.customerStatus
                : 'PENDING'));

    Color color;
    IconData icon;

    switch (status.trim().toUpperCase()) {
      case 'COMPLETED':
      case 'VERIFIED':
      case 'ACTIVE':
      case 'RESOLVED':
      case 'DELIVERED':
        color = const Color(0xFF4CAF50);
        icon = Icons.check_circle_outline;
        break;
      case 'CANCELLED':
      case 'CANCELED':
        color = const Color(0xFFE53935);
        icon = Icons.cancel_outlined;
        break;
      case 'RESCHEDULED':
        color = const Color(0xFF2563EB);
        icon = Icons.schedule_outlined;
        break;
      case 'PENDING':
      default:
        color = const Color(0xFFFFB74D);
        icon = Icons.error_outline;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: Colors.white),
          const SizedBox(width: 4),
          Text(
            status.toUpperCase(),
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  String _getAssignedToText(ActivityModel t) {
    final hasStaff = t.assignedStaffName.isNotEmpty;
    final staffNames = hasStaff ? t.assignedStaffName.join(', ') : '';
    final role = t.role.isNotEmpty && t.role != '-' ? t.role : '';
    final route = t.assignedRoute.isNotEmpty && t.assignedRoute != '-'
        ? t.assignedRoute
        : (t.customerRoute.isNotEmpty && t.customerRoute != '-'
            ? t.customerRoute
            : '');

    if (t.assignedTo.isNotEmpty &&
        t.assignedTo != '-' &&
        t.assignedTo != 'null') {
      if (t.assignedTo.trim().toUpperCase() == 'ROUTE' && route.isNotEmpty) {
        return 'Route $route';
      } else if (hasStaff) {
        return '${t.assignedTo} ($staffNames)';
      } else {
        return t.assignedTo;
      }
    } else if (hasStaff && role.isNotEmpty) {
      return '$staffNames ($role)';
    } else if (hasStaff) {
      return staffNames;
    } else if (role.isNotEmpty) {
      return role;
    } else if (route.isNotEmpty) {
      return 'Route $route';
    }
    return '-';
  }

  @override
  Widget build(BuildContext context) {
    final customerDisplayCode = task.displayCustomerCodeOrId;

    final routeDisplay = task.customerRoute.isNotEmpty && task.customerRoute != '-'
        ? task.customerRoute
        : (task.assignedRoute.isNotEmpty && task.assignedRoute != '-'
            ? task.assignedRoute
            : (task.addedByRoute.isNotEmpty ? task.addedByRoute : '-'));

    final locationDisplay = task.location.isNotEmpty && task.location != '-'
        ? task.location
        : (task.customerRegion.isNotEmpty && task.customerRegion != '-'
            ? task.customerRegion
            : '-');

    final buildingDisplay = task.customerBuildingName.isNotEmpty && task.customerBuildingName != '-'
        ? task.customerBuildingName
        : (task.buildingLocation.isNotEmpty && task.buildingLocation != '-'
            ? task.buildingLocation
            : (task.addedByBuildingName.isNotEmpty ? task.addedByBuildingName : ''));

    final floorStr = task.customerFloorNo.isNotEmpty && task.customerFloorNo != '-'
        ? task.customerFloorNo
        : '-';

    final roomStr = task.customerRoomNo.isNotEmpty && task.customerRoomNo != '-'
        ? task.customerRoomNo
        : '-';

    final orderNumberDisplay = task.orderNumber.isNotEmpty && task.orderNumber != '-'
        ? task.orderNumber
        : customerDisplayCode;

    final bookingDateStr = _getCardBookingDateTime(task);

    final complaintCategory = task.mainIssue.isNotEmpty && task.mainIssue != '-'
        ? task.mainIssue
        : (task.complaintBrief.isNotEmpty && task.complaintBrief != '-'
            ? task.complaintBrief
            : (task.remarks.isNotEmpty && task.remarks != '-'
                ? task.remarks
                : (task.customerMessage.isNotEmpty && task.customerMessage != '-'
                    ? task.customerMessage
                    : 'Service Request')));

    final bookingAgentText = task.agentName.isNotEmpty &&
            task.agentName != '-' &&
            task.agentName != 'null'
        ? task.agentName
        : (task.role.isNotEmpty && task.role != '-' ? task.role : '');

    final assignedToText = _getAssignedToText(task);

    final customerNameDisplay = task.customerName.isNotEmpty && task.customerName != '-'
        ? task.customerName
        : (task.addedByCustomerName.isNotEmpty && task.addedByCustomerName != '-'
            ? task.addedByCustomerName
            : 'No Name');
    final phoneNumber = resolveActivityPhoneNumber(task);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Leading Icon Container
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: const Color(0xFFF3F4F6),
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.all(9),
          child: Image.asset(
            'assets/web/icons/serviceBlKcOLORIcons.jpg',
            width: 24,
            height: 24,
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) => const Icon(
              Icons.build_outlined,
              size: 24,
              color: Color(0xFF4B5563),
            ),
          ),
        ),
        const SizedBox(width: 14),

        // Main Center Content
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Complaint Category / Title
              Text(
                complaintCategory,
                style: GoogleFonts.poppins(
                  color: black1111,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              if (task.remarks.isNotEmpty &&
                  task.remarks != '-' &&
                  task.remarks != complaintCategory) ...[
                const SizedBox(height: 2),
                Text(
                  task.remarks,
                  style: GoogleFonts.poppins(
                    color: grey5454,
                    fontWeight: FontWeight.w400,
                    fontSize: 12,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
              const SizedBox(height: 6),

              // Sub-info Row (#SL, red icon, phone icon, Customer Name)
              Row(
                children: [
                  Text(
                    '#${task.sl}',
                    style: GoogleFonts.poppins(
                      color: grey5454,
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Image.asset(
                    'assets/web/icons/serviceBlKcOLORIcons.jpg',
                    width: 16,
                    height: 16,
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) => const Icon(
                      Icons.build_outlined,
                      size: 16,
                      color: Color(0xFFE53935),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Icon(
                    Icons.phone_outlined,
                    size: 15,
                    color: grey5454,
                  ),
                  const SizedBox(width: 12),
                  const Icon(Icons.person, size: 15, color: grey5454),
                  const SizedBox(width: 4),
                  Flexible(
                    child: Text(
                      customerNameDisplay,
                      style: GoogleFonts.poppins(
                        color: grey5454,
                        fontWeight: FontWeight.w400,
                        fontSize: 13,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Meta Badges (Order No, Route, Location, Building, Floor, Room, Agent, Assigned)
              Wrap(
                spacing: 16,
                runSpacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  if (orderNumberDisplay != '-')
                    _buildCardMetaItem(
                      Icons.receipt_long_outlined,
                      orderNumberDisplay,
                      showCopy: orderNumberDisplay == customerDisplayCode,
                      copyMessage: 'Customer Code copied',
                      context: context,
                    ),
                  if (customerDisplayCode != '-' &&
                      customerDisplayCode != orderNumberDisplay)
                    _buildCardMetaItem(
                      Icons.badge_outlined,
                      customerDisplayCode,
                      showCopy: true,
                      copyMessage: 'Customer Code copied',
                      context: context,
                    ),
                  if (phoneNumber != '-')
                    _buildCardMetaItem(
                      Icons.phone_outlined,
                      phoneNumber,
                      showCopy: true,
                      copyMessage: 'Phone Number copied',
                      context: context,
                    ),
                  if (routeDisplay != '-')
                    _buildCardMetaItem(Icons.alt_route, routeDisplay),
                  if (locationDisplay != '-')
                    _buildCardMetaItem(
                        Icons.location_on_outlined, locationDisplay),
                  if (buildingDisplay.isNotEmpty && buildingDisplay != '-')
                    _buildCardMetaItem(Icons.apartment, buildingDisplay),
                  if (floorStr != '-')
                    _buildCardMetaItem(Icons.diamond_outlined, floorStr),
                  if (roomStr != '-')
                    _buildCardMetaItem(Icons.door_front_door_outlined, roomStr),
                  if (bookingAgentText.isNotEmpty)
                    _buildCardMetaItem(
                        Icons.support_agent_outlined, 'Agent: $bookingAgentText'),
                  if (assignedToText != '-')
                    _buildCardMetaItem(
                        Icons.assignment_ind_outlined, 'Assigned: $assignedToText'),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),

        // Right Column: Date, Effective Date, Accepted Date, Accepted Staff, Status Badges
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.calendar_today_outlined,
                    size: 14, color: grey5454),
                const SizedBox(width: 4),
                Text(
                  'Date: $bookingDateStr',
                  style: GoogleFonts.poppins(
                    color: grey5454,
                    fontWeight: FontWeight.w400,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            if (task.effectiveDate.year != 1970) ...[
              const SizedBox(height: 2),
              Text(
                'Effective Date: ${DateFormat('dd MMMM yyyy').format(task.effectiveDate)}',
                style: GoogleFonts.poppins(
                  color: grey5454,
                  fontWeight: FontWeight.w500,
                  fontSize: 12,
                ),
              ),
            ],
            buildActivityRescheduledDateBadge(task),
            if (task.acknowledgedAt.isNotEmpty && task.acknowledgedAt != '-') ...[
              const SizedBox(height: 4),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    task.acknowledgmentStatus.trim().toUpperCase() == 'REJECTED'
                        ? Icons.cancel_outlined
                        : Icons.check_circle_outline,
                    size: 13,
                    color: task.acknowledgmentStatus.trim().toUpperCase() == 'REJECTED'
                        ? const Color(0xFFC62828)
                        : const Color(0xFF4CAF50),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${task.acknowledgmentStatus.trim().toUpperCase() == 'REJECTED' ? 'Rejected' : 'Accepted'}: ${task.acknowledgedAt}',
                    style: GoogleFonts.poppins(
                      color: task.acknowledgmentStatus.trim().toUpperCase() == 'REJECTED'
                          ? const Color(0xFFC62828)
                          : const Color(0xFF2E7D32),
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
            if (task.acknowledgedBy.isNotEmpty &&
                task.acknowledgedBy != '-' &&
                task.acknowledgedBy != 'null') ...[
              const SizedBox(height: 2),
              Text(
                'Staff: ${task.acknowledgedBy}',
                style: GoogleFonts.poppins(
                  color: grey5454,
                  fontWeight: FontWeight.w400,
                  fontSize: 11,
                ),
              ),
            ],
            const SizedBox(height: 8),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (task.acknowledgmentStatus.isNotEmpty &&
                    task.acknowledgmentStatus != '-') ...[
                  _buildAcknowledgmentBadge(task.acknowledgmentStatus),
                  const SizedBox(width: 8),
                ],
                _buildServiceRequestStatusBadge(task),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

// =============================================================================
// 5. SERVICE REQUEST PAGINATION BAR
// =============================================================================
class ServiceRequestPaginationBar extends StatelessWidget {
  final AdminProvider? adminCtrl;
  final double? width;

  const ServiceRequestPaginationBar({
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
        final isSelected = provider.serviceRequestTaskPageSize == value;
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
      if (newValue != null && newValue != provider.serviceRequestTaskPageSize) {
        provider.serviceRequestTaskPageSize = newValue;
        final currentStatus = (provider.selectedServiceRequestTaskStatus.isNotEmpty &&
                provider.selectedServiceRequestTaskStatus != 'ALL' &&
                provider.selectedServiceRequestTaskStatus != 'All' &&
                provider.selectedServiceRequestTaskStatus != 'Select Status')
            ? provider.selectedServiceRequestTaskStatus
            : null;
        provider.fetchInitialServiceRequest(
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
          queryText: provider.searchServiceRequestController.text,
          statusQuery: currentStatus,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, provider, child) {
        final totalItems = provider.serviceRequestTaskDocCount;
        final rowsPerPage = provider.serviceRequestTaskPageSize;
        final totalPages =
            totalItems > 0 ? (totalItems / rowsPerPage).ceil() : 1;
        final currentPg = (provider.serviceRequestTaskCurrentPageIndex + 1)
            .clamp(1, totalPages);

        return ReportPaginationWidget(
          currentPage: currentPg,
          totalPages: totalPages,
          rowsPerPage: rowsPerPage,
          onPageChanged: (page) {
            provider.fetchServiceRequestAtPage(page - 1);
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
// 6. FULL SERVICE REQUEST DETAILS PAGE VIEW
// =============================================================================
class ServiceRequestDetailsPageView extends StatelessWidget {
  final ActivityModel activity;
  final VoidCallback onBack;

  const ServiceRequestDetailsPageView({
    required this.activity,
    required this.onBack,
    super.key,
  });

  String _getBookingDateTime(ActivityModel task) {
    try {
      final dateTs = int.tryParse(task.date.toString());
      final timeTs = int.tryParse(task.time.toString());

      DateTime? dateTime;

      if (dateTs != null) {
        dateTime = dateTs.toString().length == 10
            ? DateTime.fromMillisecondsSinceEpoch(dateTs * 1000)
            : DateTime.fromMillisecondsSinceEpoch(dateTs);
      } else if (timeTs != null) {
        dateTime = timeTs.toString().length == 10
            ? DateTime.fromMillisecondsSinceEpoch(timeTs * 1000)
            : DateTime.fromMillisecondsSinceEpoch(timeTs);
      }

      if (dateTime != null) {
        final uaeDateTime = dateTime.toUtc().add(const Duration(hours: 4));
        return DateFormat('dd MMMM yyyy  hh:mm a').format(uaeDateTime);
      }

      if (task.date.isNotEmpty && task.date != '-') {
        return '${task.date} ${task.time.isNotEmpty && task.time != '-' ? task.time : ''}'.trim();
      }
      if (task.createdAt.isNotEmpty && task.createdAt != '-') {
        try {
          DateTime parsed = DateTime.parse(task.createdAt);
          return DateFormat('dd MMMM yyyy  hh:mm a').format(parsed);
        } catch (_) {
          return task.createdAt;
        }
      }
      return '-';
    } catch (_) {
      return '${task.date} ${task.time}'.trim();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF7F8FA),
      child: Column(
        children: [
          // ── TOP BACK NAVIGATION BAR ─────
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: const BoxDecoration(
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
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 8),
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
                          'Back to Service Request',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: wt500,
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

          // ── SCROLLABLE BODY ─────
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
                    // 1. DETAILS SECTION
                    _buildDetailsSection(context),

                    if (activity.cancellationReason.isNotEmpty && activity.cancellationReason != '-' ||
                        activity.calledStatus.toUpperCase() == 'CANCELLED' ||
                        activity.phoneOrderDeliveryStatus.toUpperCase() == 'CANCELLED') ...[
                      const Divider(color: Color(0xFFEBEBEB), height: 32),
                      _buildCancelledDetailsSection(context),
                    ],

                    if (activity.rescheduledDate.isNotEmpty && activity.rescheduledDate != '-' ||
                        activity.phoneOrderRescheduledDate.isNotEmpty && activity.phoneOrderRescheduledDate != '-' ||
                        activity.calledStatus.toUpperCase() == 'RESCHEDULED' ||
                        activity.phoneOrderDeliveryStatus.toUpperCase() == 'RESCHEDULED') ...[
                      const Divider(color: Color(0xFFEBEBEB), height: 32),
                      _buildRescheduledDetailsSection(context),
                    ],

                    const Divider(color: Color(0xFFEBEBEB), height: 32),

                    // 2. CUSTOMER DETAILS SECTION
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

  // Helper method to build Assigned To section
  Widget _buildAssignedToSection(ActivityModel activity) {
    final hasStaff = activity.assignedStaffName.isNotEmpty;
    final staffNames =
        hasStaff ? activity.assignedStaffName.join(', ') : '';
    final role =
        activity.role.isNotEmpty && activity.role != '-' ? activity.role : '';
    final route = activity.assignedRoute.isNotEmpty &&
            activity.assignedRoute != '-'
        ? activity.assignedRoute
        : (activity.customerRoute.isNotEmpty && activity.customerRoute != '-'
            ? activity.customerRoute
            : '');

    String displayText = '-';
    if (activity.assignedTo.isNotEmpty &&
        activity.assignedTo != '-' &&
        activity.assignedTo != 'null') {
      if (activity.assignedTo.trim().toUpperCase() == 'ROUTE' && route.isNotEmpty) {
        displayText = 'Route $route';
      } else if (hasStaff) {
        displayText = '${activity.assignedTo} ($staffNames)';
      } else {
        displayText = activity.assignedTo;
      }
    } else if (hasStaff && role.isNotEmpty) {
      displayText = '$staffNames ($role)';
    } else if (hasStaff) {
      displayText = staffNames;
    } else if (role.isNotEmpty) {
      displayText = role;
    } else if (route.isNotEmpty) {
      displayText = 'Route $route';
    }

    return _buildDetailItem('Assigned To', displayText);
  }

  // ───────────────────────────────────────────────────────────────────────────
  // 1. DETAILS SECTION (5-COLUMN GRID)
  // ───────────────────────────────────────────────────────────────────────────
  Widget _buildDetailsSection(BuildContext context) {
    // 1. Complaint Category — MAIN_ISSUE
    final complaintCategory = activity.mainIssue.isNotEmpty && activity.mainIssue != '-'
        ? activity.mainIssue
        : (activity.complaintBrief.isNotEmpty && activity.complaintBrief != '-'
            ? activity.complaintBrief
            : (activity.issue.isNotEmpty && activity.issue != '-'
                ? activity.issue
                : '-'));

    // 2. Booking Agent — AGENT_NAME / ROLE
    final bookingAgent = activity.agentName.isNotEmpty &&
            activity.agentName != '-' &&
            activity.agentName != 'null'
        ? activity.agentName
        : (activity.role.isNotEmpty &&
                activity.role != '-' &&
                activity.role != 'null'
            ? activity.role
            : (activity.addedAdminType.isNotEmpty &&
                    activity.addedAdminType != '-' &&
                    activity.addedAdminType != 'null'
                ? activity.addedAdminType
                : '-'));

    // 6. Booking Date — CREATED_AT / DATE / ADDED_DATE
    final bookingDate = _getBookingDateTime(activity);

    // 8. Effective Date — EFFECTIVE_DATE
    final effectiveDate = activity.effectiveDate.year != 1970
        ? DateFormat('dd MMMM yyyy').format(activity.effectiveDate)
        : '-';

    // 9. Status — CALL_TYPE_STATUS / CALLED_STATUS / REQUEST_STATUS
    final serviceStatus = activity.correspondedStatus.isNotEmpty &&
            activity.correspondedStatus != '-'
        ? activity.correspondedStatus
        : (activity.calledStatus.isNotEmpty && activity.calledStatus != '-'
            ? activity.calledStatus
            : (activity.phoneOrderDeliveryStatus.isNotEmpty &&
                    activity.phoneOrderDeliveryStatus != '-'
                ? activity.phoneOrderDeliveryStatus
                : (activity.customerStatus.isNotEmpty &&
                        activity.customerStatus != '-'
                    ? activity.customerStatus
                    : 'PENDING')));

    // 7. Accepted Status — Check ACKNOWLEDGMENT_STATUS
    final acceptedStatus = activity.acknowledgmentStatus.trim().isNotEmpty &&
            activity.acknowledgmentStatus.trim() != '-'
        ? activity.acknowledgmentStatus.trim()
        : '-';

    // 4. Accepted Date & Time — ACKNOWLEDGED_AT / ACCEPTED_DATE
    final acceptedDate = activity.acknowledgedAt.isNotEmpty &&
            activity.acknowledgedAt != '-'
        ? activity.acknowledgedAt
        : '-';

    // 5. Accepted Staff — Check ACKNOWLEDGED_BY
    final acceptedStaff = activity.acknowledgedBy.isNotEmpty &&
            activity.acknowledgedBy != '-' &&
            activity.acknowledgedBy != 'null'
        ? activity.acknowledgedBy
        : '-';

    final remarks = activity.remarks.isNotEmpty && activity.remarks != '-'
        ? activity.remarks
        : (activity.complaintBrief.isNotEmpty && activity.complaintBrief != '-'
            ? activity.complaintBrief
            : (activity.customerMessage.isNotEmpty && activity.customerMessage != '-'
                ? activity.customerMessage
                : '-'));

    final assignedRoute = activity.assignedRoute.isNotEmpty && activity.assignedRoute != '-'
        ? activity.assignedRoute
        : (activity.customerRoute.isNotEmpty ? activity.customerRoute : '-');

    final completedDate = activity.statusActionDateTime.isNotEmpty && activity.statusActionDateTime != '-'
        ? activity.statusActionDateTime
        : '-';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Details',
          style: GoogleFonts.poppins(
            color: black1111,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 16),

        // Row 1: Complaint Category, Booking Agent, Assigned To, Booking Date, Effective Date
        Row(
          children: [
            Expanded(child: _buildDetailItem('Complaint Category', complaintCategory)),
            Expanded(child: _buildDetailItem('Booking Agent', bookingAgent)),
            Expanded(child: _buildAssignedToSection(activity)),
            Expanded(child: _buildDetailItem('Booking Date', bookingDate)),
            Expanded(child: _buildDetailItem('Effective Date', effectiveDate)),
          ],
        ),
        const SizedBox(height: 16),

        // Row 2: Status, Accepted Status, Accepted Date & Time, Accepted Staff, Remarks
        Row(
          children: [
            Expanded(child: _buildDetailItem('Status', serviceStatus)),
            Expanded(child: _buildDetailItem('Accepted Status', acceptedStatus)),
            Expanded(child: _buildDetailItem('Accepted Date & Time', acceptedDate)),
            Expanded(child: _buildDetailItem('Accepted Staff', acceptedStaff)),
            Expanded(child: _buildDetailItem('Remarks', remarks)),
          ],
        ),
        const SizedBox(height: 16),

        // Row 3: Assigned Route, Completed Date, empty x 3
        Row(
          children: [
            Expanded(child: _buildDetailItem('Assigned Route', assignedRoute)),
            Expanded(child: _buildDetailItem('Completed Date', completedDate)),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
          ],
        ),
      ],
    );
  }

  // ───────────────────────────────────────────────────────────────────────────
  // CANCELLED DETAILS SECTION (5-COLUMN GRID)
  // ───────────────────────────────────────────────────────────────────────────
  Widget _buildCancelledDetailsSection(BuildContext context) {
    final cancelReason = activity.cancellationReason.isNotEmpty && activity.cancellationReason != '-'
        ? activity.cancellationReason
        : '-';
    final cancelledBy = activity.cancelledByName.isNotEmpty && activity.cancelledByName != '-'
        ? activity.cancelledByName
        : '-';
    final cancelledStaffId = activity.cancelledById.isNotEmpty && activity.cancelledById != '-'
        ? activity.cancelledById
        : '-';
    final cancelledDate = activity.statusActionDateTime.isNotEmpty && activity.statusActionDateTime != '-'
        ? activity.statusActionDateTime
        : '-';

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
            Expanded(child: _buildDetailItem('Cancel Reason', cancelReason, isRed: true)),
            Expanded(child: _buildDetailItem('Cancelled By', cancelledBy)),
            Expanded(child: _buildDetailItem('Cancelled Staff ID', cancelledStaffId)),
            Expanded(child: _buildDetailItem('Cancelled Date', cancelledDate)),
            const Expanded(child: SizedBox()),
          ],
        ),
      ],
    );
  }

  // ───────────────────────────────────────────────────────────────────────────
  // RESCHEDULED DETAILS SECTION (5-COLUMN GRID)
  // ───────────────────────────────────────────────────────────────────────────
  Widget _buildRescheduledDetailsSection(BuildContext context) {
    final rescheduledDate = activity.rescheduledDate.isNotEmpty && activity.rescheduledDate != '-'
        ? activity.rescheduledDate
        : (activity.phoneOrderRescheduledDate.isNotEmpty && activity.phoneOrderRescheduledDate != '-'
            ? activity.phoneOrderRescheduledDate
            : '-');
    final rescheduledBy = activity.rescheduledByName.isNotEmpty && activity.rescheduledByName != '-'
        ? activity.rescheduledByName
        : '-';
    final rescheduledStaffId = activity.rescheduledById.isNotEmpty && activity.rescheduledById != '-'
        ? activity.rescheduledById
        : '-';
    final rescheduleActionDate = activity.statusActionDateTime.isNotEmpty && activity.statusActionDateTime != '-'
        ? activity.statusActionDateTime
        : '-';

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
            Expanded(child: _buildDetailItem('New Rescheduled Date', rescheduledDate)),
            Expanded(child: _buildDetailItem('Rescheduled By', rescheduledBy)),
            Expanded(child: _buildDetailItem('Rescheduled Staff ID', rescheduledStaffId)),
            Expanded(child: _buildDetailItem('Action Date', rescheduleActionDate)),
            const Expanded(child: SizedBox()),
          ],
        ),
      ],
    );
  }

  // ───────────────────────────────────────────────────────────────────────────
  // 2. CUSTOMER DETAILS SECTION (5-COLUMN GRID)
  // ───────────────────────────────────────────────────────────────────────────
  Widget _buildCustomerDetailsSection(BuildContext context) {
    final region = activity.customerRegion.isNotEmpty
        ? activity.customerRegion
        : (activity.addedByRegion.isNotEmpty ? activity.addedByRegion : '-');

    final route = activity.customerRoute.isNotEmpty
        ? activity.customerRoute
        : (activity.assignedRoute.isNotEmpty
            ? activity.assignedRoute
            : (activity.addedByRoute.isNotEmpty ? activity.addedByRoute : '-'));

    final location = activity.location.isNotEmpty
        ? activity.location
        : (activity.buildingLocation.isNotEmpty
            ? activity.buildingLocation
            : (activity.customerRegion.isNotEmpty ? activity.customerRegion : '-'));

    final customerType = activity.customerCategory.isNotEmpty
        ? activity.customerCategory
        : (activity.addedByCustomerType.isNotEmpty
            ? activity.addedByCustomerType
            : '-');

    final customerName = activity.customerName.isNotEmpty
        ? activity.customerName
        : (activity.addedByCustomerName.isNotEmpty
            ? activity.addedByCustomerName
            : 'No Name');

    final customerId = activity.displayCustomerCodeOrId;

    final mobileNumber = activity.customerMainPhoneNumber.isNotEmpty
        ? activity.customerMainPhoneNumber
        : (activity.addedCustomerMobileNumber.isNotEmpty
            ? activity.addedCustomerMobileNumber
            : (activity.customerPhoneNumber.isNotEmpty
                ? activity.customerPhoneNumber.first.toString()
                : '-'));

    final whatsappNumber = activity.customerWhatsapp.isNotEmpty
        ? activity.customerWhatsapp
        : '-';

    String serviceDay = '-';
    if (activity.deliveryDay.isNotEmpty) {
      serviceDay = activity.deliveryDay.join(', ');
    } else if (activity.customerDeliveryDay.isNotEmpty) {
      serviceDay = activity.customerDeliveryDay.join(', ');
    } else if (activity.deliveryDays.isNotEmpty) {
      serviceDay = activity.deliveryDays.join(', ');
    }

    final dsrBottles = activity.customerDsrBottles > 0
        ? activity.customerDsrBottles.toString()
        : (activity.requiredBottles > 0
            ? activity.requiredBottles.toString()
            : (activity.dsrBottles.isNotEmpty && activity.dsrBottles != '-'
                ? activity.dsrBottles
                : (activity.addedCustomerDsr > 0
                    ? activity.addedCustomerDsr.toString()
                    : '-')));

    final buildingName = activity.customerBuildingName.isNotEmpty && activity.customerBuildingName != '-'
        ? activity.customerBuildingName
        : (activity.addedByBuildingName.isNotEmpty && activity.addedByBuildingName != '-'
            ? activity.addedByBuildingName
            : '-');

    final buildingNumber = activity.buildingNumber.isNotEmpty && activity.buildingNumber != '-'
        ? activity.buildingNumber
        : (activity.addedByBuildingNumber.isNotEmpty && activity.addedByBuildingNumber != '-'
            ? activity.addedByBuildingNumber
            : '-');

    final floorNumber = activity.customerFloorNo.isNotEmpty
        ? activity.customerFloorNo
        : (activity.addedCustomerFloorNumber.isNotEmpty
            ? activity.addedCustomerFloorNumber
            : '-');

    final roomNumber = activity.customerRoomNo.isNotEmpty
        ? activity.customerRoomNo
        : (activity.addedCustomerRoomNumber.isNotEmpty
            ? activity.addedCustomerRoomNumber
            : '-');

    final buildingLocation = activity.buildingLocation.isNotEmpty
        ? activity.buildingLocation
        : (activity.addedCustomerBuildingLocation.isNotEmpty
            ? activity.addedCustomerBuildingLocation
            : location);

    final streetName = activity.streetName.isNotEmpty
        ? activity.streetName
        : (activity.landMark.isNotEmpty ? activity.landMark : '-');

    final email = activity.email.isNotEmpty ? activity.email : '-';
    final dndStatus = activity.dndStatus.isNotEmpty ? activity.dndStatus : 'No';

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
  // HELPER UI: DETAIL ITEM
  // ───────────────────────────────────────────────────────────────────────────
  Widget _buildDetailItem(
    String label,
    dynamic value, {
    bool isClickable = false,
    bool isRed = false,
    Color? valueColor,
    bool showCopy = false,
    String? copyMessage,
    BuildContext? context,
  }) {
    String displayValue = '-';
    if (value != null) {
      if (value is List) {
        displayValue = value
            .where((e) => e != null && e.toString().trim().isNotEmpty)
            .join(', ');
        if (displayValue.isEmpty) displayValue = '-';
      } else {
        final str = value.toString().trim();
        if (str.isNotEmpty && str != 'null') {
          displayValue = str;
        }
      }
    }

    Color textColor = black1111;
    if (isRed) {
      textColor = const Color(0xffFF3B30);
    } else if (valueColor != null) {
      textColor = valueColor;
    } else if (isClickable) {
      textColor = const Color(0xff3F9DD1);
    }

    final canCopy = showCopy && canCopyTaskValue(displayValue);

    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.poppins(
              color: grey5454,
              fontWeight: FontWeight.w400,
              fontSize: 12,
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
                      color: textColor,
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                      decoration: isClickable
                          ? TextDecoration.underline
                          : TextDecoration.none,
                    ),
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
                color: textColor,
                fontWeight: FontWeight.w500,
                fontSize: 13,
                decoration:
                    isClickable ? TextDecoration.underline : TextDecoration.none,
              ),
            ),
        ],
      ),
    );
  }
}
