import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../controllers/admin_controllers.dart';
import '../../widgets/admin_filter_widget.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:intl/intl.dart';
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
                    locationQuery: provider.selectedLocationForPhoneOrder,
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
                  locationQuery: provider.selectedLocationForPhoneOrder,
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
              showLocation: true,
              showRoute: true,
              showStaff: true,
              showStaffType: false,
              showBuildingDetails: false,
              showCustomerType: false,
              showStatus: true,
              showProduct: false,
              showResetButton: true,
              statusList: const ['PENDING', 'ACTIVE', 'CANCELLED', 'RESCHEDULED'],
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
                currentProv.setNewCustomerStatus('');
                currentProv.setSelectedNewCustomerStatusIndex(0, 'All');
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
      prov.setNewCustomerStatus(result.status!);
    } else {
      prov.setNewCustomerStatus('');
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
      locationQuery: prov.selectedLocationForPhoneOrder,
      staffQuery: prov.selectedStaffForPhoneOrder,
      queryText: prov.searchNewCustomerController.text,
      statusQuery: prov.selectedNewCustomerStatusIndex == 0
          ? (prov.selectedNewCustomerStatus == "ALL" ? null : prov.selectedNewCustomerStatus)
          : prov.selectedNewCustomerStatus,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ReportFilterButton(onTap: () => _openFilterDialog(context));
  }
}

