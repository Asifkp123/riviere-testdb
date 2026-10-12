import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/widgets/admin_filter_widget.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Modules/Customer Care (Web)/modalClass/activityModel.dart';
import 'package:riviere/Widgets/firestore_pagination_widget.dart';

// =============================================================================
// 1. LOCATION SHIFTED STATUS FILTER BAR
// =============================================================================
class LocationShiftedStatusFilterBar extends StatelessWidget {
  final AdminProvider adminCtrl;
  final double width;

  const LocationShiftedStatusFilterBar({
    required this.adminCtrl,
    required this.width,
    super.key,
  });

  static const _statuses = [
    "All",
    "Pending",
    "Completed",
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
              final selected = provider.selectedLocationShiftedStatusIndex == i;
              return GestureDetector(
                onTap: () async {
                  final targetStatus = i == 0 ? '' : status.toUpperCase();
                  provider.setSelectedLocationShiftedStatusIndex(i, status);
                  provider.setLocationShiftedStatus(targetStatus);
                  provider.fetchInitialLocationShifted(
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
                    queryText: provider.searchLocationShiftedController.text,
                    statusQuery: i == 0 ? null : status.toUpperCase(),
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
// 2. LOCATION SHIFTED STATUS DROPDOWN FILTER
// =============================================================================
class LocationShiftedStatusDropdownFilter extends StatelessWidget {
  final AdminProvider adminCtrl;
  final double width;

  const LocationShiftedStatusDropdownFilter({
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
            value: provider.selectedLocationShiftedStatus.isEmpty
                ? 'ALL'
                : provider.selectedLocationShiftedStatus,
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
                final normValue =
                    (value == 'ALL' || value == 'Select Status') ? '' : value;
                provider.setLocationShiftedStatus(normValue);
                if (normValue.isEmpty) {
                  provider.selectedLocationShiftedStatusIndex = 0;
                } else if (normValue == 'PENDING') {
                  provider.selectedLocationShiftedStatusIndex = 1;
                } else if (normValue == 'COMPLETED') {
                  provider.selectedLocationShiftedStatusIndex = 2;
                } else {
                  provider.selectedLocationShiftedStatusIndex = -1;
                }

                provider.fetchInitialLocationShifted(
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
                  queryText: provider.searchLocationShiftedController.text,
                  statusQuery: normValue.isEmpty ? null : normValue,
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
// 3. LOCATION SHIFTED FILTER BUTTON (Uses AdminFilterWidget)
// =============================================================================
class LocationShiftedFilterButton extends StatelessWidget {
  final AdminProvider adminCtrl;

  const LocationShiftedFilterButton({required this.adminCtrl, super.key});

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
    if (!context.mounted) return;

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
      region: (prov.selectedRegionNameForDSR.isNotEmpty &&
              prov.selectedRegionNameForDSR != 'All')
          ? prov.selectedRegionNameForDSR
          : (prov.selectedRegionForDSR.isNotEmpty &&
                  prov.selectedRegionForDSR != 'All')
              ? prov.selectedRegionForDSR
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
      status: (prov.selectedLocationShiftedStatus.isNotEmpty &&
              prov.selectedLocationShiftedStatus != 'All' &&
              prov.selectedLocationShiftedStatus != 'ALL' &&
              prov.selectedLocationShiftedStatus != 'Select Status')
          ? prov.selectedLocationShiftedStatus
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
              showLocation: false,
              showRoute: true,
              showStaff: false,
              showStaffType: false,
              showBuildingDetails: false,
              showCustomerType: false,
              showStatus: true,
              showProduct: false,
              showResetButton: true,
              statusList: const [
                'PENDING',
                'COMPLETED',
                'CANCELLED',
                'RESCHEDULED'
              ],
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
                currentProv.fetchStaffForPhoneOrderFilter(
                  regionId: (regionId != null && regionId.isNotEmpty)
                      ? regionId
                      : null,
                );
              },
              onReset: () {
                final rNow = DateTime.now();
                currentProv.setSelectedRegionForDSR('All');
                currentProv.setSelectedRegionNameForDSR('All');
                currentProv.setSelectedStaffForPhoneOrder(null);
                currentProv.setSelectedLocationForPhoneOrder('');
                currentProv.setSelectedRouteForCustomerReport('');
                currentProv.routeNumberController.clear();
                currentProv.setLocationShiftedStatus('');
                currentProv.selectedLocationShiftedStatusIndex = 0;
                currentProv.fromDate =
                    DateTime(rNow.year, rNow.month, rNow.day, 0, 0, 0);
                currentProv.toDate =
                    DateTime(rNow.year, rNow.month, rNow.day, 23, 59, 59, 999);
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

    prov.setLocationShiftedStatus(chosenStatus == 'ALL' ? '' : chosenStatus);
    if (chosenStatus == 'PENDING') {
      prov.selectedLocationShiftedStatusIndex = 1;
    } else if (chosenStatus == 'COMPLETED') {
      prov.selectedLocationShiftedStatusIndex = 2;
    } else if (chosenStatus == 'ALL') {
      prov.selectedLocationShiftedStatusIndex = 0;
    } else {
      prov.selectedLocationShiftedStatusIndex = -1;
    }

    prov.fetchInitialLocationShifted(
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
      queryText: prov.searchLocationShiftedController.text,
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
        (adminCtrl.selectedLocationShiftedStatus.isNotEmpty &&
            adminCtrl.selectedLocationShiftedStatus != 'All' &&
            adminCtrl.selectedLocationShiftedStatus != 'ALL' &&
            adminCtrl.selectedLocationShiftedStatus != 'Select Status');

    return ReportFilterButton(
      onTap: () => _openFilterDialog(context),
      hasActiveFilters: hasActiveFilters,
    );
  }
}

// =============================================================================
// APPLIED FILTERS CHIPS FOR LOCATION SHIFTED
// =============================================================================
class LocationShiftedAppliedFiltersWidget extends StatelessWidget {
  final AdminProvider adminCtrl;

  const LocationShiftedAppliedFiltersWidget(
      {required this.adminCtrl, super.key});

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
            .firstWhere(
                (s) => s.staffId == adminCtrl.selectedStaffForPhoneOrder)
            .staffName;
      } catch (_) {}
      activeFilters.add('Staff: $staffName');
    }

    if (adminCtrl.selectedLocationShiftedStatus.isNotEmpty &&
        adminCtrl.selectedLocationShiftedStatus != 'All' &&
        adminCtrl.selectedLocationShiftedStatus != 'ALL' &&
        adminCtrl.selectedLocationShiftedStatus != 'Select Status') {
      activeFilters.add('Status: ${adminCtrl.selectedLocationShiftedStatus}');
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
      activeFilters.add(
          'Date: $startDay/$startMonth/$startYear - $endDay/$endMonth/$endYear');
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
// 4. LOCATION SHIFTED CARD LIST VIEW
// =============================================================================
class LocationShiftedCardListView extends StatelessWidget {
  final List<ActivityModel> shiftedTasks;
  final Function(ActivityModel) onViewDetails;

  const LocationShiftedCardListView({
    required this.shiftedTasks,
    required this.onViewDetails,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    if (shiftedTasks.isEmpty) {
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
      itemCount: shiftedTasks.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final task = shiftedTasks[index];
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
            child: LocationShiftedCardItem(task: task),
          ),
        );
      },
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// LOCATION SHIFTED CARD ITEM WIDGET
// ─────────────────────────────────────────────────────────────────────────────
class LocationShiftedCardItem extends StatelessWidget {
  final ActivityModel task;

  const LocationShiftedCardItem({required this.task, super.key});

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
        return DateFormat('dd-MM-yyyy  hh:mm a').format(uaeDateTime);
      }

      if (t.date.isNotEmpty && t.date != '-') {
        return '${t.date} ${t.time.isNotEmpty && t.time != '-' ? t.time : ''}'
            .trim();
      }
      if (t.createdAt.isNotEmpty && t.createdAt != '-') {
        return t.createdAt;
      }
      return '-';
    } catch (_) {
      return '${t.date} ${t.time}'.trim();
    }
  }

  Widget _buildCardMetaItem(IconData icon, String value, {Color? iconColor}) {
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
        label = status.trim().toUpperCase() == 'REJECTED'
            ? 'Rejected'
            : 'Cancelled';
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

  Widget _buildShiftedStatusBadge(ActivityModel t) {
    final status = t.shiftedStatus.isNotEmpty && t.shiftedStatus != '-'
        ? t.shiftedStatus
        : (t.calledStatus.isNotEmpty ? t.calledStatus : 'Pending');

    Color color;
    IconData icon;

    switch (status.trim().toUpperCase()) {
      case 'COMPLETED':
      case 'VERIFIED':
      case 'ACTIVE':
      case 'RESOLVED':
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
            status.isNotEmpty ? status : 'Pending',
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

  @override
  Widget build(BuildContext context) {
    final customerCode = task.customerCode.isNotEmpty
        ? task.customerCode
        : (task.customerId.isNotEmpty
            ? task.customerId
            : (task.addedCustomerID.isNotEmpty ? task.addedCustomerID : '-'));

    final currentRoute =
        task.customerRoute.isNotEmpty && task.customerRoute != '-'
            ? task.customerRoute
            : (task.addedByRoute.isNotEmpty ? task.addedByRoute : '-');

    final shiftedRoute =
        task.shiftedRoute.isNotEmpty && task.shiftedRoute != '-'
            ? task.shiftedRoute
            : (task.assignedRoute.isNotEmpty && task.assignedRoute != '-'
                ? task.assignedRoute
                : '-');

    final routeDisplay = (currentRoute != '-' &&
            shiftedRoute != '-' &&
            currentRoute != shiftedRoute)
        ? '$currentRoute ➔ $shiftedRoute'
        : (shiftedRoute != '-' ? shiftedRoute : currentRoute);

    final currentLocation = task.location.isNotEmpty && task.location != '-'
        ? task.location
        : (task.buildingLocation.isNotEmpty && task.buildingLocation != '-'
            ? task.buildingLocation
            : (task.customerRegion.isNotEmpty && task.customerRegion != '-'
                ? task.customerRegion
                : '-'));

    final shiftedLocation =
        task.shiftedLocation.isNotEmpty && task.shiftedLocation != '-'
            ? task.shiftedLocation
            : (task.shiftingLocation.isNotEmpty && task.shiftingLocation != '-'
                ? task.shiftingLocation
                : '-');

    final locationDisplay = (currentLocation != '-' &&
            shiftedLocation != '-' &&
            currentLocation != shiftedLocation)
        ? '$currentLocation ➔ $shiftedLocation'
        : (shiftedLocation != '-' ? shiftedLocation : currentLocation);

    final currentBuilding =
        task.customerBuildingName.isNotEmpty && task.customerBuildingName != '-'
            ? task.customerBuildingName
            : (task.addedByBuildingName.isNotEmpty &&
                    task.addedByBuildingName != '-'
                ? task.addedByBuildingName
                : '');

    final shiftedBuilding =
        task.shiftedBuildingName.isNotEmpty && task.shiftedBuildingName != '-'
            ? task.shiftedBuildingName
            : (task.newBuildingName.isNotEmpty && task.newBuildingName != '-'
                ? task.newBuildingName
                : '');

    final buildingDisplay = (currentBuilding.isNotEmpty &&
            currentBuilding != '-' &&
            shiftedBuilding.isNotEmpty &&
            shiftedBuilding != '-' &&
            currentBuilding != shiftedBuilding)
        ? '$currentBuilding ➔ $shiftedBuilding'
        : (shiftedBuilding.isNotEmpty && shiftedBuilding != '-'
            ? shiftedBuilding
            : (currentBuilding.isNotEmpty && currentBuilding != '-'
                ? currentBuilding
                : ''));

    final floorStr = task.shiftedFloor.isNotEmpty && task.shiftedFloor != '-'
        ? task.shiftedFloor
        : (task.customerFloorNo.isNotEmpty && task.customerFloorNo != '-'
            ? task.customerFloorNo
            : '-');

    final roomStr = task.shiftedRoomNo.isNotEmpty && task.shiftedRoomNo != '-'
        ? task.shiftedRoomNo
        : (task.customerRoomNo.isNotEmpty && task.customerRoomNo != '-'
            ? task.customerRoomNo
            : '-');

    final agentStr = task.addedAdminType.isNotEmpty &&
            task.addedAdminType.toLowerCase() != 'customer care'
        ? task.addedAdminType
        : (task.agentName.isNotEmpty
            ? task.agentName
            : (task.role.isNotEmpty ? task.role : '-'));

    final bookingDateStr = _getCardBookingDateTime(task);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: const Color(0xFFEBF6FD),
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.all(9),
          child: Image.asset(
            'assets/web/icons/locationShiftedBlbColor.jpg',
            width: 24,
            height: 24,
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) => const Icon(
              Icons.swap_horiz_rounded,
              size: 24,
              color: Color(0xFF008ED0),
            ),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                task.customerMessage.isNotEmpty
                    ? task.customerMessage
                    : (task.remarks.isNotEmpty
                        ? task.remarks
                        : 'Location Shift Request'),
                style: GoogleFonts.poppins(
                  color: black1111,
                  fontWeight: FontWeight.w500,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 8),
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
                  const SizedBox(width: 16),
                  Image.asset(
                    'assets/web/icons/locationShiftedBlbColor.jpg',
                    width: 16,
                    height: 16,
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) => const Icon(
                      Icons.swap_horiz_rounded,
                      size: 16,
                      color: Color(0xFFE53935),
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Icon(
                    Icons.phone_outlined,
                    size: 15,
                    color: grey5454,
                  ),
                  const SizedBox(width: 16),
                  const Icon(Icons.person, size: 15, color: grey5454),
                  const SizedBox(width: 4),
                  Text(
                    task.customerName.isNotEmpty
                        ? task.customerName
                        : (task.addedByCustomerName.isNotEmpty
                            ? task.addedByCustomerName
                            : 'N/A'),
                    style: GoogleFonts.poppins(
                      color: grey5454,
                      fontWeight: FontWeight.w400,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 16,
                runSpacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  if (customerCode != '-')
                    _buildCardMetaItem(
                        Icons.receipt_long_outlined, customerCode),
                  if (routeDisplay != '-')
                    _buildCardMetaItem(Icons.alt_route, routeDisplay),
                  if (locationDisplay != '-')
                    _buildCardMetaItem(
                        Icons.location_on_outlined, locationDisplay),
                  if (buildingDisplay.isNotEmpty && buildingDisplay != '-')
                    _buildCardMetaItem(Icons.apartment, buildingDisplay),
                  if (floorStr != '-')
                    _buildCardMetaItem(Icons.layers_outlined, floorStr),
                  if (roomStr != '-')
                    _buildCardMetaItem(Icons.meeting_room_outlined, roomStr),
                  if (task.dsrShift.isNotEmpty && task.dsrShift != '-')
                    _buildCardMetaItem(
                      Icons.inventory_2_outlined,
                      'DSR: ${task.dsrShift}',
                    ),
                  if (agentStr != '-')
                    _buildCardMetaItem(
                      Icons.person_add_outlined,
                      agentStr,
                      iconColor: const Color(0xFFE53935),
                    ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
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
            ] else if (task.shiftedDate.isNotEmpty &&
                task.shiftedDate != '-') ...[
              const SizedBox(height: 2),
              Text(
                'Shifting Date: ${task.shiftedDate}',
                style: GoogleFonts.poppins(
                  color: grey5454,
                  fontWeight: FontWeight.w500,
                  fontSize: 12,
                ),
              ),
            ],
            if (task.acknowledgedAt.isNotEmpty &&
                task.acknowledgedAt != '-') ...[
              const SizedBox(height: 4),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.check_circle_outline,
                      size: 13, color: Color(0xFF4CAF50)),
                  const SizedBox(width: 4),
                  Text(
                    'Accepted Date: ${task.acknowledgedAt}',
                    style: GoogleFonts.poppins(
                      color: const Color(0xFF2E7D32),
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
            if (task.acknowledgedBy.isNotEmpty &&
                task.acknowledgedBy != '-') ...[
              const SizedBox(height: 2),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.person_outline,
                      size: 13, color: Color(0xFF1976D2)),
                  const SizedBox(width: 4),
                  Text(
                    'Accepted Staff: ${task.acknowledgedBy}',
                    style: GoogleFonts.poppins(
                      color: const Color(0xFF1976D2),
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 8),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildAcknowledgmentBadge(task.acknowledgmentStatus),
                const SizedBox(width: 8),
                _buildShiftedStatusBadge(task),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

// =============================================================================
// 5. LOCATION SHIFTED PAGINATION BAR
// =============================================================================
class LocationShiftedPaginationBar extends StatelessWidget {
  final AdminProvider? adminCtrl;
  final double? width;

  const LocationShiftedPaginationBar({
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
        final isSelected = provider.locationShiftedPageSize == value;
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
      if (newValue != null && newValue != provider.locationShiftedPageSize) {
        provider.locationShiftedPageSize = newValue;
        final currentStatus =
            (provider.selectedLocationShiftedStatus.isNotEmpty &&
                    provider.selectedLocationShiftedStatus != 'ALL' &&
                    provider.selectedLocationShiftedStatus != 'All' &&
                    provider.selectedLocationShiftedStatus != 'Select Status')
                ? provider.selectedLocationShiftedStatus
                : null;
        provider.fetchInitialLocationShifted(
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
          queryText: provider.searchLocationShiftedController.text,
          statusQuery: currentStatus,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, provider, child) {
        final totalItems = provider.locationShiftedDocCount;
        final rowsPerPage = provider.locationShiftedPageSize;
        final totalPages =
            totalItems > 0 ? (totalItems / rowsPerPage).ceil() : 1;
        final currentPg =
            (provider.locationShiftedCurrentPageIndex + 1).clamp(1, totalPages);

        return ReportPaginationWidget(
          currentPage: currentPg,
          totalPages: totalPages,
          rowsPerPage: rowsPerPage,
          onPageChanged: (page) {
            provider.fetchLocationShiftedAtPage(page - 1);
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
// 6. FULL LOCATION SHIFTED DETAILS PAGE VIEW
// =============================================================================
class LocationShiftedDetailsPageView extends StatelessWidget {
  final ActivityModel activity;
  final VoidCallback onBack;

  const LocationShiftedDetailsPageView({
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
        return DateFormat('dd-MM-yyyy  hh:mm a').format(uaeDateTime);
      }

      if (task.date.isNotEmpty && task.date != '-') {
        return '${task.date} ${task.time.isNotEmpty && task.time != '-' ? task.time : ''}'
            .trim();
      }
      if (task.createdAt.isNotEmpty && task.createdAt != '-') {
        return task.createdAt;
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
                          'Back to Location Shifted',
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

          // ── SCROLLABLE BODY (MATCHES CUSTOMER CARE ACTIVITIES DESIGN) ─────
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
                    //NEW SHIFTED LOCATION DETAILS
                    _buildShiftedLocationDetailsSection(context),

                    const Divider(color: Color(0xFFEBEBEB), height: 32),

                    //SHIFT DETAILS
                    _buildShiftDetailsSection(context),

                    //CANCELLED DETAILS (IF APPLICABLE)
                    if (activity.shiftedStatus.toLowerCase() == 'cancelled' ||
                        activity.calledStatus.toLowerCase() == 'cancelled' ||
                        (activity.cancelledByName.isNotEmpty &&
                            activity.cancelledByName != '-') ||
                        (activity.cancellationReason.isNotEmpty &&
                            activity.cancellationReason != '-')) ...[
                      const Divider(color: Color(0xFFEBEBEB), height: 32),
                      _buildCancelledDetailsSection(context),
                    ],

                    //RESCHEDULED DETAILS (IF APPLICABLE)
                    if (activity.shiftedStatus.toLowerCase() == 'rescheduled' ||
                        activity.calledStatus.toLowerCase() == 'rescheduled' ||
                        (activity.rescheduledByName.isNotEmpty &&
                            activity.rescheduledByName != '-') ||
                        (activity.rescheduledDate.isNotEmpty &&
                            activity.rescheduledDate != '-') ||
                        (activity.phoneOrderRescheduledDate.isNotEmpty &&
                            activity.phoneOrderRescheduledDate != '-')) ...[
                      const Divider(color: Color(0xFFEBEBEB), height: 32),
                      _buildRescheduledDetailsSection(context),
                    ],

                    //ORDERED PRODUCTS SECTION
                    _buildOrderedProductsSection(context),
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
    final region = activity.customerRegion.isNotEmpty
        ? activity.customerRegion
        : (activity.addedByRegion.isNotEmpty ? activity.addedByRegion : '-');

    final route = activity.customerRoute.isNotEmpty
        ? activity.customerRoute
        : (activity.addedByRoute.isNotEmpty ? activity.addedByRoute : '-');

    final location = activity.location.isNotEmpty
        ? activity.location
        : (activity.buildingLocation.isNotEmpty
            ? activity.buildingLocation
            : (activity.addedCustomerBuildingLocation.isNotEmpty
                ? activity.addedCustomerBuildingLocation
                : '-'));

    final customerType = activity.customerCategory.isNotEmpty
        ? activity.customerCategory
        : (activity.addedByCustomerType.isNotEmpty
            ? activity.addedByCustomerType
            : '-');

    final customerName = activity.customerName.isNotEmpty
        ? activity.customerName
        : (activity.addedByCustomerName.isNotEmpty
            ? activity.addedByCustomerName
            : '-');

    final mobileNumber = activity.customerMainPhoneNumber.isNotEmpty
        ? activity.customerMainPhoneNumber
        : (activity.addedCustomerMobileNumber.isNotEmpty
            ? activity.addedCustomerMobileNumber
            : (activity.customerPhoneNumber.isNotEmpty
                ? activity.customerPhoneNumber.first.toString()
                : '-'));

    final whatsappNumber =
        activity.customerWhatsapp.isNotEmpty ? activity.customerWhatsapp : '-';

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

    final buildingName = activity.customerBuildingName.isNotEmpty &&
            activity.customerBuildingName != '-'
        ? activity.customerBuildingName
        : (activity.addedByBuildingName.isNotEmpty &&
                activity.addedByBuildingName != '-'
            ? activity.addedByBuildingName
            : '-');

    final buildingNumber =
        activity.buildingNumber.isNotEmpty && activity.buildingNumber != '-'
            ? activity.buildingNumber
            : (activity.addedByBuildingNumber.isNotEmpty &&
                    activity.addedByBuildingNumber != '-'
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
    final customerId = activity.displayCustomerCodeOrId;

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
            Expanded(child: _buildDetailItem('Mobile Number', mobileNumber)),
            Expanded(
                child: _buildDetailItem('Whatsapp Number', whatsappNumber)),
            Expanded(child: _buildDetailItem('Service Day', serviceDay)),
            Expanded(child: _buildDetailItem('DSR Bottles', dsrBottles)),
            Expanded(child: _buildDetailItem('Building Name', buildingName)),
          ],
        ),
        const SizedBox(height: 16),

        // Row 3: Building Number, Floor Number, Room Number, Building Location, Street Name
        Row(
          children: [
            Expanded(
                child: _buildDetailItem('Building Number', buildingNumber)),
            Expanded(child: _buildDetailItem('Floor Number', floorNumber)),
            Expanded(child: _buildDetailItem('Room Number', roomNumber)),
            Expanded(
                child: _buildDetailItem('Building Location', buildingLocation)),
            Expanded(child: _buildDetailItem('Street Name', streetName)),
          ],
        ),
        const SizedBox(height: 16),

        // Row 4: Email, DND Status, Customer ID, empty x 2
        Row(
          children: [
            Expanded(child: _buildDetailItem('Email', email)),
            Expanded(child: _buildDetailItem('DND Status', dndStatus)),
            Expanded(child: _buildDetailItem('Customer ID', customerId)),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
          ],
        ),
      ],
    );
  }

  // ───────────────────────────────────────────────────────────────────────────
  // 2. NEW SHIFTED LOCATION DETAILS SECTION (5-COLUMN GRID)
  // ───────────────────────────────────────────────────────────────────────────
  Widget _buildShiftedLocationDetailsSection(BuildContext context) {
    final shiftedRegion =
        activity.shiftedRegion.isNotEmpty && activity.shiftedRegion != '-'
            ? activity.shiftedRegion
            : (activity.newRegion.isNotEmpty ? activity.newRegion : '-');

    final shiftedRoute =
        activity.shiftedRoute.isNotEmpty && activity.shiftedRoute != '-'
            ? activity.shiftedRoute
            : (activity.newRoute.isNotEmpty ? activity.newRoute : '-');

    final shiftedBuildingName = activity.shiftedBuildingName.isNotEmpty &&
            activity.shiftedBuildingName != '-'
        ? activity.shiftedBuildingName
        : (activity.newBuildingName.isNotEmpty &&
                activity.newBuildingName != '-'
            ? activity.newBuildingName
            : '-');

    final shiftedBuildingNumber = activity.shiftedBuildingNumber.isNotEmpty &&
            activity.shiftedBuildingNumber != '-'
        ? activity.shiftedBuildingNumber
        : '-';

    final floorNumber =
        activity.shiftedFloor.isNotEmpty && activity.shiftedFloor != '-'
            ? activity.shiftedFloor
            : '-';

    final roomNumber =
        activity.shiftedRoomNo.isNotEmpty && activity.shiftedRoomNo != '-'
            ? activity.shiftedRoomNo
            : '-';

    final landmark =
        activity.shiftedLandmark.isNotEmpty && activity.shiftedLandmark != '-'
            ? activity.shiftedLandmark
            : (activity.landMark.isNotEmpty ? activity.landMark : '-');

    final streetName =
        activity.shiftedStreet.isNotEmpty && activity.shiftedStreet != '-'
            ? activity.shiftedStreet
            : (activity.streetName.isNotEmpty ? activity.streetName : '-');

    String deliveryDay = '-';
    if (activity.shiftingDelivery != null &&
        activity.shiftingDelivery!.isNotEmpty) {
      deliveryDay = activity.shiftingDelivery!.join(', ');
    } else if (activity.deliveryDay.isNotEmpty) {
      deliveryDay = activity.deliveryDay.join(', ');
    } else if (activity.deliveryDays.isNotEmpty) {
      deliveryDay = activity.deliveryDays.join(', ');
    }

    final shiftingDate =
        activity.shiftedDate.isNotEmpty && activity.shiftedDate != '-'
            ? activity.shiftedDate
            : '-';

    final effectiveDate = activity.effectiveDate.year != 1970
        ? DateFormat('dd MMMM yyyy').format(activity.effectiveDate)
        : '-';

    final addLocation = activity.location.isNotEmpty && activity.location != '-'
        ? activity.location
        : '-';

    final shiftedLocation =
        activity.shiftedLocation.isNotEmpty && activity.shiftedLocation != '-'
            ? activity.shiftedLocation
            : (activity.shiftingLocation.isNotEmpty &&
                    activity.shiftingLocation != '-'
                ? activity.shiftingLocation
                : '-');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'New Shifted Location Details',
          style: GoogleFonts.poppins(
            color: black1111,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 16),

        // Row 1: Shifted Region, Shifted Route, Shifted Building Name, Shifted Building Number, Floor Number
        Row(
          children: [
            Expanded(child: _buildDetailItem('Shifted Region', shiftedRegion)),
            Expanded(child: _buildDetailItem('Shifted Route', shiftedRoute)),
            Expanded(
                child: _buildDetailItem(
                    'Shifted Building Name', shiftedBuildingName)),
            Expanded(
                child: _buildDetailItem(
                    'Shifted Building Number', shiftedBuildingNumber)),
            Expanded(child: _buildDetailItem('Floor Number', floorNumber)),
          ],
        ),
        const SizedBox(height: 16),

        // Row 2: Room Number, Landmark, Street Name, Delivery Day, Shifting Date
        Row(
          children: [
            Expanded(child: _buildDetailItem('Room Number', roomNumber)),
            Expanded(child: _buildDetailItem('Landmark', landmark)),
            Expanded(child: _buildDetailItem('Street Name', streetName)),
            Expanded(child: _buildDetailItem('Delivery Day', deliveryDay)),
            Expanded(child: _buildDetailItem('Shifting Date', shiftingDate)),
          ],
        ),
        const SizedBox(height: 16),

        // Row 3: Effective Date, Location, Shifted Location, empty x 2
        Row(
          children: [
            Expanded(child: _buildDetailItem('Effective Date', effectiveDate)),
            Expanded(child: _buildDetailItem('Location', addLocation)),
            Expanded(
                child: _buildDetailItem('Shifted Location', shiftedLocation)),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
          ],
        ),
      ],
    );
  }

  // ───────────────────────────────────────────────────────────────────────────
  // 3. SHIFT DETAILS SECTION (5-COLUMN GRID)
  // ───────────────────────────────────────────────────────────────────────────
  Widget _buildShiftDetailsSection(BuildContext context) {
    final dsrInShift = activity.dsrShift.isNotEmpty && activity.dsrShift != '-'
        ? activity.dsrShift
        : '-';

    final requiredBottles = activity.requiredBottles > 0
        ? activity.requiredBottles.toString()
        : '-';

    final assignedStaff = activity.assignedStaffName.isNotEmpty
        ? activity.assignedStaffName.join(', ')
        : (activity.assignedTo.isNotEmpty ? activity.assignedTo : '-');

    final assignedRoute =
        activity.assignedRoute.isNotEmpty && activity.assignedRoute != '-'
            ? activity.assignedRoute
            : (activity.shiftedRoute.isNotEmpty ? activity.shiftedRoute : '-');

    final bookingAgent =
        activity.agentName.isNotEmpty && activity.agentName != '-'
            ? activity.agentName
            : (activity.addedAdminType.isNotEmpty
                ? activity.addedAdminType
                : (activity.role.isNotEmpty ? activity.role : '-'));

    final bookingDate = _getBookingDateTime(activity);

    final addedBy = activity.addedAdminType.isNotEmpty
        ? activity.addedAdminType
        : (activity.agentName.isNotEmpty ? activity.agentName : '-');

    final currentStatus =
        activity.shiftedStatus.isNotEmpty && activity.shiftedStatus != '-'
            ? activity.shiftedStatus
            : (activity.calledStatus.isNotEmpty
                ? activity.calledStatus
                : 'PENDING');

    final shiftingDeliveryDate =
        activity.shiftedDate.isNotEmpty && activity.shiftedDate != '-'
            ? activity.shiftedDate
            : (activity.deliveryDate.isNotEmpty && activity.deliveryDate != '-'
                ? activity.deliveryDate
                : '-');

    final deliveryTime =
        activity.deliveryTime.isNotEmpty && activity.deliveryTime != '-'
            ? activity.deliveryTime
            : (activity.phoneOrderDeliveryTime.isNotEmpty &&
                    activity.phoneOrderDeliveryTime != '-'
                ? activity.phoneOrderDeliveryTime
                : '-');

    final ackStatus = activity.acknowledgmentStatus.isNotEmpty &&
            activity.acknowledgmentStatus != '-'
        ? activity.acknowledgmentStatus
        : '-';

    final ackStaff =
        activity.acknowledgedBy.isNotEmpty && activity.acknowledgedBy != '-'
            ? activity.acknowledgedBy
            : '-';

    final acceptedDate =
        activity.acknowledgedAt.isNotEmpty && activity.acknowledgedAt != '-'
            ? activity.acknowledgedAt
            : (activity.statusActionDateTime.isNotEmpty &&
                    activity.statusActionDateTime != '-'
                ? activity.statusActionDateTime
                : '-');

    final completedBy = activity.completedBy.isNotEmpty &&
            activity.completedBy != '-'
        ? activity.completedBy
        : (activity.completedById.isNotEmpty && activity.completedById != '-'
            ? activity.completedById
            : '-');

    final completedDate = activity.statusActionDateTime.isNotEmpty &&
            activity.statusActionDateTime != '-'
        ? activity.statusActionDateTime
        : '-';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Shift Details',
          style: GoogleFonts.poppins(
            color: black1111,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 16),

        // Row 1: Bottles Carried During Shift, Bottles Needed at New Location, Assigned Staff, Assigned Route, Booking Agent
        Row(
          children: [
            Expanded(
                child: _buildDetailItem(
                    'Bottles Carried During Shift', dsrInShift)),
            Expanded(
                child: _buildDetailItem(
                    'Bottles Needed at New Location', requiredBottles)),
            Expanded(child: _buildDetailItem('Assigned Staff', assignedStaff)),
            Expanded(child: _buildDetailItem('Assigned Route', assignedRoute)),
            Expanded(child: _buildDetailItem('Booking Agent', bookingAgent)),
          ],
        ),
        const SizedBox(height: 16),

        // Row 2: Booking Date, Added By, Current Status, Effective Date, Delivery Time
        Row(
          children: [
            Expanded(child: _buildDetailItem('Booking Date', bookingDate)),
            Expanded(child: _buildDetailItem('Added By', addedBy)),
            Expanded(child: _buildDetailItem('Current Status', currentStatus)),
            Expanded(
                child: _buildDetailItem('Effective Date', shiftingDeliveryDate)),
            Expanded(child: _buildDetailItem('Delivery Time', deliveryTime)),
          ],
        ),
        const SizedBox(height: 16),

        // Row 3: Accepted Date, Completed Date, empty x 3
        Row(
          children: [
            Expanded(child: _buildDetailItem('Accepted Date', acceptedDate)),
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
    final cancelReason = activity.cancellationReason.isNotEmpty &&
            activity.cancellationReason != '-'
        ? activity.cancellationReason
        : '-';
    final cancelledBy =
        activity.cancelledByName.isNotEmpty && activity.cancelledByName != '-'
            ? activity.cancelledByName
            : '-';
    final cancelledStaffId =
        activity.cancelledById.isNotEmpty && activity.cancelledById != '-'
            ? activity.cancelledById
            : '-';
    final cancelledDate = activity.statusActionDateTime.isNotEmpty &&
            activity.statusActionDateTime != '-'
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
            Expanded(
                child: _buildDetailItem('Cancel Reason', cancelReason,
                    isRed: true)),
            Expanded(child: _buildDetailItem('Cancelled By', cancelledBy)),
            Expanded(
                child:
                    _buildDetailItem('Cancelled Staff ID', cancelledStaffId)),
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
    final rescheduledDate =
        activity.rescheduledDate.isNotEmpty && activity.rescheduledDate != '-'
            ? activity.rescheduledDate
            : (activity.phoneOrderRescheduledDate.isNotEmpty &&
                    activity.phoneOrderRescheduledDate != '-'
                ? activity.phoneOrderRescheduledDate
                : '-');
    final rescheduledBy = activity.rescheduledByName.isNotEmpty &&
            activity.rescheduledByName != '-'
        ? activity.rescheduledByName
        : '-';
    final rescheduledStaffId =
        activity.rescheduledById.isNotEmpty && activity.rescheduledById != '-'
            ? activity.rescheduledById
            : '-';
    final rescheduleActionDate = activity.statusActionDateTime.isNotEmpty &&
            activity.statusActionDateTime != '-'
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
            Expanded(
                child:
                    _buildDetailItem('New Rescheduled Date', rescheduledDate)),
            Expanded(child: _buildDetailItem('Rescheduled By', rescheduledBy)),
            Expanded(
                child: _buildDetailItem(
                    'Rescheduled Staff ID', rescheduledStaffId)),
            Expanded(
                child: _buildDetailItem('Action Date', rescheduleActionDate)),
            const Expanded(child: SizedBox()),
          ],
        ),
      ],
    );
  }

  // ───────────────────────────────────────────────────────────────────────────
  // 4. ORDERED PRODUCTS SECTION
  // ───────────────────────────────────────────────────────────────────────────
  Widget _buildOrderedProductsSection(BuildContext context) {
    final List<Map<String, String>> products = [];
    if (activity.orderedProductsList != null &&
        activity.orderedProductsList!.isNotEmpty) {
      activity.orderedProductsList!.forEach((productId, productData) {
        if (productData is Map) {
          final name = productData['NAME']?.toString() ??
              productData['productName']?.toString() ??
              'Unknown Product';
          final qty = productData['QUANTITY']?.toString() ??
              productData['qty']?.toString() ??
              productData['quantity']?.toString() ??
              '1';
          products.add({'name': name, 'qty': qty});
        }
      });
    } else if (activity.productModel.isNotEmpty) {
      for (var product in activity.productModel) {
        products.add({
          'name': product.productName,
          'qty': product.quantity.toString().replaceAll(RegExp(r'\.0$'), ''),
        });
      }
    } else if (activity.requiredBottles > 0) {
      products.add({
        'name': 'Filled Five Gallon Bottle',
        'qty': activity.requiredBottles.toString(),
      });
    }

    if (products.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(color: Color(0xFFEBEBEB), height: 32),
        Text(
          'Ordered Products',
          style: GoogleFonts.poppins(
            color: black1111,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 16),
        for (var i = 0; i < products.length; i += 5) ...[
          Row(
            children: List.generate(5, (index) {
              final prodIndex = i + index;
              if (prodIndex < products.length) {
                final p = products[prodIndex];
                return Expanded(
                  child: _buildDetailItem(
                    p['name'] ?? '',
                    p['qty'] ?? '0',
                  ),
                );
              } else {
                return const Expanded(child: SizedBox());
              }
            }),
          ),
          if (i + 5 < products.length) const SizedBox(height: 12),
        ],
      ],
    );
  }

  // ───────────────────────────────────────────────────────────────────────────
  // HELPER UI: DETAIL ITEM
  // ───────────────────────────────────────────────────────────────────────────
  Widget _buildDetailItem(String label, dynamic value,
      {bool isClickable = false, bool isRed = false, Color? valueColor}) {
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
