import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Models/productModel.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../../Sales Executive/models/customerDetailsModel.dart';
import '../../../Sales Executive/views/homeScreen/view/phoneOrderScreen/view/sales_details_screen.dart';
import '../../../Salesman/controllers/authProviderForSalesMan.dart';
import '../../../Salesman/controllers/salesManProvider.dart';
import 'consumptionController.dart';

/// Main Admin Web View for adding backfilled / missed consumption salessssssssss
/// Main Admin Web View for adding backfilled / missed consumption salessssssssss
/// Main Admin Web View for adding backfilled / missed consumption salessssssssss
/// Main Admin Web View for adding backfilled / missed consumption salessssssssss
/// Main Admin Web View for adding backfilled / missed consumption salessssssssss
class ConsumptionAddingPortalView extends StatelessWidget {
  const ConsumptionAddingPortalView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<ConsumptionController>(
      create: (_) => ConsumptionController(),
      child: const _ConsumptionPortalBody(),
    );
  }
}

class _ConsumptionPortalBody extends StatefulWidget {
  const _ConsumptionPortalBody();

  @override
  State<_ConsumptionPortalBody> createState() => _ConsumptionPortalBodyState();
}

class _ConsumptionPortalBodyState extends State<_ConsumptionPortalBody> {
  final TextEditingController _searchCt = TextEditingController();

