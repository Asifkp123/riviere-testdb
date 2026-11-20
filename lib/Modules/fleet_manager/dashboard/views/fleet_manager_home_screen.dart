import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Modules/fleet_manager/dashboard/controllers/fleet_manager_dashboard_provider.dart';
import 'widgets/fleet_manager_header_widget.dart';
import 'widgets/fleet_manager_metric_card.dart';
import 'widgets/fleet_manager_filter_widget.dart';
import 'widgets/fleet_manager_route_table.dart';
import 'widgets/fleet_manager_route_details_view.dart';
import 'widgets/fleet_manager_responsive_helper.dart';

class FleetManagerHomeScreen extends StatefulWidget {
  const FleetManagerHomeScreen({super.key});

  @override
  State<FleetManagerHomeScreen> createState() =>
      _FleetManagerHomeScreenState();
}

/// Backward-compatible alias
typedef FleetManagerDashboardScreen = FleetManagerHomeScreen;

class _FleetManagerHomeScreenState
    extends State<FleetManagerHomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  int currentPage = 1;
  int rowsPerPage = 50;
  RouteChecklistItem? _selectedRoute;

  // Local filter states
  String _selectedStatusTab = "All";
  String? _selectedRegion;
  DateTime? _selectedDate;
  final List<RouteChecklistItem> _items = const [];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showRowsPerPageMenu(BuildContext context, TapDownDetails details) {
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
      items: [25, 50, 100, 200].map((int value) {
        final isSelected = rowsPerPage == value;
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
      if (newValue != null && newValue != rowsPerPage) {
        setState(() {
          rowsPerPage = newValue;
          currentPage = 1;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = FleetResponsive.isDesktop(context);
    final isMobile = FleetResponsive.isMobile(context);
    final horizontalPadding = isDesktop ? 32.0 : (isMobile ? 14.0 : 20.0);
    final verticalPadding = isDesktop ? 24.0 : (isMobile ? 14.0 : 18.0);

    if (_selectedRoute != null) {
      return FleetManagerRouteDetailsView(
        route: _selectedRoute!,
        onBack: () {
          setState(() {
            _selectedRoute = null;
          });
        },
      );
    }

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: verticalPadding,
      ),
      child: _buildDashboardHome(isDesktop, isMobile),
    );
  }

  Widget _buildDashboardHome(
    bool isDesktop,
    bool isMobile,
  ) {
    final dashboardProvider =
        Provider.of<FleetManagerDashboardProvider>(context);
    final assignedRegions = dashboardProvider.assignedRegions
        .map((r) => r.trim())
        .where((r) => r.isNotEmpty)
        .toSet()
        .toList();

    final allFilteredItems = _items;
    final int totalPages = allFilteredItems.isEmpty
        ? 1
        : ((allFilteredItems.length - 1) ~/ rowsPerPage) + 1;

    // Reset current page if it exceeds total pages after filter change
    if (currentPage > totalPages) {
      currentPage = 1;
    }

    final int startIndex = (currentPage - 1) * rowsPerPage;
    final displayedItems = allFilteredItems.isNotEmpty
        ? allFilteredItems
            .skip(startIndex)
            .take(rowsPerPage)
            .toList()
        : <RouteChecklistItem>[];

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
                    count: "0",
                  ),
                  SizedBox(width: 16),
                  FleetManagerMetricCard(
                    svgAsset: "assets/fleet_manager/Icon.svg",
                    iconBgColor: Color(0xFFFEF3C7),
                    title: "Pending Today's Checklist",
                    count: "0",
                  ),
                  SizedBox(width: 16),
                  FleetManagerMetricCard(
                    svgAsset: "assets/fleet_manager/alert-01.svg",
                    iconBgColor: Color(0xFFFEE2E2),
                    title: "Reported Faults Today",
                    count: "0",
                  ),
                  SizedBox(width: 16),
                  FleetManagerMetricCard(
                    svgAsset: "assets/fleet_manager/camera-01.svg",
                    iconBgColor: Color(0xFFE0F2FE),
                    title: "Extra Comments",
                    count: "0",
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
                        count: "0",
                      ),
                      SizedBox(width: isMobile ? 10 : 14),
                      const FleetManagerMetricCard(
                        svgAsset: "assets/fleet_manager/Icon.svg",
                        iconBgColor: Color(0xFFFEF3C7),
                        title: "Pending Today's Checklist",
                        count: "0",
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
                        count: "0",
                      ),
                      SizedBox(width: isMobile ? 10 : 14),
                      const FleetManagerMetricCard(
                        svgAsset: "assets/fleet_manager/camera-01.svg",
                        iconBgColor: Color(0xFFE0F2FE),
                        title: "Extra Comments",
                        count: "0",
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
                      setState(() {
                        currentPage = 1;
                      });
                    },
                    regions: assignedRegions,
                    selectedRegion: (_selectedRegion != null &&
                            (assignedRegions.isEmpty ||
                                assignedRegions.contains(_selectedRegion)))
                        ? _selectedRegion
                        : null,
                    onRegionChanged: (region) {
                      setState(() {
                        _selectedRegion = region;
                        currentPage = 1;
                      });
                    },
                    selectedDate: _selectedDate,
                    onDateSelected: (date) {
                      setState(() {
                        _selectedDate = date;
                        currentPage = 1;
                      });
                    },
                    onClearDate: () {
                      setState(() {
                        _selectedDate = null;
                        currentPage = 1;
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
                          currentPage = 1;
                        });
                      }
                    },
                    selectedStatusTab: _selectedStatusTab,
                    onStatusTabSelected: (tab) {
                      setState(() {
                        _selectedStatusTab = tab;
                        currentPage = 1;
                      });
                    },
                    totalCount: allFilteredItems.length,
                    pendingCount: 0,
                    completedCount: 0,
                    failedCount: 0,
                    extraCommentsCount: 0,
                  ),

                  const SizedBox(height: 16),

                  // Route Table
                  FleetManagerRouteTable(
                    items: displayedItems,
                    totalCount: allFilteredItems.length,
                    currentPage: currentPage,
                    totalPages: totalPages,
                    showPagination: false,
                    onPageChanged: (page) {
                      setState(() {
                        currentPage = page;
                      });
                    },
                    onRouteTap: (route) {
                      setState(() {
                        _selectedRoute = route;
                      });
                    },
                  ),
                  const SizedBox(height: 12),
                  ReportPaginationWidget(
                    currentPage: currentPage,
                    totalPages: totalPages,
                    rowsPerPage: rowsPerPage,
                    onPageChanged: (page) {
                      setState(() {
                        currentPage = page;
                      });
                    },
                    onRowsPerPageTap: (details) {
                      _showRowsPerPageMenu(context, details);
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
