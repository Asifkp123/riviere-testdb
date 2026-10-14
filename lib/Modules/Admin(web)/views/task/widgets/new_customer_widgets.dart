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
// 1. NEW CUSTOMER STATUS FILTER BAR
// =============================================================================
class NewCustomerStatusFilterBar extends StatelessWidget {
  final AdminProvider adminCtrl;
  final double width;

  const NewCustomerStatusFilterBar({
    required this.adminCtrl,
    required this.width,
    super.key,
  });

  static const _statuses = [
    "All",
    "Pending",
    "Active",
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
              final selected = provider.selectedNewCustomerStatusIndex == i;
              return GestureDetector(
                onTap: () async {
                  provider.setSelectedNewCustomerStatusIndex(i, status);
                  provider.fetchInitialNewCustomers(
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
                    queryText: provider.searchNewCustomerController.text,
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
// 2. NEW CUSTOMER STATUS DROPDOWN FILTER
// =============================================================================
class NewCustomerStatusDropdownFilter extends StatelessWidget {
  final AdminProvider adminCtrl;
  final double width;

  const NewCustomerStatusDropdownFilter({
    required this.adminCtrl,
    required this.width,
    super.key,
  });

  static const _statusOptions = [
    'ALL',
    'PENDING',
    'COMPLETED',
    'ACTIVE',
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
            value: provider.selectedNewCustomerStatus.isEmpty
                ? 'ALL'
                : provider.selectedNewCustomerStatus,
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
                provider.setNewCustomerStatus(value == 'ALL' ? '' : value);

                provider.fetchInitialNewCustomers(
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
                  queryText: provider.searchNewCustomerController.text,
                  statusQuery: provider.selectedNewCustomerStatusIndex == 0
                      ? (provider.selectedNewCustomerStatus == 'ALL'
                          ? null
                          : provider.selectedNewCustomerStatus)
                      : provider.selectedNewCustomerStatus,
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
// 3. NEW CUSTOMER FILTER BUTTON (Uses AdminFilterWidget)
// =============================================================================
class NewCustomerFilterButton extends StatelessWidget {
  final AdminProvider adminCtrl;

  const NewCustomerFilterButton({required this.adminCtrl, super.key});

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
      region: (prov.selectedRegionForDSR.isNotEmpty &&
              prov.selectedRegionForDSR != 'All')
          ? prov.selectedRegionForDSR
          : null,
      route: (prov.selectedRouteNoForReport.isNotEmpty &&
              prov.selectedRouteNoForReport != 'Route' &&
              prov.selectedRouteNoForReport != 'All')
          ? prov.selectedRouteNoForReport
          : null,
      staff: currentStaffName,
      status: (prov.selectedNewCustomerStatus.isNotEmpty &&
              prov.selectedNewCustomerStatus != 'All' &&
              prov.selectedNewCustomerStatus != 'ALL')
          ? prov.selectedNewCustomerStatus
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
              statusList: const ['PENDING', 'ACTIVE', 'COMPLETED', 'CANCELLED', 'RESCHEDULED'],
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
                currentProv.setNewCustomerStatus('');
                currentProv.setSelectedNewCustomerStatusIndex(0, 'All');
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

    prov.setNewCustomerStatus(chosenStatus == 'ALL' ? '' : chosenStatus);
    if (chosenStatus == 'PENDING') {
      prov.setSelectedNewCustomerStatusIndex(1, 'Pending');
    } else if (chosenStatus == 'ACTIVE' || chosenStatus == 'COMPLETED') {
      prov.setSelectedNewCustomerStatusIndex(2, 'Active');
    } else if (chosenStatus == 'CANCELLED') {
      prov.setSelectedNewCustomerStatusIndex(3, 'Cancelled');
    } else if (chosenStatus == 'RESCHEDULED') {
      prov.setSelectedNewCustomerStatusIndex(4, 'Rescheduled');
    } else if (chosenStatus == 'ALL') {
      prov.setSelectedNewCustomerStatusIndex(0, 'All');
    } else {
      prov.setSelectedNewCustomerStatusIndex(-1, chosenStatus);
    }

    prov.fetchInitialNewCustomers(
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
      queryText: prov.searchNewCustomerController.text,
      statusQuery: chosenStatus == 'ALL' ? null : chosenStatus,
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasActiveFilters = (adminCtrl.selectedRegionNameForDSR != "All" &&
            adminCtrl.selectedRegionNameForDSR.isNotEmpty) ||
        adminCtrl.routeNumberController.text.isNotEmpty ||
        adminCtrl.fromDate != null ||
        adminCtrl.toDate != null ||
        adminCtrl.selectedStaffForPhoneOrder != null ||
        (adminCtrl.selectedNewCustomerStatus.isNotEmpty &&
            adminCtrl.selectedNewCustomerStatus != 'All' &&
            adminCtrl.selectedNewCustomerStatus != 'ALL');

    return ReportFilterButton(
      onTap: () => _openFilterDialog(context),
      hasActiveFilters: hasActiveFilters,
    );
  }
}

// =============================================================================
// APPLIED FILTERS CHIPS FOR NEW CUSTOMER
// =============================================================================
class NewCustomerAppliedFiltersWidget extends StatelessWidget {
  final AdminProvider adminCtrl;

  const NewCustomerAppliedFiltersWidget({required this.adminCtrl, super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> activeFilters = [];

    if (adminCtrl.selectedRegionNameForDSR != "All" && adminCtrl.selectedRegionNameForDSR.isNotEmpty) {
      activeFilters.add('Region: ${adminCtrl.selectedRegionNameForDSR}');
    }

    if (adminCtrl.routeNumberController.text.isNotEmpty) {
      activeFilters.add('Route: ${adminCtrl.routeNumberController.text}');
    } else if (adminCtrl.selectedRouteNoForReport != 'Route' && adminCtrl.selectedRouteNoForReport.isNotEmpty) {
      activeFilters.add('Route: ${adminCtrl.selectedRouteNoForReport}');
    }

    if (adminCtrl.selectedNewCustomerStatus.isNotEmpty &&
        adminCtrl.selectedNewCustomerStatus != 'All' &&
        adminCtrl.selectedNewCustomerStatus != 'ALL') {
      activeFilters.add('Status: ${adminCtrl.selectedNewCustomerStatus}');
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
// 4. NEW CUSTOMER CARD LIST VIEW (Matches Customer Care Activity Cards Layout)
// =============================================================================
class NewCustomerCardListView extends StatelessWidget {
  final List<ActivityModel> customers;
  final Function(ActivityModel) onViewDetails;

  const NewCustomerCardListView({
    required this.customers,
    required this.onViewDetails,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    if (customers.isEmpty) {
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
      itemCount: customers.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final task = customers[index];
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
            child: NewCustomerCardItem(task: task),
          ),
        );
      },
    );
  }
}

/// Helper to format datetime strings, timestamps or date objects into 'dd/MM/yyyy hh:mm a'
String _formatDateTimeString(dynamic raw) {
  if (raw == null) return '-';
  if (raw is DateTime) {
    return DateFormat('dd/MM/yyyy hh:mm a').format(raw);
  }
  final str = raw.toString().trim();
  if (str.isEmpty || str == '-' || str.toLowerCase() == 'null') return '-';

  DateTime? dt = DateTime.tryParse(str);

  if (dt == null) {
    final intVal = int.tryParse(str);
    if (intVal != null && intVal > 100000000000) {
      dt = DateTime.fromMillisecondsSinceEpoch(intVal);
    }
  }

  if (dt == null) {
    final formats = [
      'dd MMM yyyy, hh:mm a',
      'dd MMM yyyy hh:mm a',
      'dd/MM/yyyy hh:mm:ss a',
      'dd/MM/yyyy hh:mm a',
      'dd/MM/yyyy HH:mm',
      'dd/MM/yyyy',
      'dd-MM-yyyy hh:mm:ss a',
      'dd-MM-yyyy hh:mm a',
      'dd-MM-yyyy HH:mm',
      'dd-MM-yyyy',
      'yyyy-MM-dd HH:mm:ss',
      'yyyy-MM-dd HH:mm:ss.SSS',
      'yyyy-MM-dd',
      'd/M/yyyy h:mm a',
      'd/M/yyyy',
    ];
    for (final f in formats) {
      try {
        dt = DateFormat(f).parseLoose(str);
        break;
      } catch (_) {}
    }
  }

  if (dt != null) {
    return DateFormat('dd/MM/yyyy hh:mm a').format(dt);
  }

  return str;
}

// ─────────────────────────────────────────────────────────────────────────────
// NEW CUSTOMER CARD ITEM WIDGET
// ─────────────────────────────────────────────────────────────────────────────
class NewCustomerCardItem extends StatelessWidget {
  final ActivityModel task;

  const NewCustomerCardItem({required this.task, super.key});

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
        return '${t.date} ${t.time.isNotEmpty && t.time != '-' ? t.time : ''}'.trim();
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

  Widget _buildProcessStatusBadge(ActivityModel t) {
    final status = (t.customerStatus.isNotEmpty && t.customerStatus != '-')
        ? t.customerStatus
        : (t.calledStatus.isNotEmpty ? t.calledStatus : 'Pending');

    Color color;
    IconData icon;

    switch (status.trim().toUpperCase()) {
      case 'ACTIVE':
      case 'COMPLETED':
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
      case 'REASSIGN':
      case 'REASSIGNED':
        color = const Color(0xFFE65100);
        icon = Icons.assignment_return_outlined;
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
    final orderId = task.orderNumber.isNotEmpty && task.orderNumber != '-'
        ? task.orderNumber
        : (task.phoneOrderId.isNotEmpty && task.phoneOrderId != '-'
            ? task.phoneOrderId
            : (task.id.isNotEmpty && task.id != '-' ? task.id : ''));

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
                : (task.addedCustomerBuildingLocation.isNotEmpty ? task.addedCustomerBuildingLocation : '-')));

    String buildingStr = '';
    if (task.customerBuildingName.isNotEmpty && task.customerBuildingName != '-') {
      buildingStr += task.customerBuildingName;
    } else if (task.addedByBuildingName.isNotEmpty && task.addedByBuildingName != '-') {
      buildingStr += task.addedByBuildingName;
    }

    final bNo = task.buildingNumber.isNotEmpty && task.buildingNumber != '-'
        ? task.buildingNumber
        : (task.addedByBuildingNumber.isNotEmpty && task.addedByBuildingNumber != '-'
            ? task.addedByBuildingNumber
            : '');
    if (bNo.isNotEmpty) {
      if (buildingStr.isNotEmpty) {
        if (!buildingStr.contains(bNo)) {
          buildingStr += ' ($bNo)';
        }
      } else {
        buildingStr = bNo;
      }
    }

    final floorStr = task.customerFloorNo.isNotEmpty && task.customerFloorNo != '-'
        ? task.customerFloorNo
        : (task.addedCustomerFloorNumber.isNotEmpty ? task.addedCustomerFloorNumber : '-');

    final roomStr = task.customerRoomNo.isNotEmpty && task.customerRoomNo != '-'
        ? task.customerRoomNo
        : (task.addedCustomerRoomNumber.isNotEmpty ? task.addedCustomerRoomNumber : '-');

    final agentStr = task.addedAdminType.isNotEmpty && task.addedAdminType.toLowerCase() != 'customer care'
        ? task.addedAdminType
        : (task.agentName.isNotEmpty ? task.agentName : (task.role.isNotEmpty ? task.role : '-'));

    final bookingDateStr = _getCardBookingDateTime(task);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Left Icon Avatar
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: const Color(0xFFEBF6FD),
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.all(9),
          child: Image.asset(
            'assets/web/icons/newCusBlkColor.jpg',
            width: 24,
            height: 24,
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) => const Icon(
              Icons.person_add_alt_1_outlined,
              size: 22,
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
              // Row 1: Message
              Text(
                task.customerMessage.isNotEmpty
                    ? task.customerMessage
                    : (task.remarks.isNotEmpty ? task.remarks : 'No message'),
                style: GoogleFonts.poppins(
                  color: black1111,
                  fontWeight: FontWeight.w500,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 8),

              // Row 2: SL #, Call type icon, Channel icon, Customer Name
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
                    'assets/web/icons/newCusBlkColor.jpg',
                    width: 16,
                    height: 16,
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) => const Icon(
                      Icons.person_add_alt_1,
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

              // Row 3: Metadata Wrap (Order, Code, Route, Location, Building, Floor, Room, Agent)
              Wrap(
                spacing: 16,
                runSpacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  if (orderId.isNotEmpty && orderId != '-')
                    _buildCardMetaItem(Icons.confirmation_number_outlined, 'Order: $orderId'),
                  if (customerCode != '-')
                    _buildCardMetaItem(Icons.receipt_long_outlined, customerCode),
                  if (routeStr != '-')
                    _buildCardMetaItem(Icons.alt_route, routeStr),
                  if (locationStr != '-')
                    _buildCardMetaItem(Icons.location_on_outlined, locationStr),
                  if (buildingStr.isNotEmpty)
                    _buildCardMetaItem(Icons.apartment, buildingStr),
                  if (floorStr != '-')
                    _buildCardMetaItem(Icons.layers_outlined, floorStr),
                  if (roomStr != '-')
                    _buildCardMetaItem(Icons.meeting_room_outlined, roomStr),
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

        // Right Column: Date, Effective Date, Accepted Info, Badges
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
                    task.acknowledgmentStatus.trim().toUpperCase() == 'REJECTED'
                        ? 'Rejected Date: ${_formatDateTimeString(task.acknowledgedAt)}'
                        : 'Accepted Date: ${_formatDateTimeString(task.acknowledgedAt)}',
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
            if (task.acknowledgedBy.isNotEmpty && task.acknowledgedBy != '-') ...[
              const SizedBox(height: 2),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.person_outline, size: 13, color: Color(0xFF1976D2)),
                  const SizedBox(width: 4),
                  Text(
                    task.acknowledgmentStatus.trim().toUpperCase() == 'REJECTED'
                        ? 'Rejected Staff: ${task.acknowledgedBy}'
                        : 'Accepted Staff: ${task.acknowledgedBy}',
                    style: GoogleFonts.poppins(
                      color: const Color(0xFF1976D2),
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
            if (task.rejectionRemark != null &&
                task.rejectionRemark!.trim().isNotEmpty &&
                task.rejectionRemark != '-' &&
                task.rejectionRemark != 'null') ...[
              const SizedBox(height: 2),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.info_outline, size: 13, color: Color(0xFFC62828)),
                  const SizedBox(width: 4),
                  Text(
                    'Reason: ${task.rejectionRemark!.trim()}',
                    style: GoogleFonts.poppins(
                      color: const Color(0xFFC62828),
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
                _buildProcessStatusBadge(task),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

// =============================================================================
// 5. NEW CUSTOMER PAGINATION BAR (Customer Care Minimal Red Pagination Style)
// =============================================================================
class NewCustomerPaginationBar extends StatelessWidget {
  final AdminProvider? adminCtrl;
  final double? width;

  const NewCustomerPaginationBar({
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
        final isSelected = provider.newCustomerPageSize == value;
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
      if (newValue != null && newValue != provider.newCustomerPageSize) {
        provider.newCustomerPageSize = newValue;
        provider.fetchInitialNewCustomers(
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
          queryText: provider.searchNewCustomerController.text,
          statusQuery: provider.selectedNewCustomerStatusIndex == 0
              ? (provider.selectedNewCustomerStatus == "ALL"
                  ? null
                  : provider.selectedNewCustomerStatus)
              : provider.selectedNewCustomerStatus,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, provider, child) {
        final totalItems = provider.newCustomerDocCount;
        final rowsPerPage = provider.newCustomerPageSize;
        final totalPages =
            totalItems > 0 ? (totalItems / rowsPerPage).ceil() : 1;
        final currentPg =
            (provider.newCustomerCurrentPageIndex + 1).clamp(1, totalPages);

        return ReportPaginationWidget(
          currentPage: currentPg,
          totalPages: totalPages,
          rowsPerPage: rowsPerPage,
          onPageChanged: (page) {
            provider.fetchNewCustomersAtPage(page - 1);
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
// 6. FULL NEW CUSTOMER DETAILS PAGE VIEW (Following Location Shifted & Return Product Grid)
// =============================================================================
class NewCustomerDetailsPageView extends StatelessWidget {
  final ActivityModel activity;
  final VoidCallback onBack;

  const NewCustomerDetailsPageView({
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
        return '${task.date} ${task.time.isNotEmpty && task.time != '-' ? task.time : ''}'.trim();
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
                          'Back to New Customers',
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

          // ── SCROLLABLE BODY (MATCHES LOCATION SHIFTED & RETURN PRODUCT DETAILS DESIGN) ─────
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
                    // 1. ORDER DETAILS SECTION
                    _buildOrderDetailsSection(context),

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

                    // 2. CUSTOMER DETAILS (5-COLUMN GRID)
                    _buildCustomerDetailsSection(context),

                    // 3. ORDERED PRODUCTS SECTION
                    _buildOrderedProductsSection(context),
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
  // 1. ORDER DETAILS (5-COLUMN GRID)
  // ───────────────────────────────────────────────────────────────────────────
  Widget _buildOrderDetailsSection(BuildContext context) {
    final orderId = activity.orderNumber.isNotEmpty && activity.orderNumber != '-'
        ? activity.orderNumber
        : (activity.phoneOrderId.isNotEmpty && activity.phoneOrderId != '-'
            ? activity.phoneOrderId
            : (activity.id.isNotEmpty && activity.id != '-' ? activity.id : '-'));

    final bookingAgent = activity.agentName.isNotEmpty && activity.agentName != '-'
        ? activity.agentName
        : (activity.addedAdminType.isNotEmpty
            ? activity.addedAdminType
            : (activity.role.isNotEmpty ? activity.role : '-'));

    final addedBy = activity.addedAdminType.isNotEmpty && activity.addedAdminType != '-'
        ? activity.addedAdminType
        : (activity.agentName.isNotEmpty && activity.agentName != '-'
            ? activity.agentName
            : (activity.role.isNotEmpty ? activity.role : '-'));

    final bookingDate = _getBookingDateTime(activity);

    final deliveryDate = activity.deliveryDate.isNotEmpty && activity.deliveryDate != '-'
        ? activity.deliveryDate
        : (activity.date.isNotEmpty && activity.date != '-' ? activity.date : '-');

    final deliveryTime = activity.deliveryTime.isNotEmpty && activity.deliveryTime != '-'
        ? activity.deliveryTime
        : (activity.phoneOrderDeliveryTime.isNotEmpty && activity.phoneOrderDeliveryTime != '-'
            ? activity.phoneOrderDeliveryTime
            : (activity.time.isNotEmpty && activity.time != '-' ? activity.time : '-'));

    final currentStatus = activity.customerStatus.isNotEmpty && activity.customerStatus != '-'
        ? activity.customerStatus
        : (activity.phoneOrderDeliveryStatus.isNotEmpty && activity.phoneOrderDeliveryStatus != '-'
            ? activity.phoneOrderDeliveryStatus
            : (activity.calledStatus.isNotEmpty ? activity.calledStatus : 'PENDING'));

    final assignedRoute = activity.assignedRoute.isNotEmpty && activity.assignedRoute != '-'
        ? activity.assignedRoute
        : (activity.customerRoute.isNotEmpty ? activity.customerRoute : '-');

    final assignedStaff = activity.assignedStaffName.isNotEmpty
        ? activity.assignedStaffName.join(', ')
        : (activity.assignedTo.isNotEmpty && activity.assignedTo != '-'
            ? activity.assignedTo
            : '-');

    final isRejected = activity.acknowledgmentStatus.trim().toUpperCase() == 'REJECTED';

    final ackStatus = activity.acknowledgmentStatus.isNotEmpty && activity.acknowledgmentStatus != '-'
        ? activity.acknowledgmentStatus
        : '-';

    final ackBy = activity.acknowledgedBy.isNotEmpty && activity.acknowledgedBy != '-'
        ? activity.acknowledgedBy
        : '-';

    final ackDate = activity.acknowledgedAt.isNotEmpty && activity.acknowledgedAt != '-'
        ? _formatDateTimeString(activity.acknowledgedAt)
        : '-';

    final completedBy = activity.completedBy.isNotEmpty && activity.completedBy != '-'
        ? activity.completedBy
        : '-';

    final completedDate = activity.statusActionDateTime.isNotEmpty && activity.statusActionDateTime != '-'
        ? _formatDateTimeString(activity.statusActionDateTime)
        : '-';

    final rejectionReason = activity.rejectionRemark != null &&
            activity.rejectionRemark!.trim().isNotEmpty &&
            activity.rejectionRemark != '-' &&
            activity.rejectionRemark != 'null'
        ? activity.rejectionRemark!.trim()
        : '';

    final remarks = activity.customerMessage.isNotEmpty && activity.customerMessage != '-'
        ? activity.customerMessage
        : (activity.remarks.isNotEmpty && activity.remarks != '-' ? activity.remarks : '');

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

        // Row 1: Order ID, Task Type, Effective Date, Delivery Time, empty
        Row(
          children: [
            Expanded(child: _buildDetailItem('Order ID', orderId)),
            Expanded(child: _buildDetailItem('Task Type', 'New Customer')),
            Expanded(child: _buildDetailItem('Effective Date', deliveryDate)),
            Expanded(child: _buildDetailItem('Delivery Time', deliveryTime)),
            const Expanded(child: SizedBox()),
          ],
        ),
        const SizedBox(height: 16),

        // Row 2: Booking Agent, Added By, Booking Date, Assigned Route, Assigned Staff
        Row(
          children: [
            Expanded(child: _buildDetailItem('Booking Agent', bookingAgent)),
            Expanded(child: _buildDetailItem('Added By', addedBy)),
            Expanded(child: _buildDetailItem('Booking Date', bookingDate)),
            Expanded(child: _buildDetailItem('Assigned Route', assignedRoute)),
            Expanded(child: _buildDetailItem('Assigned Staff', assignedStaff)),
          ],
        ),
        const SizedBox(height: 16),

        // Row 3: Status, Acknowledgment Status, Acknowledged By, Acknowledgement Date & Time, Completed By
        Row(
          children: [
            Expanded(child: _buildDetailItem('Status', currentStatus)),
            Expanded(
              child: _buildDetailItem(
                'Acknowledgment Status',
                ackStatus,
                isRed: isRejected,
                valueColor: isRejected ? const Color(0xFFC62828) : null,
              ),
            ),
            Expanded(child: _buildDetailItem('Acknowledged By', ackBy)),
            Expanded(child: _buildDetailItem('Acknowledgement Date & Time', ackDate)),
            Expanded(child: _buildDetailItem('Completed By', completedBy)),
          ],
        ),
        const SizedBox(height: 16),

        // Row 4: Completed Date, Rejection Reason (if present), Remarks (if present), empty slots
        Row(
          children: [
            Expanded(child: _buildDetailItem('Completed Date', completedDate)),
            if (rejectionReason.isNotEmpty)
              Expanded(child: _buildDetailItem('Rejection Reason', rejectionReason, isRed: true))
            else if (remarks.isNotEmpty)
              Expanded(child: _buildDetailItem('Remarks', remarks))
            else
              const Expanded(child: SizedBox()),
            if (rejectionReason.isNotEmpty && remarks.isNotEmpty)
              Expanded(child: _buildDetailItem('Remarks', remarks))
            else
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
  // 2. CUSTOMER DETAILS (5-COLUMN GRID)
  // ───────────────────────────────────────────────────────────────────────────
  Widget _buildCustomerDetailsSection(BuildContext context) {
    // 1. Row 1 Data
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

    // 2. Row 2 Data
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
    } else if (activity.addedCustomerDeliveryDay.isNotEmpty) {
      serviceDay = activity.addedCustomerDeliveryDay.join(', ');
    } else if (activity.deliveryDays.isNotEmpty) {
      serviceDay = activity.deliveryDays.join(', ');
    }

    final requiredBottles = activity.requiredBottles > 0
        ? activity.requiredBottles.toString()
        : (activity.addedCustomerDsr > 0
            ? activity.addedCustomerDsr.toString()
            : '-');

    final buildingName = activity.customerBuildingName.isNotEmpty
        ? activity.customerBuildingName
        : (activity.addedByBuildingName.isNotEmpty
            ? activity.addedByBuildingName
            : '-');

    // 3. Row 3 Data
    final buildingNumber = activity.buildingNumber.isNotEmpty
        ? activity.buildingNumber
        : (activity.addedByBuildingNumber.isNotEmpty
            ? activity.addedByBuildingNumber
            : '-');

    final floorNumber = activity.customerFloorNo.isNotEmpty
        ? activity.customerFloorNo
        : (activity.addedCustomerFloorNumber.isNotEmpty
            ? activity.addedCustomerFloorNumber
            : (activity.shiftedFloor.isNotEmpty ? activity.shiftedFloor : '-'));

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

    // 4. Row 4 Data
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

        // First Row: Region, Route, Location, Customer Type, Customer Name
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

        // Second Row: Mobile Number, Whatsapp Number, Service Day, Required Bottles, Building Name
        Row(
          children: [
            Expanded(child: _buildDetailItem('Mobile Number', mobileNumber)),
            Expanded(child: _buildDetailItem('Whatsapp Number', whatsappNumber)),
            Expanded(child: _buildDetailItem('Service Day', serviceDay)),
            Expanded(child: _buildDetailItem('Required Bottles', requiredBottles)),
            Expanded(child: _buildDetailItem('Building Name', buildingName)),
          ],
        ),
        const SizedBox(height: 16),

        // Third Row: Building Number, Floor Number, Room Number, Building Location, Street Name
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

        // Fourth Row: Email, DND Status, Customer Code/ID, Section, Channel
        Row(
          children: [
            Expanded(child: _buildDetailItem('Email', email)),
            Expanded(child: _buildDetailItem('DND Status', dndStatus)),
            Expanded(child: _buildDetailItem(activity.customerCodeOrIdLabel, customerId)),
            Expanded(child: _buildDetailItem('Section', activity.section.isNotEmpty ? activity.section : '-')),
            Expanded(child: _buildDetailItem('Channel', activity.selectedChannel.isNotEmpty ? activity.selectedChannel : '-')),
          ],
        ),
      ],
    );
  }

  // ───────────────────────────────────────────────────────────────────────────
  // 2. ORDERED PRODUCTS SECTION
  // ───────────────────────────────────────────────────────────────────────────
  Widget _buildOrderedProductsSection(BuildContext context) {
    final List<Map<String, String>> products = [];
    if (activity.orderedProductsList != null && activity.orderedProductsList!.isNotEmpty) {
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
    } else if (activity.addedCustomerDsr > 0) {
      products.add({
        'name': 'Filled Five Gallon Bottle',
        'qty': activity.addedCustomerDsr.toString(),
      });
    }

    if (products.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
              color: black5454,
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
              fontSize: 14,
              decoration: isClickable ? TextDecoration.underline : TextDecoration.none,
            ),
          ),
        ],
      ),
    );
  }
}
