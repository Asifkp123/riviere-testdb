import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import 'package:riviere/Constants/myColors.dart';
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
                  provider.fetchInitialExistingCustomers(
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
                    queryText: provider.searchExistingCustomerController.text,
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

                provider.fetchInitialExistingCustomers(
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
                  queryText: provider.searchExistingCustomerController.text,
                  statusQuery: provider.selectedExistingCustomerStatusIndex == 0
                      ? (provider.selectedExistingCustomerStatus == 'ALL'
                          ? null
                          : provider.selectedExistingCustomerStatus)
                      : provider.selectedExistingCustomerStatus,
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
                currentProv.setExistingCustomerStatus('');
                currentProv.setSelectedExistingCustomerStatusIndex(0, 'All');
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
      prov.setExistingCustomerStatus(result.status!);
    } else {
      prov.setExistingCustomerStatus('');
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
      locationQuery: prov.selectedLocationForPhoneOrder,
      staffQuery: prov.selectedStaffForPhoneOrder,
      queryText: prov.searchExistingCustomerController.text,
      statusQuery: prov.selectedExistingCustomerStatusIndex == 0
          ? (prov.selectedExistingCustomerStatus == 'ALL'
              ? null
              : prov.selectedExistingCustomerStatus)
          : prov.selectedExistingCustomerStatus,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ReportFilterButton(onTap: () => _openFilterDialog(context));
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
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 40),
          child: Text(
            'No existing customer records found',
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: grey5454,
              fontWeight: FontWeight.w500,
            ),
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

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Left Icon
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: const Color(0xFFE8F1FA),
            borderRadius: BorderRadius.circular(8),
          ),
          alignment: Alignment.center,
          child: const Icon(
            Icons.person_add_alt_1_outlined,
            color: Color(0xFF2C3F9D),
            size: 22,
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
                  const Icon(
                    Icons.person,
                    size: 14,
                    color: Color(0xFFE53935),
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
  final AdminProvider adminCtrl;
  final double? width;

  const ExistingCustomerPaginationBar({
    required this.adminCtrl,
    this.width,
    super.key,
  });


  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (_, prov, __) {
        final totalCount = prov.existingCustomerDocCount;
        final pageSize = prov.existingCustomerPageSize;
        final totalPages = (totalCount / pageSize).ceil().clamp(1, 9999);
        final currentPage = prov.existingCustomerCurrentPageIndex + 1;

        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              icon: const Icon(Icons.chevron_left, size: 20),
              onPressed: prov.existingCustomerCurrentPageIndex > 0 &&
                      !prov.isLoadingExistingCustomers
                  ? () => prov.fetchExistingCustomersAtPage(
                      prov.existingCustomerCurrentPageIndex - 1)
                  : null,
            ),
            ...List.generate(totalPages > 5 ? 5 : totalPages, (i) {
              int pageNumber;
              if (totalPages <= 5) {
                pageNumber = i + 1;
              } else if (currentPage <= 3) {
                pageNumber = i + 1;
              } else if (currentPage >= totalPages - 2) {
                pageNumber = totalPages - 4 + i;
              } else {
                pageNumber = currentPage - 2 + i;
              }

              final isSelected = pageNumber == currentPage;
              return InkWell(
                onTap: () {
                  if (!isSelected && !prov.isLoadingExistingCustomers) {
                    prov.fetchExistingCustomersAtPage(pageNumber - 1);
                  }
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: isSelected ? blue3F9D : Colors.transparent,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    '$pageNumber',
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                      color: isSelected ? Colors.white : grey5454,
                    ),
                  ),
                ),
              );
            }),
            IconButton(
              icon: const Icon(Icons.chevron_right, size: 20),
              onPressed: prov.existingCustomerCurrentPageIndex < totalPages - 1 &&
                      !prov.isLoadingExistingCustomers
                  ? () => prov.fetchExistingCustomersAtPage(
                      prov.existingCustomerCurrentPageIndex + 1)
                  : null,
            ),
          ],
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
      color: Colors.white,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Back navigation bar
          Row(
            children: [
              InkWell(
                onTap: onBack,
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: greyF3F3,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(Icons.arrow_back, size: 18, color: black1111),
                ),
              ),
              const SizedBox(width: 10),
              Text(
                'Existing Customer Details',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: black1111,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(height: 1, color: Color(0xFFEEEEEE)),
          const SizedBox(height: 16),

          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Customer Details Section
                  _buildCustomerDetailsSection(context),
                  const SizedBox(height: 20),
                  const Divider(height: 1, color: Color(0xFFEEEEEE)),
                  const SizedBox(height: 20),

                  // 2. Ordered Products Section
                  _buildOrderedProductsSection(context),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ───────────────────────────────────────────────────────────────────────────
  // 1. CUSTOMER DETAILS SECTION
  // ───────────────────────────────────────────────────────────────────────────
  Widget _buildCustomerDetailsSection(BuildContext context) {
    final region = activity.customerRegion.isNotEmpty && activity.customerRegion != '-'
        ? activity.customerRegion
        : (activity.addedByRegion.isNotEmpty ? activity.addedByRegion : '-');

    final route = activity.customerRoute.isNotEmpty && activity.customerRoute != '-'
        ? activity.customerRoute
        : (activity.addedByRoute.isNotEmpty ? activity.addedByRoute : '-');

    final location = activity.location.isNotEmpty && activity.location != '-'
        ? activity.location
        : '-';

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

    // Customer ID field: customerCode -> customerId -> -
    final customerId = activity.customerCode.isNotEmpty &&
            activity.customerCode != '-'
        ? activity.customerCode
        : (activity.customerId.isNotEmpty && activity.customerId != '-'
            ? activity.customerId
            : '-');

    String mobileNumber = '-';
    if (activity.customerPhoneNumber.isNotEmpty &&
        activity.customerPhoneNumber.first != null) {
      mobileNumber = activity.customerPhoneNumber.first.toString();
    } else if (activity.customerMainPhoneNumber.isNotEmpty) {
      mobileNumber = activity.customerMainPhoneNumber;
    }

    final buildingName = activity.customerBuildingName.isNotEmpty &&
            activity.customerBuildingName != '-'
        ? activity.customerBuildingName
        : (activity.addedByBuildingName.isNotEmpty
            ? activity.addedByBuildingName
            : '-');

    final floorNumber = activity.customerFloorNo.isNotEmpty &&
            activity.customerFloorNo != '-'
        ? activity.customerFloorNo
        : '*';

    final roomNumber = activity.customerRoomNo.isNotEmpty &&
            activity.customerRoomNo != '-'
        ? activity.customerRoomNo
        : '*';

    final assignedTo = activity.assignedTo.isNotEmpty && activity.assignedTo != '-'
        ? activity.assignedTo
        : route;

    final bookingAgent = activity.agentName.isNotEmpty && activity.agentName != '-'
        ? activity.agentName
        : '-';

    final bookingDate = _getBookingDateTime(activity);

    final acceptedStatus = activity.acknowledgmentStatus.isNotEmpty &&
            activity.acknowledgmentStatus != '-'
        ? activity.acknowledgmentStatus
        : 'Pending';

    final acceptedDate = activity.acknowledgedAt.isNotEmpty &&
            activity.acknowledgedAt != '-'
        ? activity.acknowledgedAt
        : '-';

    final customerMessage = activity.customerMessage.isNotEmpty &&
            activity.customerMessage != '-'
        ? activity.customerMessage
        : '-';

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

        // Row 1: Region, Route, Customer Type, Customer Name, Customer ID
        Row(
          children: [
            Expanded(child: _buildDetailItem('Region', region)),
            Expanded(child: _buildDetailItem('Route', route)),
            Expanded(child: _buildDetailItem('Customer Type', customerType)),
            Expanded(child: _buildDetailItem('Customer Name', customerName)),
            Expanded(child: _buildDetailItem('Customer ID', customerId)),
          ],
        ),
        const SizedBox(height: 16),

        // Row 2: Mobile Number, Building Name, Floor Number, Room Number, Location
        Row(
          children: [
            Expanded(child: _buildDetailItem('Mobile Number', mobileNumber)),
            Expanded(child: _buildDetailItem('Building Name', buildingName)),
            Expanded(child: _buildDetailItem('Floor Number', floorNumber)),
            Expanded(child: _buildDetailItem('Room Number', roomNumber)),
            Expanded(child: _buildDetailItem('Location', location)),
          ],
        ),
        const SizedBox(height: 16),

        // Row 3: Assigned to, Booking Agent, Booking Date, Accepted Status, Accepted Date
        Row(
          children: [
            Expanded(child: _buildDetailItem('Assigned to', assignedTo)),
            Expanded(child: _buildDetailItem('Booking Agent', bookingAgent)),
            Expanded(child: _buildDetailItem('Booking Date', bookingDate)),
            Expanded(child: _buildDetailItem('Accepted Status', acceptedStatus)),
            Expanded(child: _buildDetailItem('Accepted Date', acceptedDate)),
          ],
        ),
        const SizedBox(height: 16),

        // Row 4: Customer Message
        Row(
          children: [
            Expanded(child: _buildDetailItem('Customer Message', customerMessage)),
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
          'qty': p.quantity.toString(),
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
        if (products.isEmpty)
          Text(
            'No products ordered',
            style: GoogleFonts.poppins(
              color: grey5454,
              fontSize: 13,
              fontWeight: FontWeight.w400,
            ),
          )
        else
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ...products.map((p) {
                return Padding(
                  padding: const EdgeInsets.only(right: 32.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        p['name'] ?? 'Product',
                        style: GoogleFonts.poppins(
                          color: grey5454,
                          fontWeight: FontWeight.w400,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        p['qty'] ?? '0',
                        style: GoogleFonts.poppins(
                          color: black1111,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                );
              }),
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
              color: grey5454,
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
