import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/widgets/admin_filter_widget.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Modules/Customer Care (Web)/modalClass/activityModel.dart';


// =============================================================================
// 1. EXISTING CUSTOMER STATUS FILTER BAR
// =============================================================================
class ExistingCustomerStatusFilterBar extends StatelessWidget {
  final AdminProvider adminCtrl;
  final double width;

  const ExistingCustomerStatusFilterBar({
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
              final selected = provider.selectedExistingCustomerStatusIndex == i;
              return GestureDetector(
                onTap: () async {
                  provider.setSelectedExistingCustomerStatusIndex(i, status);
                  provider.setExistingCustomerStatus(i == 0 ? '' : status.toUpperCase());
                  provider.fetchInitialExistingCustomers(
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
                    queryText: provider.searchExistingCustomerController.text,
                    statusQuery: i == 0 ? 'ALL' : status.toUpperCase(),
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
// 2. EXISTING CUSTOMER STATUS DROPDOWN FILTER
// =============================================================================
class ExistingCustomerStatusDropdownFilter extends StatelessWidget {
  final AdminProvider adminCtrl;
  final double width;

  const ExistingCustomerStatusDropdownFilter({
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
            value: provider.selectedExistingCustomerStatus.isEmpty
                ? 'ALL'
                : provider.selectedExistingCustomerStatus,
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
                provider.setExistingCustomerStatus(value == 'ALL' ? '' : value);
                if (value == 'PENDING') {
                  provider.setSelectedExistingCustomerStatusIndex(1, 'Pending');
                } else if (value == 'COMPLETED' || value == 'ACTIVE') {
                  provider.setSelectedExistingCustomerStatusIndex(2, 'Active');
                } else if (value == 'CANCELLED') {
                  provider.setSelectedExistingCustomerStatusIndex(3, 'Cancelled');
                } else if (value == 'RESCHEDULED') {
                  provider.setSelectedExistingCustomerStatusIndex(4, 'Rescheduled');
                } else if (value == 'ALL') {
                  provider.setSelectedExistingCustomerStatusIndex(0, 'All');
                } else {
                  provider.setSelectedExistingCustomerStatusIndex(-1, value);
                }

                provider.fetchInitialExistingCustomers(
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
                  queryText: provider.searchExistingCustomerController.text,
                  statusQuery: value == 'ALL' ? null : value,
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
// 3. EXISTING CUSTOMER FILTER BUTTON
// =============================================================================
class ExistingCustomerFilterButton extends StatelessWidget {
  final AdminProvider adminCtrl;

  const ExistingCustomerFilterButton({required this.adminCtrl, super.key});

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
      region: (prov.selectedRegionNameForDSR.isNotEmpty &&
              prov.selectedRegionNameForDSR != 'All')
          ? prov.selectedRegionNameForDSR
          : ((prov.selectedRegionForDSR.isNotEmpty &&
                  prov.selectedRegionForDSR != 'All')
              ? prov.selectedRegionForDSR
              : null),
      route: (prov.selectedRouteNoForReport.isNotEmpty &&
              prov.selectedRouteNoForReport != 'Route' &&
              prov.selectedRouteNoForReport != 'All')
          ? prov.selectedRouteNoForReport
          : null,
      staff: currentStaffName,
      status: (prov.selectedExistingCustomerStatus.isNotEmpty &&
              prov.selectedExistingCustomerStatus != 'All' &&
              prov.selectedExistingCustomerStatus != 'ALL')
          ? prov.selectedExistingCustomerStatus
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
                currentProv.setExistingCustomerStatus('');
                currentProv.setSelectedExistingCustomerStatusIndex(0, 'All');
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

      if (regionId != null) {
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

    prov.setExistingCustomerStatus(chosenStatus == 'ALL' ? '' : chosenStatus);
    if (chosenStatus == 'PENDING') {
      prov.setSelectedExistingCustomerStatusIndex(1, 'Pending');
    } else if (chosenStatus == 'ACTIVE' || chosenStatus == 'COMPLETED') {
      prov.setSelectedExistingCustomerStatusIndex(2, 'Active');
    } else if (chosenStatus == 'CANCELLED') {
      prov.setSelectedExistingCustomerStatusIndex(3, 'Cancelled');
    } else if (chosenStatus == 'RESCHEDULED') {
      prov.setSelectedExistingCustomerStatusIndex(4, 'Rescheduled');
    } else if (chosenStatus == 'ALL') {
      prov.setSelectedExistingCustomerStatusIndex(0, 'All');
    } else {
      prov.setSelectedExistingCustomerStatusIndex(-1, chosenStatus);
    }

    prov.fetchInitialExistingCustomers(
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
      queryText: prov.searchExistingCustomerController.text,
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
        (adminCtrl.selectedExistingCustomerStatus.isNotEmpty &&
            adminCtrl.selectedExistingCustomerStatus != 'All' &&
            adminCtrl.selectedExistingCustomerStatus != 'ALL');

    return ReportFilterButton(
      onTap: () => _openFilterDialog(context),
      hasActiveFilters: hasActiveFilters,
    );
  }
}

// =============================================================================
// APPLIED FILTERS CHIPS FOR EXISTING CUSTOMER
// =============================================================================
class ExistingCustomerAppliedFiltersWidget extends StatelessWidget {
  final AdminProvider adminCtrl;

  const ExistingCustomerAppliedFiltersWidget({required this.adminCtrl, super.key});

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

    if (adminCtrl.selectedExistingCustomerStatus.isNotEmpty &&
        adminCtrl.selectedExistingCustomerStatus != 'All' &&
        adminCtrl.selectedExistingCustomerStatus != 'ALL') {
      activeFilters.add('Status: ${adminCtrl.selectedExistingCustomerStatus}');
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
// 4. EXISTING CUSTOMER CARD LIST VIEW
// =============================================================================
class ExistingCustomerCardListView extends StatelessWidget {
  final List<ActivityModel> customers;
  final ValueChanged<ActivityModel>? onSelectCustomer;
  final ValueChanged<ActivityModel>? onViewDetails;

  const ExistingCustomerCardListView({
    required this.customers,
    this.onSelectCustomer,
    this.onViewDetails,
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
            color: grey5454,
            fontWeight: FontWeight.w500,
          ),
        ),
      );
    }

    return ListView.separated(
      itemCount: customers.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final task = customers[index];
        return InkWell(
          onTap: () {
            if (onViewDetails != null) {
              onViewDetails!(task);
            } else if (onSelectCustomer != null) {
              onSelectCustomer!(task);
            }
          },
          borderRadius: BorderRadius.circular(8),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFFEBEBEB)),
            ),

            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            child: ExistingCustomerCardItem(task: task),
          ),
        );
      },
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// DATE & TIME STRING FORMATTER
// ─────────────────────────────────────────────────────────────────────────────
String _formatDateTimeString(String? raw) {
  if (raw == null) return '-';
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
// EXISTING CUSTOMER CARD ITEM WIDGET
// ─────────────────────────────────────────────────────────────────────────────
class ExistingCustomerCardItem extends StatelessWidget {
  final ActivityModel task;

  const ExistingCustomerCardItem({required this.task, super.key});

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

    switch (status.trim().toUpperCase()) {
      case 'ACCEPTED':
        color = const Color(0xFF4CAF50);
        label = 'Accepted';
        break;
      case 'REJECTED':
      case 'CANCELLED':
        color = const Color(0xFFC62828);
        label = status.trim().toUpperCase() == 'REJECTED' ? 'Rejected' : 'Cancelled';
        break;
      case 'PENDING':
      default:
        color = const Color(0xFFFFB74D);
        label = 'Pending';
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
          const Icon(Icons.hourglass_empty, size: 12, color: Colors.white),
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
    final status = t.calledStatus.isNotEmpty && t.calledStatus != '-'
        ? t.calledStatus
        : (t.customerStatus.isNotEmpty && t.customerStatus != '-'
            ? t.customerStatus
            : 'Pending');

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
      case 'PENDING':
      default:
        color = const Color(0xFFFFB74D);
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
            status.isEmpty ? 'Pending' : status,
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
    final customerId = task.customerCode.isNotEmpty && task.customerCode != '-'
        ? task.customerCode
        : (task.customerId.isNotEmpty && task.customerId != '-'
            ? task.customerId
            : '-');

    final customerName = task.customerName.isNotEmpty && task.customerName != '-'
        ? task.customerName
        : (task.addedByCustomerName.isNotEmpty
            ? task.addedByCustomerName
            : 'No Name');

    final route = task.customerRoute.isNotEmpty && task.customerRoute != '-'
        ? task.customerRoute
        : (task.addedByRoute.isNotEmpty ? task.addedByRoute : '-');

    final location = task.location.isNotEmpty && task.location != '-'
        ? task.location
        : '-';

    final buildingName = task.customerBuildingName.isNotEmpty &&
            task.customerBuildingName != '-'
        ? task.customerBuildingName
        : (task.addedByBuildingName.isNotEmpty
            ? task.addedByBuildingName
            : '-');

    final floor = task.customerFloorNo.isNotEmpty && task.customerFloorNo != '-'
        ? task.customerFloorNo
        : '*';

    final room = task.customerRoomNo.isNotEmpty && task.customerRoomNo != '-'
        ? task.customerRoomNo
        : '*';

    final agentName = task.agentName.isNotEmpty && task.agentName != '-'
        ? task.agentName
        : '-';

    final bookingDate = _getCardBookingDateTime(task);

    final effectiveDate = task.deliveryDate.isNotEmpty && task.deliveryDate != '-'
        ? task.deliveryDate
        : bookingDate;

    final ackStaffStr = task.acknowledgedBy.isNotEmpty && task.acknowledgedBy != '-'
        ? task.acknowledgedBy
        : (task.assignedStaffName.isNotEmpty
            ? task.assignedStaffName.join(', ')
            : (task.assignedTo.isNotEmpty && task.assignedTo != '-'
                ? task.assignedTo
                : (task.attentingBy.isNotEmpty && task.attentingBy != '-'
                    ? task.attentingBy
                    : '')));

    final isRejected = task.acknowledgmentStatus.trim().toUpperCase() == 'REJECTED';

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Left Icon
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: const Color(0xFFE8F1FA),
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.all(9),
          child: Image.asset(
            'assets/web/icons/personBlkColor.jpg',
            width: 24,
            height: 24,
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) => const Icon(
              Icons.person,
              size: 22,
              color: Color(0xFF2C3F9D),
            ),
          ),
        ),
        const SizedBox(width: 14),

        // Center Content
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Line 1: Message
              Text(
                task.customerMessage.isNotEmpty && task.customerMessage != '-'
                    ? task.customerMessage
                    : 'No message',
                style: GoogleFonts.poppins(
                  color: black1111,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 6),

              // Line 2: #SL, Call type icon, Phone icon, Customer Name
              Row(
                children: [
                  Text(
                    '#${task.sl}',
                    style: GoogleFonts.poppins(
                      color: grey5454,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Image.asset(
                    'assets/web/icons/personBlkColor.jpg',
                    width: 14,
                    height: 14,
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) => const Icon(
                      Icons.person,
                      size: 14,
                      color: Color(0xFFE53935),
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Icon(
                    Icons.phone_outlined,
                    size: 14,
                    color: grey5454,
                  ),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      customerName,
                      style: GoogleFonts.poppins(
                        color: black1111,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),

              // Line 3: Meta items (Customer ID/Code, Route, Location, Building, Floor, Room, Agent)
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildCardMetaItem(Icons.badge_outlined, customerId),
                    const SizedBox(width: 12),
                    _buildCardMetaItem(Icons.alt_route, route),
                    const SizedBox(width: 12),
                    _buildCardMetaItem(Icons.location_on_outlined, location),
                    const SizedBox(width: 12),
                    _buildCardMetaItem(Icons.business_outlined, buildingName),
                    const SizedBox(width: 12),
                    _buildCardMetaItem(Icons.layers_outlined, floor),
                    const SizedBox(width: 12),
                    _buildCardMetaItem(Icons.door_front_door_outlined, room),
                    const SizedBox(width: 12),
                    _buildCardMetaItem(
                      Icons.person_outline,
                      agentName,
                      iconColor: const Color(0xFFE53935),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),

        // Right side: Dates & Badges
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.calendar_today_outlined, size: 13, color: grey5454),
                const SizedBox(width: 4),
                Text(
                  'Date: $bookingDate',
                  style: GoogleFonts.poppins(
                    color: grey5454,
                    fontSize: 11,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              'Effective Date: $effectiveDate',
              style: GoogleFonts.poppins(
                color: grey5454,
                fontSize: 11,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 6),
            // ── Acknowledged by Staff Details ──
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  // Staff Name
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.person_outline,
                        size: 13,
                        color: isRejected
                            ? const Color(0xFFC62828)
                            : const Color(0xFF1976D2),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        isRejected
                            ? 'Rejected by: ${ackStaffStr.isNotEmpty && ackStaffStr != '-' ? ackStaffStr : '-'}'
                            : 'Acknowledged by: ${ackStaffStr.isNotEmpty && ackStaffStr != '-' ? ackStaffStr : '-'}',
                        style: GoogleFonts.poppins(
                          color: isRejected
                              ? const Color(0xFFC62828)
                              : const Color(0xFF1976D2),
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  // Date & Time
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        isRejected
                            ? Icons.cancel_outlined
                            : Icons.check_circle_outline,
                        size: 13,
                        color: isRejected
                            ? const Color(0xFFC62828)
                            : const Color(0xFF4CAF50),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        task.acknowledgedAt.isNotEmpty && task.acknowledgedAt != '-'
                            ? (isRejected
                                ? 'Rejected: ${_formatDateTimeString(task.acknowledgedAt)}'
                                : 'Accepted: ${_formatDateTimeString(task.acknowledgedAt)}')
                            : (isRejected ? 'Rejected Date: -' : 'Accepted Date: -'),
                        style: GoogleFonts.poppins(
                          color: isRejected
                              ? const Color(0xFFC62828)
                              : const Color(0xFF2E7D32),
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  if (task.rejectionRemark != null &&
                      task.rejectionRemark!.trim().isNotEmpty &&
                      task.rejectionRemark != '-' &&
                      task.rejectionRemark != 'null') ...[
                    const SizedBox(height: 3),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.info_outline, size: 13, color: Color(0xFFC62828)),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            'Reason: ${task.rejectionRemark!.trim()}',
                            style: GoogleFonts.poppins(
                              color: const Color(0xFFC62828),
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildProcessStatusBadge(task),
                const SizedBox(width: 6),
                _buildAcknowledgmentBadge(task.acknowledgmentStatus),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

// =============================================================================
// 5. EXISTING CUSTOMER PAGINATION BAR
// =============================================================================
class ExistingCustomerPaginationBar extends StatelessWidget {
  final AdminProvider? adminCtrl;
  final double? width;

  const ExistingCustomerPaginationBar({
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
        final isSelected = provider.existingCustomerPageSize == value;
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
      if (newValue != null && newValue != provider.existingCustomerPageSize) {
        provider.existingCustomerPageSize = newValue;
        provider.fetchInitialExistingCustomers(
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
          queryText: provider.searchExistingCustomerController.text,
          statusQuery: provider.selectedExistingCustomerStatus.isNotEmpty &&
                  provider.selectedExistingCustomerStatus != "ALL" &&
                  provider.selectedExistingCustomerStatus != "All"
              ? provider.selectedExistingCustomerStatus
              : (provider.selectedExistingCustomerStatusIndex == 0
                  ? null
                  : null),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, provider, child) {
        final totalItems = provider.existingCustomerDocCount;
        final rowsPerPage = provider.existingCustomerPageSize;
        final totalPages =
            totalItems > 0 ? (totalItems / rowsPerPage).ceil() : 1;
        final currentPg =
            (provider.existingCustomerCurrentPageIndex + 1).clamp(1, totalPages);

        return ReportPaginationWidget(
          currentPage: currentPg,
          totalPages: totalPages,
          rowsPerPage: rowsPerPage,
          onPageChanged: (page) {
            provider.fetchExistingCustomersAtPage(page - 1);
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
// 6. EXISTING CUSTOMER DETAILS PAGE VIEW (Matching Image 1 & CC Activities)
// =============================================================================
class ExistingCustomerDetailsPageView extends StatelessWidget {
  final ActivityModel activity;
  final VoidCallback onBack;

  const ExistingCustomerDetailsPageView({
    required this.activity,
    required this.onBack,
    super.key,
  });

  String _getBookingDateTime(ActivityModel a) {
    try {
      final dateTs = int.tryParse(a.date.toString());
      final timeTs = int.tryParse(a.time.toString());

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
        return DateFormat('dd-MM-yyyy  h:mm a').format(uaeDateTime);
      }

      if (a.date.isNotEmpty && a.date != '-') {
        return '${a.date} ${a.time.isNotEmpty && a.time != '-' ? a.time : ''}'.trim();
      }
      if (a.createdAt.isNotEmpty && a.createdAt != '-') {
        return a.createdAt;
      }
      return '-';
    } catch (_) {
      return '${a.date} ${a.time}'.trim();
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
                          'Back to Existing Customers',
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
                    // 1. REQUEST DETAILS SECTION
                    _buildRequestDetailsSection(context),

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
  // 1. REQUEST DETAILS SECTION (5-COLUMN GRID)
  // ───────────────────────────────────────────────────────────────────────────
  Widget _buildRequestDetailsSection(BuildContext context) {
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
            : '-');

    final currentStatus = activity.phoneOrderDeliveryStatus.isNotEmpty && activity.phoneOrderDeliveryStatus != '-'
        ? activity.phoneOrderDeliveryStatus
        : (activity.calledStatus.isNotEmpty ? activity.calledStatus : 'PENDING');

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

    final ackStaff = activity.acknowledgedBy.isNotEmpty && activity.acknowledgedBy != '-'
        ? activity.acknowledgedBy
        : (activity.assignedStaffName.isNotEmpty
            ? activity.assignedStaffName.join(', ')
            : (activity.assignedTo.isNotEmpty && activity.assignedTo != '-'
                ? activity.assignedTo
                : (activity.attentingBy.isNotEmpty && activity.attentingBy != '-'
                    ? activity.attentingBy
                    : '-')));

    final ackDate = activity.acknowledgedAt.isNotEmpty && activity.acknowledgedAt != '-'
        ? _formatDateTimeString(activity.acknowledgedAt)
        : (activity.statusActionDateTime.isNotEmpty && activity.statusActionDateTime != '-'
            ? _formatDateTimeString(activity.statusActionDateTime)
            : '-');

    final completedBy = activity.completedBy.isNotEmpty && activity.completedBy != '-'
        ? activity.completedBy
        : (activity.completedById.isNotEmpty && activity.completedById != '-' ? activity.completedById : '-');

    final completedDate = activity.statusActionDateTime.isNotEmpty && activity.statusActionDateTime != '-'
        ? _formatDateTimeString(activity.statusActionDateTime)
        : '-';

    final remarks = activity.remarks.isNotEmpty && activity.remarks != '-'
        ? activity.remarks
        : (activity.complaintBrief.isNotEmpty && activity.complaintBrief != '-'
            ? activity.complaintBrief
            : (activity.customerMessage.isNotEmpty && activity.customerMessage != '-'
                ? activity.customerMessage
                : '-'));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Request Details',
          style: GoogleFonts.poppins(
            color: black1111,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 16),

        // Row 1: Task Type, Booking Agent, Added By, Assigned Route, Assigned Staff
        Row(
          children: [
            Expanded(child: _buildDetailItem('Task Type', 'Existing Customer')),
            Expanded(child: _buildDetailItem('Booking Agent', bookingAgent)),
            Expanded(child: _buildDetailItem('Added By', addedBy)),
            Expanded(child: _buildDetailItem('Assigned Route', assignedRoute)),
            Expanded(child: _buildDetailItem('Assigned Staff', assignedStaff)),
          ],
        ),
        const SizedBox(height: 16),

        // Row 2: Booking Date, Effective Date, Delivery Time, Status, Acknowledgment Status
        Row(
          children: [
            Expanded(child: _buildDetailItem('Booking Date', bookingDate)),
            Expanded(child: _buildDetailItem('Effective Date', deliveryDate)),
            Expanded(child: _buildDetailItem('Delivery Time', deliveryTime)),
            Expanded(child: _buildDetailItem('Status', currentStatus)),
            Expanded(
              child: _buildDetailItem(
                'Acknowledgment Status',
                ackStatus,
                isRed: isRejected,
                valueColor: isRejected ? const Color(0xFFC62828) : null,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Row 3: Acknowledged By, Acknowledgement Date & Time, Completed By, Completed Date, Remarks
        Row(
          children: [
            Expanded(child: _buildDetailItem('Acknowledged By', ackStaff)),
            Expanded(child: _buildDetailItem('Acknowledgement Date & Time', ackDate)),
            Expanded(child: _buildDetailItem('Completed By', completedBy)),
            Expanded(child: _buildDetailItem('Completed Date', completedDate)),
            Expanded(child: _buildDetailItem('Remarks', remarks)),
          ],
        ),
        if (activity.rejectionRemark != null &&
            activity.rejectionRemark!.trim().isNotEmpty &&
            activity.rejectionRemark != '-' &&
            activity.rejectionRemark != 'null') ...[
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildDetailItem(
                  'Rejection Reason',
                  activity.rejectionRemark!.trim(),
                  isRed: true,
                ),
              ),
              const Expanded(child: SizedBox()),
              const Expanded(child: SizedBox()),
              const Expanded(child: SizedBox()),
              const Expanded(child: SizedBox()),
            ],
          ),
        ],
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
            Expanded(child: _buildDetailItem('Action Date', rescheduleActionDate)),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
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
    final region = activity.customerRegion.isNotEmpty && activity.customerRegion != '-'
        ? activity.customerRegion
        : (activity.addedByRegion.isNotEmpty ? activity.addedByRegion : '-');

    final route = activity.customerRoute.isNotEmpty && activity.customerRoute != '-'
        ? activity.customerRoute
        : (activity.assignedRoute.isNotEmpty
            ? activity.assignedRoute
            : (activity.addedByRoute.isNotEmpty ? activity.addedByRoute : '-'));

    final location = activity.location.isNotEmpty && activity.location != '-'
        ? activity.location
        : (activity.buildingLocation.isNotEmpty
            ? activity.buildingLocation
            : (activity.addedCustomerBuildingLocation.isNotEmpty
                ? activity.addedCustomerBuildingLocation
                : '-'));

    final customerType = activity.customerCategory.isNotEmpty &&
            activity.customerCategory != '-'
        ? activity.customerCategory
        : (activity.addedByCustomerType.isNotEmpty
            ? activity.addedByCustomerType
            : '-');

    final customerName = activity.customerName.isNotEmpty &&
            activity.customerName != '-'
        ? activity.customerName
        : (activity.addedByCustomerName.isNotEmpty
            ? activity.addedByCustomerName
            : 'No Name');

    final customerId = activity.displayCustomerCodeOrId;

    final mobileNumber = activity.customerMainPhoneNumber.isNotEmpty
        ? activity.customerMainPhoneNumber
        : (activity.addedCustomerMobileNumber.isNotEmpty
            ? activity.addedCustomerMobileNumber
            : (activity.customerPhoneNumber.isNotEmpty && activity.customerPhoneNumber.first != null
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

    final buildingName = activity.customerBuildingName.isNotEmpty &&
            activity.customerBuildingName != '-'
        ? activity.customerBuildingName
        : (activity.addedByBuildingName.isNotEmpty
            ? activity.addedByBuildingName
            : '-');

    final buildingNumber = activity.buildingNumber.isNotEmpty && activity.buildingNumber != '-'
        ? activity.buildingNumber
        : (activity.addedByBuildingNumber.isNotEmpty && activity.addedByBuildingNumber != '-'
            ? activity.addedByBuildingNumber
            : '-');

    final floorNumber = activity.customerFloorNo.isNotEmpty &&
            activity.customerFloorNo != '-'
        ? activity.customerFloorNo
        : (activity.addedCustomerFloorNumber.isNotEmpty
            ? activity.addedCustomerFloorNumber
            : '-');

    final roomNumber = activity.customerRoomNo.isNotEmpty &&
            activity.customerRoomNo != '-'
        ? activity.customerRoomNo
        : (activity.addedCustomerRoomNumber.isNotEmpty
            ? activity.addedCustomerRoomNumber
            : '-');

    final buildingLocation = activity.buildingLocation.isNotEmpty
        ? activity.buildingLocation
        : (activity.addedCustomerBuildingLocation.isNotEmpty
            ? activity.addedCustomerBuildingLocation
            : location);

    final email = activity.email.isNotEmpty ? activity.email : '-';
    final dndStatus = activity.dndStatus.isNotEmpty ? activity.dndStatus : 'No';

    final addedByStaffType = activity.addedAdminType.isNotEmpty &&
            activity.addedAdminType != '-'
        ? activity.addedAdminType
        : (activity.role.isNotEmpty && activity.role != '-'
            ? activity.role
            : '-');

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
            Expanded(child: _buildDetailItem('Whatsapp Number', whatsappNumber)),
            Expanded(child: _buildDetailItem('Service Day', serviceDay)),
            Expanded(child: _buildDetailItem('DSR Bottles', dsrBottles)),
            Expanded(child: _buildDetailItem('Building Name', buildingName)),
          ],
        ),
        const SizedBox(height: 16),

        // Row 3: Building Number, Floor Number, Room Number, Building Location, empty x 1
        Row(
          children: [
            Expanded(child: _buildDetailItem('Building Number', buildingNumber)),
            Expanded(child: _buildDetailItem('Floor Number', floorNumber)),
            Expanded(child: _buildDetailItem('Room Number', roomNumber)),
            // Expanded(child: _buildDetailItem('Building Location', buildingLocation)),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
          ],
        ),
        const SizedBox(height: 16),

        // Row 4: Email, DND Status, Customer Code/ID, Added By Staff Type, empty
        Row(
          children: [
            Expanded(child: _buildDetailItem('Email', email)),
            Expanded(child: _buildDetailItem('DND Status', dndStatus)),
            Expanded(child: _buildDetailItem(activity.customerCodeOrIdLabel, customerId)),
            Expanded(child: _buildDetailItem('Added By Staff Type', addedByStaffType)),
            const Expanded(child: SizedBox()),
          ],
        ),
      ],
    );
  }

  // ───────────────────────────────────────────────────────────────────────────
  // 3. ORDERED PRODUCTS SECTION
  // ───────────────────────────────────────────────────────────────────────────
  Widget _buildOrderedProductsSection(BuildContext context) {
    final List<Map<String, String>> products = [];

    if (activity.orderedProductsList != null &&
        activity.orderedProductsList!.isNotEmpty) {
      activity.orderedProductsList!.forEach((productId, productData) {
        if (productData is Map) {
          final name = productData['NAME']?.toString() ??
              productData['productName']?.toString() ??
              productData['PRODUCT_NAME']?.toString() ??
              'Unknown Product';
          final qty = productData['QUANTITY']?.toString() ??
              productData['qty']?.toString() ??
              productData['COUNT']?.toString() ??
              '0';
          products.add({'name': name, 'qty': qty});
        }
      });
    }

    if (products.isEmpty && activity.productModel.isNotEmpty) {
      for (var p in activity.productModel) {
        products.add({
          'name': p.productName.isNotEmpty ? p.productName : 'Product',
          'qty': p.quantity.toString().replaceAll(RegExp(r'\.0$'), ''),
        });
      }
    }

    if (products.isEmpty && activity.requiredBottles > 0) {
      products.add({
        'name': 'Filled Five Gallon Bottle',
        'qty': activity.requiredBottles.toString(),
      });
    }

    if (products.isEmpty && activity.fiveGallon.isNotEmpty && activity.fiveGallon != '0' && activity.fiveGallon != '-') {
      products.add({
        'name': 'Filled Five Gallon Bottle',
        'qty': activity.fiveGallon,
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
