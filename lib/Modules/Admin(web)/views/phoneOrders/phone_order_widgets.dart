import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:flutter/foundation.dart' show kDebugMode;

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/report_section_widgets.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../controllers/admin_controllers.dart';
import '../../widgets/custom_dropdown_widget.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_filter_widgets.dart';
import 'package:riviere/Modules/Admin(web)/models/RoutesModel.dart';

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
            const SizedBox(
              width: 14,
            ),
            Expanded(
              child: SizedBox(
                height: 41,
                child: ListView.separated(
                  separatorBuilder: (context, index) => const SizedBox(
                    width: 14,
                  ),
                  scrollDirection: Axis.horizontal,
                  itemCount: value.allRegionsList.length,
                  itemBuilder: (_, i) {
                    final region = value.allRegionsList[i];
                    final selected =
                        value.selectedRegionForDSR == region.regionID;
                    return regionButton(
                      label: region.regionName,
                      isSelected: selected,
                      onTap: () {
                        value.setSelectedRegionForDSR(region.regionID);
                        value.selectedRegionNameForDSR = region.regionName;
                      },
                      count: selected
                          ? value.filterAdminPhoneOrdersList.length
                          : null,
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
                offset: Offset(0, 4),
                blurRadius: 4,
                spreadRadius: -1),
            BoxShadow(
                color: cl000000.withOpacity(0.10),
                offset: Offset(0, 4),
                blurRadius: 4,
                spreadRadius: -1),
          ],
          border: Border.all(
            color: isSelected ? blue3F9D : grey9B9B,
            width: 1,
          ),
          color: isSelected ? blue3F9D : whiteFFFF,
        ),
        // alignment: AlignmentGeometry.center,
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
            // if (count != null) ...[
            //   const SizedBox(width: 8),
            //   Container(
            //     width: width / 41.23,
            //     height: 22,
            //     alignment: Alignment.center,
            //     decoration: BoxDecoration(
            //       borderRadius: BorderRadius.circular(18),
            //       color: const Color(0x26FFFFFF),
            //     ),
            //     child: Text(
            //       '$count',
            //       style: GoogleFonts.poppins(
            //         color: whiteFFFF,
            //         fontSize: 14,
            //         fontWeight: wt400,
            //       ),
            //     ),
            //   ),
            // ],
          ],
        ),
      ),
    );
  }
}

///date section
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
            child: _datePicker('From Date', dateCtrl.fromDate,
                () => dateCtrl.selectFromDate(context))),
        sizedBoxWT10,
        Expanded(
            child: _datePicker('To Date', dateCtrl.toDate,
                () => dateCtrl.selectToDate(context))),
      ],
    );
  }

  Widget _datePicker(String hint, DateTime? selected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 44,
        padding: EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: grey9B9B),
          boxShadow: const [
            BoxShadow(
                color: Color(0x1A000000),
                offset: Offset(0, 4),
                blurRadius: 4,
                spreadRadius: -1),
            BoxShadow(
                color: Color(0x33000000),
                offset: Offset(0, 4),
                blurRadius: 4,
                spreadRadius: -1),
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
                // overflow: TextOverflow.ellipsis,
              ),
            ),
            const Icon(Icons.calendar_month, size: 24, color: black1111),
          ],
        ),
      ),
    );
  }
}

class StatusFilterBar extends StatelessWidget {
  final AdminProvider adminCtrl;
  final double width;