  @override
  void dispose() {
    _searchCt.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<ConsumptionController>(context);

    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: blue3F9D.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.post_add_rounded, color: blue3F9D, size: 24),
            ),
            const SizedBox(width: 14),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Consumption Adding Portal",
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: wt600,
                    color: black1111,
                  ),
                ),
                Text(
                  "Add missed or past daily sales on behalf of any salesman & route",
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: wt400,
                    color: grey8080,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Cascaded Filter Control Panel
            _buildFilterPanel(context, controller),
            const SizedBox(height: 20),

            // 2. Tab Bar & Search
            _buildTabAndSearchSection(context, controller),
            const SizedBox(height: 16),

            // 3. Main Hierarchical Building List
            _buildBuildingList(context, controller),
          ],
        ),
      ),
    );
  }

  // -------------------------------------------------------------
  // 1. FILTER CONTROL PANEL
  // -------------------------------------------------------------
  Widget _buildFilterPanel(BuildContext context, ConsumptionController controller) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Select Route & Salesman Credentials",
            style: GoogleFonts.poppins(
              fontSize: 15,
              fontWeight: wt600,
              color: blue3F9D,
            ),
          ),
          const SizedBox(height: 16),

          // Filters Grid / Row
          Wrap(
            spacing: 16,
            runSpacing: 14,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              // 1. Region Dropdown (Searchable Autocomplete)
              _CurvedSearchableDropdown<Map<String, dynamic>>(
                label: "Region",
                hint: controller.isLoadingRegions ? "Loading..." : "Select Region",
                icon: Icons.location_on_rounded,
                iconColor: blue3F9D,
                isLoading: controller.isLoadingRegions,
                isEnabled: !controller.isLoadingRegions && controller.regionsList.isNotEmpty,
                selectedValue: controller.selectedRegionId != null
                    ? controller.regionsList.firstWhere(
                        (r) => r['id'] == controller.selectedRegionId,
                        orElse: () => {},
                      )
                    : null,
                selectedDisplay: controller.selectedRegionName,
                width: 220,
                items: controller.regionsList,
                itemToString: (r) => (r['name'] ?? '').toString(),
                itemSubtitle: (r) {
                  final code = (r['code'] ?? '').toString();
                  return code.isNotEmpty ? "Code: $code" : '';
                },
                searchMatchFn: (r, q) {
                  final name = (r['name'] ?? '').toString().toLowerCase();
                  final code = (r['code'] ?? '').toString().toLowerCase();
                  final query = q.trim().toLowerCase();
                  return name.contains(query) || code.contains(query);
                },
                onSelected: (reg) {
                  final id = reg['id'] as String;
                  final name = reg['name'] as String;
                  controller.selectRegion(id, name);
                },
                onClear: () {
                  controller.clearRegion();
                },
              ),

              // 2. Route Dropdown (Searchable Autocomplete)
              _CurvedSearchableDropdown<Map<String, dynamic>>(
                label: "Route",
                hint: controller.selectedRegionId == null
                    ? "Select Region First"
                    : (controller.isLoadingRoutes
                        ? "Loading..."
                        : (controller.routesList.isEmpty ? "No Routes Found" : "Select Route")),
                icon: Icons.alt_route_rounded,
                iconColor: const Color(0xFF2563EB),
                isLoading: controller.isLoadingRoutes,
                isEnabled: controller.selectedRegionId != null &&
                    !controller.isLoadingRoutes &&
                    controller.routesList.isNotEmpty,
                selectedValue: controller.selectedRouteId != null
                    ? controller.routesList.firstWhere(
                        (r) => r['id'] == controller.selectedRouteId,
                        orElse: () => {},
                      )
                    : null,
                selectedDisplay: controller.selectedRouteNumber != null
                    ? (controller.selectedRouteName != null &&
                            controller.selectedRouteName != controller.selectedRouteNumber
                        ? "${controller.selectedRouteNumber} - ${controller.selectedRouteName}"
                        : controller.selectedRouteNumber)
                    : null,
                width: 250,
                items: controller.routesList,
                itemToString: (rt) => (rt['display'] ?? rt['routeNumber'] ?? '').toString(),
                itemSubtitle: (rt) {
                  final rName = (rt['routeName'] ?? '').toString();
                  final rNo = (rt['routeNumber'] ?? '').toString();
                  return rName.isNotEmpty && rName != rNo ? "Name: $rName" : '';
                },
                searchMatchFn: (rt, q) {
                  final rNo = (rt['routeNumber'] ?? '').toString().toLowerCase();
                  final rName = (rt['routeName'] ?? '').toString().toLowerCase();
                  final display = (rt['display'] ?? '').toString().toLowerCase();
                  final query = q.trim().toLowerCase();
                  return rNo.contains(query) || rName.contains(query) || display.contains(query);
                },
                onSelected: (rt) {
                  final id = rt['id'] as String;
                  final rNo = rt['routeNumber'] as String;
                  final rName = (rt['routeName'] ?? rNo) as String;
                  controller.selectRoute(id, rNo, rName);
                },
                onClear: () {
                  controller.clearRoute();
                },
              ),

              // 3. Salesman Dropdown (Searchable Autocomplete)
              _CurvedSearchableDropdown<Map<String, dynamic>>(
                label: "Salesman",
                hint: controller.selectedRouteId == null
                    ? "Select Route First"
                    : (controller.isLoadingSalesmen
                        ? "Loading..."
                        : (controller.salesmenList.isEmpty ? "No Salesman Found" : "Select Salesman")),
                icon: Icons.person_rounded,
                iconColor: const Color(0xFF7C3AED),
                isLoading: controller.isLoadingSalesmen,
                isEnabled: controller.selectedRouteId != null &&
                    !controller.isLoadingSalesmen &&
                    controller.salesmenList.isNotEmpty,
                selectedValue: controller.selectedSalesmanId != null
                    ? controller.salesmenList.firstWhere(
                        (s) => s['id'] == controller.selectedSalesmanId,
                        orElse: () => {},
                      )
                    : null,
                selectedDisplay: controller.selectedSalesman != null
                    ? (controller.selectedSalesman!['display'] ?? controller.selectedSalesmanName)
                    : controller.selectedSalesmanName,
                width: 280,
                items: controller.salesmenList,
                itemToString: (sm) => (sm['display'] ?? sm['name'] ?? '').toString(),
                itemSubtitle: (sm) {
                  final sec = (sm['section'] ?? '').toString();
                  final phone = (sm['phone'] ?? '').toString();
                  List<String> parts = [];
                  if (sec.isNotEmpty) parts.add("Sec: $sec");
                  if (phone.isNotEmpty) parts.add("Ph: $phone");
                  return parts.join(' | ');
                },
                searchMatchFn: (sm, q) {
                  final name = (sm['name'] ?? '').toString().toLowerCase();
                  final sec = (sm['section'] ?? '').toString().toLowerCase();
                  final phone = (sm['phone'] ?? '').toString().toLowerCase();
                  final display = (sm['display'] ?? '').toString().toLowerCase();
                  final query = q.trim().toLowerCase();
                  return name.contains(query) ||
                      sec.contains(query) ||
                      phone.contains(query) ||
                      display.contains(query);
                },
                onSelected: (sm) {
                  controller.selectSalesman(sm);
                },
                onClear: () {
                  controller.clearSalesman();
                },
              ),

              // 4. Date Picker Card
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Sale Date",
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: wt500,
                      color: grey6666,
                    ),
                  ),
                  const SizedBox(height: 6),
                  InkWell(
                    onTap: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: controller.selectedDate,
                        firstDate: DateTime(2023),
                        lastDate: DateTime.now(),
                      );
                      if (picked != null) {
                        controller.selectDate(picked);
                      }
                    },
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      height: 46,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: const Color(0xFFCBD5E1)),
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.02),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.calendar_month_rounded, color: blue3F9D, size: 18),
                          const SizedBox(width: 8),
                          Text(
                            DateFormat('dd MMM yyyy (EEE)').format(controller.selectedDate),
                            style: GoogleFonts.poppins(
                              fontSize: 13,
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

              // 5. Search Button
              Padding(
                padding: const EdgeInsets.only(top: 24.0),
                child: SizedBox(
                  height: 46,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: blue3F9D,
                      elevation: 2,
                      padding: const EdgeInsets.symmetric(horizontal: 22),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    onPressed: controller.isLoadingCustomers
                        ? null
                        : () {
                            if (controller.selectedRegionId == null) {
                              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                                content: Text("Please select a Region"),
                                backgroundColor: Colors.orange,
                              ));
                              return;
                            }
                            if (controller.selectedRouteId == null) {
                              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                                content: Text("Please select a Route"),
                                backgroundColor: Colors.orange,
                              ));
                              return;
                            }
                            controller.searchCustomers();
                          },
                    icon: controller.isLoadingCustomers
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                          )
                        : const Icon(Icons.search_rounded, color: Colors.white, size: 18),
                    label: Text(
                      controller.isLoadingCustomers ? "Searching..." : "Search Customers",
                      style: GoogleFonts.poppins(
                        fontWeight: wt600,
                        color: Colors.white,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // -------------------------------------------------------------
  // 2. TAB & SEARCH SECTION
  // -------------------------------------------------------------
  Widget _buildTabAndSearchSection(BuildContext context, ConsumptionController controller) {
    return Row(
      children: [
        // Tabs
        _tabButton(
          title: "Pending Sales",
          count: controller.totalPendingCustomers,
          isSelected: controller.selectedTab == "Pending",
          color: Colors.orange.shade800,
          onTap: () => controller.switchTab("Pending"),
        ),
        const SizedBox(width: 12),
        _tabButton(
          title: "Completed Sales",
          count: controller.totalCompletedCustomers,
          isSelected: controller.selectedTab == "Completed",
          color: Colors.green.shade700,
          onTap: () => controller.switchTab("Completed"),
        ),

        const Spacer(),

        // Search Input
        Container(
          width: 320,
          height: 42,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Row(
            children: [
              const Icon(Icons.search, color: Colors.grey, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: _searchCt,
                  style: GoogleFonts.poppins(fontSize: 13),
                  decoration: const InputDecoration(
                    hintText: "Search customer, room, building...",
                    hintStyle: TextStyle(fontSize: 12, color: Colors.grey),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                  onChanged: (val) => controller.updateSearchQuery(val),
                ),
              ),
              if (_searchCt.text.isNotEmpty)
                IconButton(
                  onPressed: () {
                    _searchCt.clear();
                    controller.updateSearchQuery('');
                  },
                  icon: const Icon(Icons.clear, size: 16, color: Colors.grey),
                  splashRadius: 14,
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _tabButton({
    required String title,
    required int count,
    required bool isSelected,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? blue3F9D : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: isSelected ? blue3F9D : Colors.grey.shade300),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 13,
                fontWeight: isSelected ? wt600 : wt500,
                color: isSelected ? Colors.white : Colors.black87,
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: isSelected ? Colors.white.withOpacity(0.25) : Colors.grey.shade200,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                count.toString(),
                style: GoogleFonts.poppins(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: isSelected ? Colors.white : color,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // -------------------------------------------------------------
  // 3. HIERARCHICAL BUILDING & FLOOR LIST
  // -------------------------------------------------------------
  Widget _buildBuildingList(BuildContext context, ConsumptionController controller) {
    if (controller.isLoadingCustomers) {
      return Container(
        padding: const EdgeInsets.symmetric(vertical: 60),
        alignment: Alignment.center,
        child: Column(
          children: [
            const CircularProgressIndicator(color: blue3F9D),
            const SizedBox(height: 16),
            Text(
              "Loading customers for ${DateFormat('dd MMM yyyy').format(controller.selectedDate)}...",
              style: GoogleFonts.poppins(color: Colors.grey.shade700, fontSize: 14),
            ),
          ],
        ),
      );
    }

    final buildings = controller.currentBuildingsList;

    if (buildings.isEmpty) {
      return Container(
        padding: const EdgeInsets.symmetric(vertical: 60),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Column(
          children: [
            Icon(Icons.apartment_outlined, size: 56, color: Colors.grey.shade400),
            const SizedBox(height: 12),
            Text(
              controller.selectedTab == "Pending"
                  ? "No Pending Sales Found!"
                  : "No Completed Sales on this date!",
              style: GoogleFonts.poppins(fontSize: 16, fontWeight: wt600, color: Colors.black87),
            ),
            const SizedBox(height: 4),
            Text(
              controller.selectedRegionId == null
                  ? "Select a region and route above to load customers."
                  : "All customers are completed or none scheduled for this route.",
              style: GoogleFonts.poppins(fontSize: 13, color: Colors.grey.shade600),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: buildings.length,
      itemBuilder: (context, bIndex) {
        final building = buildings[bIndex];
        return _buildBuildingCard(context, controller, building);
      },
    );
  }

  // Building Card - Matches HomeScreenForSalesMan design
  Widget _buildBuildingCard(
    BuildContext context,
    ConsumptionController controller,
    ConsumptionBuildingGroup building,
  ) {
    final isExpanded = building.isExpanded;
    final sec = building.section.replaceFirst('Section ', '').trim();
    final buildingTitle = sec.isNotEmpty
        ? "${building.buildingNumber} $sec - ${building.buildingName}"
        : "${building.buildingNumber} - ${building.buildingName}";

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 7),
      width: double.infinity,
      decoration: BoxDecoration(
        color: blue3F9D,
        borderRadius: BorderRadius.circular(20),
        image: const DecorationImage(
          image: AssetImage("assets/deliverInfoCardBgImage.png"),
          fit: BoxFit.fill,
        ),
      ),
      child: Column(
        children: [
          // Building header (always visible)
          InkWell(
            onTap: () => controller.toggleBuilding(building.buildingKey),
            borderRadius: BorderRadius.circular(20),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Row(
                children: [
                  // Building icon
                  const CircleAvatar(
                    backgroundImage: AssetImage('assets/icons/buildingIcon.png'),
                    radius: 15.64,
                  ),
                  const SizedBox(width: 12),

                  // Building details
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Text(
                                  buildingTitle,
                                  style: GoogleFonts.poppins(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: wt600,
                                  ),
                                ),
                              ),
                            ),
                            if (building.location.isNotEmpty) ...[
                              const SizedBox(width: 8),
                              SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      Icons.location_on_outlined,
                                      color: Colors.white70,
                                      size: 13,
                                    ),
                                    const SizedBox(width: 3),
                                    Text(
                                      building.location,
                                      style: GoogleFonts.poppins(
                                        color: Colors.white70,
                                        fontSize: 11,
                                        fontWeight: wt500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Image.asset(
                                  'assets/icons/water_bottle.png',
                                  color: Colors.white,
                                  scale: 3,
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  '${building.totalBottles}',
                                  style: GoogleFonts.poppins(
                                    color: Colors.white,
                                    fontWeight: wt600,
                                    fontSize: 15,
                                  ),
                                ),
                              ],
                            ),
                            Container(
                              height: 31,
                              width: 31,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Center(
                                child: Icon(
                                  isExpanded
                                      ? Icons.keyboard_arrow_up
                                      : Icons.keyboard_arrow_down,
                                  color: blue3F9D,
                                  size: 25,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 5),
          // Floor list (visible when expanded)
          if (isExpanded)
            Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              child: Column(
                children: building.floors.map((floor) {
                  return _buildFloorSection(context, controller, building, floor);
                }).toList(),
              ),
            ),
        ],
      ),
    );
  }

  // Floor Section - Matches Salesman FloorTile design
  Widget _buildFloorSection(
    BuildContext context,
    ConsumptionController controller,
    ConsumptionBuildingGroup building,
    ConsumptionFloorGroup floor,
  ) {
    final isExpanded = floor.isExpanded;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 4),
      child: Column(
        children: [
          // Floor Header
          InkWell(
            onTap: () => controller.toggleFloor(building.buildingKey, floor.floorName),
            borderRadius: BorderRadius.circular(13.6),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(13.6),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 1,
                    blurRadius: 5,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  const Icon(Icons.layers_outlined, color: blue3F9D),
                  const SizedBox(width: 10),
                  Text(
                    "Floor: ${floor.floorName}",
                    style: GoogleFonts.poppins(
                      fontWeight: wt700,
                      color: blue3F9D,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(width: 20),
                  Image.asset(
                    'assets/icons/water_bottle.png',
                    scale: 2.5,
                    color: blue3F9D,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    '${floor.totalBottles}',
                    style: GoogleFonts.poppins(
                      color: blue3F9D,
                      fontWeight: wt600,
                      fontSize: 15,
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                    color: blue3F9D,
                    size: 28,
                  ),
                ],
              ),
            ),
          ),

          // Customer Cards
          if (isExpanded)
            Padding(
              padding: const EdgeInsets.only(left: 6, right: 6, bottom: 6, top: 4),
              child: Column(
                children: floor.customers.map((cItem) {
                  return _buildCustomerCard(context, controller, cItem);
                }).toList(),
              ),
            ),
        ],
      ),
    );
  }

  // Customer Card inside Floor
  Widget _buildCustomerCard(
    BuildContext context,
    ConsumptionController controller,
    ConsumptionCustomerItem item,
  ) {
    final c = item.model;

    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          // Room / Bottle Badge
          Container(
            width: 70,
            padding: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              color: blue8ED0,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  c.roomNumber.isNotEmpty ? c.roomNumber : c.floor,
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: wt700,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.water_drop, color: Colors.white70, size: 12),
                    Text(
                      "${c.dsrBottles}",
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: wt600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 14),

          // Customer Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        c.customerName,
                        style: GoogleFonts.poppins(
                          fontWeight: wt600,
                          fontSize: 14,
                          color: black1111,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(
                      c.customerCode,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: grey6666,
                        fontWeight: wt500,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Wrap(
                  spacing: 12,
                  runSpacing: 4,
                  children: [
                    Text("📞 ${c.customerPhone}", style: GoogleFonts.poppins(fontSize: 11, color: grey5454)),
                    Text("💰 AED ${c.customerPrice.toStringAsFixed(2)} / bottle", style: GoogleFonts.poppins(fontSize: 11, color: grey5454)),
                    Text("📦 DSR: ${c.dsrBottles}", style: GoogleFonts.poppins(fontSize: 11, color: grey5454)),
                    if (c.approvedFocBottles > 0)
                      Text("🎁 FOC: ${c.approvedFocBottles}", style: GoogleFonts.poppins(fontSize: 11, color: Colors.green.shade700, fontWeight: wt600)),
                    if ((c.approvedMarketingFocBottles ?? 0) > 0)
                      Text("🏷️ MFOC: ${c.approvedMarketingFocBottles}", style: GoogleFonts.poppins(fontSize: 11, color: Colors.purple.shade700, fontWeight: wt600)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),

          // Action: Add Sale or Completed Status
          if (!item.isCompleted)
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: blue3F9D,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
              ),
              onPressed: () => _navigateToSalesDetails(context, controller, item),
              icon: const Icon(Icons.add_shopping_cart, size: 16, color: Colors.white),
              label: Text(
                "Add Sale",
                style: GoogleFonts.poppins(fontSize: 12, fontWeight: wt600, color: Colors.white),
              ),
            )
          else
            InkWell(
              onTap: () => _navigateToSalesDetails(context, controller, item),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: Colors.green.shade300),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.check_circle, color: Colors.green.shade700, size: 16),
                    const SizedBox(width: 6),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Sale Completed",
                          style: GoogleFonts.poppins(
                            fontSize: 11,
                            fontWeight: wt600,
                            color: Colors.green.shade800,
                          ),
                        ),
                        if (item.billData != null)
                          Text(
                            "AED ${(item.billData!['TOTAL_BILL_AMOUNT'] ?? 0.0).toString()}",
                            style: GoogleFonts.poppins(
                              fontSize: 10,
                              color: Colors.green.shade700,
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  // Exact Salesman SalesDetailsScreen Navigation Flow
  Future<void> _navigateToSalesDetails(
    BuildContext context,
    ConsumptionController controller,
    ConsumptionCustomerItem item,
  ) async {
    final salesmanPro = Provider.of<SalesManProvider>(context, listen: false);
    final salesExecutivePro =
        Provider.of<SalesExecutiveProvider>(context, listen: false);

    final addedById = controller.selectedSalesmanId ?? '';
    final addedByName = controller.selectedSalesmanName ?? '';
    final addedByPhone = controller.selectedSalesmanPhone ?? '';
    final routeNo = controller.selectedRouteNumber ?? '';
    final routeId = controller.selectedRouteId ?? '';
    final regionId = controller.selectedRegionId ?? '';
    final regionName = controller.selectedRegionName ?? '';

    // If completed sale, open completed sales details
    if (item.isCompleted) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => const Center(
          child: CircularProgressIndicator(color: blue3F9D),
        ),
      );

      try {
        await salesmanPro.fetchSalesCompletedDetails(
          context,
          item.model.customerId,
          addedByPhone,
          addedById,
          addedByName,
          'SALE',
          "",
          onBeforeNavigate: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            }
          },
        );
      } catch (e) {
        if (Navigator.canPop(context)) {
          Navigator.pop(context);
        }
      }
      return;
    }

    // Pending Sale: Exact same pre-sale sequence as PendingOrderDetailCard in HomeScreenForSalesMan
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(
        child: CircularProgressIndicator(color: blue3F9D),
      ),
    );

    try {
      // Sync SharedPreferences so SalesDetailsScreen and underlying controllers have active salesman credentials
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('route', routeNo);
      if (routeId.isNotEmpty) {
        await prefs.setStringList('routeId', [routeId]);
      }
      await prefs.setString('regionId', regionId);
      await prefs.setString('region', regionName);
      await prefs.setString('userId', addedById);
      await prefs.setString('userName', addedByName);
      await prefs.setString('phoneNumber', addedByPhone);
      await prefs.setString('job_role', 'Salesman');
      if (controller.selectedSalesmanSection != null) {
        await prefs.setString('section', controller.selectedSalesmanSection!);
      }

      var customerDetailsModel =
          await salesmanPro.getCustomerDetails(item.model.customerId);
      customerDetailsModel ??= item.model;

      // Ensure region is valid (use selected region name if customer region is missing or pure numeric id)
      final String effectiveRegion = (customerDetailsModel.region.trim().isNotEmpty &&
              !RegExp(r'^\d+$').hasMatch(customerDetailsModel.region.trim()))
          ? customerDetailsModel.region.trim()
          : (regionName.isNotEmpty ? regionName : customerDetailsModel.region);

      customerDetailsModel = customerDetailsModel.copyWith(
        region: effectiveRegion,
        regionId: customerDetailsModel.regionId.isEmpty ? regionId : customerDetailsModel.regionId,
        route: customerDetailsModel.route.isEmpty ? routeNo : customerDetailsModel.route,
        routeId: customerDetailsModel.routeId.isEmpty ? routeId : customerDetailsModel.routeId,
      );

      salesmanPro.toggleDismiss();
      Provider.of<AuthProviderForSalesMan>(context, listen: false).fixedOtpChecking();
      salesmanPro.clearProducts();
      salesmanPro.clearSaleDetailsControllers(customerDetailsModel);
      salesmanPro.clearExtraAgreementControllers();
      salesmanPro.resetSalesSummaryValues();
      salesmanPro.clearReturnControllers();
      salesmanPro.clearLostControllers();
      salesmanPro.clearCancelAgreement();
      salesmanPro.notifyAgreementPdf(false);
      salesmanPro.resetAllProductPrices();
      salesmanPro.resetSaleState();

      // Sync salesmanPro dateController with selected date
      salesmanPro.dateController.text =
          DateFormat('E,dd MMM').format(controller.selectedDate);

      salesExecutivePro.clearQrControllers();
      salesExecutivePro.clearCouponQRVariables();
      salesExecutivePro.clearScannedRedeemedLeafs();
      salesExecutivePro.clearScannedCouponBooksForSale();

      // 1. Water prices & 5 gallon setup (same as salesman login sequence)
      salesExecutivePro.fetchWaterPriceByRegion();
      salesExecutivePro.fetchFiveGallonBottlePrice(effectiveRegion);
      salesExecutivePro.couponPlusCoolerInDb();

      // 2. Fetch pet bottles and accessories with forceRefresh
      await salesExecutivePro
          .fetchPetBottlesAndAccessories(effectiveRegion, forceRefresh: true);

      // Web fallback: if productsList is empty due to web cache behavior, fetch directly from PRODUCTS collection
      if (salesExecutivePro.productsList.isEmpty) {
        try {
          final snapshot = await FirebaseFirestore.instance.collection("PRODUCTS").get();
          for (var document in snapshot.docs) {
            final map = document.data();
            final regionData = map["PRODUCT_PRICE"] is Map ? map["PRODUCT_PRICE"][effectiveRegion] : null;
            final double price = (regionData != null && regionData['PRICE'] != null ? regionData['PRICE'] : 0).toDouble();
            final double offerPrice = (regionData != null && regionData['OFFER_PRICE'] != null ? regionData['OFFER_PRICE'] : 0).toDouble();
            final double offPrice = (regionData != null && regionData['OFF_PRICE'] != null ? regionData['OFF_PRICE'] : 0).toDouble();

            final String productCategory = (map["PRODUCT_CATEGORY_NAME"] ?? "").toString();
            final String productName = (map["PRODUCT_NAME"] ?? "").toString();

            final product = ProductModel(
              (map["PRODUCT_ID"] ?? "").toString(),
              (map["PRODUCT_IMAGE"] ?? "").toString(),
              productName,
              price,
              0,
              false,
              '',
              productCategory,
              offerPrice,
              offPrice,
              effectiveRegion,
              TextEditingController(),
              TextEditingController(),
              price,
              (map["RETURN_PRODUCT_ID"] ?? "").toString(),
              (map["APPROVAL_STATUS"] ?? "").toString(),
              (map["FOC_APPROVAL_STATUS"] ?? "").toString(),
              (map["PRODUCT_VAT_AMOUNT_TOTAL"] ?? 0.0).toDouble(),
              productStatus: (map["PRODUCT_STATUS"] ?? "Stand By").toString(),
              piecesCount: map["PIECES_COUNT"] != null
                  ? (map["PIECES_COUNT"] as num).toInt()
                  : null,
            );

            salesExecutivePro.productsList.add(product);
            if (productCategory == "Pet Bottles" || productName == "Tissue (5pcs)") {
              salesExecutivePro.petBottleList.add(product);
            } else if ((productCategory == "Accessories" || productCategory == "Others") &&
                productName != "Tissue (5pcs)") {
              salesExecutivePro.accessoriesList.add(product);
            }
          }
        } catch (e) {
          debugPrint("Direct PRODUCTS fetch error on web: $e");
        }
      }

      // 3. Populate pet bottles & tissue list in salesmanPro
      await salesmanPro.fetchPetBottlesAndTissue();

      // 4. Fetch and apply approved pet bottle prices for this customer
      await salesmanPro.fetchAndApplyApprovedPetBottlePrices(customerDetailsModel.customerId);

      // 5. Setup other products
      salesmanPro.showOtherProducts(customerDetailsModel);
      salesmanPro.clearProducts();
      salesmanPro.salesDetailsGrandTotalSum(customerDetailsModel);
      salesmanPro.notifySalesShowCount(customerDetailsModel);

      // 6. 5-Gallon Product ID & Coupons setup
      await salesmanPro.getFiveGallonProductId();
      if (addedById.isNotEmpty) {
        await salesmanPro.fetchCouponsStaff(addedById);
      }
      await salesExecutivePro.fetchCouponRegionWise(effectiveRegion);
      salesmanPro.getCustomerCoupons(effectiveRegion,
          customerId: customerDetailsModel.customerId);
      salesmanPro
          .setApprovedFocCount((customerDetailsModel.extraRequestedCount ?? 0));
      salesmanPro.setMFocDetails(
          (customerDetailsModel.extraRequestedMFOCCount ?? 0));
      salesmanPro.clearSelectedCouponsInitial();
      salesExecutivePro
          .fetchPetBottleFocStatus(customerDetailsModel.customerId);

      if (Navigator.canPop(context)) {
        Navigator.pop(context);
      }

      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => SalesDetailsScreen(
            customerData: customerDetailsModel!,
            addedByPhone: addedByPhone,
            addedById: addedById,
            addedByName: addedByName,
            fromWhere: 'SALES',
            phoneOrderId: '',
            userDesignation: 'Salesman',
            fromShiftLocation: '',
            newfrom: 'CONSUMPTION_PORTAL',
            selectedDate: controller.selectedDate,
          ),
        ),
      );

    } catch (e) {
      if (Navigator.canPop(context)) {
        Navigator.pop(context);
      }
      debugPrint("Error opening SalesDetailsScreen: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error opening sales screen: $e"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}

// -------------------------------------------------------------
// CURVED SEARCHABLE AUTOCOMPLETE DROPDOWN COMPONENT
// -------------------------------------------------------------
class _CurvedSearchableDropdown<T extends Object> extends StatefulWidget {
  final String label;
  final String hint;
  final IconData icon;
  final Color iconColor;
  final bool isLoading;
  final bool isEnabled;
  final double width;
  final T? selectedValue;
  final String? selectedDisplay;
  final List<T> items;
  final String Function(T) itemToString;
  final String Function(T)? itemSubtitle;
  final bool Function(T, String) searchMatchFn;
  final ValueChanged<T> onSelected;
  final VoidCallback onClear;

  const _CurvedSearchableDropdown({
    super.key,
    required this.label,
    required this.hint,
    required this.icon,
    required this.iconColor,
    required this.isLoading,
    required this.isEnabled,
    required this.items,
    required this.itemToString,
    this.itemSubtitle,
    required this.searchMatchFn,
    required this.onSelected,
    required this.onClear,
    this.selectedValue,
    this.selectedDisplay,
    this.width = 230,
  });

  @override
  State<_CurvedSearchableDropdown<T>> createState() => _CurvedSearchableDropdownState<T>();
}

class _CurvedSearchableDropdownState<T extends Object> extends State<_CurvedSearchableDropdown<T>> {
  TextEditingController? _textController;
  FocusNode? _focusNode;

  @override
  void didUpdateWidget(covariant _CurvedSearchableDropdown<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_textController != null && (_focusNode == null || !_focusNode!.hasFocus)) {
      final expectedText = widget.selectedDisplay ?? '';
      if (_textController!.text != expectedText) {
        _textController!.text = expectedText;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool hasSelected = widget.isEnabled &&
        widget.selectedValue != null &&
        (widget.selectedDisplay != null && widget.selectedDisplay!.isNotEmpty);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: GoogleFonts.poppins(
            fontSize: 12,
            fontWeight: wt500,
            color: grey6666,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          width: widget.width,
          height: 46,
          decoration: BoxDecoration(
            color: widget.isEnabled ? Colors.white : const Color(0xFFF8FAFC),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: hasSelected
                  ? blue3F9D
                  : widget.isEnabled
                      ? const Color(0xFFCBD5E1)
                      : const Color(0xFFE2E8F0),
              width: hasSelected ? 1.4 : 1.0,
            ),
            boxShadow: [
              if (widget.isEnabled)
                BoxShadow(
                  color: Colors.black.withOpacity(0.02),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
            ],
          ),
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: widget.isLoading
              ? Row(
                  children: [
                    Icon(widget.icon, size: 18, color: widget.iconColor),
                    const SizedBox(width: 8),
                    const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2, color: blue3F9D),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      "Loading...",
                      style: GoogleFonts.poppins(fontSize: 13, color: const Color(0xFF94A3B8)),
                    ),
                  ],
                )
              : (!widget.isEnabled
                  ? Row(
                      children: [
                        Icon(widget.icon, size: 18, color: const Color(0xFF94A3B8)),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            widget.hint,
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              color: const Color(0xFF94A3B8),
                              fontWeight: wt400,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const Icon(
                          Icons.keyboard_arrow_down_rounded,
                          size: 20,
                          color: Color(0xFFCBD5E1),
                        ),
                      ],
                    )
                  : RawAutocomplete<T>(
                      displayStringForOption: widget.itemToString,
                      optionsBuilder: (TextEditingValue textEditingValue) {
                        if (textEditingValue.text.trim().isEmpty) {
                          return widget.items;
                        }
                        if (widget.selectedDisplay != null &&
                            textEditingValue.text.trim().toLowerCase() ==
                                widget.selectedDisplay!.trim().toLowerCase()) {
                          return widget.items;
                        }
                        return widget.items.where(
                            (item) => widget.searchMatchFn(item, textEditingValue.text));
                      },
                      onSelected: (T item) {
                        widget.onSelected(item);
                        FocusScope.of(context).unfocus();
                      },
                      fieldViewBuilder: (
                        BuildContext context,
                        TextEditingController textEditingController,
                        FocusNode focusNode,
                        VoidCallback onFieldSubmitted,
                      ) {
                        _textController = textEditingController;
                        _focusNode = focusNode;

                        if (textEditingController.text.isEmpty &&
                            widget.selectedDisplay != null &&
                            widget.selectedDisplay!.isNotEmpty &&
                            !focusNode.hasFocus) {
                          textEditingController.text = widget.selectedDisplay!;
                        }

                        return Row(
                          children: [
                            Icon(widget.icon, size: 18, color: widget.iconColor),
                            const SizedBox(width: 8),
                            Expanded(
                              child: TextField(
                                controller: textEditingController,
                                focusNode: focusNode,
                                style: GoogleFonts.poppins(
                                  fontSize: 13,
                                  color: black1111,
                                  fontWeight: hasSelected ? wt500 : wt400,
                                ),
                                decoration: InputDecoration(
                                  border: InputBorder.none,
                                  isDense: true,
                                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                                  hintText: widget.hint,
                                  hintStyle: GoogleFonts.poppins(
                                    fontSize: 13,
                                    color: const Color(0xFF94A3B8),
                                    fontWeight: wt400,
                                  ),
                                ),
                              ),
                            ),
                            if (hasSelected || textEditingController.text.isNotEmpty) ...[
                              InkWell(
                                onTap: () {
                                  textEditingController.clear();
                                  widget.onClear();
                                  focusNode.unfocus();
                                },
                                borderRadius: BorderRadius.circular(10),
                                child: Container(
                                  padding: const EdgeInsets.all(2),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.grey.shade200,
                                  ),
                                  child: Icon(Icons.close, size: 13, color: Colors.grey.shade700),
                                ),
                              ),
                              const SizedBox(width: 4),
                            ],
                            InkWell(
                              onTap: () {
                                if (focusNode.hasFocus) {
                                  focusNode.unfocus();
                                } else {
                                  focusNode.requestFocus();
                                }
                              },
                              child: const Icon(
                                Icons.keyboard_arrow_down_rounded,
                                size: 20,
                                color: Color(0xFF64748B),
                              ),
                            ),
                          ],
                        );
                      },
                      optionsViewBuilder: (
                        BuildContext context,
                        AutocompleteOnSelected<T> onSelected,
                        Iterable<T> options,
                      ) {
                        return Align(
                          alignment: Alignment.topLeft,
                          child: Material(
                            elevation: 6,
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.white,
                            child: Container(
                              width: widget.width,
                              constraints: const BoxConstraints(maxHeight: 260),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: const Color(0xFFE2E8F0)),
                              ),
                              child: options.isEmpty
                                  ? Padding(
                                      padding: const EdgeInsets.all(12),
                                      child: Text(
                                        "No results found",
                                        style: GoogleFonts.poppins(
                                          fontSize: 12,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    )
                                  : ListView.separated(
                                      padding: const EdgeInsets.symmetric(vertical: 4),
                                      shrinkWrap: true,
                                      itemCount: options.length,
                                      separatorBuilder: (_, __) =>
                                          const Divider(height: 1, color: Color(0xFFF1F5F9)),
                                      itemBuilder: (BuildContext context, int index) {
                                        final T option = options.elementAt(index);
                                        final title = widget.itemToString(option);
                                        final sub = widget.itemSubtitle != null
                                            ? widget.itemSubtitle!(option)
                                            : null;

                                        return InkWell(
                                          onTap: () => onSelected(option),
                                          hoverColor: blue3F9D.withOpacity(0.06),
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 12,
                                              vertical: 10,
                                            ),
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Text(
                                                  title,
                                                  style: GoogleFonts.poppins(
                                                    fontSize: 13,
                                                    fontWeight: wt500,
                                                    color: black1111,
                                                  ),
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                                if (sub != null && sub.isNotEmpty) ...[
                                                  const SizedBox(height: 2),
                                                  Text(
                                                    sub,
                                                    style: GoogleFonts.poppins(
                                                      fontSize: 11,
                                                      color: grey6666,
                                                    ),
                                                    overflow: TextOverflow.ellipsis,
                                                  ),
                                                ],
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                            ),
                          ),
                        );
                      },
                    )),
        ),
      ],
    );
  }
}