// =============================================================================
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
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(40),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFFEBEBEB)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.person_outline, size: 48, color: grey9B9B),
            const SizedBox(height: 12),
            Text(
              'No New Customer requests found',
              style: GoogleFonts.poppins(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: grey5454,
              ),
            ),
          ],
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
    final status = t.calledStatus.isNotEmpty
        ? t.calledStatus
        : (t.customerStatus.isNotEmpty ? t.customerStatus : 'Pending');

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
          child: const Center(
            child: Icon(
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
                  const Icon(
                    Icons.person_add_alt_1,
                    size: 16,
                    color: Color(0xFFE53935),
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

              // Row 3: Metadata Wrap (Code, Route, Location, Building, Floor, Room, Agent)
              Wrap(
                spacing: 16,
                runSpacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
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
                  const Icon(Icons.check_circle_outline, size: 13, color: Color(0xFF4CAF50)),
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
            if (task.acknowledgedBy.isNotEmpty && task.acknowledgedBy != '-') ...[
              const SizedBox(height: 2),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.person_outline, size: 13, color: Color(0xFF1976D2)),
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
                _buildProcessStatusBadge(task),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

// Status badge helper
Widget _buildNewCustomerStatusBadge(String status) {
  Color bg;
  Color text;

  switch (status.toUpperCase()) {
    case 'ACTIVE':
    case 'COMPLETED':
    case 'RESOLVED':
      bg = const Color(0xffE8F8F0);
      text = const Color(0xff1B8755);
      break;
    case 'PENDING':
    case 'SAVED':
      bg = const Color(0xffFFF8E6);
      text = const Color(0xffB88200);
      break;
    case 'CANCELLED':
    case 'CANCELED':
      bg = const Color(0xffFEEBEB);
      text = const Color(0xffE53935);
      break;
    case 'RESCHEDULED':
      bg = const Color(0xffEFF6FF);
      text = const Color(0xff2563EB);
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

// Source badge helper
Widget _newCustomerSourceBadge(String source) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    decoration: BoxDecoration(
      color: const Color(0xFFEDE7F6),
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: const Color(0xFF673AB7).withOpacity(0.3)),
    ),
    child: Text(
      source.isNotEmpty ? source : 'Customer Care',
      style: GoogleFonts.poppins(
        fontSize: 12,
        color: const Color(0xFF673AB7),
        fontWeight: FontWeight.w600,
      ),
    ),
  );
}

// =============================================================================
// 5. NEW CUSTOMER PAGINATION BAR (Customer Care Minimal Red Pagination Style)
// =============================================================================
class NewCustomerPaginationBar extends StatelessWidget {
  final AdminProvider adminCtrl;
  final double width;

  const NewCustomerPaginationBar({
    required this.adminCtrl,
    required this.width,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final totalPages =
        (adminCtrl.newCustomerDocCount / adminCtrl.newCustomerPageSize).ceil();

    if (totalPages <= 1) return const SizedBox.shrink();

    final currentPage = adminCtrl.newCustomerCurrentPageIndex + 1;
    final List<Widget> pageNumbers = [];

    if (totalPages <= 5) {
      for (int i = 1; i <= totalPages; i++) {
        pageNumbers.add(_buildPageNumber(i, currentPage));
      }
    } else {
      pageNumbers.add(_buildPageNumber(1, currentPage));

      if (currentPage > 3) {
        pageNumbers.add(_buildEllipsis());
      }

      final startPage = (currentPage - 1).clamp(2, totalPages - 1);
      final endPage = (currentPage + 1).clamp(2, totalPages - 1);

      for (int i = startPage; i <= endPage; i++) {
        pageNumbers.add(_buildPageNumber(i, currentPage));
      }

      if (currentPage < totalPages - 2) {
        pageNumbers.add(_buildEllipsis());
      }

      pageNumbers.add(_buildPageNumber(totalPages, currentPage));
    }

    return Container(
      color: Colors.transparent,
      padding: const EdgeInsets.only(top: 14, bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Back arrow
          InkWell(
            onTap: currentPage > 1
                ? () {
                    adminCtrl.fetchNewCustomersAtPage(currentPage - 2);
                  }
                : null,
            child: Padding(
              padding: const EdgeInsets.all(6.0),
              child: Icon(
                Icons.arrow_back_ios_rounded,
                size: 13,
                color: currentPage > 1 ? black1111 : Colors.grey[400],
              ),
            ),
          ),
          const SizedBox(width: 14),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: pageNumbers,
          ),
          const SizedBox(width: 14),
          // Forward arrow
          InkWell(
            onTap: currentPage < totalPages
                ? () {
                    adminCtrl.fetchNewCustomersAtPage(currentPage);
                  }
                : null,
            child: Padding(
              padding: const EdgeInsets.all(6.0),
              child: Icon(
                Icons.arrow_forward_ios_rounded,
                size: 13,
                color: currentPage < totalPages ? black1111 : Colors.grey[400],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPageNumber(int pageNum, int currentPage) {
    final isSelected = pageNum == currentPage;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6.0),
      child: InkWell(
        onTap: () {
          if (pageNum != currentPage) {
            adminCtrl.fetchNewCustomersAtPage(pageNum - 1);
          }
        },
        child: Text(
          pageNum.toString(),
          style: GoogleFonts.poppins(
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            fontSize: 14,
            color: isSelected ? const Color(0xFFEE2724) : black1111,
          ),
        ),
      ),
    );
  }

  Widget _buildEllipsis() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: Text(
        "...",
        style: GoogleFonts.poppins(color: grey5454, fontSize: 13),
      ),
    );
  }
}

// =============================================================================
// 6. FULL NEW CUSTOMER DETAILS PAGE VIEW (Following Customer Care New Customer Structure)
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
    final customerCode = activity.customerCode.isNotEmpty
        ? activity.customerCode
        : (activity.customerId.isNotEmpty
            ? activity.customerId
            : (activity.addedCustomerID.isNotEmpty
                ? activity.addedCustomerID
                : (activity.id.isNotEmpty ? activity.id : activity.sl.toString())));

    final statusStr = activity.calledStatus.isNotEmpty
        ? activity.calledStatus
        : (activity.customerStatus.isNotEmpty ? activity.customerStatus : 'Pending');

    final sourceStr = activity.addedAdminType.isNotEmpty
        ? activity.addedAdminType
        : (activity.agentName.isNotEmpty
            ? activity.agentName
            : 'Customer Care');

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
                const SizedBox(width: 16),
                Text(
                  'New Customer #$customerCode',
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: wt600,
                    color: black1111,
                  ),
                ),
                
                
              ],
            ),
          ),

          // ── SCROLLABLE BODY (MATCHES CUSTOMER CARE NEW CUSTOMER DETAILS DESIGN) ─────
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
                    
                    const SizedBox(height: 16),
                   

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
  // 2. CUSTOMER DETAILS (5-COLUMN GRID MATCHING EXACT CUSTOMER CARE DESIGN)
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

    final currentConsumption = activity.weeklyConsumption.isNotEmpty
        ? activity.weeklyConsumption
        : '-';

    final currentAmount = activity.customerPrice > 0
        ? '${activity.customerPrice} aed'
        : '-';

    final dndStatus = activity.dndStatus.isNotEmpty ? activity.dndStatus : 'No';

    final currentSupplier = activity.currentSupplier.isNotEmpty
        ? activity.currentSupplier
        : '-';

    // 5. Row 5 Data
    final assignedTo = activity.assignedStaffName.isNotEmpty
        ? activity.assignedStaffName.join(', ')
        : (activity.assignedTo.isNotEmpty
            ? activity.assignedTo
            : (activity.assignedRoute.isNotEmpty ? activity.assignedRoute : '-'));

    final bookingAgent = activity.agentName.isNotEmpty
        ? activity.agentName
        : (activity.addedAdminType.isNotEmpty
            ? activity.addedAdminType
            : (activity.role.isNotEmpty ? activity.role : '-'));

    final bookingDate = _getBookingDateTime(activity);

    final remarks = activity.remarks.isNotEmpty
        ? activity.remarks
        : (activity.complaintBrief.isNotEmpty ? activity.complaintBrief : '-');

    final acceptedDate = activity.acknowledgedAt.isNotEmpty && activity.acknowledgedAt != '-'
        ? activity.acknowledgedAt
        : (activity.statusActionDateTime.isNotEmpty && activity.statusActionDateTime != '-'
            ? activity.statusActionDateTime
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

        // Fourth Row: Email, Current Consumption, Current Amount, DND Status, Current Supplier
        Row(
          children: [
            Expanded(child: _buildDetailItem('Email', email)),
            Expanded(child: _buildDetailItem('Current Consumption', currentConsumption)),
            Expanded(child: _buildDetailItem('Current Amount', currentAmount)),
            Expanded(child: _buildDetailItem('DND Status', dndStatus)),
            Expanded(child: _buildDetailItem('Current Supplier', currentSupplier)),
          ],
        ),
        const SizedBox(height: 16),

        // Fifth Row: Assigned to, Booking Agent, Booking Date, Remarks, Accepted Date
        Row(
          children: [
            Expanded(child: _buildDetailItem('Assigned to', assignedTo)),
            Expanded(child: _buildDetailItem('Booking Agent', bookingAgent)),
            Expanded(child: _buildDetailItem('Booking Date', bookingDate)),
            Expanded(child: _buildDetailItem('Remarks', remarks)),
            Expanded(child: _buildDetailItem('Accepted Date', acceptedDate)),
          ],
        ),
      ],
    );
  }


  // ───────────────────────────────────────────────────────────────────────────
  // 3. ORDERED PRODUCTS SECTION (Matches Customer Care Activities Grid Layout)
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
  // HELPER UI: DETAIL ITEM (Matches Customer Care Label / Value Grid Item)
  // ───────────────────────────────────────────────────────────────────────────
  Widget _buildDetailItem(String label, dynamic value, {bool isClickable = false}) {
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
              color: isClickable ? const Color(0xff3F9DD1) : black1111,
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
