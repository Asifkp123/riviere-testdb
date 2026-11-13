import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/fleet_manager/dashboard/controllers/fleet_manager_dashboard_provider.dart';
import 'widgets/fleet_manager_header_widget.dart';
import 'widgets/fleet_manager_metric_card.dart';
import 'widgets/fleet_manager_filter_widget.dart';
import 'widgets/fleet_manager_route_table.dart';
import 'widgets/fleet_manager_route_details_view.dart';
import 'widgets/fleet_manager_responsive_helper.dart';


class FleetManagerDashboardView extends StatefulWidget {
  const FleetManagerDashboardView({super.key});

  @override
  State<FleetManagerDashboardView> createState() =>
      _FleetManagerDashboardViewState();
}

class _FleetManagerDashboardViewState extends State<FleetManagerDashboardView> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedStatusTab = "All";
  String? _selectedRegion;
  DateTime? _selectedDate;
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
      region: "Dubai",
    ),
    const RouteChecklistItem(
      slNo: 2,
      routeNo: "RT-1049",
      day: "Monday",
      date: "24 Jun, 2025",
      status: "Pending",
      vehicle: "AA 8",
      staff: "Alhan Muhammed",
      region: "Sharjah",
    ),
    const RouteChecklistItem(
      slNo: 3,
      routeNo: "RT-1050",
      day: "Tuesday",
      date: "25 Jun, 2025",
      status: "Completed",
      vehicle: "D 12345",
      staff: "Alhan Muhammed",
      region: "Abu Dhabi",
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
        region: i % 3 == 0
            ? "Dubai"
            : (i % 3 == 1 ? "Sharjah" : "Abu Dhabi"),
      ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<RouteChecklistItem> _getFilteredRoutes(
      FleetManagerDashboardProvider? provider) {
    final query = _searchController.text.trim().toLowerCase();
    final effectiveRegion = provider?.selectedRegion ?? _selectedRegion;
    final effectiveDate = provider?.selectedDate ?? _selectedDate;

    return _allRoutes.where((item) {
      final matchesStatus = _selectedStatusTab == "All" ||
          item.status.toLowerCase() == _selectedStatusTab.toLowerCase();
      final matchesSearch = query.isEmpty ||
          item.routeNo.toLowerCase().contains(query) ||
          item.vehicle.toLowerCase().contains(query) ||
          item.staff.toLowerCase().contains(query);
      final matchesRegion = effectiveRegion == null ||
          effectiveRegion == "All" ||
          effectiveRegion.isEmpty ||
          item.region.isEmpty ||
          item.region.toLowerCase() == effectiveRegion.toLowerCase();
      final matchesDate = effectiveDate == null ||
          item.date.toLowerCase().contains(
              DateFormat('d MMM').format(effectiveDate).toLowerCase());
      return matchesStatus && matchesSearch && matchesRegion && matchesDate;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<FleetManagerDashboardProvider>(
      builder: (context, dashboardProvider, child) {
        final isDesktop = FleetResponsive.isDesktop(context);
        final isMobile = FleetResponsive.isMobile(context);
        final horizontalPadding = isDesktop ? 32.0 : (isMobile ? 14.0 : 20.0);
        final verticalPadding = isDesktop ? 28.0 : (isMobile ? 16.0 : 20.0);

        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: verticalPadding,
          ),
          child: _selectedRoute != null
              ? FleetManagerRouteDetailsView(
                  route: _selectedRoute!,
                  onBack: () {
                    setState(() {
                      _selectedRoute = null;
                    });
                  },
                )
              : _buildDashboardHome(dashboardProvider, isDesktop, isMobile),
        );
      },
    );
  }

  Widget _buildDashboardHome(
    FleetManagerDashboardProvider dashboardProvider,
    bool isDesktop,
    bool isMobile,
  ) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool showSingleRowCards = constraints.maxWidth >= 820;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Dashboard Header
            const FleetManagerHeaderWidget(),

            const SizedBox(height: 24),

            // 2. Metric / KPI Cards
            if (showSingleRowCards)
              const Row(
                children: [
                  FleetManagerMetricCard(
                    svgAsset: "assets/fleet_manager/fleetdr.svg",
                    iconBgColor: Color(0xFFEDE9FE),
                    title: "Total Drivers",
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
                    title: "Extra Comments",
                    count: "92",
                  ),
                ],
              )
            else
              Column(
                children: [
                  Row(
                    children: [
                      const FleetManagerMetricCard(
                        svgAsset: "assets/fleet_manager/fleetdr.svg",
                        iconBgColor: Color(0xFFEDE9FE),
                        title: "Total Drivers",
                        count: "128",
                      ),
                      SizedBox(width: isMobile ? 10 : 14),
                      const FleetManagerMetricCard(
                        svgAsset: "assets/fleet_manager/Icon.svg",
                        iconBgColor: Color(0xFFFEF3C7),
                        title: "Pending Today's Checklist",
                        count: "36",
                      ),
                    ],
                  ),
                  SizedBox(height: isMobile ? 10 : 14),
                  Row(
                    children: [
                      const FleetManagerMetricCard(
                        svgAsset: "assets/fleet_manager/alert-01.svg",
                        iconBgColor: Color(0xFFFEE2E2),
                        title: "Reported Faults Today",
                        count: "92",
                      ),
                      SizedBox(width: isMobile ? 10 : 14),
                      const FleetManagerMetricCard(
                        svgAsset: "assets/fleet_manager/camera-01.svg",
                        iconBgColor: Color(0xFFE0F2FE),
                        title: "Extra Comments",
                        count: "92",
                      ),
                    ],
                  ),
                ],
              ),

            const SizedBox(height: 24),

            // 3. Route Checklist Card
            Container(
              padding:
                  EdgeInsets.all(isDesktop ? 24.0 : (isMobile ? 14.0 : 18.0)),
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
                    selectedRegion: _selectedRegion,
                    onRegionChanged: (region) {
                      setState(() {
                        _selectedRegion = region;
                      });
                    },
                    selectedDate: _selectedDate,
                    onDateSelected: (date) {
                      setState(() {
                        _selectedDate = date;
                      });
                    },
                    onClearDate: () {
                      setState(() {
                        _selectedDate = null;
                      });
                    },
                    onDateFilterPressed: () async {
                      final picked =
                          await FleetManagerFilterWidget.showWhiteDatePicker(
                        context: context,
                        initialDate: _selectedDate ?? DateTime.now(),
                        firstDate: DateTime(2020),
                        lastDate: DateTime(2030),
                      );
                      if (picked != null) {
                        setState(() {
                          _selectedDate = picked;
                        });
                      }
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
                    items: _getFilteredRoutes(dashboardProvider),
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
      },
    );
  }
}