  const StatusFilterBar(
      {required this.adminCtrl, required this.width, super.key});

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
                  padding: EdgeInsets.only(right: 16),
                  child: Container(
                    height: 28,
                    padding: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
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
            value: provider.selectedStatus.isEmpty
                ? 'ALL'
                : provider.selectedStatus,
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

                // Only apply status dropdown filter when "All" tab is selected
                String currentStatus = '';
                if (provider.selectedPhoneOrderStatusIndex == 0) {
                  // All tab - use dropdown status
                  currentStatus = value == 'ALL' ? '' : value;
                } else {
                  // Other tabs - use tab status, ignore dropdown completely
                  // Don't use dropdown status for other tabs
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
        // ✅ Staff list — name list prepare cheyyunnu
        final staffList = adPro.phoneOrderStaffList
            .map((staff) => staff.staffName)
            .where((name) => name.isNotEmpty)
            .toSet()
            .toList()
          ..sort();

        // Debug logging
        if (kDebugMode) {
          print('🔍 Staff dropdown debug:');
          print('  - Total staff: ${adPro.phoneOrderStaffList.length}');
          print('  - Staff names: ${staffList.take(3).toList()}...');
          print('  - Selected staff ID: ${adPro.selectedStaffForPhoneOrder}');
        }

        // ✅ Currently selected staff name get cheyyunnu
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
                      adPro
                          .setSelectedStaffForPhoneOrder(selectedStaff.staffId);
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
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: ctrl.isDownloading ? Colors.grey : blue3F9D,
                borderRadius: BorderRadius.circular(30),
                boxShadow: ctrl.isDownloading
                    ? []
                    : [
                        BoxShadow(
                            color: cl000000.withOpacity(0.05),
                            offset: Offset(0, 4),
                            blurRadius: 4,
                            spreadRadius: -1),
                        BoxShadow(
                            color: cl000000.withOpacity(0.10),
                            offset: Offset(0, 4),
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

class PhoneOrderFilterButton extends StatelessWidget {
  final AdminProvider adminCtrl;

  const PhoneOrderFilterButton({required this.adminCtrl, super.key});

  Future<void> _openFilterDialog(BuildContext context) async {
    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return PhoneOrderFilterDialog(adminCtrl: adminCtrl);
      },
    );

    if (result == true) {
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
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasActiveFilters = (adminCtrl.selectedRegionNameForDSR != "All" && adminCtrl.selectedRegionNameForDSR.isNotEmpty) ||
        (adminCtrl.selectedLocationForPhoneOrder != null &&
            adminCtrl.selectedLocationForPhoneOrder != 'Select Location' &&
            adminCtrl.selectedLocationForPhoneOrder != 'All' &&
            adminCtrl.selectedLocationForPhoneOrder!.isNotEmpty) ||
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

class PhoneOrderFilterDialog extends StatefulWidget {
  final AdminProvider adminCtrl;

  const PhoneOrderFilterDialog({required this.adminCtrl, super.key});

  @override
  State<PhoneOrderFilterDialog> createState() => _PhoneOrderFilterDialogState();
}

class _PhoneOrderFilterDialogState extends State<PhoneOrderFilterDialog> {
  DateTimeRange? selectedDateRange;
  String? selectedRegion;
  String? selectedLocation;
  String? selectedRoute;
  String? selectedStaff;

  List<String> currentLocations = [];
  List<String> currentRoutes = [];

  String? initialRegionId;
  String? initialRegionName;
  String? initialStaffId;

  @override
  void initState() {
    super.initState();
    final prov = widget.adminCtrl;
    
    initialRegionId = prov.selectedRegionForDSR;
    initialRegionName = prov.selectedRegionNameForDSR;
    initialStaffId = prov.selectedStaffForPhoneOrder;

    if (prov.fromDate != null || prov.toDate != null) {
      selectedDateRange = DateTimeRange(
        start: prov.fromDate ?? DateTime.now(),
        end: prov.toDate ?? DateTime.now(),
      );
    }

    if (prov.selectedRegionNameForDSR != "All" && prov.selectedRegionNameForDSR.isNotEmpty) {
      selectedRegion = prov.selectedRegionNameForDSR;
    }

    if (prov.selectedLocationForPhoneOrder != null &&
        prov.selectedLocationForPhoneOrder != 'Select Location' &&
        prov.selectedLocationForPhoneOrder != 'All' &&
        prov.selectedLocationForPhoneOrder!.isNotEmpty) {
      selectedLocation = prov.selectedLocationForPhoneOrder;
    }

    if (prov.routeNumberController.text.isNotEmpty) {
      selectedRoute = prov.routeNumberController.text;
    } else if (prov.selectedRouteNoForReport != 'Route' && prov.selectedRouteNoForReport.isNotEmpty) {
      selectedRoute = prov.selectedRouteNoForReport;
    }

    if (prov.selectedStaffForPhoneOrder != null) {
      try {
        selectedStaff = prov.phoneOrderStaffList
            .firstWhere((s) => s.staffId == prov.selectedStaffForPhoneOrder)
            .staffName;
      } catch (_) {
        selectedStaff = null;
      }
    }

    _updateDependentFilters(selectedRegion);
  }

  void _updateDependentFilters(String? region) {
    if (region != null && region != 'All' && region.isNotEmpty) {
      currentLocations = widget.adminCtrl.getLocationNamesByRegion(region);
      currentRoutes = widget.adminCtrl.routeNumbersForDSR;
    } else {
      currentLocations = [];
      currentRoutes = [];
    }
  }

  @override
  Widget build(BuildContext context) {
    final prov = widget.adminCtrl;
    final regionsList = prov.allRegionsList.map((e) => e.regionName ?? '').toSet().toList();

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 15,
      ),
      child: Container(
        width: 850,
        constraints: const BoxConstraints(
          maxHeight: 500,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          children: [
            Container(
              height: 70,
              padding: const EdgeInsets.symmetric(horizontal: 18),
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: Color(0xFFE5E5E5),
                  ),
                ),
              ),
              child: Row(
                children: [
                  InkWell(
                    onTap: () {
                      prov.setSelectedRegionForDSR(initialRegionId ?? 'All');
                      prov.setSelectedRegionNameForDSR(initialRegionName ?? 'All');
                      prov.setSelectedStaffForPhoneOrder(initialStaffId);
                      prov.fetchStaffForPhoneOrderFilter(
                        regionId: initialRegionName == "All" ? null : initialRegionName,
                      );
                      Navigator.pop(context, false);
                    },
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      height: 28,
                      width: 28,
                      decoration: const BoxDecoration(
                        color: Color(0xFFF1F3F5),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.close,
                        size: 17,
                        color: Color(0xFF364152),
                      ),
                    ),
                  ),
                  const Spacer(),
                  const Text(
                    'Filters',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  const SizedBox(width: 28),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(35, 20, 35, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DateFilterWidget(
                      width: 175,
                      heading: 'Date Range',
                      hintText: 'Select Date Range',
                      selectedDateRange: selectedDateRange,
                      onChanged: (value) {
                        setState(() {
                          selectedDateRange = value;
                        });
                      },
                    ),
                    const SizedBox(height: 18),
                    ChipFilterWidget(
                      heading: 'Region',
                      items: regionsList,
                      selectedValue: selectedRegion,
                      onChanged: (value) {
                        setState(() {
                          selectedRegion = value;
                          selectedLocation = null;
                          selectedRoute = null;

                          RegionModelNew? selectedRegionObj;
                          try {
                            selectedRegionObj = prov.allRegionsList.firstWhere(
                              (e) => e.regionName == value,
                            );
                          } catch (_) {
                            selectedRegionObj = null;
                          }

                          if (selectedRegionObj != null) {
                            prov.setSelectedRegionForDSR(selectedRegionObj.regionID);
                            prov.setSelectedRegionNameForDSR(selectedRegionObj.regionName);
                            prov.fetchStaffForPhoneOrderFilter(
                              regionId: selectedRegionObj.regionName,
                            );
                          } else {
                            prov.setSelectedRegionForDSR('All');
                            prov.setSelectedRegionNameForDSR('All');
                          }

                          selectedStaff = null;
                          prov.setSelectedStaffForPhoneOrder(null);

                          _updateDependentFilters(value);
                        });
                      },
                    ),
                    const SizedBox(height: 18),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        SearchableDropdownFilterWidget(
                          width: 200,
                          heading: 'Location',
                          hintText: 'Select Location',
                          items: currentLocations,
                          selectedValue: selectedLocation,
                          onChanged: (value) {
                            setState(() {
                              selectedLocation = value;
                            });
                          },
                        ),
                        SearchableDropdownFilterWidget(
                          width: 200,
                          heading: 'Route',
                          hintText: 'Select Route',
                          items: currentRoutes,
                          selectedValue: selectedRoute,
                          onChanged: (value) {
                            setState(() {
                              selectedRoute = value;
                            });
                          },
                        ),
                        SearchableDropdownFilterWidget(
                          width: 220,
                          heading: 'Select Staff',
                          hintText: 'Select Staff',
                          items: prov.phoneOrderStaffList
                              .map((s) => s.staffName)
                              .where((name) => name.isNotEmpty)
                              .toSet()
                              .toList()
                            ..sort(),
                          selectedValue: selectedStaff,
                          onChanged: (value) {
                            setState(() {
                              selectedStaff = value;
                            });
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Container(
              height: 68,
              padding: const EdgeInsets.symmetric(horizontal: 26),
              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: Color(0xFFE5E5E5),
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  SizedBox(
                    height: 43,
                    width: 116,
                    child: OutlinedButton(
                      onPressed: () {
                        setState(() {
                          selectedDateRange = null;
                          selectedRegion = null;
                          selectedLocation = null;
                          selectedRoute = null;
                          selectedStaff = null;
                          currentLocations = [];
                          currentRoutes = [];

                          prov.setSelectedRegionForDSR('All');
                          prov.setSelectedRegionNameForDSR('All');
                          prov.setSelectedStaffForPhoneOrder(null);
                          prov.fetchStaffForPhoneOrderFilter(regionId: null);
                        });
                      },
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(
                          color: Color(0xFF304BA5),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(22),
                        ),
                      ),
                      child: const Text(
                        'Reset Filters',
                        style: TextStyle(
                          color: Color(0xFF304BA5),
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  SizedBox(
                    height: 43,
                    width: 108,
                    child: ElevatedButton(
                      onPressed: () {
                        RegionModelNew? selectedRegionObj;
                        try {
                          selectedRegionObj = prov.allRegionsList.firstWhere(
                            (e) => e.regionName == selectedRegion,
                          );
                        } catch (_) {
                          selectedRegionObj = null;
                        }

                        if (selectedRegionObj != null) {
                          prov.setSelectedRegionForDSR(selectedRegionObj.regionID);
                          prov.setSelectedRegionNameForDSR(selectedRegionObj.regionName);
                        } else {
                          prov.setSelectedRegionForDSR('All');
                          prov.setSelectedRegionNameForDSR('All');
                        }

                        prov.setSelectedLocationForPhoneOrder(selectedLocation ?? '');
                        prov.setSelectedRouteForCustomerReport(selectedRoute ?? '');
                        prov.routeNumberController.text = selectedRoute ?? '';
                        
                        String? selectedStaffId;
                        if (selectedStaff != null) {
                          try {
                            selectedStaffId = prov.phoneOrderStaffList
                                .firstWhere((s) => s.staffName == selectedStaff)
                                .staffId;
                          } catch (_) {
                            selectedStaffId = null;
                          }
                        }
                        prov.setSelectedStaffForPhoneOrder(selectedStaffId);
                        
                        prov.fromDate = selectedDateRange?.start;
                        prov.toDate = selectedDateRange?.end;

                        Navigator.pop(context, true);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF304BA5),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(22),
                        ),
                      ),
                      child: const Text(
                        'Apply',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PhoneOrderAppliedFiltersWidget extends StatelessWidget {
  final AdminProvider adminCtrl;

  const PhoneOrderAppliedFiltersWidget({required this.adminCtrl, super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> activeFilters = [];

    // 1. Region
    if (adminCtrl.selectedRegionNameForDSR != "All" && adminCtrl.selectedRegionNameForDSR.isNotEmpty) {
      activeFilters.add('Region: ${adminCtrl.selectedRegionNameForDSR}');
    }

    // 2. Location
    if (adminCtrl.selectedLocationForPhoneOrder != null &&
        adminCtrl.selectedLocationForPhoneOrder != 'Select Location' &&
        adminCtrl.selectedLocationForPhoneOrder != 'All' &&
        adminCtrl.selectedLocationForPhoneOrder!.isNotEmpty) {
      activeFilters.add('Location: ${adminCtrl.selectedLocationForPhoneOrder}');
    }

    // 3. Route
    if (adminCtrl.routeNumberController.text.isNotEmpty) {
      activeFilters.add('Route: ${adminCtrl.routeNumberController.text}');
    } else if (adminCtrl.selectedRouteNoForReport != 'Route' && adminCtrl.selectedRouteNoForReport.isNotEmpty) {
      activeFilters.add('Route: ${adminCtrl.selectedRouteNoForReport}');
    }

    // 4. Staff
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

    // 5. Date Range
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
          children: activeFilters.map((filterText) {
            return Container(
              height: 28,
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 9),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: const Color(0xFFF5F7FA),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: const Color(0xFFD9DEE5),
                ),
              ),
              child: Text(
                filterText,
                style: const TextStyle(
                  fontSize: 10,
                  color: Color(0xFF4B5563),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
