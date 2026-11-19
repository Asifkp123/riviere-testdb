import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/fleet_manager/dashboard/controllers/fleet_manager_dashboard_provider.dart';
import 'package:riviere/Modules/fleet_manager/dashboard/services/fleet_manager_dashboard_service.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class FleetManagerFilterWidget extends StatefulWidget {
  final TextEditingController searchController;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback? onDateFilterPressed;
  final String selectedStatusTab;
  final ValueChanged<String> onStatusTabSelected;
  final int totalCount;
  final int pendingCount;
  final int completedCount;
  final int failedCount;
  final int extraCommentsCount;

  // Region filter props (optional overrides; if omitted, provider state is used)
  final List<String>? regions;
  final String? selectedRegion;
  final ValueChanged<String?>? onRegionChanged;

  // Date filter props (optional overrides; if omitted, provider state is used)
  final DateTime? selectedDate;
  final ValueChanged<DateTime?>? onDateSelected;
  final VoidCallback? onClearDate;
  final VoidCallback? onRefresh;
  final VoidCallback? onExportExcel;
  final bool isExporting;

  const FleetManagerFilterWidget({
    super.key,
    required this.searchController,
    required this.onSearchChanged,
    this.onDateFilterPressed,
    required this.selectedStatusTab,
    required this.onStatusTabSelected,
    this.totalCount = 128,
    this.pendingCount = 36,
    this.completedCount = 92,
    this.failedCount = 0,
    this.extraCommentsCount = 0,
    this.regions,
    this.selectedRegion,
    this.onRegionChanged,
    this.selectedDate,
    this.onDateSelected,
    this.onClearDate,
    this.onRefresh,
    this.onExportExcel,
    this.isExporting = false,
  });

  /// Opens the Date Picker with a clean white base color and no surface tint
  static Future<DateTime?> showWhiteDatePicker({
    required BuildContext context,
    DateTime? initialDate,
    DateTime? firstDate,
    DateTime? lastDate,
  }) {
    return showDatePicker(
      context: context,
      initialDate: initialDate ?? DateTime.now(),
      firstDate: firstDate ?? DateTime(2020),
      lastDate: lastDate ?? DateTime(2030),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            scaffoldBackgroundColor: Colors.white,
            dialogTheme: const DialogThemeData(backgroundColor: Colors.white),
            canvasColor: Colors.white,
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF0077D7),
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Color(0xFF1F2937),
              surfaceTint: Colors.transparent,
            ),
            datePickerTheme: DatePickerThemeData(
              backgroundColor: Colors.white,
              surfaceTintColor: Colors.transparent,
              headerBackgroundColor: const Color(0xFF0077D7),
              headerForegroundColor: Colors.white,
              dayBackgroundColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return const Color(0xFF0077D7);
                }
                return Colors.transparent;
              }),
              dayForegroundColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return Colors.white;
                }
                if (states.contains(WidgetState.disabled)) {
                  return Colors.grey.shade400;
                }
                return const Color(0xFF1F2937);
              }),
              todayBackgroundColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return const Color(0xFF0077D7);
                }
                return Colors.transparent;
              }),
              todayForegroundColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return Colors.white;
                }
                return const Color(0xFF0077D7);
              }),
              yearBackgroundColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return const Color(0xFF0077D7);
                }
                return Colors.transparent;
              }),
              yearForegroundColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return Colors.white;
                }
                return const Color(0xFF1F2937);
              }),
            ),
          ),
          child: child!,
        );
      },
    );
  }

  @override
  State<FleetManagerFilterWidget> createState() =>
      _FleetManagerFilterWidgetState();
}

class _FleetManagerFilterWidgetState extends State<FleetManagerFilterWidget> {
  final FleetManagerDashboardService _dashboardService =
      FleetManagerDashboardService();

  List<String> _localFetchedRegions = [];
  String? _internalSelectedRegion;
  DateTime? _internalSelectedDate;
  bool _isLoadingRegions = false;

  @override
  void initState() {
    super.initState();
    _internalSelectedRegion = widget.selectedRegion;
    _internalSelectedDate = widget.selectedDate;

    if (widget.regions == null || widget.regions!.isEmpty) {
      _fetchAssignedRegionsViaService();
    }
  }

