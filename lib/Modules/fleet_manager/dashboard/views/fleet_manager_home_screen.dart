import 'dart:math' as math;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Modules/fleet_manager/dashboard/controllers/fleet_manager_dashboard_provider.dart';
import 'package:riviere/Modules/fleet_manager/dashboard/models/daily_route_inspection_model.dart';
import 'widgets/fleet_manager_header_widget.dart';
import 'widgets/fleet_manager_metric_card.dart';
import 'widgets/fleet_manager_filter_widget.dart';
import 'widgets/fleet_manager_route_table.dart';
import 'fleet_manager_route_details_view.dart';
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
  RouteChecklistItem? _highlightedRoute;

  // Local filter states
  String _selectedStatusTab = "All";
  bool _isExporting = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<FleetManagerDashboardProvider>().initialize();
      }
    });
  }

  Future<void> _handleRefresh() async {
    setState(() {
      currentPage = 1;
    });
    final provider = context.read<FleetManagerDashboardProvider>();
    await provider.refreshDashboard();
  }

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

    final statusTab = _selectedStatusTab.trim().toLowerCase();

    return IndexedStack(
      index: _selectedRoute != null ? 1 : 0,
      children: [
        SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: verticalPadding,
          ),
          child: _buildDashboardHome(isDesktop, isMobile),
        ),
        if (_selectedRoute != null)
          FleetManagerRouteDetailsView(
            key: ValueKey(
              '${_selectedRoute!.id ?? ''}_${_selectedRoute!.routeNo}_${_selectedRoute!.date}',
            ),
            route: _selectedRoute!,
            onlyFailedItems: statusTab == "failed inspections",
            onlyFixedItems: statusTab == "fixed inspections",
            onlyExtraComments: statusTab == "extra comments",
            onBack: () {
              setState(() {
                _selectedRoute = null;
              });
            },
          )
        else
          const SizedBox.shrink(),
      ],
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

    // Map fetched DAILY_ROUTE_INSPECTION records to RouteChecklistItem with deduplication
    // Sort by UPDATED_AT descending (latest first) for status tabs other than "All"
    final List<DailyRouteInspectionModel> inspections =
        _selectedStatusTab == "All"
            ? dashboardProvider.allInspections
            : (List<DailyRouteInspectionModel>.from(
                dashboardProvider.allInspections,
              )..sort((a, b) {
                final aUpdated = a.updatedAt;
                final bUpdated = b.updatedAt;
                if (aUpdated != null && bUpdated != null) {
                  return bUpdated.compareTo(aUpdated);
                }
                if (aUpdated != null) return -1;
                if (bUpdated != null) return 1;
                final aFallback = a.submittedTime ?? a.createdAt;
                final bFallback = b.submittedTime ?? b.createdAt;
                if (aFallback != null && bFallback != null) {
                  return bFallback.compareTo(aFallback);
                }
                if (aFallback != null) return -1;
                if (bFallback != null) return 1;
                return 0;
              }));
    final seenIds = <String>{};
    final allRouteItems = <RouteChecklistItem>[];
    for (int i = 0; i < inspections.length; i++) {
      final item = inspections[i].toRouteChecklistItem(i + 1);
      final idKey = item.id?.trim() ?? '';
      if (idKey.isNotEmpty) {
        if (!seenIds.add(idKey)) continue;
      }
      allRouteItems.add(item);
    }

    // 1. Search filter
    final query = _searchController.text.trim().toLowerCase();
    final searchFilteredItems = query.isEmpty
        ? allRouteItems
        : allRouteItems.where((item) {
            return item.routeNo.toLowerCase().contains(query) ||
                item.vehicle.toLowerCase().contains(query) ||
                item.staff.toLowerCase().contains(query) ||
                item.region.toLowerCase().contains(query) ||
                (item.id?.toLowerCase().contains(query) ?? false);
          }).toList();

    // 2. Tab badge counts computed before status tab is applied
    final int totalCount = searchFilteredItems.length;
    final int pendingCount = searchFilteredItems
        .where((e) => e.status.trim().toLowerCase() == "pending")
        .length;
    final int completedCount = searchFilteredItems
        .where((e) => e.status.trim().toLowerCase() == "completed")
        .length;
    final int failedCount =
        searchFilteredItems.where((e) => e.failedCount > 0).length;
    final int fixedCount = searchFilteredItems
        .where((e) =>
            e.fixedCount > 0 ||
            (e.inspectionItems != null &&
                e.inspectionItems!.any((i) => i.isFixed)) ||
            e.status.trim().toLowerCase() == "fixed")
        .length;
    final int extraCommentsCount = searchFilteredItems
        .where((e) => e.hasExtraComments)
        .length;

    // 3. Status tab filtering
    List<RouteChecklistItem> allFilteredItems;
    if (_selectedStatusTab == "Pending") {
      allFilteredItems = searchFilteredItems
          .where((e) => e.status.trim().toLowerCase() == "pending")
          .toList();
    } else if (_selectedStatusTab == "Completed") {
      allFilteredItems = searchFilteredItems
          .where((e) => e.status.trim().toLowerCase() == "completed")
          .toList();
    } else if (_selectedStatusTab == "Failed Inspections") {
      allFilteredItems =
          searchFilteredItems.where((e) => e.failedCount > 0).toList();
    } else if (_selectedStatusTab == "Fixed Inspections") {
      allFilteredItems = searchFilteredItems
          .where((e) =>
              e.fixedCount > 0 ||
              (e.inspectionItems != null &&
                  e.inspectionItems!.any((i) => i.isFixed)) ||
              e.status.trim().toLowerCase() == "fixed")
          .toList();
    } else if (_selectedStatusTab == "Extra Comments") {
      allFilteredItems = searchFilteredItems
          .where((e) => e.hasExtraComments)
          .toList();
    } else {
      allFilteredItems = searchFilteredItems;
    }

    final int totalPages = allFilteredItems.isEmpty
        ? 1
        : ((allFilteredItems.length - 1) ~/ rowsPerPage) + 1;

    // Reset current page if it exceeds total pages after filter change
    if (currentPage > totalPages) {
      currentPage = 1;
    }

    final int startIndex = (currentPage - 1) * rowsPerPage;
    final rawPageItems = allFilteredItems.isNotEmpty
        ? allFilteredItems.skip(startIndex).take(rowsPerPage).toList()
        : <RouteChecklistItem>[];
    final displayedItems = rawPageItems
        .asMap()
        .entries
        .map((entry) => entry.value.copyWith(slNo: startIndex + entry.key + 1))
        .toList();

    return LayoutBuilder(
      builder: (context, constraints) {
        final bool showSingleRowCards = constraints.maxWidth >= 820;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Dashboard Header
            FleetManagerHeaderWidget(
              onRefresh: _handleRefresh,
              isRefreshing: dashboardProvider.isRefreshing,
              isExporting: _isExporting,
            ),
            const SizedBox(height: 24),
            // 2. Metric / KPI Cards (Always combined counts from ALL assigned regions)
            if (showSingleRowCards)
              Row(
                children: [
                  FleetManagerMetricCard(
                    svgAsset: "assets/fleet_manager/fleetdr.svg",
                    iconBgColor: const Color(0xFFEDE9FE),
                    title: "Total Drivers",
                    count: "${dashboardProvider.kpiTotalRoutesCount}",
                  ),
                  const SizedBox(width: 16),
                  FleetManagerMetricCard(
                    svgAsset: "assets/fleet_manager/Icon.svg",
                    iconBgColor: const Color(0xFFFEF3C7),
                    title: "Pending Today's Checklist",
                    count: "${dashboardProvider.kpiPendingCount}",
                  ),
                  const SizedBox(width: 16),
                  FleetManagerMetricCard(
                    svgAsset: "assets/fleet_manager/alert-01.svg",
                    iconBgColor: const Color(0xFFFEE2E2),
                    title: "Reported Faults Today",
                    count: "${dashboardProvider.kpiFailedCount}",
                  ),
                  const SizedBox(width: 16),
                  FleetManagerMetricCard(
                    svgAsset: "assets/fleet_manager/camera-01.svg",
                    iconBgColor: const Color(0xFFE0F2FE),
                    title: "Extra Comments",
                    count: "${dashboardProvider.kpiExtraCommentsCount}",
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
                        count: "${dashboardProvider.kpiTotalRoutesCount}",
                      ),
                      SizedBox(width: isMobile ? 10 : 14),
                      FleetManagerMetricCard(
                        svgAsset: "assets/fleet_manager/Icon.svg",
                        iconBgColor: const Color(0xFFFEF3C7),
                        title: "Pending Today's Checklist",
                        count: "${dashboardProvider.kpiPendingCount}",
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
                        count: "${dashboardProvider.kpiFailedCount}",
                      ),
                      SizedBox(width: isMobile ? 10 : 14),
                      FleetManagerMetricCard(
                        svgAsset: "assets/fleet_manager/camera-01.svg",
                        iconBgColor: const Color(0xFFE0F2FE),
                        title: "Extra Comments",
                        count: "${dashboardProvider.kpiExtraCommentsCount}",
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
                    selectedRegion: dashboardProvider.selectedRegion,
                    onRegionChanged: (region) {
                      setState(() {
                        currentPage = 1;
                      });
                      dashboardProvider.setSelectedRegion(region);
                    },
                    selectedDate: dashboardProvider.selectedDate,
                    onDateSelected: (date) {
                      setState(() {
                        currentPage = 1;
                      });
                      dashboardProvider.setSelectedDate(date);
                    },
                    onClearDate: () {
                      setState(() {
                        currentPage = 1;
                      });
                      dashboardProvider.clearSelectedDate();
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
                        setState(() {
                          currentPage = 1;
                        });
                        dashboardProvider.setSelectedDate(picked);
                      }
                    },
                    selectedStatusTab: _selectedStatusTab,
                    onStatusTabSelected: (tab) {
                      setState(() {
                        _selectedStatusTab = tab;
                        currentPage = 1;
                      });
                    },
                    totalCount: totalCount,
                    pendingCount: pendingCount,
                    completedCount: completedCount,
                    failedCount: failedCount,
                    fixedCount: fixedCount,
                    extraCommentsCount: extraCommentsCount,
                    onRefresh: _handleRefresh,
                    isRefreshing: dashboardProvider.isRefreshing,
                    onExportExcel: () async {
                      if (allFilteredItems.isEmpty || _isExporting) return;
                      setState(() => _isExporting = true);
                      try {
                        final success = await dashboardProvider
                            .exportRouteChecklistToExcel(
                          items: allFilteredItems,
                          assignedRegions: assignedRegions,
                          selectedRegion: dashboardProvider.selectedRegion,
                          selectedDate: dashboardProvider.selectedDate,
                          selectedStatusTab: _selectedStatusTab,
                          searchQuery: _searchController.text,
                        );
                        if (!success && mounted) {
                          final screenWidth = MediaQuery.of(context).size.width;
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                dashboardProvider.lastExportError ??
                                    "Failed to download Route Checklist Excel",
                              ),
                              backgroundColor: Colors.red,
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              margin: kIsWeb && screenWidth > 460
                                  ? EdgeInsets.only(
                                      left: math.max(16.0, screenWidth - 420),
                                      right: 24,
                                      bottom: 24,
                                    )
                                  : const EdgeInsets.all(16),
                            ),
                          );
                        }
                      } finally {
                        if (mounted) setState(() => _isExporting = false);
                      }
                    },
                    isExporting: _isExporting,
                  ),

                  const SizedBox(height: 16),

                  // Route Table
                  if (dashboardProvider.isLoadingInspections &&
                      displayedItems.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 48.0),
                      child: Center(
                        child:
                            CircularProgressIndicator(color: Color(0xFF304BA5)),
                      ),
                    )
                  else
                    FleetManagerRouteTable(
                      items: displayedItems,
                      totalCount: allFilteredItems.length,
                      currentPage: currentPage,
                      totalPages: totalPages,
                      showPagination: false,
                      showPassColumn: _selectedStatusTab.trim().toLowerCase() !=
                              "failed inspections" &&
                          _selectedStatusTab.trim().toLowerCase() !=
                              "fixed inspections",
                      showExtraCommentsColumn: _selectedStatusTab
                              .trim()
                              .toLowerCase() ==
                          "extra comments",
                      onPageChanged: (page) {
                        setState(() {
                          currentPage = page;
                        });
                      },
                      selectedRoute: _highlightedRoute,
                      onRouteTap: (route) {
                        setState(() {
                          _selectedRoute = route;
                          _highlightedRoute = route;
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
