import 'dart:typed_data';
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

// =============================================================================
// 1. RETURN PRODUCT STATUS FILTER BAR
// =============================================================================
class ReturnProductStatusFilterBar extends StatelessWidget {
  final AdminProvider adminCtrl;
  final double width;

  const ReturnProductStatusFilterBar({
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
              final selected = provider.selectedReturnProductStatusIndex == i;
              return GestureDetector(
                onTap: () async {
                  final targetStatus = i == 0 ? '' : status.toUpperCase();
                  provider.setSelectedReturnProductStatusIndex(i, status);
                  provider.setReturnProductStatus(targetStatus);
                  provider.fetchInitialReturnProduct(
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
                    queryText: provider.searchReturnProductController.text,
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
// 2. RETURN PRODUCT STATUS DROPDOWN FILTER
// =============================================================================
class ReturnProductStatusDropdownFilter extends StatelessWidget {
  final AdminProvider adminCtrl;
  final double width;

  const ReturnProductStatusDropdownFilter({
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
            value: provider.selectedReturnProductStatus.isEmpty
                ? 'ALL'
                : provider.selectedReturnProductStatus,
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
                final normValue = (value == 'ALL' || value == 'Select Status') ? '' : value;
                provider.setReturnProductStatus(normValue);

                provider.fetchInitialReturnProduct(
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
                  queryText: provider.searchReturnProductController.text,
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
// 3. RETURN PRODUCT FILTER BUTTON (Uses AdminFilterWidget)
// =============================================================================
class ReturnProductFilterButton extends StatelessWidget {
  final AdminProvider adminCtrl;

  const ReturnProductFilterButton({required this.adminCtrl, super.key});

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
      status: (prov.selectedReturnProductStatus.isNotEmpty &&
              prov.selectedReturnProductStatus != 'All' &&
              prov.selectedReturnProductStatus != 'ALL' &&
              prov.selectedReturnProductStatus != 'Select Status')
          ? prov.selectedReturnProductStatus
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
                currentProv.setReturnProductStatus('');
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

    prov.setReturnProductStatus(chosenStatus == 'ALL' ? '' : chosenStatus);

    prov.fetchInitialReturnProduct(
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
      queryText: prov.searchReturnProductController.text,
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
        (adminCtrl.selectedReturnProductStatus.isNotEmpty &&
            adminCtrl.selectedReturnProductStatus != 'All' &&
            adminCtrl.selectedReturnProductStatus != 'ALL' &&
            adminCtrl.selectedReturnProductStatus != 'Select Status');

    return ReportFilterButton(
      onTap: () => _openFilterDialog(context),
      hasActiveFilters: hasActiveFilters,
    );
  }
}

// =============================================================================
// APPLIED FILTERS CHIPS FOR RETURN PRODUCT
// =============================================================================
class ReturnProductAppliedFiltersWidget extends StatelessWidget {
  final AdminProvider adminCtrl;

  const ReturnProductAppliedFiltersWidget({required this.adminCtrl, super.key});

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

    if (adminCtrl.selectedReturnProductStatus.isNotEmpty &&
        adminCtrl.selectedReturnProductStatus != 'All' &&
        adminCtrl.selectedReturnProductStatus != 'ALL' &&
        adminCtrl.selectedReturnProductStatus != 'Select Status') {
      activeFilters.add('Status: ${adminCtrl.selectedReturnProductStatus}');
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
// 4. RETURN PRODUCT CARD LIST VIEW
// =============================================================================
class ReturnProductCardListView extends StatelessWidget {
  final List<ActivityModel> returnTasks;
  final Function(ActivityModel) onViewDetails;

  const ReturnProductCardListView({
    required this.returnTasks,
    required this.onViewDetails,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    if (returnTasks.isEmpty) {
      return Center(
        child: Text(
          'No Return Product tasks found',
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
      itemCount: returnTasks.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final task = returnTasks[index];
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
            child: ReturnProductCardItem(task: task),
          ),
        );
      },
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// RETURN PRODUCT CARD ITEM WIDGET
// ─────────────────────────────────────────────────────────────────────────────
class ReturnProductCardItem extends StatelessWidget {
  final ActivityModel task;

  const ReturnProductCardItem({required this.task, super.key});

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

  String _formatReturnDate(DateTime? returnDate) {
    if (returnDate == null || returnDate.year == 1970) return '-';
    try {
      const months = [
        'January',
        'February',
        'March',
        'April',
        'May',
        'June',
        'July',
        'August',
        'September',
        'October',
        'November',
        'December'
      ];
      return '${returnDate.day} ${months[returnDate.month - 1]} ${returnDate.year}';
    } catch (e) {
      return returnDate.toString().split(' ')[0];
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
        label =
            status.trim().toUpperCase() == 'REJECTED' ? 'Rejected' : 'Cancelled';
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

  Widget _buildReturnStatusBadge(ActivityModel t) {
    final status = t.returnStatus.isNotEmpty && t.returnStatus != '-'
        ? t.returnStatus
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

    final routeStr = task.customerRoute.isNotEmpty && task.customerRoute != '-'
        ? task.customerRoute
        : (task.assignedRoute.isNotEmpty && task.assignedRoute != '-'
            ? task.assignedRoute
            : (task.addedByRoute.isNotEmpty ? task.addedByRoute : '-'));

    final locationStr = task.location.isNotEmpty && task.location != '-'
        ? task.location
        : (task.buildingLocation.isNotEmpty && task.buildingLocation != '-'
            ? task.buildingLocation
            : (task.customerRegion.isNotEmpty && task.customerRegion != '-'
                ? task.customerRegion
                : '-'));

    final buildingStr =
        task.customerBuildingName.isNotEmpty && task.customerBuildingName != '-'
            ? task.customerBuildingName
            : (task.addedByBuildingName.isNotEmpty && task.addedByBuildingName != '-'
                ? task.addedByBuildingName
                : '');

    final floorStr =
        task.customerFloorNo.isNotEmpty && task.customerFloorNo != '-'
            ? task.customerFloorNo
            : (task.addedCustomerFloorNumber.isNotEmpty
                ? task.addedCustomerFloorNumber
                : '-');

    final roomStr =
        task.customerRoomNo.isNotEmpty && task.customerRoomNo != '-'
            ? task.customerRoomNo
            : (task.addedCustomerRoomNumber.isNotEmpty
                ? task.addedCustomerRoomNumber
                : '-');

    final agentStr = task.addedAdminType.isNotEmpty &&
            task.addedAdminType.toLowerCase() != 'customer care'
        ? task.addedAdminType
        : (task.agentName.isNotEmpty
            ? task.agentName
            : (task.role.isNotEmpty ? task.role : '-'));

    final bookingDateStr = _getCardBookingDateTime(task);
    final returnDateStr = _formatReturnDate(task.returnDate);

    final acceptedStaffStr = task.assignedStaffName.isNotEmpty
        ? task.assignedStaffName.join(', ')
        : (task.assignedTo.isNotEmpty && task.assignedTo != '-'
            ? task.assignedTo
            : '');

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Left Icon Avatar (Return Product Icon)
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: const Color(0xFFEBF6FD),
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.all(9),
          child: Image.asset(
            'assets/web/icons/return_product_white.png',
            width: 24,
            height: 24,
            color: const Color(0xFF008ED0),
            colorBlendMode: BlendMode.srcIn,
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) => const Icon(
              Icons.assignment_return_outlined,
              size: 24,
              color: Color(0xFF008ED0),
            ),
          ),
        ),
        const SizedBox(width: 14),

        // Main Info Center Column
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Row 1: Message / Remarks
              Text(
                task.customerMessage.isNotEmpty
                    ? task.customerMessage
                    : (task.remarks.isNotEmpty
                        ? task.remarks
                        : 'No message'),
                style: GoogleFonts.poppins(
                  color: black1111,
                  fontWeight: FontWeight.w500,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 8),

              // Row 2: SL #, Return Call type icon, Channel icon, Customer Name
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
                    'assets/web/icons/return_product_white.png',
                    width: 16,
                    height: 16,
                    color: const Color(0xFFE53935),
                    colorBlendMode: BlendMode.srcIn,
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) => const Icon(
                      Icons.assignment_return_outlined,
                      size: 16,
                      color: Color(0xFFE53935),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Icon(
                    Icons.phone_outlined,
                    size: 15,
                    color: grey5454,
                  ),
                  const SizedBox(width: 16),
                  Icon(Icons.person, size: 15, color: grey5454),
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

              // Row 3: Metadata Wrap (Code, Route, Location, Building, Floor, Room, DSR Bottles, Agent)
              Wrap(
                spacing: 16,
                runSpacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  if (customerCode != '-')
                    _buildCardMetaItem(
                        Icons.receipt_long_outlined, customerCode),
                  if (routeStr != '-')
                    _buildCardMetaItem(Icons.alt_route, routeStr),
                  if (locationStr != '-')
                    _buildCardMetaItem(Icons.location_on_outlined, locationStr),
                  if (buildingStr.isNotEmpty && buildingStr != '-')
                    _buildCardMetaItem(Icons.apartment, buildingStr),
                  if (floorStr != '-')
                    _buildCardMetaItem(Icons.layers_outlined, floorStr),
                  if (roomStr != '-')
                    _buildCardMetaItem(Icons.meeting_room_outlined, roomStr),
                  if (task.customerDsrBottles > 0)
                    _buildCardMetaItem(
                      Icons.inventory_2_outlined,
                      'DSR: ${task.customerDsrBottles}',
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

        // Right Column: Booking Date, Return Date, Accepted Date, Staff, Badges
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.calendar_today_outlined, size: 14, color: grey5454),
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
            if (returnDateStr != '-') ...[
              const SizedBox(height: 3),
              Text(
                'Return Date: $returnDateStr',
                style: GoogleFonts.poppins(
                  color: grey5454,
                  fontWeight: FontWeight.w400,
                  fontSize: 12,
                ),
              ),
            ] else if (task.effectiveDate.year != 1970) ...[
              const SizedBox(height: 3),
              Text(
                'Effective Date: ${DateFormat('dd MMMM yyyy').format(task.effectiveDate)}',
                style: GoogleFonts.poppins(
                  color: grey5454,
                  fontWeight: FontWeight.w400,
                  fontSize: 12,
                ),
              ),
            ],
            if (task.acknowledgedAt.isNotEmpty &&
                task.acknowledgedAt != '-') ...[
              const SizedBox(height: 3),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.check_circle_outline,
                      size: 13, color: Color(0xFF4CAF50)),
                  const SizedBox(width: 4),
                  Text(
                    'Accepted Date: ${task.acknowledgedAt}',
                    style: GoogleFonts.poppins(
                      color: const Color(0xFF4CAF50),
                      fontWeight: FontWeight.w500,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
            if (acceptedStaffStr.isNotEmpty) ...[
              const SizedBox(height: 3),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.person_outline,
                      size: 13, color: Color(0xFF008ED0)),
                  const SizedBox(width: 4),
                  Text(
                    'Accepted Staff: $acceptedStaffStr',
                    style: GoogleFonts.poppins(
                      color: const Color(0xFF008ED0),
                      fontWeight: FontWeight.w500,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 6),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (task.acknowledgmentStatus.isNotEmpty &&
                    task.acknowledgmentStatus != '-') ...[
                  _buildAcknowledgmentBadge(task.acknowledgmentStatus),
                  const SizedBox(width: 6),
                ],
                _buildReturnStatusBadge(task),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

// =============================================================================
// 5. RETURN PRODUCT PAGINATION BAR
// =============================================================================
class ReturnProductPaginationBar extends StatelessWidget {
  final AdminProvider? adminCtrl;
  final double? width;

  const ReturnProductPaginationBar({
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
        final isSelected = provider.returnProductPageSize == value;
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
      if (newValue != null && newValue != provider.returnProductPageSize) {
        provider.returnProductPageSize = newValue;
        final currentStatus = (provider.selectedReturnProductStatus.isNotEmpty &&
                provider.selectedReturnProductStatus != 'ALL' &&
                provider.selectedReturnProductStatus != 'All' &&
                provider.selectedReturnProductStatus != 'Select Status')
            ? provider.selectedReturnProductStatus
            : null;
        provider.fetchInitialReturnProduct(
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
          queryText: provider.searchReturnProductController.text,
          statusQuery: currentStatus,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, provider, child) {
        final totalItems = provider.returnProductDocCount;
        final rowsPerPage = provider.returnProductPageSize;
        final totalPages =
            totalItems > 0 ? (totalItems / rowsPerPage).ceil() : 1;
        final currentPg =
            (provider.returnProductCurrentPageIndex + 1).clamp(1, totalPages);

        return ReportPaginationWidget(
          currentPage: currentPg,
          totalPages: totalPages,
          rowsPerPage: rowsPerPage,
          onPageChanged: (page) {
            provider.fetchReturnProductAtPage(page - 1);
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
// 6. FULL RETURN PRODUCT DETAILS PAGE VIEW (Matching Customer Care Design)
// =============================================================================
class ReturnProductDetailsPageView extends StatelessWidget {
  final ActivityModel activity;
  final VoidCallback onBack;

  const ReturnProductDetailsPageView({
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

  String _formatReturnDate(DateTime? returnDate) {
    if (returnDate == null || returnDate.year == 1970) return '-';
    try {
      const months = [
        'January',
        'February',
        'March',
        'April',
        'May',
        'June',
        'July',
        'August',
        'September',
        'October',
        'November',
        'December'
      ];
      return '${returnDate.day} ${months[returnDate.month - 1]} ${returnDate.year}';
    } catch (e) {
      return returnDate.toString().split(' ')[0];
    }
  }

  void _showImageViewer(
      BuildContext context, Uint8List imageBytes, String ticketId) {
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
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(
                                    Icons.error_outline,
                                    color: Colors.white,
                                    size: 48,
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    'Failed to load image',
                                    style: GoogleFonts.poppins(
                                      color: Colors.white,
                                      fontSize: 16,
                                    ),
                                  ),
                                ],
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
                      icon: const Icon(
                        Icons.close,
                        color: Colors.white,
                        size: 24,
                      ),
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
                          'Back to Return Product',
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

          // ── SCROLLABLE BODY (CUSTOMER DETAILS UNDER SHOW / MATCHES LOCATION SHIFTED & RETURN PRODUCT) ─────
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
                   

                    

                    // RETURN PRODUCT DETAILS (4-COLUMN GRID)
                    _buildReturnProductDetailsCard(context),

                    // ORDER / ACKNOWLEDGMENT DETAILS
                    const Divider(color: Color(0xFFEBEBEB), height: 32),
                    _buildOrderDetailsSection(context),

                    // CANCELLED DETAILS (IF APPLICABLE)
                    if (activity.returnStatus.toLowerCase() == 'cancelled' ||
                        activity.calledStatus.toLowerCase() == 'cancelled' ||
                        (activity.cancelledByName.isNotEmpty && activity.cancelledByName != '-') ||
                        (activity.cancellationReason.isNotEmpty && activity.cancellationReason != '-')) ...[
                      const Divider(color: Color(0xFFEBEBEB), height: 32),
                      _buildCancelledDetailsSection(context),
                    ],

                    // RESCHEDULED DETAILS (IF APPLICABLE)
                    if (activity.returnStatus.toLowerCase() == 'rescheduled' ||
                        activity.calledStatus.toLowerCase() == 'rescheduled' ||
                        (activity.rescheduledByName.isNotEmpty && activity.rescheduledByName != '-') ||
                        (activity.rescheduledDate.isNotEmpty && activity.rescheduledDate != '-') ||
                        (activity.phoneOrderRescheduledDate.isNotEmpty && activity.phoneOrderRescheduledDate != '-')) ...[
                      const Divider(color: Color(0xFFEBEBEB), height: 32),
                      _buildRescheduledDetailsSection(context),
                    ],

                    // ORDERED PRODUCTS (IF PRESENT)
                    _buildOrderedProductsSection(context),
                    const Divider(color: Color(0xFFEBEBEB), height: 32),
                     // CUSTOMER DETAILS (5-COLUMN GRID)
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
    // Row 1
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

    // Row 2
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
    } else if (activity.addedCustomerDeliveryDay.isNotEmpty) {
      serviceDay = activity.addedCustomerDeliveryDay.join(', ');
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

    final buildingName = activity.customerBuildingName.isNotEmpty
        ? activity.customerBuildingName
        : (activity.addedByBuildingName.isNotEmpty
            ? activity.addedByBuildingName
            : '-');

    // Row 3
    final buildingNumber = activity.buildingNumber.isNotEmpty
        ? activity.buildingNumber
        : (activity.addedByBuildingNumber.isNotEmpty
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

    // Row 4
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
                child:
                    _buildDetailItem('Building Location', buildingLocation)),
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
  // 2. RETURN PRODUCT DETAILS SECTION (4-COLUMN GRID)
  // ───────────────────────────────────────────────────────────────────────────
  Widget _buildReturnProductDetailsCard(BuildContext context) {
    final imageToDisplay = activity.photo ?? activity.transactionImage;

    return Container(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Return Product Details',
            style: GoogleFonts.poppins(
              color: black1111,
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 16),

          // Multi-column layout for return product details
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Column 1: Products List
              Expanded(
                child: Container(
                  padding: const EdgeInsets.only(right: 16),
                  decoration: const BoxDecoration(
                    border: Border(
                      right: BorderSide(color: Colors.grey, width: 0.2),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Products',
                        style: GoogleFonts.poppins(
                          color: black5454,
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ..._buildReturnProductNames(activity),
                    ],
                  ),
                ),
              ),

              // Column 2: Quantities
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: const BoxDecoration(
                    border: Border(
                      right: BorderSide(color: Colors.grey, width: 0.2),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Quantity',
                        style: GoogleFonts.poppins(
                          color: black5454,
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ..._buildReturnProductQuantities(activity),
                    ],
                  ),
                ),
              ),

              // Column 3: Return Date & View Image
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: const BoxDecoration(
                    border: Border(
                      right: BorderSide(color: Colors.grey, width: 0.2),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDetailItem('Return Date',
                          _formatReturnDate(activity.returnDate)),
                      // View Image Button
                      if (imageToDisplay != null) ...[
                        const SizedBox(height: 16),
                        InkWell(
                          onTap: () => _showImageViewer(
                              context, imageToDisplay, activity.id),
                          child: Container(
                            decoration: const BoxDecoration(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(8)),
                              color: Color(0xffDBF3FF),
                            ),
                            width: 181,
                            height: 41,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.image_outlined,
                                  size: 18,
                                  color: Color(0xff2C3F9D),
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  'View Image',
                                  style: GoogleFonts.poppins(
                                    color: const Color(0xff2C3F9D),
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14,
                                  ),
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

              // Column 4: Added Agent & Assigned to
              Expanded(
                child: Container(
                  padding: const EdgeInsets.only(left: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDetailItem('Booking Agent',
                          activity.agentName.isNotEmpty ? activity.agentName : '-'),
                      const SizedBox(height: 16),
                      _buildDetailItem(
                          'Booking Date', _getBookingDateTime(activity)),
                      const SizedBox(height: 16),
                      _buildAssignedToSection(activity),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Helper method to build product names for return product
  List<Widget> _buildReturnProductNames(ActivityModel activity) {
    List<Widget> productNames = [];

    try {
      if (activity.productReturnData != null) {
        // Handle five gallon bottle returns
        final fiveGallonData = activity.productReturnData!['fiveGallonBottle'];
        if (fiveGallonData != null && fiveGallonData is Map) {
          final returnQuantity =
              fiveGallonData['return'] ?? fiveGallonData['quantity'];
          if (returnQuantity != null && returnQuantity > 0) {
            productNames.add(
              Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Text(
                  'Five Gallon Bottle',
                  style: GoogleFonts.poppins(
                    color: black1111,
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                ),
              ),
            );
          }
        }

        // Handle other product returns
        final products = activity.productReturnData!['products'];
        if (products != null && products is Map) {
          products.forEach((productName, productData) {
            if (productData is Map) {
              final returnQuantity =
                  productData['return'] ?? productData['quantity'];
              if (returnQuantity != null && returnQuantity > 0) {
                productNames.add(
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: Text(
                      productName.toString(),
                      style: GoogleFonts.poppins(
                        color: black1111,
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                    ),
                  ),
                );
              }
            }
          });
        }
      }

      // Fallback if productReturnData was not found or yielded nothing
      if (productNames.isEmpty) {
        if (activity.fiveGallon.isNotEmpty &&
            activity.fiveGallon != '0' &&
            activity.fiveGallon != '-') {
          productNames.add(
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Text(
                'Five Gallon Bottle',
                style: GoogleFonts.poppins(
                  color: black1111,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
            ),
          );
        }
        if (activity.minidispenser.isNotEmpty &&
            activity.minidispenser != '0' &&
            activity.minidispenser != '-') {
          productNames.add(
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Text(
                'Mini Dispenser',
                style: GoogleFonts.poppins(
                  color: black1111,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
            ),
          );
        }
        if (activity.bottleRack.isNotEmpty &&
            activity.bottleRack != '0' &&
            activity.bottleRack != '-') {
          productNames.add(
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Text(
                'Bottle Rack',
                style: GoogleFonts.poppins(
                  color: black1111,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
            ),
          );
        }
        if (activity.hotcoolDispenser.isNotEmpty &&
            activity.hotcoolDispenser != '0' &&
            activity.hotcoolDispenser != '-') {
          productNames.add(
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Text(
                'Hot & Cool Dispenser',
                style: GoogleFonts.poppins(
                  color: black1111,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
            ),
          );
        }
      }
    } catch (e) {
      print('Error building return product names: $e');
    }

    if (productNames.isEmpty) {
      productNames.add(
        Text(
          'No products',
          style: GoogleFonts.poppins(
            color: black5454,
            fontSize: 14,
          ),
        ),
      );
    }

    return productNames;
  }

  // Helper method to build product quantities for return product
  List<Widget> _buildReturnProductQuantities(ActivityModel activity) {
    List<Widget> quantities = [];

    try {
      if (activity.productReturnData != null) {
        // Handle five gallon bottle returns
        final fiveGallonData = activity.productReturnData!['fiveGallonBottle'];
        if (fiveGallonData != null && fiveGallonData is Map) {
          final returnQuantity =
              fiveGallonData['return'] ?? fiveGallonData['quantity'];
          if (returnQuantity != null && returnQuantity > 0) {
            quantities.add(
              Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Text(
                  returnQuantity.toString(),
                  style: GoogleFonts.poppins(
                    color: black1111,
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                ),
              ),
            );
          }
        }

        // Handle other product returns
        final products = activity.productReturnData!['products'];
        if (products != null && products is Map) {
          products.forEach((productName, productData) {
            if (productData is Map) {
              final returnQuantity =
                  productData['return'] ?? productData['quantity'];
              if (returnQuantity != null && returnQuantity > 0) {
                quantities.add(
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: Text(
                      returnQuantity.toString(),
                      style: GoogleFonts.poppins(
                        color: black1111,
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                    ),
                  ),
                );
              }
            }
          });
        }
      }

      // Fallback
      if (quantities.isEmpty) {
        if (activity.fiveGallon.isNotEmpty &&
            activity.fiveGallon != '0' &&
            activity.fiveGallon != '-') {
          quantities.add(
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Text(
                activity.fiveGallon,
                style: GoogleFonts.poppins(
                  color: black1111,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
            ),
          );
        }
        if (activity.minidispenser.isNotEmpty &&
            activity.minidispenser != '0' &&
            activity.minidispenser != '-') {
          quantities.add(
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Text(
                activity.minidispenser,
                style: GoogleFonts.poppins(
                  color: black1111,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
            ),
          );
        }
        if (activity.bottleRack.isNotEmpty &&
            activity.bottleRack != '0' &&
            activity.bottleRack != '-') {
          quantities.add(
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Text(
                activity.bottleRack,
                style: GoogleFonts.poppins(
                  color: black1111,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
            ),
          );
        }
        if (activity.hotcoolDispenser.isNotEmpty &&
            activity.hotcoolDispenser != '0' &&
            activity.hotcoolDispenser != '-') {
          quantities.add(
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Text(
                activity.hotcoolDispenser,
                style: GoogleFonts.poppins(
                  color: black1111,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
            ),
          );
        }
      }
    } catch (e) {
      print('Error building return product quantities: $e');
    }

    if (quantities.isEmpty) {
      quantities.add(
        Text(
          '-',
          style: GoogleFonts.poppins(
            color: black5454,
            fontSize: 14,
          ),
        ),
      );
    }

    return quantities;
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
    if (hasStaff && role.isNotEmpty) {
      displayText = '$staffNames ($role)';
    } else if (hasStaff) {
      displayText = staffNames;
    } else if (activity.assignedTo.isNotEmpty && activity.assignedTo != '-') {
      displayText = activity.assignedTo;
    } else if (role.isNotEmpty) {
      displayText = role;
    } else if (route.isNotEmpty) {
      displayText = 'Route $route';
    }

    return _buildDetailItem('Assigned to', displayText);
  }

  // ───────────────────────────────────────────────────────────────────────────
  // 3. ORDERED PRODUCTS SECTION (IF PRESENT)
  // ───────────────────────────────────────────────────────────────────────────
  Widget _buildOrderedProductsSection(BuildContext context) {
    if (activity.orderedProductsList == null ||
        activity.orderedProductsList!.isEmpty) {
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
        ...activity.orderedProductsList!.entries.map((entry) {
          final productName = entry.key;
          final details = entry.value;
          String qty = '-';
          if (details is Map) {
            qty = (details['quantity'] ?? details['QUANTITY'] ?? '-').toString();
          } else {
            qty = details.toString();
          }
          return Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Row(
              children: [
                SizedBox(
                  width: 200,
                  child: Text(
                    productName,
                    style: GoogleFonts.poppins(
                      color: black5454,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                Text(
                  qty,
                  style: GoogleFonts.poppins(
                    color: black1111,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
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
            Expanded(child: _buildDetailItem('New Rescheduled Date', rescheduledDate, valueColor: const Color(0xff1B53B0))),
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
  // ORDER / ACKNOWLEDGMENT DETAILS SECTION (5-COLUMN GRID)
  // ───────────────────────────────────────────────────────────────────────────
  Widget _buildOrderDetailsSection(BuildContext context) {
    // Acknowledgment Status
    final ackStatus = activity.acknowledgmentStatus.trim().isNotEmpty &&
            activity.acknowledgmentStatus.trim() != '-'
        ? activity.acknowledgmentStatus.trim()
        : '-';

    // Acknowledgment Date
    final ackDate = activity.acknowledgedAt.isNotEmpty &&
            activity.acknowledgedAt != '-'
        ? activity.acknowledgedAt
        : '-';

    // Accepted By (the person who acknowledged the task)
    final acceptedBy = activity.acknowledgedBy.isNotEmpty &&
            activity.acknowledgedBy != '-'
        ? activity.acknowledgedBy
        : '-';

    // Assigned To (staff name + role)
    final hasStaff = activity.assignedStaffName.isNotEmpty;
    final staffNames = hasStaff ? activity.assignedStaffName.join(', ') : '';
    final assignedRole = activity.role.isNotEmpty && activity.role != '-'
        ? activity.role
        : '';
    String assignedTo = '-';
    if (hasStaff && assignedRole.isNotEmpty) {
      assignedTo = '$staffNames ($assignedRole)';
    } else if (hasStaff) {
      assignedTo = staffNames;
    } else if (activity.assignedTo.isNotEmpty && activity.assignedTo != '-') {
      assignedTo = activity.assignedTo;
    } else if (assignedRole.isNotEmpty) {
      assignedTo = assignedRole;
    } else if (activity.assignedRoute.isNotEmpty &&
        activity.assignedRoute != '-') {
      assignedTo = 'Route ${activity.assignedRoute}';
    }

    // Booking Agent Type
    final bookingAgentType = activity.addedAdminType.isNotEmpty &&
            activity.addedAdminType != '-'
        ? activity.addedAdminType
        : (activity.role.isNotEmpty && activity.role != '-'
            ? activity.role
            : '-');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Order Details',
          style: GoogleFonts.poppins(
            color: black1111,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: _buildDetailItem('Acknowledgment Status', ackStatus),
            ),
            Expanded(
              child: _buildDetailItem('Acknowledgment Date', ackDate),
            ),
            Expanded(
              child: _buildDetailItem('Accepted By', acceptedBy),
            ),
            Expanded(
              child: _buildDetailItem('Assigned To', assignedTo),
            ),
            Expanded(
              child: _buildDetailItem('Booking Agent Type', bookingAgentType),
            ),
          ],
        ),
      ],
    );
  }


  // Helper method for standard detail grid item
  Widget _buildDetailItem(String title, dynamic value, {bool isRed = false, Color? valueColor}) {
    String displayValue = '-';
    if (value != null) {
      if (value is List) {
        displayValue = value.where((e) => e != null && e.toString().trim().isNotEmpty).join(', ');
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
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.poppins(
            color: black5454,
            fontWeight: FontWeight.w400,
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          displayValue,
          style: GoogleFonts.poppins(
            color: textColor,
            fontWeight: FontWeight.w500,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}