  @override
  void didUpdateWidget(covariant FleetManagerFilterWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedRegion != oldWidget.selectedRegion) {
      _internalSelectedRegion = widget.selectedRegion;
    }
    if (widget.selectedDate != oldWidget.selectedDate) {
      _internalSelectedDate = widget.selectedDate;
    }
    if (widget.regions != oldWidget.regions &&
        (widget.regions == null || widget.regions!.isEmpty)) {
      _fetchAssignedRegionsViaService();
    }
  }

  /// Fetches assigned regions via FleetManagerDashboardService
  Future<void> _fetchAssignedRegionsViaService() async {
    setState(() {
      _isLoadingRegions = true;
    });

    try {
      final regions = await _dashboardService.fetchAssignedRegions();
      if (mounted) {
        setState(() {
          _localFetchedRegions = regions;
        });
      }
    } catch (e) {
      debugPrint("Error fetching assigned regions via service: $e");
    } finally {
      if (mounted) {
        setState(() {
          _isLoadingRegions = false;
        });
      }
    }
  }

  void _onRegionChanged(String? val, FleetManagerDashboardProvider? provider) {
    final resolved = (val == null || val == "All") ? null : val;
    setState(() {
      _internalSelectedRegion = resolved;
    });
    widget.onRegionChanged?.call(resolved);
    provider?.setSelectedRegion(resolved);
  }

  Future<void> _handleDateTap(
    BuildContext context,
    FleetManagerDashboardProvider? provider,
  ) async {
    if (widget.onDateFilterPressed != null) {
      widget.onDateFilterPressed!();
    } else {
      final effectiveDate = widget.selectedDate ??
          _internalSelectedDate ??
          provider?.selectedDate;
      final picked = await FleetManagerFilterWidget.showWhiteDatePicker(
        context: context,
        initialDate: effectiveDate ?? DateTime.now(),
        firstDate: DateTime(2020),
        lastDate: DateTime(2030),
      );
      if (picked != null) {
        setState(() {
          _internalSelectedDate = picked;
        });
        widget.onDateSelected?.call(picked);
        provider?.setSelectedDate(picked);
      }
    }
  }

  void _handleDateClear(FleetManagerDashboardProvider? provider) {
    if (widget.onClearDate != null) {
      widget.onClearDate!();
    } else {
      setState(() {
        _internalSelectedDate = null;
      });
      widget.onDateSelected?.call(null);
      provider?.clearSelectedDate();
    }
  }

  @override
  Widget build(BuildContext context) {
    // Resolve provider if available in context
    FleetManagerDashboardProvider? dashboardProvider;
    try {
      dashboardProvider =
          Provider.of<FleetManagerDashboardProvider>(context);
    } catch (_) {
      dashboardProvider = null;
    }

    final displayedRegions = (widget.regions != null && widget.regions!.isNotEmpty)
        ? widget.regions!.toSet().toList()
        : (dashboardProvider != null && dashboardProvider.assignedRegions.isNotEmpty)
            ? dashboardProvider.assignedRegions.toSet().toList()
            : _localFetchedRegions.toSet().toList();

    final currentRegion = widget.selectedRegion ??
        _internalSelectedRegion ??
        dashboardProvider?.selectedRegion;

    final effectiveRegionValue =
        (currentRegion != null && displayedRegions.contains(currentRegion))
            ? currentRegion
            : "All";

    final effectiveDate = widget.selectedDate ??
        _internalSelectedDate ??
        dashboardProvider?.selectedDate;

    final effectiveDateText = effectiveDate != null
        ? DateFormat('dd MMM, yyyy').format(effectiveDate)
        : "Filter date";

    final isLoading = _isLoadingRegions ||
        (dashboardProvider != null && dashboardProvider.isLoadingRegions);

    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isWide = constraints.maxWidth >= 820;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isWide)
              // Top row: Title/Subtitle on Left, Search + Region + Date + Live data on Right (Wide Desktop)
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(
                        text: "Route checklist",
                        fontSize: font17,
                        fontweight: wt700,
                        color: black1111,
                      ),
                      const SizedBox(height: 3),
                      Text_Widget(
                        text: "Review and manage all scheduled routes",
                        fontSize: font11,
                        fontweight: wt400,
                        color: grey7070,
                      ),
                    ],
                  ),
                  const Spacer(),

                  // Right-side actions: Search + Region + Date + Live data
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildSearchField(width: 170),
                      const SizedBox(width: 10),

                      // Region filter dropdown (powered by provider / service)
                      _buildRegionDropdown(
                        displayedRegions,
                        effectiveRegionValue,
                        isLoading,
                        dashboardProvider,
                      ),
                      const SizedBox(width: 10),

                      // Filter date button (white base color)
                      _buildDateButton(
                        context,
                        effectiveDate,
                        effectiveDateText,
                        dashboardProvider,
                      ),
                      const SizedBox(width: 10),

                      // Refresh button
                      _buildRefreshButton(dashboardProvider),
                      const SizedBox(width: 10),

                      // Export to Excel button
                      _buildExportExcelButton(dashboardProvider),
                    ],
                  ),
                ],
              )
            else
              // Compact / Medium / Narrow Header Layout
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text_Widget(
                    text: "Route checklist",
                    fontSize: font17,
                    fontweight: wt700,
                    color: black1111,
                  ),
                  const SizedBox(height: 3),
                  Text_Widget(
                    text: "Review and manage all scheduled routes",
                    fontSize: font11,
                    fontweight: wt400,
                    color: grey7070,
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      _buildSearchField(
                        width: constraints.maxWidth < 450
                            ? double.infinity
                            : 180,
                      ),
                      _buildRegionDropdown(
                        displayedRegions,
                        effectiveRegionValue,
                        isLoading,
                        dashboardProvider,
                      ),
                      _buildDateButton(
                        context,
                        effectiveDate,
                        effectiveDateText,
                        dashboardProvider,
                      ),
                      _buildRefreshButton(dashboardProvider),
                      _buildExportExcelButton(dashboardProvider),
                    ],
                  ),
                ],
              ),

            const SizedBox(height: 20),

            // Status Tabs: All, Pending, Completed, Failed Inspections, Extra Comments
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              child: Row(
                children: [
                  _buildStatusTab("All", widget.totalCount),
                  const SizedBox(width: 10),
                  _buildStatusTab("Pending", widget.pendingCount),
                  const SizedBox(width: 10),
                  _buildStatusTab("Completed", widget.completedCount),
                  const SizedBox(width: 10),
                  _buildStatusTab("Failed Inspections", widget.failedCount),
                  const SizedBox(width: 10),
                  _buildStatusTab("Extra Comments", widget.extraCommentsCount),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildSearchField({double? width}) {
    return Container(
      width: width ?? 170,
      height: 36,
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: const Color(0xFFE5E7EB),
          width: 1,
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: [
          const Icon(
            Icons.search,
            size: 18,
            color: grey8080,
          ),
          const SizedBox(width: 6),
          Expanded(
            child: TextField(
              controller: widget.searchController,
              onChanged: widget.onSearchChanged,
              style: TextStyle(
                fontSize: font12,
                color: black1111,
              ),
              decoration: InputDecoration(
                isDense: true,
                contentPadding: EdgeInsets.zero,
                hintText: "Search route no.",
                hintStyle: TextStyle(
                  color: grey8080,
                  fontSize: font11,
                ),
                border: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRegionDropdown(
    List<String> displayedRegions,
    String effectiveValue,
    bool isLoading,
    FleetManagerDashboardProvider? provider,
  ) {
    return Container(
      height: 36,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: const Color(0xFFE5E7EB),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.location_on_outlined,
            size: 16,
            color: grey8080,
          ),
          const SizedBox(width: 6),
          DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: effectiveValue,
              icon: const Icon(
                Icons.keyboard_arrow_down_rounded,
                size: 18,
                color: grey8080,
              ),
              dropdownColor: whiteFFFF,
              borderRadius: BorderRadius.circular(8),
              elevation: 3,
              style: TextStyle(
                fontSize: font12,
                fontWeight: wt500,
                color: black1111,
              ),
              isDense: true,
              items: [
                DropdownMenuItem<String>(
                  value: "All",
                  child: Text(
                    isLoading && displayedRegions.isEmpty
                        ? "Loading regions..."
                        : "All Regions",
                    style: TextStyle(
                      fontSize: font12,
                      fontWeight: wt500,
                      color: grey7070,
                    ),
                  ),
                ),
                ...displayedRegions.map((region) {
                  return DropdownMenuItem<String>(
                    value: region,
                    child: Text(
                      region,
                      style: TextStyle(
                        fontSize: font12,
                        fontWeight: wt500,
                        color: black1111,
                      ),
                    ),
                  );
                }),
              ],
              onChanged: (val) => _onRegionChanged(val, provider),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateButton(
    BuildContext context,
    DateTime? effectiveDate,
    String effectiveDateText,
    FleetManagerDashboardProvider? provider,
  ) {
    return InkWell(
      onTap: () => _handleDateTap(context, provider),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        height: 36,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: whiteFFFF,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: const Color(0xFFE5E7EB),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.calendar_today_outlined,
              size: 15,
              color: grey8080,
            ),
            const SizedBox(width: 6),
            Text_Widget(
              text: effectiveDateText,
              fontSize: font12,
              fontweight: wt500,
              color: effectiveDate != null ? black1111 : grey7070,
            ),
            if (effectiveDate != null) ...[
              const SizedBox(width: 6),
              InkWell(
                onTap: () => _handleDateClear(provider),
                child: const Icon(
                  Icons.close,
                  size: 14,
                  color: grey8080,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildRefreshButton(FleetManagerDashboardProvider? provider) {
    final isRefreshing = provider?.isLoading == true;
    return Tooltip(
      message: "Refresh dashboard",
      child: InkWell(
        onTap: isRefreshing
            ? null
            : () {
                if (widget.onRefresh != null) {
                  widget.onRefresh!();
                } else {
                  provider?.refresh();
                }
              },
        borderRadius: BorderRadius.circular(8),
        child: Container(
          height: 36,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: whiteFFFF,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: const Color(0xFFE5E7EB),
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              isRefreshing
                  ? const SizedBox(
                      width: 14,
                      height: 14,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Color(0xFF0077D7),
                      ),
                    )
                  : const Icon(
                      Icons.refresh_rounded,
                      size: 16,
                      color: grey8080,
                    ),
              const SizedBox(width: 6),
              Text_Widget(
                text: "Refresh",
                fontSize: font12,
                fontweight: wt500,
                color: black1111,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildExportExcelButton(FleetManagerDashboardProvider? provider) {
    return Tooltip(
      message: "Export to Excel (.xlsx)",
      child: InkWell(
        onTap: widget.isExporting ? null : widget.onExportExcel,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          height: 36,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: whiteFFFF,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: const Color(0xFFE5E7EB),
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              widget.isExporting
                  ? const SizedBox(
                      width: 14,
                      height: 14,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Color(0xFF107569),
                      ),
                    )
                  : Image.asset(
                      "assets/icons/excel.png",
                      width: 16,
                      height: 16,
                      errorBuilder: (_, __, ___) => const Icon(
                        Icons.table_view_outlined,
                        size: 16,
                        color: Color(0xFF107569),
                      ),
                    ),
              const SizedBox(width: 6),
              Text_Widget(
                text: widget.isExporting ? "Exporting..." : "Export to Excel",
                fontSize: font12,
                fontweight: wt500,
                color: black1111,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusTab(String label, int count) {
    final isSelected = widget.selectedStatusTab == label;

    return InkWell(
      onTap: () => widget.onStatusTabSelected(label),
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(10),
        topRight: Radius.circular(10),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFE8F3FD) : Colors.transparent,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(10),
            topRight: Radius.circular(10),
          ),
          border: Border(
            bottom: BorderSide(
              color: isSelected ? const Color(0xFF0077D7) : Colors.transparent,
              width: 2.5,
            ),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: TextStyle(
                color: isSelected
                    ? const Color(0xFF0077D7)
                    : const Color(0xFF6B7280),
                fontSize: font13,
                fontWeight: isSelected ? wt600 : wt500,
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFF0077D7)
                    : const Color(0xFFF1F3F5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                count.toString(),
                style: TextStyle(
                  color: isSelected ? whiteFFFF : const Color(0xFF6B7280),
                  fontSize: font11,
                  fontWeight: wt600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
