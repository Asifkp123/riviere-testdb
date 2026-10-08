import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/report_section_widgets.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/models/phoneOrderModel.dart';
import 'package:riviere/Modules/Admin(web)/widgets/admin_filter_widget.dart';
import 'package:riviere/Modules/Admin(web)/widgets/custom_dropdown_widget.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';

// =============================================================================
// 1. REGION FILTER BAR
// =============================================================================
class RegionFilterBar extends StatelessWidget {
  final double width;
  final AdminProvider adminCtrl;

  const RegionFilterBar({
    required this.width,
    required this.adminCtrl,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, value, _) {
        return Row(
          children: [
            regionButton(
              label: 'All',
              isSelected: value.selectedRegionForDSR == "All",
              onTap: () {
                value.setSelectedRegionForDSR("All");
              },
              count: value.filterAdminPhoneOrdersList.length,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: SizedBox(
                height: 41,
                child: ListView.separated(
                  separatorBuilder: (context, index) => const SizedBox(width: 14),
                  scrollDirection: Axis.horizontal,
                  itemCount: value.allRegionsList.length,
                  itemBuilder: (_, i) {
                    final region = value.allRegionsList[i];
                    final selected = value.selectedRegionForDSR == region.regionID;
                    return regionButton(
                      label: region.regionName,
                      isSelected: selected,
                      onTap: () {
                        value.setSelectedRegionForDSR(region.regionID);
                        value.selectedRegionNameForDSR = region.regionName;
                      },
                      count: selected ? value.filterAdminPhoneOrdersList.length : null,
                    );
                  },
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget regionButton({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
    int? count,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 41,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: cl000000.withOpacity(0.05),
              offset: const Offset(0, 4),
              blurRadius: 4,
              spreadRadius: -1,
            ),
            BoxShadow(
              color: cl000000.withOpacity(0.10),
              offset: const Offset(0, 4),
              blurRadius: 4,
              spreadRadius: -1,
            ),
          ],
          border: Border.all(
            color: isSelected ? blue3F9D : grey9B9B,
            width: 1,
          ),
          color: isSelected ? blue3F9D : whiteFFFF,
        ),
        alignment: Alignment.center,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: isSelected ? whiteFFFF : grey5454,
                fontWeight: wt400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// 2. DATE RANGE PICKER ROW
// =============================================================================
class DateRangePickerRow extends StatelessWidget {
  final double width;
  final AdminProvider dateCtrl;

  const DateRangePickerRow({
    required this.width,
    required this.dateCtrl,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _datePicker(
            'From Date',
            dateCtrl.fromDate,
            () => dateCtrl.selectFromDate(context),
          ),
        ),
        sizedBoxWT10,
        Expanded(
          child: _datePicker(
            'To Date',
            dateCtrl.toDate,
            () => dateCtrl.selectToDate(context),
          ),
        ),
      ],
    );
  }

  Widget _datePicker(String hint, DateTime? selected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 44,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: grey9B9B),
          boxShadow: const [
            BoxShadow(
              color: Color(0x1A000000),
              offset: Offset(0, 4),
              blurRadius: 4,
              spreadRadius: -1,
            ),
            BoxShadow(
              color: Color(0x33000000),
              offset: Offset(0, 4),
              blurRadius: 4,
              spreadRadius: -1,
            ),
          ],
          color: Colors.white,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text_Widget(
                text: selected != null
                    ? DateFormat('dd/MM/yyyy').format(selected)
                    : hint,
                fontSize: 14,
                fontweight: wt400,
                color: grey5454,
              ),
            ),
            const Icon(Icons.calendar_month, size: 24, color: black1111),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// 3. STATUS FILTER BAR
// =============================================================================
class StatusFilterBar extends StatelessWidget {
  final AdminProvider adminCtrl;
  final double width;

  const StatusFilterBar({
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
              final selected = provider.selectedPhoneOrderStatusIndex == i;
              return GestureDetector(
                onTap: () async {
                  await provider.setSelectedPhoneOrderStatusIndex(i, status);
                  provider.fetchInitialPhoneOrders(
                    toDate: provider.toDate,
                    fromDate: provider.fromDate,
                    regionQuery: provider.selectedRegionForDSR,
                    routeQuery: provider.selectedRouteNoForReport,
                    locationQuery: provider.selectedLocationForPhoneOrder,
                    staffQuery: provider.selectedStaffForPhoneOrder,
                    queryText: provider.searchPhoneOrderController.text,
                    statusQuery: i == 0 ? provider.selectedStatus : status,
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
// 4. STATUS DROPDOWN FILTER
// =============================================================================
class StatusDropdownFilter extends StatelessWidget {
  final AdminProvider adminCtrl;
  final double width;

  const StatusDropdownFilter({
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
            value: provider.selectedStatus.isEmpty ? 'ALL' : provider.selectedStatus,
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
                provider.setPhoneOrderStatus(value == 'ALL' ? '' : value);

                String currentStatus = '';
                if (provider.selectedPhoneOrderStatusIndex == 0) {
                  currentStatus = value == 'ALL' ? '' : value;
                }

                provider.fetchInitialPhoneOrders(
                  toDate: provider.toDate,
                  fromDate: provider.fromDate,
                  regionQuery: provider.selectedRegionForDSR,
                  routeQuery: provider.selectedRouteNoForReport,
                  locationQuery: provider.selectedLocationForPhoneOrder,
                  staffQuery: provider.selectedStaffForPhoneOrder,
                  queryText: provider.searchPhoneOrderController.text,
                  statusQuery: currentStatus.isEmpty ? null : currentStatus,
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
// 5. STAFF FILTER DROPDOWN
// =============================================================================
class StaffFilterDropdown extends StatelessWidget {
  final AdminProvider adminCtrl;
  final double width;
  final VoidCallback? onStaffChanged;

  const StaffFilterDropdown({
    required this.adminCtrl,
    required this.width,
    this.onStaffChanged,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, adPro, _) {
        final staffList = adPro.phoneOrderStaffList
            .map((staff) => staff.staffName)
            .where((name) => name.isNotEmpty)
            .toSet()
            .toList()
          ..sort();

        String? selectedName;
        if (adPro.selectedStaffForPhoneOrder != null) {
          try {
            selectedName = adPro.phoneOrderStaffList
                .firstWhere(
                  (s) => s.staffId == adPro.selectedStaffForPhoneOrder,
                )
                .staffName;
          } catch (_) {
            selectedName = null;
          }
        }

        return SizedBox(
          height: 44,
          child: adPro.isStaffLoading
              ? Container(
                  height: 44,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(color: grey9B9B),
                    color: Colors.white,
                  ),
                  child: const Center(
                    child: SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.blue,
                      ),
                    ),
                  ),
                )
              : CustomDropdownWidget(
                  key: ValueKey(
                      '${adPro.phoneOrderStaffList.length}_${adPro.selectedStaffForPhoneOrder}'),
                  title: '',
                  height: 44,
                  showTitle: false,
                  borderColor: grey9B9B,
                  borderRadius: 30,
                  label: 'Select Staff',
                  textColor: grey5454,
                  fontSize: 12,
                  fontWeight: wt400,
                  selectedValue: selectedName,
                  onChanged: (val) {
                    if (val == null || val.isEmpty) {
                      adPro.setSelectedStaffForPhoneOrder(null);
                      onStaffChanged?.call();
                      return;
                    }
                    try {
                      final selectedStaff = adPro.phoneOrderStaffList
                          .firstWhere((s) => s.staffName == val);
                      adPro.setSelectedStaffForPhoneOrder(selectedStaff.staffId);
                      onStaffChanged?.call();
                    } catch (_) {
                      adPro.setSelectedStaffForPhoneOrder(null);
                      onStaffChanged?.call();
                    }
                  },
                  items: staffList,
                  showShadow: true,
                ),
        );
      },
    );
  }
}

// =============================================================================
// 6. ACTION BUTTONS ROW
// =============================================================================
class ActionButtonsRow extends StatelessWidget {
  final AdminProvider adminCtrl;
  final double width;
  final VoidCallback onRefresh;

  const ActionButtonsRow({
    required this.adminCtrl,
    required this.width,
    required this.onRefresh,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Consumer<AdminProvider>(builder: (_, prov, __) {
          return SearchButton(
            onTap: () => prov.fetchInitialPhoneOrders(
              toDate: prov.toDate,
              fromDate: prov.fromDate,
              regionQuery: prov.selectedRegionForDSR,
              routeQuery: prov.routeNumberController.text,
              locationQuery: prov.selectedLocationForPhoneOrder,
              staffQuery: prov.selectedStaffForPhoneOrder,
            ),
          );
        }),
        const SizedBox(width: 15),
        RefreshButton(onTap: onRefresh),
        const SizedBox(width: 15),
        Consumer<AdminProvider>(builder: (_, ctrl, __) {
          return InkWell(
            onTap: ctrl.isDownloading
                ? null
                : () async {
                    try {
                      await ctrl.downloadFilteredPhoneordersAsExcelApi(
                        toDate: ctrl.toDate,
                        fromDate: ctrl.fromDate,
                        regionQuery: ctrl.selectedRegionForDSR,
                        routeQuery: ctrl.selectedRouteNoForReport,
                        locationQuery: ctrl.selectedLocationForPhoneOrder,
                        staffQuery: ctrl.selectedStaffForPhoneOrder,
                        queryText: ctrl.searchPhoneOrderController.text,
                        statusQuery: ctrl.selectedStatus,
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Excel file downloaded successfully!'),
                          backgroundColor: Colors.green,
                          duration: Duration(seconds: 2),
                        ),
                      );
                    } catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Error downloading file: $e'),
                          backgroundColor: Colors.red,
                          duration: const Duration(seconds: 3),
                        ),
                      );
                    }
                  },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: ctrl.isDownloading ? Colors.grey : blue3F9D,
                borderRadius: BorderRadius.circular(30),
                boxShadow: ctrl.isDownloading
                    ? []
                    : [
                        BoxShadow(
                          color: cl000000.withOpacity(0.05),
                          offset: const Offset(0, 4),
                          blurRadius: 4,
                          spreadRadius: -1,
                        ),
                        BoxShadow(
                          color: cl000000.withOpacity(0.10),
                          offset: const Offset(0, 4),
                          blurRadius: 4,
                          spreadRadius: -1,
                        ),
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
                        valueColor: AlwaysStoppedAnimation<Color>(whiteFFFF),
                      ),
                    )
                  else
                    Image.asset("assets/web/images/excel icon.png",
                        width: 24, height: 24),
                  const SizedBox(width: 10),
                  Text_Widget(
                    text: ctrl.isDownloading ? "Downloading..." : "Download",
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
    );
  }
}

// =============================================================================
// 7. PHONE ORDER FILTER BUTTON (MODAL POPUP)
// =============================================================================
class PhoneOrderFilterButton extends StatelessWidget {
  final AdminProvider adminCtrl;

  const PhoneOrderFilterButton({required this.adminCtrl, super.key});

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
      location: (prov.selectedLocationForPhoneOrder.isNotEmpty &&
              prov.selectedLocationForPhoneOrder != 'Select Location' &&
              prov.selectedLocationForPhoneOrder != 'All')
          ? prov.selectedLocationForPhoneOrder
          : null,
      route: prov.routeNumberController.text.isNotEmpty
          ? prov.routeNumberController.text
          : (prov.selectedRouteNoForReport != 'Route' &&
                  prov.selectedRouteNoForReport.isNotEmpty
              ? prov.selectedRouteNoForReport
              : null),
      staff: currentStaffName,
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
              showStatus: false,
              showProduct: false,
              showResetButton: true,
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
                currentProv.fromDate = DateTime(rNow.year, rNow.month, rNow.day, 0, 0, 0);
                currentProv.toDate = DateTime(rNow.year, rNow.month, rNow.day, 23, 59, 59, 999);
              },
            );
          },
        );
      },
    );

    if (result != null) {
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

      if (regionId != null && result.region != null && result.region != 'All') {
        prov.setSelectedRegionForDSR(regionId);
        prov.setSelectedRegionNameForDSR(result.region!);
      } else {
        prov.setSelectedRegionForDSR('All');
        prov.setSelectedRegionNameForDSR('All');
      }

      prov.setSelectedLocationForPhoneOrder(result.location ?? '');
      prov.setSelectedRouteForCustomerReport(result.route ?? '');
      prov.routeNumberController.text = result.route ?? '';

      String? selectedStaffId;
      if (result.staff != null && result.staff!.isNotEmpty) {
        try {
          selectedStaffId = prov.phoneOrderStaffList
              .firstWhere((s) => s.staffName == result.staff)
              .staffId;
        } catch (_) {
          selectedStaffId = null;
        }
      }
      prov.setSelectedStaffForPhoneOrder(selectedStaffId);

      prov.fromDate = result.dateRange?.start ?? defaultStart;
      prov.toDate = result.dateRange?.end ?? defaultEnd;

      prov.fetchInitialPhoneOrders(
        toDate: prov.toDate,
        fromDate: prov.fromDate,
        regionQuery: prov.selectedRegionForDSR,
        routeQuery: prov.routeNumberController.text,
        locationQuery: prov.selectedLocationForPhoneOrder,
        staffQuery: prov.selectedStaffForPhoneOrder,
        queryText: prov.searchPhoneOrderController.text,
        statusQuery: prov.selectedPhoneOrderStatusIndex == 0
            ? (prov.selectedStatus.isEmpty ? null : prov.selectedStatus)
            : null,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasActiveFilters = (adminCtrl.selectedRegionNameForDSR != "All" &&
            adminCtrl.selectedRegionNameForDSR.isNotEmpty) ||
        (adminCtrl.selectedLocationForPhoneOrder.isNotEmpty &&
            adminCtrl.selectedLocationForPhoneOrder != 'Select Location' &&
            adminCtrl.selectedLocationForPhoneOrder != 'All') ||
        adminCtrl.routeNumberController.text.isNotEmpty ||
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
// 8. APPLIED FILTERS CHIPS
// =============================================================================
class PhoneOrderAppliedFiltersWidget extends StatelessWidget {
  final AdminProvider adminCtrl;

  const PhoneOrderAppliedFiltersWidget({required this.adminCtrl, super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> activeFilters = [];

    if (adminCtrl.selectedRegionNameForDSR != "All" && adminCtrl.selectedRegionNameForDSR.isNotEmpty) {
      activeFilters.add('Region: ${adminCtrl.selectedRegionNameForDSR}');
    }

    if (adminCtrl.selectedLocationForPhoneOrder.isNotEmpty &&
        adminCtrl.selectedLocationForPhoneOrder != 'Select Location' &&
        adminCtrl.selectedLocationForPhoneOrder != 'All') {
      activeFilters.add('Location: ${adminCtrl.selectedLocationForPhoneOrder}');
    }

    if (adminCtrl.routeNumberController.text.isNotEmpty) {
      activeFilters.add('Route: ${adminCtrl.routeNumberController.text}');
    } else if (adminCtrl.selectedRouteNoForReport != 'Route' && adminCtrl.selectedRouteNoForReport.isNotEmpty) {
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
      padding: const EdgeInsets.only(top: 8),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            ...activeFilters.map((filter) {
              return Container(
                margin: const EdgeInsets.only(right: 8),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: blueF3FF,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: blue3F9D.withOpacity(0.4)),
                ),
                child: Text(
                  filter,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: wt500,
                    color: blue3F9D,
                  ),
                ),
              );
            }),
            InkWell(
              onTap: () {
                final rNow = DateTime.now();
                adminCtrl.setSelectedRegionForDSR('All');
                adminCtrl.setSelectedRegionNameForDSR('All');
                adminCtrl.setSelectedStaffForPhoneOrder(null);
                adminCtrl.setSelectedLocationForPhoneOrder('');
                adminCtrl.setSelectedRouteForCustomerReport('');
                adminCtrl.routeNumberController.clear();
                adminCtrl.fromDate = DateTime(rNow.year, rNow.month, rNow.day, 0, 0, 0);
                adminCtrl.toDate = DateTime(rNow.year, rNow.month, rNow.day, 23, 59, 59, 999);
                adminCtrl.fetchInitialPhoneOrders(
                  toDate: adminCtrl.toDate,
                  fromDate: adminCtrl.fromDate,
                  regionQuery: adminCtrl.selectedRegionForDSR,
                  routeQuery: adminCtrl.routeNumberController.text,
                  locationQuery: adminCtrl.selectedLocationForPhoneOrder,
                  staffQuery: adminCtrl.selectedStaffForPhoneOrder,
                  queryText: adminCtrl.searchPhoneOrderController.text,
                  statusQuery: adminCtrl.selectedPhoneOrderStatusIndex == 0
                      ? (adminCtrl.selectedStatus.isEmpty ? null : adminCtrl.selectedStatus)
                      : null,
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: Text(
                  'Clear All',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: wt600,
                    color: Colors.redAccent,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget buildTableHeader() {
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
// 9. ORDERS LIST VIEW
// =============================================================================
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
              child: CircularProgressIndicator(color: blue3F9D),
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

// =============================================================================
// 10. ORDER CARD
// =============================================================================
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
            // LEFT COLUMN
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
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
                  Row(
                    children: [
                      Expanded(
                        child: _infoRow(
                          'assets/icons/buildingblackicon.png',
                          'Building:',
                          order.buildingName.isNotEmpty ? order.buildingName : '-',
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _infoRow(
                          'assets/web/icons/mage_building-b.png',
                          'Building No:',
                          order.buildingNumber.isNotEmpty ? order.buildingNumber : '-',
                        ),
                      ),
                    ],
                  ),
                  sizedBoxHT10,
                  Wrap(
                    spacing: 16,
                    runSpacing: 8,
                    children: [
                      _infoRow(
                        'assets/icons/call.png',
                        'Phone:',
                        order.customerPhone.isNotEmpty ? order.customerPhone : '-',
                      ),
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
            // RIGHT COLUMN
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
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
                if (order.grandTotal > 0)
                  Text(
                    'Total: AED ${order.grandTotal.toStringAsFixed(2)}',
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: blue3F9D,
                    ),
                  ),
                if (order.deliveryTime.isNotEmpty && order.deliveryTime != '-') ...[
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
                if (order.phoneOrderStatus.toLowerCase() == 'cancelled' &&
                    order.cancelReason.isNotEmpty) ...[
                  sizedBoxHT6,
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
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
                if (order.phoneOrderStatus.toLowerCase() == 'pending' &&
                    order.acknowledgmentStatus.isNotEmpty) ...[
                  sizedBoxHT8,
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: order.acknowledgmentStatus.toLowerCase() == 'accepted'
                          ? const Color(0xffE0FFE5)
                          : order.acknowledgmentStatus.toLowerCase() == 'rejected'
                              ? const Color(0xffFFECEB)
                              : const Color(0xffFFF5CC),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: order.acknowledgmentStatus.toLowerCase() == 'accepted'
                            ? const Color(0xff0D841F)
                            : order.acknowledgmentStatus.toLowerCase() == 'rejected'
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
                        color: order.acknowledgmentStatus.toLowerCase() == 'accepted'
                            ? const Color(0xff0D841F)
                            : order.acknowledgmentStatus.toLowerCase() == 'rejected'
                                ? const Color(0xffFF3B30)
                                : const Color(0xffE5B800),
                      ),
                    ),
                  ),
                ],
                sizedBoxHT12,
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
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
                      const Icon(Icons.arrow_forward, size: 13, color: blue3F9D),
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

// =============================================================================
// 11. PAGINATION BAR
// =============================================================================
class PaginationBar extends StatelessWidget {
  final AdminProvider adminCtrl;
  final double width;

  const PaginationBar({
    required this.adminCtrl,
    required this.width,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final totalItems = adminCtrl.phoneOrderDocCount;
    final itemsPerPage = adminCtrl.phoneOrderPageSize;
    final totalPages = totalItems > 0 ? (totalItems / itemsPerPage).ceil() : 1;
    final currentIdx = adminCtrl.phoneOrderCurrentPageIndex;
    final currentPage = currentIdx + 1;

    return Container(
      constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width - 32),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _pageBtn(
            icon: Icons.chevron_left,
            enabled: currentIdx > 0,
            onTap: () => adminCtrl.fetchPhoneOrdersAtPage(currentIdx - 1),
          ),
          ..._visiblePages(currentPage, totalPages).map((p) => _pageBtn(
                text: p.toString(),
                selected: p == currentPage,
                onTap: () => adminCtrl.fetchPhoneOrdersAtPage(p - 1),
              )),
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
                    color: enabled ? (selected ? Colors.white : black1111) : Colors.grey),
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// 12. FULL PHONE ORDER DETAILS PAGE VIEW (Following Location Shifted / Return Product style)
// =============================================================================
class PhoneOrderDetailsPageView extends StatelessWidget {
  final PhoneOrderModelAdmin order;
  final VoidCallback onBack;

  const PhoneOrderDetailsPageView({
    required this.order,
    required this.onBack,
    super.key,
  });

  String _formatDeliveryDays(dynamic days) {
    if (days == null) return '-';
    if (days is List) return days.isEmpty ? '-' : days.join(', ');
    if (days is String) return days.isEmpty ? '-' : days;
    return days.toString();
  }

  void _showTransactionImageDialog(BuildContext context, Uint8List imageBytes) {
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

  Widget _buildDetailItem(String label, String value, {Color? valueColor}) {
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
        Text(
          value.isNotEmpty ? value : '-',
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
        source.isNotEmpty ? source : 'Phone Order',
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
                    // 1. CUSTOMER DETAILS (5-COLUMN GRID - NO customer message, consumption, supplier, amount)
                    _buildCustomerDetailsSection(context),

                    const Divider(color: Color(0xFFEBEBEB), height: 32),

                    // 2. ORDER DETAILS (5-COLUMN GRID)
                    _buildOrderDetailsSection(context),

                    // 3. CANCELLED DETAILS (IF APPLICABLE)
                    if (order.phoneOrderStatus.toLowerCase() == 'cancelled' ||
                        order.cancelReason.isNotEmpty ||
                        order.cancelledByName.isNotEmpty) ...[
                      const Divider(color: Color(0xFFEBEBEB), height: 32),
                      _buildCancelledDetailsSection(context),
                    ],

                    // 4. RESCHEDULED DETAILS (IF APPLICABLE)
                    if (order.phoneOrderStatus.toLowerCase() == 'rescheduled' ||
                        order.phoneOrderRescheduledRemark.isNotEmpty ||
                        order.rescheduledByName.isNotEmpty ||
                        order.phoneOrderRescheduledDate != null) ...[
                      const Divider(color: Color(0xFFEBEBEB), height: 32),
                      _buildRescheduledDetailsSection(context),
                    ],

                    // 5. ORDERED PRODUCTS & PAYMENT SLIP SECTION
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
  // 1. CUSTOMER DETAILS SECTION (5-COLUMN GRID)
  // ───────────────────────────────────────────────────────────────────────────
  Widget _buildCustomerDetailsSection(BuildContext context) {
    final region = order.region.isNotEmpty ? order.region : '-';
    final route = order.route.isNotEmpty ? order.route : '-';
    final location = order.customerLocation.isNotEmpty ? order.customerLocation : '-';
    final customerType = order.customerCategory.isNotEmpty ? order.customerCategory : '-';
    final customerName = order.customerName.isNotEmpty ? order.customerName : '-';

    final mobileNumber = order.customerPhone.isNotEmpty
        ? order.customerPhone
        : (order.customerPhoneNumbers.isNotEmpty ? order.customerPhoneNumbers : '-');
    final whatsappNumber = order.customerWhatsapp.isNotEmpty ? order.customerWhatsapp : '-';
    final serviceDay = _formatDeliveryDays(order.deliveryDay);
    final dsrBottles = order.dsr > 0 ? order.dsr.toString() : '-';
    final buildingName = order.buildingName.isNotEmpty ? order.buildingName : '-';

    final buildingNumber = order.buildingNumber.isNotEmpty ? order.buildingNumber : '-';
    final floorNumber = order.floor.isNotEmpty ? order.floor : '-';
    final roomNumber = order.roomNumber.isNotEmpty ? order.roomNumber : '-';
    final buildingLocation = location;
    final streetName = order.customerStreet.isNotEmpty
        ? order.customerStreet
        : (order.landMark.isNotEmpty ? order.landMark : '-');

    final email = order.customerEmail.isNotEmpty ? order.customerEmail : '-';
    final dndStatus = order.dndStatus.isNotEmpty ? order.dndStatus : 'No';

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
        // Row 4: Email, DND Status, empty x 3
        Row(
          children: [
            Expanded(child: _buildDetailItem('Email', email)),
            Expanded(child: _buildDetailItem('DND Status', dndStatus)),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
          ],
        ),
      ],
    );
  }

  // ───────────────────────────────────────────────────────────────────────────
  // 2. ORDER DETAILS SECTION (5-COLUMN GRID)
  // ───────────────────────────────────────────────────────────────────────────
  Widget _buildOrderDetailsSection(BuildContext context) {
    final orderNum = order.orderNumber.isNotEmpty ? order.orderNumber : order.phoneOrderId;
    final bottles = '${order.fiveGallonBottle} Bottles';
    final paymentMode = order.paymentType.isNotEmpty ? order.paymentType : '-';
    final paymentStatus = order.phoneOrderPaymentStatus.isNotEmpty ? order.phoneOrderPaymentStatus : 'PENDING';
    final deliveryDate = order.deliveryDate != null ? DateFormat('dd/MM/yyyy').format(order.deliveryDate!) : '-';

    final deliveryTime = order.deliveryTime.isNotEmpty && order.deliveryTime != '-' ? order.deliveryTime : '-';
    final urgentOrder = order.urgentOrder ? 'Yes (Urgent)' : 'No';
    final orderSource = order.creatorSource.isNotEmpty ? order.creatorSource : '-';
    final addedBy = order.orderByName.isNotEmpty ? order.orderByName : (order.addedBy.isNotEmpty ? order.addedBy : '-');
    final creatorPhone = order.orderByPhone.isNotEmpty ? order.orderByPhone : '-';

    final createdDate = DateFormat('dd/MM/yyyy hh:mm a').format(order.dateTime);
    final assignedStaff = order.assignedStaffName.isNotEmpty
        ? order.assignedStaffName.join(', ')
        : (order.assignedTo.isNotEmpty ? order.assignedTo : '-');
    final assignedRoute = order.assignedRoute.isNotEmpty
        ? order.assignedRoute
        : (order.route.isNotEmpty ? order.route : '-');
    final ackBy = order.acknowledgedStaffName.isNotEmpty
        ? order.acknowledgedStaffName
        : (order.acknowledgedBy.isNotEmpty ? order.acknowledgedBy : '-');
    final ackDate = order.acknowledgedAt.isNotEmpty ? order.acknowledgedAt : '-';

    final completedBy = order.completedByName.isNotEmpty
        ? order.completedByName
        : (order.completedBy.isNotEmpty ? order.completedBy : '-');
    final completedDate = order.completedByDate != null
        ? DateFormat('dd/MM/yyyy hh:mm a').format(order.completedByDate!)
        : '-';
    final refCode = order.referenceCode.isNotEmpty ? order.referenceCode : '-';
    final bankTransfer = order.bankTransferAmount > 0
        ? 'AED ${order.bankTransferAmount} (${order.bankTransferStatus})'
        : '-';
    final paymentLink = order.paymentLinkAmount > 0
        ? 'AED ${order.paymentLinkAmount} (${order.paymentLinkStatus})'
        : '-';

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
          children: [
            Expanded(child: _buildDetailItem('Order Number', orderNum)),
            Expanded(child: _buildDetailItem('Five Gallon Bottles', bottles)),
            Expanded(child: _buildDetailItem('Payment Mode', paymentMode)),
            Expanded(child: _buildDetailItem('Payment Status', paymentStatus)),
            Expanded(child: _buildDetailItem('Delivery Date', deliveryDate)),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: _buildDetailItem('Delivery Time', deliveryTime)),
            Expanded(child: _buildDetailItem('Urgent Order', urgentOrder, valueColor: order.urgentOrder ? Colors.red : null)),
            Expanded(child: _buildDetailItem('Order Source', orderSource)),
            Expanded(child: _buildDetailItem('Added By', addedBy)),
            Expanded(child: _buildDetailItem('Creator Phone', creatorPhone)),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: _buildDetailItem('Created Date', createdDate)),
            Expanded(child: _buildDetailItem('Assigned Staff', assignedStaff)),
            Expanded(child: _buildDetailItem('Assigned Route', assignedRoute)),
            Expanded(child: _buildDetailItem('Acknowledged By', ackBy)),
            Expanded(child: _buildDetailItem('Acknowledged Date', ackDate)),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: _buildDetailItem('Completed By', completedBy)),
            Expanded(child: _buildDetailItem('Completed Date', completedDate)),
            Expanded(child: _buildDetailItem('Reference Code', refCode)),
            Expanded(child: _buildDetailItem('Bank Transfer', bankTransfer)),
            Expanded(child: _buildDetailItem('Payment Link', paymentLink)),
          ],
        ),
      ],
    );
  }

  // ───────────────────────────────────────────────────────────────────────────
  // 3. CANCELLED DETAILS SECTION (5-COLUMN GRID)
  // ───────────────────────────────────────────────────────────────────────────
  Widget _buildCancelledDetailsSection(BuildContext context) {
    final cancelReason = order.cancelReason.isNotEmpty ? order.cancelReason : '-';
    final cancelType = order.cancelType.isNotEmpty ? order.cancelType : '-';
    final cancelledBy = order.cancelledByName.isNotEmpty ? order.cancelledByName : '-';
    final cancelledDesig = order.cancelledByDesignation.isNotEmpty ? order.cancelledByDesignation : '-';
    final cancelledDate = order.cancelledDate != null
        ? DateFormat('dd/MM/yyyy hh:mm a').format(order.cancelledDate!)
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
    final rescheduleRemark = order.phoneOrderRescheduledRemark.isNotEmpty
        ? order.phoneOrderRescheduledRemark
        : '-';
    final rescheduledBy = order.rescheduledByName.isNotEmpty ? order.rescheduledByName : '-';
    final rescheduledDesig = order.rescheduledByDesignation.isNotEmpty
        ? order.rescheduledByDesignation
        : '-';
    final newRescheduleDate = order.phoneOrderRescheduledDate != null
        ? DateFormat('dd/MM/yyyy').format(order.phoneOrderRescheduledDate!)
        : '-';
    final rescheduleActionDate = order.rescheduledDate != null
        ? DateFormat('dd/MM/yyyy hh:mm a').format(order.rescheduledDate!)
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
  // 5. ORDERED PRODUCTS SECTION & PAYMENT PROOF
  // ───────────────────────────────────────────────────────────────────────────
  Widget _buildOrderedProductsSection(BuildContext context) {
    final hasExtraProducts = order.products.isNotEmpty;
    final hasReceipt = order.transactionImage != null && order.transactionImage!.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(color: Color(0xFFEBEBEB), height: 32),
        Row(
          children: [
            Text(
              'Ordered Products',
              style: GoogleFonts.poppins(
                color: black1111,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
            const Spacer(),
            if (hasReceipt)
              InkWell(
                onTap: () => _showTransactionImageDialog(context, order.transactionImage!),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: blueF3FF,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: blue3F9D.withOpacity(0.3)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.receipt_outlined, size: 16, color: blue3F9D),
                      const SizedBox(width: 6),
                      Text(
                        'View Payment Slip',
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          fontWeight: wt600,
                          color: blue3F9D,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: whiteEBEB),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: [
              // Header
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: const BoxDecoration(
                  color: Color(0xFFF9FAFB),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
                ),
                child: Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: Text('Product Name',
                          style: GoogleFonts.poppins(fontSize: 12, fontWeight: wt600, color: grey5454)),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text('Quantity',
                          style: GoogleFonts.poppins(fontSize: 12, fontWeight: wt600, color: grey5454)),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text('Price',
                          style: GoogleFonts.poppins(fontSize: 12, fontWeight: wt600, color: grey5454)),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text('Total',
                          style: GoogleFonts.poppins(fontSize: 12, fontWeight: wt600, color: grey5454)),
                    ),
                  ],
                ),
              ),
              // Five gallon row if present
              if (order.fiveGallonBottle > 0)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: const BoxDecoration(
                    border: Border(top: BorderSide(color: whiteEBEB)),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: Text('5 Gallon Water Bottle',
                            style: GoogleFonts.poppins(fontSize: 13, fontWeight: wt500, color: black1111)),
                      ),
                      Expanded(
                        flex: 1,
                        child: Text('${order.fiveGallonBottle}',
                            style: GoogleFonts.poppins(fontSize: 13, fontWeight: wt500, color: black1111)),
                      ),
                      Expanded(
                        flex: 1,
                        child: Text('AED ${order.customerPrice.toStringAsFixed(2)}',
                            style: GoogleFonts.poppins(fontSize: 13, fontWeight: wt500, color: black1111)),
                      ),
                      Expanded(
                        flex: 1,
                        child: Text(
                            'AED ${(order.fiveGallonBottle * order.customerPrice).toStringAsFixed(2)}',
                            style: GoogleFonts.poppins(fontSize: 13, fontWeight: wt600, color: black1111)),
                      ),
                    ],
                  ),
                ),
              // Additional products rows
              if (hasExtraProducts)
                ...order.products.entries.map((entry) {
                  final item = entry.value;
                  String name = entry.key;
                  int qty = 1;
                  double price = 0.0;
                  double total = 0.0;

                  if (item is Map) {
                    name = (item['NAME'] ?? item['PRODUCT_NAME'] ?? entry.key).toString();
                    qty = int.tryParse((item['QUANTITY'] ?? item['QTY'] ?? 1).toString()) ?? 1;
                    price = double.tryParse((item['PRICE'] ?? 0.0).toString()) ?? 0.0;
                    total = double.tryParse((item['TOTAL'] ?? (qty * price)).toString()) ?? (qty * price);
                  } else if (item is num) {
                    qty = item.toInt();
                  }

                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: const BoxDecoration(
                      border: Border(top: BorderSide(color: whiteEBEB)),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Text(name,
                              style: GoogleFonts.poppins(fontSize: 13, fontWeight: wt500, color: black1111)),
                        ),
                        Expanded(
                          flex: 1,
                          child: Text(qty.toString(),
                              style: GoogleFonts.poppins(fontSize: 13, fontWeight: wt500, color: black1111)),
                        ),
                        Expanded(
                          flex: 1,
                          child: Text(
                              price > 0 ? 'AED ${price.toStringAsFixed(2)}' : '-',
                              style: GoogleFonts.poppins(fontSize: 13, fontWeight: wt500, color: black1111)),
                        ),
                        Expanded(
                          flex: 1,
                          child: Text(
                              total > 0 ? 'AED ${total.toStringAsFixed(2)}' : '-',
                              style: GoogleFonts.poppins(fontSize: 13, fontWeight: wt600, color: black1111)),
                        ),
                      ],
                    ),
                  );
                }),
            ],
          ),
        ),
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
    );
  }
}
