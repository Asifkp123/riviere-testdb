import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Modules/fleet_manager/dashboard/controllers/fleet_manager_dashboard_provider.dart';
import 'package:riviere/Modules/fleet_manager/dashboard/services/fleet_manager_excel_service.dart';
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
  bool _isExporting = false;

  Future<void> _handleExportExcel(
      FleetManagerDashboardProvider provider) async {
    final allFilteredItems = provider.filteredRouteChecklistItems;
    if (allFilteredItems.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("No route records to export."),
          behavior: SnackBarBehavior.floating,
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    setState(() {
      _isExporting = true;
    });

    try {
      final success = await FleetManagerExcelService.exportRouteChecklistToExcel(
        items: allFilteredItems,
        selectedRegion: provider.selectedRegion,
        selectedDate: provider.selectedDate,
        selectedStatusTab: provider.selectedStatusTab,
        searchQuery: provider.searchQuery,
      );

      if (mounted) {
        if (success) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                "Exported ${allFilteredItems.length} route records to Excel successfully.",
              ),
              backgroundColor: const Color(0xFF059669),
              behavior: SnackBarBehavior.floating,
              duration: const Duration(seconds: 3),
            ),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Failed to export Excel file."),
              backgroundColor: Color(0xFFEF4444),
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Export error: $e"),
            backgroundColor: const Color(0xFFEF4444),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isExporting = false;
        });
      }
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        final provider = context.read<FleetManagerDashboardProvider>();
        if (provider.assignedRegions.isEmpty) {
          provider.refresh();
        }
      }
    });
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
    return Consumer<FleetManagerDashboardProvider>(
      builder: (context, dashboardProvider, child) {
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
          child: _buildDashboardHome(dashboardProvider, isDesktop, isMobile),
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
            FleetManagerHeaderWidget(
              onRefresh: () => dashboardProvider.refresh(),
              isRefreshing: dashboardProvider.isLoading,
              onExportExcel: () => _handleExportExcel(dashboardProvider),
              isExporting: _isExporting,
            ),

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
                  ),
                  const SizedBox(width: 16),
                  FleetManagerMetricCard(
                    svgAsset: "assets/fleet_manager/Icon.svg",
                    iconBgColor: const Color(0xFFFEF3C7),
                    title: "Pending Today's Checklist",
                    count: dashboardProvider.pendingTodayCount.toString(),
                  ),
                  const SizedBox(width: 16),
                  FleetManagerMetricCard(
                    svgAsset: "assets/fleet_manager/alert-01.svg",
                    iconBgColor: const Color(0xFFFEE2E2),
                    title: "Reported Faults Today",
                    count:
                        dashboardProvider.reportedFaultsTodayCount.toString(),
                  ),
                  const SizedBox(width: 16),
                  FleetManagerMetricCard(
                    svgAsset: "assets/fleet_manager/camera-01.svg",
                    iconBgColor: const Color(0xFFE0F2FE),
                    title: "Extra Comments",
                    count: dashboardProvider.extraCommentsCount.toString(),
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
                      ),
                      SizedBox(width: isMobile ? 10 : 14),
                      FleetManagerMetricCard(
                        svgAsset: "assets/fleet_manager/Icon.svg",
                        iconBgColor: const Color(0xFFFEF3C7),
                        title: "Pending Today's Checklist",
                        count: dashboardProvider.pendingTodayCount.toString(),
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
                      ),
                      SizedBox(width: isMobile ? 10 : 14),
                      FleetManagerMetricCard(
                        svgAsset: "assets/fleet_manager/camera-01.svg",
                        iconBgColor: const Color(0xFFE0F2FE),
                        title: "Extra Comments",
                        count: dashboardProvider.extraCommentsCount.toString(),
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
                        currentPage = 1;
                      });
                    },
                    regions: dashboardProvider.assignedRegions,
                    selectedRegion: dashboardProvider.selectedRegion,
                    onRegionChanged: (region) {
                      dashboardProvider.setSelectedRegion(region);
                      setState(() {
                        currentPage = 1;
                      });
                    },
                    selectedDate: dashboardProvider.selectedDate,
                    onDateSelected: (date) {
                      dashboardProvider.setSelectedDate(date);
                      setState(() {
                        currentPage = 1;
                      });
                    },
                    onClearDate: () {
                      dashboardProvider.clearSelectedDate();
                      setState(() {
                        currentPage = 1;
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
                          currentPage = 1;
                        });
                      }
                    },
                    selectedStatusTab: dashboardProvider.selectedStatusTab,
                    onStatusTabSelected: (tab) {
                      dashboardProvider.setSelectedStatusTab(tab);
                      setState(() {
                        currentPage = 1;
                      });
                    },
                    totalCount: dashboardProvider.totalCount,
                    pendingCount: dashboardProvider.pendingCount,
                    completedCount: dashboardProvider.completedCount,
                    failedCount: dashboardProvider.failedInspectionsTabCount,
                    extraCommentsCount: dashboardProvider.extraCommentsTabCount,
                    onRefresh: () => dashboardProvider.refresh(),
                    onExportExcel: () => _handleExportExcel(dashboardProvider),
                    isExporting: _isExporting,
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
                  else ...[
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
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
