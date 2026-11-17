import 'package:flutter/material.dart';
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
  int _currentPage = 1;
  static const int _pageSize = 10;
  RouteChecklistItem? _selectedRoute;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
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
    final allFilteredItems = dashboardProvider.filteredRouteChecklistItems;
    final int totalPages = allFilteredItems.isEmpty
        ? 1
        : ((allFilteredItems.length - 1) ~/ _pageSize) + 1;

    // Reset current page if it exceeds total pages after filter change
    if (_currentPage > totalPages) {
      _currentPage = 1;
    }

    final int startIndex = (_currentPage - 1) * _pageSize;
    final displayedItems = allFilteredItems.isNotEmpty
        ? allFilteredItems
            .skip(startIndex)
            .take(_pageSize)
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

            // 2. Metric / KPI Cards (Dynamically computed from live Firestore inspections)
            if (showSingleRowCards)
              Row(
                children: [
                  FleetManagerMetricCard(
                    svgAsset: "assets/fleet_manager/fleetdr.svg",
                    iconBgColor: const Color(0xFFEDE9FE),
                    title: "Total Drivers",
                    count: dashboardProvider.totalDriversCount.toString(),
                    onTap: () {
                      dashboardProvider.setSelectedStatusTab("All");
                      setState(() {
                        _currentPage = 1;
                      });
                    },
                  ),
                  const SizedBox(width: 16),
                  FleetManagerMetricCard(
                    svgAsset: "assets/fleet_manager/Icon.svg",
                    iconBgColor: const Color(0xFFFEF3C7),
                    title: "Pending Today's Checklist",
                    count: dashboardProvider.pendingTodayCount.toString(),
                    onTap: () {
                      dashboardProvider.setSelectedStatusTab("Pending");
                      setState(() {
                        _currentPage = 1;
                      });
                    },
                  ),
                  const SizedBox(width: 16),
                  FleetManagerMetricCard(
                    svgAsset: "assets/fleet_manager/alert-01.svg",
                    iconBgColor: const Color(0xFFFEE2E2),
                    title: "Reported Faults Today",
                    count:
                        dashboardProvider.reportedFaultsTodayCount.toString(),
                    onTap: () {
                      dashboardProvider
                          .setSelectedStatusTab("Failed Inspections");
                      setState(() {
                        _currentPage = 1;
                      });
                    },
                  ),
                  const SizedBox(width: 16),
                  FleetManagerMetricCard(
                    svgAsset: "assets/fleet_manager/camera-01.svg",
                    iconBgColor: const Color(0xFFE0F2FE),
                    title: "Extra Comments",
                    count: dashboardProvider.extraCommentsCount.toString(),
                    onTap: () {
                      dashboardProvider.setSelectedStatusTab("Extra Comments");
                      setState(() {
                        _currentPage = 1;
                      });
                    },
                  ),
                ],
              )
            else
              Column(
                children: [
                  Row(
                    children: [
                      FleetManagerMetricCard(
                        svgAsset: "assets/fleet_manager/fleetdr.svg",
                        iconBgColor: const Color(0xFFEDE9FE),
                        title: "Total Drivers",
                        count: dashboardProvider.totalDriversCount.toString(),
                        onTap: () {
                          dashboardProvider.setSelectedStatusTab("All");
                          setState(() {
                            _currentPage = 1;
                          });
                        },
                      ),
                      SizedBox(width: isMobile ? 10 : 14),
                      FleetManagerMetricCard(
                        svgAsset: "assets/fleet_manager/Icon.svg",
                        iconBgColor: const Color(0xFFFEF3C7),
                        title: "Pending Today's Checklist",
                        count: dashboardProvider.pendingTodayCount.toString(),
                        onTap: () {
                          dashboardProvider.setSelectedStatusTab("Pending");
                          setState(() {
                            _currentPage = 1;
                          });
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: isMobile ? 10 : 14),
                  Row(
                    children: [
                      FleetManagerMetricCard(
                        svgAsset: "assets/fleet_manager/alert-01.svg",
                        iconBgColor: const Color(0xFFFEE2E2),
                        title: "Reported Faults Today",
                        count: dashboardProvider.reportedFaultsTodayCount
                            .toString(),
                        onTap: () {
                          dashboardProvider
                              .setSelectedStatusTab("Failed Inspections");
                          setState(() {
                            _currentPage = 1;
                          });
                        },
                      ),
                      SizedBox(width: isMobile ? 10 : 14),
                      FleetManagerMetricCard(
                        svgAsset: "assets/fleet_manager/camera-01.svg",
                        iconBgColor: const Color(0xFFE0F2FE),
                        title: "Extra Comments",
                        count: dashboardProvider.extraCommentsCount.toString(),
                        onTap: () {
                          dashboardProvider.setSelectedStatusTab("Extra Comments");
                          setState(() {
                            _currentPage = 1;
                          });
                        },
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
                      dashboardProvider.setSearchQuery(val);
                      setState(() {
                        _currentPage = 1;
                      });
                    },
                    selectedRegion: dashboardProvider.selectedRegion,
                    onRegionChanged: (region) {
                      dashboardProvider.setSelectedRegion(region);
                      setState(() {
                        _currentPage = 1;
                      });
                    },
                    selectedDate: dashboardProvider.selectedDate,
                    onDateSelected: (date) {
                      dashboardProvider.setSelectedDate(date);
                      setState(() {
                        _currentPage = 1;
                      });
                    },
                    onClearDate: () {
                      dashboardProvider.clearSelectedDate();
                      setState(() {
                        _currentPage = 1;
                      });
                    },
                    onDateFilterPressed: () async {
                      final picked =
                          await FleetManagerFilterWidget.showWhiteDatePicker(
                        context: context,
                        initialDate:
                            dashboardProvider.selectedDate ?? DateTime.now(),
                        firstDate: DateTime(2020),
                        lastDate: DateTime(2030),
                      );
                      if (picked != null) {
                        dashboardProvider.setSelectedDate(picked);
                        setState(() {
                          _currentPage = 1;
                        });
                      }
                    },
                    selectedStatusTab: dashboardProvider.selectedStatusTab,
                    onStatusTabSelected: (tab) {
                      dashboardProvider.setSelectedStatusTab(tab);
                      setState(() {
                        _currentPage = 1;
                      });
                    },
                    totalCount: dashboardProvider.totalCount,
                    pendingCount: dashboardProvider.pendingCount,
                    completedCount: dashboardProvider.completedCount,
                    failedCount: dashboardProvider.failedInspectionsTabCount,
                    extraCommentsCount: dashboardProvider.extraCommentsTabCount,
                  ),

                  const SizedBox(height: 16),

                  // Route Table with Loading and Error handling
                  if (dashboardProvider.isLoading)
                    Container(
                      height: 260,
                      alignment: Alignment.center,
                      child: const Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CircularProgressIndicator(
                            strokeWidth: 2.5,
                            color: Color(0xFF0077D7),
                          ),
                          SizedBox(height: 12),
                          Text(
                            "Loading route inspections...",
                            style: TextStyle(
                              fontSize: 13,
                              color: Color(0xFF6B7280),
                            ),
                          ),
                        ],
                      ),
                    )
                  else if (dashboardProvider.inspectionsError != null)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 30,
                        horizontal: 16,
                      ),
                      alignment: Alignment.center,
                      child: Column(
                        children: [
                          const Icon(
                            Icons.error_outline,
                            size: 36,
                            color: Color(0xFFEF4444),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Failed to load inspections: ${dashboardProvider.inspectionsError}",
                            style: const TextStyle(
                              fontSize: 13,
                              color: Color(0xFFEF4444),
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 12),
                          TextButton.icon(
                            onPressed: () => dashboardProvider.refresh(),
                            icon: const Icon(Icons.refresh, size: 16),
                            label: const Text("Retry"),
                          ),
                        ],
                      ),
                    )
                  else
                    FleetManagerRouteTable(
                      items: displayedItems,
                      totalCount: allFilteredItems.length,
                      currentPage: _currentPage,
                      totalPages: totalPages,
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
