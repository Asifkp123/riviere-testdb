import 'package:flutter/material.dart';
import 'package:riviere/Constants/myColors.dart';
import 'widgets/fleet_manager_header_widget.dart';
import 'widgets/fleet_manager_metric_card.dart';
import 'widgets/fleet_manager_filter_widget.dart';
import 'widgets/fleet_manager_route_table.dart';
import 'widgets/fleet_manager_route_details_view.dart';


class FleetManagerDashboardView extends StatefulWidget {
  const FleetManagerDashboardView({super.key});

  @override
  State<FleetManagerDashboardView> createState() =>
      _FleetManagerDashboardViewState();
}

class _FleetManagerDashboardViewState extends State<FleetManagerDashboardView> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedStatusTab = "All";
  int _currentPage = 1;
  RouteChecklistItem? _selectedRoute;

  // Sample data strictly mirroring the design in the UI screenshot
  final List<RouteChecklistItem> _allRoutes = [
    const RouteChecklistItem(
      slNo: 1,
      routeNo: "RT-1048",
      day: "Monday",
      date: "24 Jun, 2025",
      status: "Completed",
      vehicle: "D 12345",
      staff: "Alhan Muhammed",
    ),
    const RouteChecklistItem(
      slNo: 2,
      routeNo: "RT-1049",
      day: "Monday",
      date: "24 Jun, 2025",
      status: "Pending",
      vehicle: "AA 8",
      staff: "Alhan Muhammed",
    ),
    const RouteChecklistItem(
      slNo: 3,
      routeNo: "RT-1050",
      day: "Tuesday",
      date: "25 Jun, 2025",
      status: "Completed",
      vehicle: "D 12345",
      staff: "Alhan Muhammed",
    ),
    for (int i = 4; i <= 20; i++)
      RouteChecklistItem(
        slNo: i,
        routeNo: "RT-1051",
        day: "Tuesday",
        date: "25 Jun, 2025",
        status: "Pending",
        vehicle: i % 2 == 0 ? "AA 8" : "D 12345",
        staff: "Alhan Muhammed",
      ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<RouteChecklistItem> get _filteredRoutes {
    final query = _searchController.text.trim().toLowerCase();
    return _allRoutes.where((item) {
      final matchesStatus = _selectedStatusTab == "All" ||
          item.status.toLowerCase() == _selectedStatusTab.toLowerCase();
      final matchesSearch = query.isEmpty ||
          item.routeNo.toLowerCase().contains(query) ||
          item.vehicle.toLowerCase().contains(query) ||
          item.staff.toLowerCase().contains(query);
      return matchesStatus && matchesSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 28),
      child: _selectedRoute != null
          ? FleetManagerRouteDetailsView(
              route: _selectedRoute!,
              onBack: () {
                setState(() {
                  _selectedRoute = null;
                });
              },
            )
          : _buildDashboardHome(),
    );
  }

  Widget _buildDashboardHome() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. Dashboard Header
        const FleetManagerHeaderWidget(),

        const SizedBox(height: 24),

        // 2. Metric / KPI Cards
        const Row(
          children: [
            FleetManagerMetricCard(
              svgAsset: "assets/fleet_manager/fleetdr.svg",
              iconBgColor: Color(0xFFEDE9FE),
              title: "Total Fleet Drivers",
              count: "128",
            ),
            SizedBox(width: 16),
            FleetManagerMetricCard(
              svgAsset: "assets/fleet_manager/Icon.svg",
              iconBgColor: Color(0xFFFEF3C7),
              title: "Pending Today's Checklist",
              count: "36",
            ),
            SizedBox(width: 16),
            FleetManagerMetricCard(
              svgAsset: "assets/fleet_manager/alert-01.svg",
              iconBgColor: Color(0xFFFEE2E2),
              title: "Reported Faults Today",
              count: "92",
            ),
            SizedBox(width: 16),
            FleetManagerMetricCard(
              svgAsset: "assets/fleet_manager/camera-01.svg",
              iconBgColor: Color(0xFFE0F2FE),
              title: "Extra Comments & Photos",
              count: "92",
            ),
          ],
        ),

        const SizedBox(height: 24),

        // 3. Route Checklist Card
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: whiteFFFF,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: const Color(0xFFE5E7EB),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: black0000.withValues(alpha: 0.02),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Filters Header & Status Tabs
              FleetManagerFilterWidget(
                searchController: _searchController,
                onSearchChanged: (val) {
                  setState(() {});
                },
                onDateFilterPressed: () async {
                  await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2030),
                  );
                },
                selectedStatusTab: _selectedStatusTab,
                onStatusTabSelected: (tab) {
                  setState(() {
                    _selectedStatusTab = tab;
                  });
                },
              ),

              // Route Table
              FleetManagerRouteTable(
                items: _filteredRoutes,
                currentPage: _currentPage,
                totalPages: 2,
                onPageChanged: (page) {
                  setState(() {
                    _currentPage = page;
                  });
                },
                onRouteTap: (route) {
                  setState(() {
                    _selectedRoute = route;
                  });
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
