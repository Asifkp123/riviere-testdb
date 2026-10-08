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
// 1. NEW CONNECTION STATUS FILTER BAR
// =============================================================================
class NewConnectionStatusFilterBar extends StatelessWidget {
  final AdminProvider adminCtrl;
  final double width;

  const NewConnectionStatusFilterBar({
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
              final selected = provider.selectedNewConnectionStatusIndex == i;
              return GestureDetector(
                onTap: () async {
                  provider.setSelectedNewConnectionStatusIndex(i, status);
                  provider.fetchInitialNewConnection(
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
                    queryText: provider.searchNewConnectionController.text,
                    statusQuery: i == 0 ? 'ALL' : status,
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
// 2. NEW CONNECTION STATUS DROPDOWN FILTER
// =============================================================================
class NewConnectionStatusDropdownFilter extends StatelessWidget {
  final AdminProvider adminCtrl;
  final double width;

  const NewConnectionStatusDropdownFilter({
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
            value: provider.selectedNewConnectionStatus.isEmpty
                ? 'ALL'
                : provider.selectedNewConnectionStatus,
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
                provider.setNewConnectionStatus(value == 'ALL' ? '' : value);

                provider.fetchInitialNewConnection(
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
                  queryText: provider.searchNewConnectionController.text,
                  statusQuery: provider.selectedNewConnectionStatusIndex == 0
                      ? (provider.selectedNewConnectionStatus == 'ALL'
                          ? null
                          : provider.selectedNewConnectionStatus)
                      : provider.selectedNewConnectionStatus,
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
// 3. NEW CONNECTION FILTER BUTTON (Uses AdminFilterWidget)
// =============================================================================
class NewConnectionFilterButton extends StatelessWidget {
  final AdminProvider adminCtrl;

  const NewConnectionFilterButton({required this.adminCtrl, super.key});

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
      status: (prov.selectedNewConnectionStatus.isNotEmpty &&
              prov.selectedNewConnectionStatus != 'All' &&
              prov.selectedNewConnectionStatus != 'ALL')
          ? prov.selectedNewConnectionStatus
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
                currentProv.setNewConnectionStatus('');
                currentProv.setSelectedNewConnectionStatusIndex(0, 'All');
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
      prov.setNewConnectionStatus(result.status!);
    } else {
      prov.setNewConnectionStatus('');
    }

    prov.fetchInitialNewConnection(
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
      queryText: prov.searchNewConnectionController.text,
      statusQuery: prov.selectedNewConnectionStatusIndex == 0
          ? (prov.selectedNewConnectionStatus == "ALL"
              ? null
              : prov.selectedNewConnectionStatus)
          : prov.selectedNewConnectionStatus,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ReportFilterButton(onTap: () => _openFilterDialog(context));
  }
}

// =============================================================================
// 4. NEW CONNECTION CARD LIST VIEW (Matches Customer Care Activity Cards Layout)
// =============================================================================
class NewConnectionCardListView extends StatelessWidget {
  final List<ActivityModel> connectionTasks;
  final Function(ActivityModel) onViewDetails;

  const NewConnectionCardListView({
    required this.connectionTasks,
    required this.onViewDetails,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    if (connectionTasks.isEmpty) {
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
            Icon(Icons.cable_outlined, size: 48, color: grey9B9B),
            const SizedBox(height: 12),
            Text(
              'No New Connection requests found',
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
      itemCount: connectionTasks.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final task = connectionTasks[index];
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
            child: NewConnectionCardItem(task: task),
          ),
        );
      },
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// NEW CONNECTION CARD ITEM WIDGET
// ─────────────────────────────────────────────────────────────────────────────
class NewConnectionCardItem extends StatelessWidget {
  final ActivityModel task;

  const NewConnectionCardItem({required this.task, super.key});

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

  Widget _buildProcessStatusBadge(ActivityModel t) {
    final status = t.calledStatus.isNotEmpty
        ? t.calledStatus
        : (t.customerStatus.isNotEmpty ? t.customerStatus : 'Pending');

    Color color;
    IconData icon;

    switch (status.trim().toUpperCase()) {
      case 'COMPLETED':
      case 'DELIVERED':
      case 'ACTIVE':
      case 'RESOLVED':
      case 'VERIFIED':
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
        color = const Color(0xFFFF9800);
        icon = Icons.hourglass_top_outlined;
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
            status.trim().isEmpty ? 'Pending' : status,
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

  Widget _buildCreatorRoleBadge(String creatorRole) {
    Color badgeBg;
    Color textColor;

    final roleUpper = creatorRole.trim().toUpperCase();
    if (roleUpper.contains('CUSTOMER APP') || roleUpper.contains('APP')) {
      badgeBg = const Color(0xFFE0F2FE);
      textColor = const Color(0xFF0369A1);
    } else if (roleUpper.contains('SALESMAN')) {
      badgeBg = const Color(0xFFFEF3C7);
      textColor = const Color(0xFFB45309);
    } else if (roleUpper.contains('DRIVER')) {
      badgeBg = const Color(0xFFDCFCE7);
      textColor = const Color(0xFF15803D);
    } else if (roleUpper.contains('EXECUTIVE')) {
      badgeBg = const Color(0xFFF3E8FF);
      textColor = const Color(0xFF7E22CE);
    } else if (roleUpper.contains('CARE')) {
      badgeBg = const Color(0xFFFFEDD5);
      textColor = const Color(0xFFC2410C);
    } else {
      badgeBg = const Color(0xFFF1F5F9);
      textColor = const Color(0xFF475569);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: badgeBg,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        creatorRole,
        style: GoogleFonts.poppins(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ),
    );
  }

  String _getChannelIcon(String channel) {
    switch (channel.toLowerCase()) {
      case 'call':
        return 'assets/web/icons/callingIcon.png';
      case 'whatsapp':
        return 'assets/web/icons/wati.png';
      case 'mail':
        return 'assets/web/icons/mail.png';
      case 'app':
        return 'assets/web/icons/laptop-phone-sync.png';
      case 'other':
        return 'assets/web/icons/basil_other.png';
      default:
        return 'assets/web/icons/laptop-phone-sync.png';
    }
  }

  @override
  Widget build(BuildContext context) {
    final routeStr = task.customerRoute.isNotEmpty
        ? task.customerRoute
        : (task.addedByRoute.isNotEmpty ? task.addedByRoute : '-');
    final locationStr = task.location.isNotEmpty
        ? task.location
        : (task.addedCustomerBuildingLocation.isNotEmpty
            ? task.addedCustomerBuildingLocation
            : (task.buildingLocation.isNotEmpty ? task.buildingLocation : '-'));
    final buildingStr = task.customerBuildingName.isNotEmpty
        ? task.customerBuildingName
        : (task.addedByBuildingName.isNotEmpty ? task.addedByBuildingName : '');
    final floorStr = task.customerFloorNo.isNotEmpty
        ? task.customerFloorNo
        : (task.addedCustomerFloorNumber.isNotEmpty
            ? task.addedCustomerFloorNumber
            : '-');
    final roomStr = task.customerRoomNo.isNotEmpty
        ? task.customerRoomNo
        : (task.addedCustomerRoomNumber.isNotEmpty
            ? task.addedCustomerRoomNumber
            : '-');

    final creatorStr = task.addedAdminType.isNotEmpty &&
            task.addedAdminType != '-'
        ? task.addedAdminType
        : (task.agentName.isNotEmpty && task.agentName != '-'
            ? task.agentName
            : (task.role.isNotEmpty && task.role != '-'
                ? task.role
                : 'Customer Care'));

    final customerCode = task.displayCustomerCodeOrId;
    final bookingDateStr = _getCardBookingDateTime(task);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Left Column: Serial, Customer Info & Metadata
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Row 1: Message / Request type
              Text(
                task.customerMessage.isNotEmpty
                    ? task.customerMessage
                    : (task.remarks.isNotEmpty
                        ? task.remarks
                        : 'New Connection Request'),
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: black1111,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8),

              // Row 2: Sl, Icons, Customer Name, Creator Badge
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
                  Tooltip(
                    message: 'New Connection',
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF3E8FF),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Icon(
                        Icons.cable_outlined,
                        size: 14,
                        color: Color(0xFF7E22CE),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Image.asset(
                    _getChannelIcon(task.selectedChannel),
                    width: 16,
                    height: 16,
                    color: grey5454,
                    errorBuilder: (_, __, ___) =>
                        Icon(Icons.phone, size: 14, color: grey5454),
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
                  const SizedBox(width: 12),
                  _buildCreatorRoleBadge(creatorStr),
                ],
              ),
              const SizedBox(height: 8),

              // Row 3: Metadata Wrap (Code, Route, Location, Building, Floor, Room, Bottles)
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
                  if (buildingStr.isNotEmpty)
                    _buildCardMetaItem(Icons.apartment, buildingStr),
                  if (floorStr != '-')
                    _buildCardMetaItem(Icons.layers_outlined, floorStr),
                  if (roomStr != '-')
                    _buildCardMetaItem(Icons.meeting_room_outlined, roomStr),
                  if (task.requiredBottles > 0 || task.addedCustomerDsr > 0)
                    _buildCardMetaItem(
                      Icons.water_drop_outlined,
                      '${task.requiredBottles > 0 ? task.requiredBottles : task.addedCustomerDsr} Bottles',
                      iconColor: const Color(0xFF0284C7),
                    ),
                  if (task.agentName.isNotEmpty &&
                      task.agentName != '-' &&
                      task.agentName != creatorStr)
                    _buildCardMetaItem(
                      Icons.person_add_outlined,
                      task.agentName,
                      iconColor: const Color(0xFFE53935),
                    ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),

        // Right Column: Date, Effective Date, Badges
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
// 5. NEW CONNECTION PAGINATION BAR (Customer Care Minimal Red Pagination Style)
// =============================================================================
class NewConnectionPaginationBar extends StatelessWidget {
  final AdminProvider adminCtrl;
  final double width;

  const NewConnectionPaginationBar({
    required this.adminCtrl,
    required this.width,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final totalPages =
        (adminCtrl.newConnectionDocCount / adminCtrl.newConnectionPageSize)
            .ceil();

    if (totalPages <= 1) return const SizedBox.shrink();

    final currentPage = adminCtrl.newConnectionCurrentPageIndex + 1;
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
                    adminCtrl.fetchNewConnectionAtPage(currentPage - 2);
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
                    adminCtrl.fetchNewConnectionAtPage(currentPage);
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
            adminCtrl.fetchNewConnectionAtPage(pageNum - 1);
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
// 6. FULL NEW CONNECTION DETAILS PAGE VIEW
// (Customer Care Activities New Connection Reference Flow)
// =============================================================================
class NewConnectionDetailsPageView extends StatelessWidget {
  final ActivityModel activity;
  final VoidCallback onBack;

  const NewConnectionDetailsPageView({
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

  void _showImageViewer(BuildContext context, dynamic photo, String title) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.7),
      builder: (ctx) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(8),
                    topRight: Radius.circular(8),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Attachment / Photo',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                        color: black1111,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, size: 20),
                      onPressed: () => Navigator.of(ctx).pop(),
                    ),
                  ],
                ),
              ),
              Container(
                constraints: const BoxConstraints(maxHeight: 500, maxWidth: 600),
                color: Colors.white,
                padding: const EdgeInsets.all(16),
                child: photo is Uint8List
                    ? Image.memory(photo, fit: BoxFit.contain)
                    : (photo is String && photo.startsWith('http')
                        ? Image.network(photo, fit: BoxFit.contain)
                        : const Icon(Icons.image_not_supported, size: 80)),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final customerCode = activity.customerCode.isNotEmpty
        ? activity.customerCode
        : (activity.customerId.isNotEmpty
            ? activity.customerId
            : (activity.addedCustomerID.isNotEmpty
                ? activity.addedCustomerID
                : (activity.id.isNotEmpty
                    ? activity.id
                    : activity.sl.toString())));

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
                          'Back to New Connection',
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

          // ── SCROLLABLE BODY (MATCHES CUSTOMER CARE DETAILS DESIGN) ─────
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
                    // ORDERED PRODUCTS SECTION
                    _buildOrderedProductsSection(context),
                    const Divider(color: Color(0xFFEBEBEB), height: 32),
                    // NEW CONNECTION DETAILS SECTION
                    _buildNewConnectionDetailsSection(context),
                    const Divider(color: Color(0xFFEBEBEB), height: 32),
                    // STATUS & TRACKING INFORMATION
                    _buildStatusTrackingSection(context),
                    // ATTACHMENT / REMARKS SECTION
                    if (activity.photo != null ||
                        (activity.remarks.isNotEmpty &&
                            activity.remarks != '-')) ...[
                      const Divider(color: Color(0xFFEBEBEB), height: 32),
                      _buildRemarksAndAttachmentSection(context),
                    ],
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
  // 1. NEW CONNECTION DETAILS SECTION (5-COLUMN GRID)
  // ───────────────────────────────────────────────────────────────────────────
  Widget _buildNewConnectionDetailsSection(BuildContext context) {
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

    final whatsappNumber = activity.customerWhatsapp.isNotEmpty
        ? activity.customerWhatsapp
        : (activity.customerMainPhoneNumber.isNotEmpty
            ? activity.customerMainPhoneNumber
            : '-');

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

    final email = activity.email.isNotEmpty ? activity.email : '-';

    final bookingAgent = activity.agentName.isNotEmpty &&
            activity.agentName != '-'
        ? activity.agentName
        : (activity.addedAdminType.isNotEmpty &&
                activity.addedAdminType != '-'
            ? activity.addedAdminType
            : (activity.role.isNotEmpty && activity.role != '-'
                ? activity.role
                : 'Customer Care'));

    final bookingDate = _getBookingDateTime(activity);

    final assignedTo = activity.assignedStaffName.isNotEmpty
        ? activity.assignedStaffName.join(', ')
        : (activity.assignedTo.isNotEmpty
            ? activity.assignedTo
            : (activity.assignedRoute.isNotEmpty
                ? activity.assignedRoute
                : '-'));

    final remarks = activity.remarks.isNotEmpty && activity.remarks != '-'
        ? activity.remarks
        : (activity.complaintBrief.isNotEmpty && activity.complaintBrief != '-'
            ? activity.complaintBrief
            : '-');

    final isRescheduled = (activity.rescheduledDate.isNotEmpty &&
        activity.rescheduledDate != '-');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'New Connection Details',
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

        // Row 2: Mobile Number, WhatsApp Number, Service Day, Required Bottles, Building Name
        Row(
          children: [
            Expanded(child: _buildDetailItem('Mobile Number', mobileNumber)),
            Expanded(
                child: _buildDetailItem('WhatsApp Number', whatsappNumber)),
            Expanded(child: _buildDetailItem('Service Day', serviceDay)),
            Expanded(
                child: _buildDetailItem('Required Bottles', requiredBottles)),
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

        // Row 4: Email, Booking Agent, Booking Date, Assigned to, Remarks
        Row(
          children: [
            Expanded(child: _buildDetailItem('Email', email)),
            Expanded(child: _buildDetailItem('Booking Agent', bookingAgent)),
            Expanded(child: _buildDetailItem('Booking Date', bookingDate)),
            Expanded(child: _buildDetailItem('Assigned to', assignedTo)),
            Expanded(child: _buildDetailItem('Remarks', remarks)),
          ],
        ),

        // Row 5: Rescheduled Date (if applicable)
        if (isRescheduled) ...[
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                  child: _buildDetailItem(
                      'Rescheduled Date', activity.rescheduledDate)),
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
  // 2. CUSTOMER DETAILS (MATCHES CUSTOMER CARE ACTIVITIES NEW CONNECTION)
  // ───────────────────────────────────────────────────────────────────────────
  Widget _buildCustomerDetailsSection(BuildContext context) {
    // 1. Row 1: Region, Route, Location, Customer Type, Customer Name
    final region = activity.addedByRegion.isNotEmpty
        ? activity.addedByRegion
        : (activity.customerRegion.isNotEmpty ? activity.customerRegion : '-');

    final route = activity.addedByRoute.isNotEmpty
        ? activity.addedByRoute
        : (activity.customerRoute.isNotEmpty ? activity.customerRoute : '-');

    final location = activity.addedCustomerBuildingLocation.isNotEmpty
        ? activity.addedCustomerBuildingLocation
        : (activity.buildingLocation.isNotEmpty
            ? activity.buildingLocation
            : (activity.location.isNotEmpty ? activity.location : '-'));

    final customerType = activity.addedByCustomerType.isNotEmpty
        ? activity.addedByCustomerType
        : (activity.customerCategory.isNotEmpty
            ? activity.customerCategory
            : '-');

    final customerName = activity.addedByCustomerName.isNotEmpty
        ? activity.addedByCustomerName
        : (activity.customerName.isNotEmpty ? activity.customerName : '-');

    // 2. Row 2: Customer ID / Customer Code, Mobile Number, Service Day, DSR Bottles, Building Name
    final customerIdLabel = (activity.customerCode.isEmpty ||
            activity.customerCode == '-' ||
            activity.customerCode.toLowerCase() == 'null')
        ? "Customer ID"
        : "Customer Code";

    final customerIdValue = (activity.customerCode.isNotEmpty &&
            activity.customerCode != '-' &&
            activity.customerCode.toLowerCase() != 'null')
        ? activity.customerCode
        : (activity.addedCustomerID.isNotEmpty &&
                activity.addedCustomerID != '-' &&
                activity.addedCustomerID.toLowerCase() != 'null'
            ? activity.addedCustomerID
            : (activity.customerId.isNotEmpty &&
                    activity.customerId != '-' &&
                    activity.customerId.toLowerCase() != 'null'
                ? activity.customerId
                : (activity.displayCustomerCodeOrId.isNotEmpty
                    ? activity.displayCustomerCodeOrId
                    : '-')));

    final mobileNumber = activity.addedCustomerMobileNumber.isNotEmpty
        ? activity.addedCustomerMobileNumber
        : (activity.customerMainPhoneNumber.isNotEmpty
            ? activity.customerMainPhoneNumber
            : (activity.customerPhoneNumber.isNotEmpty
                ? activity.customerPhoneNumber.first.toString()
                : '-'));

    String serviceDay = '-';
    if (activity.addedCustomerDeliveryDay.isNotEmpty) {
      serviceDay = activity.addedCustomerDeliveryDay.join(', ');
    } else if (activity.deliveryDay.isNotEmpty) {
      serviceDay = activity.deliveryDay.join(', ');
    } else if (activity.deliveryDays.isNotEmpty) {
      serviceDay = activity.deliveryDays.join(', ');
    }

    final dsrBottles = activity.addedCustomerDsr > 0
        ? activity.addedCustomerDsr.toString()
        : (activity.requiredBottles > 0
            ? activity.requiredBottles.toString()
            : '-');

    final buildingName = activity.addedByBuildingName.isNotEmpty
        ? activity.addedByBuildingName
        : (activity.customerBuildingName.isNotEmpty
            ? activity.customerBuildingName
            : '-');

    // 3. Row 3: Building Number, Floor Number, Room Number
    final buildingNumber = activity.addedByBuildingNumber.isNotEmpty
        ? activity.addedByBuildingNumber
        : (activity.buildingNumber.isNotEmpty ? activity.buildingNumber : '-');

    final floorNumber = activity.addedCustomerFloorNumber.isNotEmpty
        ? activity.addedCustomerFloorNumber
        : (activity.customerFloorNo.isNotEmpty
            ? activity.customerFloorNo
            : '-');

    final roomNumber = activity.addedCustomerRoomNumber.isNotEmpty
        ? activity.addedCustomerRoomNumber
        : (activity.customerRoomNo.isNotEmpty
            ? activity.customerRoomNo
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
        const SizedBox(height: 12),

        // Second Row: Customer ID / Customer Code, Mobile Number, Service Day, DSR Bottles, Building Name
        Row(
          children: [
            Expanded(child: _buildDetailItem(customerIdLabel, customerIdValue)),
            Expanded(child: _buildDetailItem('Mobile Number', mobileNumber)),
            Expanded(child: _buildDetailItem('Service Day', serviceDay)),
            Expanded(child: _buildDetailItem('DSR Bottles', dsrBottles)),
            Expanded(child: _buildDetailItem('Building Name', buildingName)),
          ],
        ),
        const SizedBox(height: 12),

        // Third Row: Building Number, Floor Number, Room Number, empty x 2
        Row(
          children: [
            Expanded(
                child: _buildDetailItem('Building Number', buildingNumber)),
            Expanded(child: _buildDetailItem('Floor Number', floorNumber)),
            Expanded(child: _buildDetailItem('Room Number', roomNumber)),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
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
  // 3. STATUS & TRACKING SECTION
  // ───────────────────────────────────────────────────────────────────────────
  Widget _buildStatusTrackingSection(BuildContext context) {
    final status = activity.calledStatus.isNotEmpty
        ? activity.calledStatus
        : (activity.customerStatus.isNotEmpty
            ? activity.customerStatus
            : 'Pending');

    final acknowledgedAt = activity.acknowledgedAt.isNotEmpty &&
            activity.acknowledgedAt != '-'
        ? activity.acknowledgedAt
        : (activity.statusActionDateTime.isNotEmpty &&
                activity.statusActionDateTime != '-'
            ? activity.statusActionDateTime
            : '-');

    final acknowledgedBy = activity.acknowledgedBy.isNotEmpty &&
            activity.acknowledgedBy != '-'
        ? activity.acknowledgedBy
        : '-';

    final isRescheduled = status.trim().toUpperCase() == 'RESCHEDULED' ||
        (activity.rescheduledDate.isNotEmpty &&
            activity.rescheduledDate != '-') ||
        (activity.rescheduledByName.isNotEmpty &&
            activity.rescheduledByName != '-');

    final isCancelled = status.trim().toUpperCase() == 'CANCELLED' ||
        status.trim().toUpperCase() == 'CANCELED' ||
        (activity.cancelledByName.isNotEmpty &&
            activity.cancelledByName != '-') ||
        (activity.cancellationReason.isNotEmpty &&
            activity.cancellationReason != '-');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Status & Lifecycle Tracking',
          style: GoogleFonts.poppins(
            color: black1111,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 16),

        // Row 1: Delivery Status, Acknowledgment Status, Accepted Date, Accepted Staff, Effective Date
        Row(
          children: [
            Expanded(child: _buildDetailItem('Current Status', status)),
            Expanded(
                child: _buildDetailItem(
                    'Acknowledgment Status', activity.acknowledgmentStatus)),
            Expanded(child: _buildDetailItem('Accepted Date', acknowledgedAt)),
            Expanded(child: _buildDetailItem('Accepted Staff', acknowledgedBy)),
            Expanded(
              child: _buildDetailItem(
                'Effective Date',
                activity.effectiveDate.year != 1970
                    ? DateFormat('dd MMMM yyyy').format(activity.effectiveDate)
                    : '-',
              ),
            ),
          ],
        ),

        // Rescheduled details if rescheduled
        if (isRescheduled) ...[
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                  child: _buildDetailItem(
                      'Rescheduled Date', activity.rescheduledDate)),
              Expanded(
                  child: _buildDetailItem(
                      'Rescheduled Action Date', activity.statusActionDateTime)),
              Expanded(
                  child: _buildDetailItem(
                      'Rescheduled By', activity.rescheduledByName)),
              Expanded(
                  child: _buildDetailItem(
                      'Rescheduled Staff ID', activity.rescheduledById)),
              const Expanded(child: SizedBox()),
            ],
          ),
        ],

        // Cancelled details if cancelled
        if (isCancelled) ...[
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                  child:
                      _buildDetailItem('Cancelled Date', activity.statusActionDateTime)),
              Expanded(
                  child: _buildDetailItem(
                      'Cancelled Reason', activity.cancellationReason)),
              Expanded(
                  child: _buildDetailItem('Cancelled By', activity.cancelledByName)),
              Expanded(
                  child:
                      _buildDetailItem('Cancelled Staff ID', activity.cancelledById)),
              const Expanded(child: SizedBox()),
            ],
          ),
        ],

        // Payment / Agreement terms if available
        if (activity.creditLimit.isNotEmpty &&
            activity.creditLimit != '-' &&
            activity.creditLimit != '0') ...[
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                  child: _buildDetailItem('Credit Limit', activity.creditLimit)),
              Expanded(
                  child: _buildDetailItem('Payment Term', activity.paymentTerm)),
              Expanded(
                  child: _buildDetailItem('Payment Mode', activity.paymentMode)),
              const Expanded(child: SizedBox()),
              const Expanded(child: SizedBox()),
            ],
          ),
        ],
      ],
    );
  }

  // ───────────────────────────────────────────────────────────────────────────
  // 4. REMARKS & ATTACHMENTS
  // ───────────────────────────────────────────────────────────────────────────
  Widget _buildRemarksAndAttachmentSection(BuildContext context) {
    final remarks = activity.remarks.isNotEmpty && activity.remarks != '-'
        ? activity.remarks
        : (activity.complaintBrief.isNotEmpty && activity.complaintBrief != '-'
            ? activity.complaintBrief
            : '-');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Remarks & Attachments',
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
              flex: 3,
              child: _buildDetailItem('Remarks / Instructions', remarks),
            ),
            if (activity.photo != null) ...[
              const SizedBox(width: 16),
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Attachment',
                      style: GoogleFonts.poppins(
                        color: black5454,
                        fontWeight: FontWeight.w400,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 6),
                    InkWell(
                      onTap: () {
                        _showImageViewer(
                            context, activity.photo, activity.id);
                      },
                      child: Container(
                        height: 38,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: blue3F9D.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: blue3F9D.withOpacity(0.3)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.image_outlined,
                                size: 18, color: blue3F9D),
                            const SizedBox(width: 8),
                            Text(
                              'View Attachment',
                              style: GoogleFonts.poppins(
                                fontSize: 13,
                                fontWeight: wt500,
                                color: blue3F9D,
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
          ],
        ),
      ],
    );
  }

  // ───────────────────────────────────────────────────────────────────────────
  // HELPER UI: DETAIL ITEM
  // ───────────────────────────────────────────────────────────────────────────
  Widget _buildDetailItem(String label, dynamic value,
      {bool isClickable = false}) {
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
              decoration:
                  isClickable ? TextDecoration.underline : TextDecoration.none,
            ),
          ),
        ],
      ),
    );
  }
}
