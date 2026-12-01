import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/fleet_manager/dashboard/controllers/fleet_manager_dashboard_provider.dart';
import 'widgets/fleet_manager_route_table.dart';
import 'widgets/fleet_manager_responsive_helper.dart';

/// View showing Route Details and the driver's checklist updates.
class FleetManagerRouteDetailsView extends StatefulWidget {
  final RouteChecklistItem route;
  final VoidCallback onBack;
  final bool onlyFailedItems;
  final bool onlyFixedItems;
  final bool onlyExtraComments;

  const FleetManagerRouteDetailsView({
    super.key,
    required this.route,
    required this.onBack,
    this.onlyFailedItems = false,
    this.onlyFixedItems = false,
    this.onlyExtraComments = false,
  });

  @override
  State<FleetManagerRouteDetailsView> createState() =>
      _FleetManagerRouteDetailsViewState();
}

class _FleetManagerRouteDetailsViewState
    extends State<FleetManagerRouteDetailsView> {
  late bool _filterFailedOnly;
  late bool _filterFixedOnly;
  late List<RouteInspectionItem> _currentInspections;
  final Set<int> _selectedFailedNumbers = {};

  @override
  void initState() {
    super.initState();
    _filterFixedOnly = widget.onlyFixedItems;
    _filterFailedOnly = !widget.onlyFixedItems && widget.onlyFailedItems;
    _currentInspections = List.from(widget.route.inspectionItems ?? []);
  }

  @override
  void didUpdateWidget(covariant FleetManagerRouteDetailsView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.onlyFixedItems != widget.onlyFixedItems ||
        oldWidget.onlyFailedItems != widget.onlyFailedItems) {
      _filterFixedOnly = widget.onlyFixedItems;
      _filterFailedOnly = !widget.onlyFixedItems && widget.onlyFailedItems;
    }
    if (oldWidget.route != widget.route) {
      _currentInspections = List.from(widget.route.inspectionItems ?? []);
      _selectedFailedNumbers.clear();
    }
  }

  Future<bool> _handleMarkItemsFixed(
    List<RouteInspectionItem> items,
    String remark,
  ) async {
    if (items.isEmpty) return false;
    final trimmedRemark = remark.trim();

    final docId = widget.route.id?.trim();
    if (docId == null || docId.isEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content:
                Text("Error: Document ID not found for this route inspection."),
            backgroundColor: Color(0xFFDC2626),
            duration: Duration(seconds: 3),
          ),
        );
      }
      return false;
    }

    try {
      final provider = context.read<FleetManagerDashboardProvider>();
      final bool success = items.length == 1
          ? await provider.markInspectionItemFixed(
              docId: docId,
              itemId: items.first.itemId,
              title: items.first.title,
              number: items.first.number,
              remark: trimmedRemark,
            )
          : await provider.markMultipleInspectionItemsFixed(
              docId: docId,
              items: items,
              remark: trimmedRemark,
            );

      if (success) {
        final fixedNumbers = items.map((e) => e.number).toSet();
        setState(() {
          for (int i = 0; i < _currentInspections.length; i++) {
            if (fixedNumbers.contains(_currentInspections[i].number)) {
              _currentInspections[i] = _currentInspections[i].copyWith(
                isFixed: true,
                fixedRemark: trimmedRemark,
              );
            }
          }
          _selectedFailedNumbers.removeAll(fixedNumbers);
        });

        if (mounted) {
          final msg = items.length == 1
              ? "Checklist item marked as Fixed successfully."
              : "${items.length} checklist items marked as Fixed successfully.";
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(msg),
              backgroundColor: const Color(0xFF10B981),
              duration: const Duration(seconds: 2),
            ),
          );
        }
        return true;
      }
      return false;
    } catch (e) {
      debugPrint("Error updating fixed status: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Failed to update item: $e"),
            backgroundColor: const Color(0xFFDC2626),
            duration: const Duration(seconds: 3),
          ),
        );
      }
      return false;
    }
  }

  void _showFixedDialog(RouteInspectionItem item) {
    _showFixedItemsDialog(items: [item]);
  }

  void _showFixedItemsDialog({
    required List<RouteInspectionItem> items,
    String? customTitle,
    String? customSubtitle,
    String confirmLabel = "Fixed",
  }) {
    if (items.isEmpty) return;
    final TextEditingController remarkController = TextEditingController();
    bool isSaving = false;
    final String dialogTitle = customTitle ??
        (items.length == 1
            ? "Mark Item as Fixed"
            : "Mark ${items.length} Items as Fixed");
    final String dialogSubtitle = customSubtitle ??
        (items.length == 1
            ? items.first.title
            : "${items.length} failed checklist items selected");

    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (dialogCtx) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return Dialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Container(
                width: 440,
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header with Icon, Title and Close Button
                    Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: const Color(0xFFEBF5FF),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          alignment: Alignment.center,
                          child: const Icon(
                            Icons.build_circle_rounded,
                            color: Color(0xFF0077D7),
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                dialogTitle,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF111827),
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                dialogSubtitle,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xFF6B7280),
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () => Navigator.of(dialogCtx).pop(),
                          icon: const Icon(
                            Icons.close_rounded,
                            size: 20,
                            color: Color(0xFF9CA3AF),
                          ),
                          splashRadius: 20,
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    const Divider(height: 1, color: Color(0xFFF3F4F6)),
                    const SizedBox(height: 16),

                    // Remark Label
                    const Text(
                      "FIXED_REMARK",
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF374151),
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 8),

                    // Remark TextField
                    TextField(
                      controller: remarkController,
                      maxLines: 3,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF111827),
                      ),
                      decoration: InputDecoration(
                        hintText: "Enter fixed remark (optional)...",
                        hintStyle: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF9CA3AF),
                        ),
                        contentPadding: const EdgeInsets.all(12),
                        filled: true,
                        fillColor: const Color(0xFFF9FAFB),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide:
                              const BorderSide(color: Color(0xFFE5E7EB)),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide:
                              const BorderSide(color: Color(0xFFE5E7EB)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide:
                              const BorderSide(color: Color(0xFF0077D7)),
                        ),
                      ),
                    ),
                    const SizedBox(height: 22),

                    // Action buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: isSaving
                              ? null
                              : () => Navigator.of(dialogCtx).pop(),
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 10),
                          ),
                          child: const Text(
                            "Cancel",
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF6B7280),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton.icon(
                          onPressed: isSaving
                              ? null
                              : () async {
                                  setDialogState(() => isSaving = true);
                                  final success = await _handleMarkItemsFixed(
                                    items,
                                    remarkController.text,
                                  );
                                  if (dialogCtx.mounted) {
                                    if (success) {
                                      Navigator.of(dialogCtx).pop();
                                    } else {
                                      setDialogState(() => isSaving = false);
                                    }
                                  }
                                },
                          icon: isSaving
                              ? const SizedBox(
                                  width: 14,
                                  height: 14,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                        Colors.white),
                                  ),
                                )
                              : const Icon(Icons.check_rounded, size: 16),
                          label: Text(
                            isSaving ? "Saving..." : confirmLabel,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF0077D7),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 18, vertical: 11),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = FleetResponsive.isDesktop(context);
    final isMobile = FleetResponsive.isMobile(context);
    final horizontalPadding = isDesktop ? 32.0 : (isMobile ? 14.0 : 20.0);
    final topPadding = isDesktop ? 24.0 : (isMobile ? 14.0 : 18.0);

    final List<RouteInspectionItem> allInspections = _currentInspections;
    final List<RouteInspectionItem> failedInspections =
        allInspections.where((item) => !item.isPass || item.isFixed).toList();
    final List<RouteInspectionItem> fixedInspections =
        allInspections.where((item) => item.isFixed).toList();
    final List<RouteInspectionItem> inspections = _filterFixedOnly
        ? fixedInspections
        : (_filterFailedOnly ? failedInspections : allInspections);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. Fixed Top App Bar / Header
        Container(
          color: whiteFFFF,
          padding: EdgeInsets.only(
            left: horizontalPadding,
            right: horizontalPadding,
            top: topPadding,
            bottom: 14,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  InkWell(
                    onTap: widget.onBack,
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFFE5E7EB),
                          width: 1,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.chevron_left_rounded,
                        size: 18,
                        color: Color(0xFF4B5563),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Route Details",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF111827),
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          "Review route information and the driver's checklist updates.",
                          style: TextStyle(
                            fontSize: font12,
                            fontWeight: wt400,
                            color: const Color(0xFF6B7280),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              const Divider(
                height: 1,
                thickness: 1,
                color: Color(0xFFE5E7EB),
              ),
            ],
          ),
        ),

        // 2. Scrollable Body Content
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.only(
              left: horizontalPadding,
              right: horizontalPadding,
              top: 10,
              bottom: 24,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Route Summary Banner Card
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: isDesktop ? 24 : 16,
                    vertical: isDesktop ? 18 : 16,
                  ),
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
                  child: LayoutBuilder(
                    builder: (context, bannerConstraints) {
                      final bool isWideBanner =
                          bannerConstraints.maxWidth >= 760;

                      if (isWideBanner) {
                        return Row(
                          children: [
                            // Purple Icon Container
                            Container(
                              height: 42,
                              width: 42,
                              decoration: BoxDecoration(
                                color: const Color(0xFFEDE9FE),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              alignment: Alignment.center,
                              child: SvgPicture.asset(
                                "assets/fleet_manager/fleetdr.svg",
                                width: 20,
                                height: 20,
                              ),
                            ),
                            const SizedBox(width: 16),

                            // Route No Column
                            Expanded(
                              flex: 2,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "ROUTE DETAILS",
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF0077D7),
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    widget.route.routeNo,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF111827),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // Staff Column
                            Expanded(
                              flex: 3,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "Staff",
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF0077D7),
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    widget.route.staff,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF111827),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // DAY Column
                            Expanded(
                              flex: 2,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "DAY",
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF9CA3AF),
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    widget.route.day,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xFF111827),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // DATE Column
                            Expanded(
                              flex: 2,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "DATE",
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF9CA3AF),
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    widget.route.date,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xFF111827),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // Status Badge
                            _buildRouteStatusBadge(widget.route.status),
                          ],
                        );
                      }

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                height: 40,
                                width: 40,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFEDE9FE),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                alignment: Alignment.center,
                                child: SvgPicture.asset(
                                  "assets/fleet_manager/fleetdr.svg",
                                  width: 20,
                                  height: 20,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      "ROUTE DETAILS",
                                      style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xFF0077D7),
                                        letterSpacing: 0.5,
                                      ),
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      widget.route.routeNo,
                                      style: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xFF111827),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              _buildRouteStatusBadge(widget.route.status),
                            ],
                          ),
                          const SizedBox(height: 14),
                          const Divider(
                            height: 1,
                            thickness: 1,
                            color: Color(0xFFF3F4F6),
                          ),
                          const SizedBox(height: 14),
                          Wrap(
                            spacing: 24,
                            runSpacing: 12,
                            children: [
                              _buildDetailColumn("STAFF", widget.route.staff,
                                  isStaff: true),
                              _buildDetailColumn("DAY", widget.route.day),
                              _buildDetailColumn("DATE", widget.route.date),
                              _buildDetailColumn(
                                  "VEHICLE", widget.route.vehicle),
                            ],
                          ),
                        ],
                      );
                    },
                  ),
                ),

                const SizedBox(height: 24),

                // 3. Driver Checklist Card
                Container(
                  padding: EdgeInsets.all(isDesktop ? 24 : 16),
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
                      // Card Header
                      if (isMobile)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.onlyExtraComments
                                  ? "Extra Comments"
                                  : (_filterFixedOnly
                                      ? "Driver checklist (Fixed Items)"
                                      : (_filterFailedOnly
                                          ? "Driver checklist (Failed Items)"
                                          : "Driver checklist")),
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF111827),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "Submitted by ${widget.route.staff} · Vehicle ${widget.route.vehicle}",
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF6B7280),
                              ),
                            ),
                            if (!widget.onlyExtraComments &&
                                allInspections.isNotEmpty) ...[
                              const SizedBox(height: 12),
                              Container(
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF3F4F6),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                padding: const EdgeInsets.all(3),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    _buildFilterTabButton(
                                      label: "All (${allInspections.length})",
                                      isSelected: !_filterFailedOnly &&
                                          !_filterFixedOnly,
                                      onTap: () {
                                        setState(() {
                                          _filterFailedOnly = false;
                                          _filterFixedOnly = false;
                                        });
                                      },
                                    ),
                                    const SizedBox(width: 4),
                                    _buildFilterTabButton(
                                      label:
                                          "Failed (${failedInspections.length})",
                                      isSelected: _filterFailedOnly &&
                                          !_filterFixedOnly,
                                      isFailed: true,
                                      onTap: () {
                                        setState(() {
                                          _filterFailedOnly = true;
                                          _filterFixedOnly = false;
                                        });
                                      },
                                    ),
                                    if (fixedInspections.isNotEmpty ||
                                        _filterFixedOnly) ...[
                                      const SizedBox(width: 4),
                                      _buildFilterTabButton(
                                        label:
                                            "Fixed (${fixedInspections.length})",
                                        isSelected: _filterFixedOnly,
                                        onTap: () {
                                          setState(() {
                                            _filterFixedOnly = true;
                                            _filterFailedOnly = false;
                                          });
                                        },
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            ],
                          ],
                        )
                      else
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    widget.onlyExtraComments
                                        ? "Extra Comments"
                                        : (_filterFixedOnly
                                            ? "Driver checklist (Fixed Items)"
                                            : (_filterFailedOnly
                                                ? "Driver checklist (Failed Items)"
                                                : "Driver checklist")),
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF111827),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    "Submitted by ${widget.route.staff} · Vehicle ${widget.route.vehicle}",
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      color: Color(0xFF6B7280),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                      const SizedBox(height: 20),
                      const Divider(
                        height: 1,
                        thickness: 1,
                        color: Color(0xFFF3F4F6),
                      ),
                      const SizedBox(height: 16),

                      // Inspection Items List
                      if (!widget.onlyExtraComments) ...[
                        if (inspections.isEmpty)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              vertical: 36,
                              horizontal: 16,
                            ),
                            alignment: Alignment.center,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 48,
                                  height: 48,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF3F4F6),
                                    borderRadius: BorderRadius.circular(24),
                                  ),
                                  alignment: Alignment.center,
                                  child: Icon(
                                    _filterFixedOnly
                                        ? Icons.build_circle_outlined
                                        : (_filterFailedOnly
                                            ? Icons.check_circle_outline_rounded
                                            : Icons.checklist_rtl_rounded),
                                    size: 24,
                                    color:
                                        (_filterFixedOnly || _filterFailedOnly)
                                            ? const Color(0xFF10B981)
                                            : const Color(0xFF9CA3AF),
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  _filterFixedOnly
                                      ? "No fixed inspection items"
                                      : (_filterFailedOnly
                                          ? "No failed inspection items"
                                          : "No inspection items recorded"),
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF374151),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  _filterFixedOnly
                                      ? "No fixed inspection items were recorded for this route."
                                      : (_filterFailedOnly
                                          ? "All checklist items for this route passed successfully."
                                          : (widget.route.status
                                                      .toLowerCase() ==
                                                  "pending"
                                              ? "This route's checklist inspection is currently pending submission by the driver."
                                              : "No checklist items were submitted for this inspection.")),
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Color(0xFF6B7280),
                                  ),
                                ),
                              ],
                            ),
                          )
                        else ...[
                          _buildBulkFixActionBar(inspections),
                          ListView.separated(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: inspections.length,
                            separatorBuilder: (context, index) => const Divider(
                              height: 32,
                              thickness: 1,
                              color: Color(0xFFF3F4F6),
                            ),
                            itemBuilder: (context, index) {
                              final item = inspections[index];
                              final bool canSelect =
                                  !item.isPass && !item.isFixed;
                              final bool isChecked = canSelect &&
                                  _selectedFailedNumbers.contains(item.number);

                              if (isMobile) {
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        if (canSelect) ...[
                                          _buildFailedItemCheckbox(
                                            item: item,
                                            isChecked: isChecked,
                                          ),
                                          const SizedBox(width: 8),
                                        ],
                                        _buildInspectionStatusIcon(item),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Wrap(
                                                spacing: 8,
                                                runSpacing: 4,
                                                crossAxisAlignment:
                                                    WrapCrossAlignment.center,
                                                children: [
                                                  Text(
                                                    item.title,
                                                    style: const TextStyle(
                                                      fontSize: 14,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      color: Color(0xFF111827),
                                                    ),
                                                  ),
                                                  if (item.inspectionFrequency
                                                      .trim()
                                                      .isNotEmpty)
                                                    _buildFrequencyBadge(
                                                      item.inspectionFrequency,
                                                    ),
                                                ],
                                              ),
                                              const SizedBox(height: 4),
                                              _buildInspectionReason(item),
                                              if (item.time != null) ...[
                                                const SizedBox(height: 3),
                                                Text(
                                                  item.time!,
                                                  style: const TextStyle(
                                                    fontSize: 11,
                                                    fontWeight: FontWeight.w400,
                                                    color: Color(0xFF9CA3AF),
                                                  ),
                                                ),
                                              ],
                                              if (item.secondaryStatus !=
                                                  null) ...[
                                                const SizedBox(height: 3),
                                                Text(
                                                  item.isFixed
                                                      ? "Fixed"
                                                      : item.secondaryStatus!,
                                                  style: TextStyle(
                                                    fontSize: 11,
                                                    fontWeight: item.isFixed
                                                        ? FontWeight.w600
                                                        : FontWeight.w400,
                                                    color: item.isFixed
                                                        ? const Color(
                                                            0xFF03543F)
                                                        : const Color(
                                                            0xFF9CA3AF),
                                                  ),
                                                ),
                                              ],
                                              if (item.fixedRemark != null &&
                                                  item.fixedRemark!
                                                      .isNotEmpty) ...[
                                                const SizedBox(height: 3),
                                                Text.rich(
                                                  TextSpan(
                                                    children: [
                                                      const TextSpan(
                                                        text: "Remark : ",
                                                        style: TextStyle(
                                                          fontSize: 12,
                                                          fontWeight:
                                                              FontWeight.w700,
                                                          color:
                                                              Color(0xFF166534),
                                                        ),
                                                      ),
                                                      TextSpan(
                                                        text: item.fixedRemark!,
                                                        style: const TextStyle(
                                                          fontSize: 12,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          color:
                                                              Color(0xFF15803D),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 10),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 38),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              _buildPassFailBadge(item.isPass),
                                              if (item.isFixed) ...[
                                                const SizedBox(width: 8),
                                                _buildFixedBadge(),
                                              ],
                                              if (!item.isPass &&
                                                  !item.isFixed) ...[
                                                const SizedBox(width: 8),
                                                _buildFixedButton(item),
                                              ],
                                            ],
                                          ),
                                          if (!item.isPass &&
                                              item.effectivePhotos.isNotEmpty)
                                            _buildImageList(
                                                context, item.effectivePhotos),
                                        ],
                                      ),
                                    ),
                                  ],
                                );
                              }

                              return Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (canSelect) ...[
                                    _buildFailedItemCheckbox(
                                      item: item,
                                      isChecked: isChecked,
                                    ),
                                    const SizedBox(width: 8),
                                  ],
                                  _buildInspectionStatusIcon(item),
                                  const SizedBox(width: 14),

                                  // Title & Description
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Wrap(
                                          spacing: 8,
                                          runSpacing: 4,
                                          crossAxisAlignment:
                                              WrapCrossAlignment.center,
                                          children: [
                                            Text(
                                              item.title,
                                              style: const TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w600,
                                                color: Color(0xFF111827),
                                              ),
                                            ),
                                            if (item.inspectionFrequency
                                                .trim()
                                                .isNotEmpty)
                                              _buildFrequencyBadge(
                                                item.inspectionFrequency,
                                              ),
                                          ],
                                        ),
                                        const SizedBox(height: 4),
                                        _buildInspectionReason(item),
                                        if (item.time != null) ...[
                                          const SizedBox(height: 3),
                                          Text(
                                            item.time!,
                                            style: const TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w400,
                                              color: Color(0xFF9CA3AF),
                                            ),
                                          ),
                                        ],
                                        if (item.secondaryStatus != null) ...[
                                          const SizedBox(height: 3),
                                          Text(
                                            item.isFixed
                                                ? "Fixed"
                                                : item.secondaryStatus!,
                                            style: TextStyle(
                                              fontSize: 11,
                                              fontWeight: item.isFixed
                                                  ? FontWeight.w600
                                                  : FontWeight.w400,
                                              color: item.isFixed
                                                  ? const Color(0xFF03543F)
                                                  : const Color(0xFF9CA3AF),
                                            ),
                                          ),
                                        ],
                                        if (item.fixedRemark != null &&
                                            item.fixedRemark!.isNotEmpty) ...[
                                          const SizedBox(height: 3),
                                          Text.rich(
                                            TextSpan(
                                              children: [
                                                const TextSpan(
                                                  text: "Remark : ",
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w700,
                                                    color: Color(0xFF166534),
                                                  ),
                                                ),
                                                TextSpan(
                                                  text: item.fixedRemark!,
                                                  style: const TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w400,
                                                    color: Color(0xFF15803D),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),

                                  const SizedBox(width: 16),

                                  // Right Badges (Pass / Fail and FIXED if fixed)
                                  _buildPassFailBadge(item.isPass),
                                  if (item.isFixed) ...[
                                    const SizedBox(width: 8),
                                    _buildFixedBadge(),
                                  ],

                                  // Fixed Button (only show if Fail and not yet fixed)
                                  if (!item.isPass && !item.isFixed) ...[
                                    const SizedBox(width: 10),
                                    _buildFixedButton(item),
                                  ],

                                    // Photo Evidence Thumbnail List (only shown for Fail items with photos)
                                  if (!item.isPass &&
                                      item.effectivePhotos.isNotEmpty) ...[
                                    const SizedBox(width: 14),
                                    _buildImageList(
                                        context, item.effectivePhotos),
                                  ],
                                ],
                              );
                            },
                          ),
                        ],
                      ],

                      // other / EXTRA_COMMENTS Section (Only shown if EXTRA_COMMENTS is not null and not empty, hidden on Failed and Fixed Inspection views)
                      if (!_filterFailedOnly &&
                          !_filterFixedOnly &&
                          widget.route.hasExtraComments) ...[
                        if (!widget.onlyExtraComments) ...[
                          const SizedBox(height: 24),
                          const Divider(
                            height: 1,
                            thickness: 1,
                            color: Color(0xFFF3F4F6),
                          ),
                          const SizedBox(height: 20),
                        ],
                        _buildOtherExtraCommentsCard(),
                      ] else if (widget.onlyExtraComments)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            vertical: 36,
                            horizontal: 16,
                          ),
                          alignment: Alignment.center,
                          child: const Text(
                            "No extra comments recorded",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF374151),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildOtherExtraCommentsCard() {
    final comment = widget.route.extraComments?.trim() ?? '';

    if (comment.isEmpty || comment == '-') {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFFE2E8F0),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: const Color(0xFFEBF5FF),
                  borderRadius: BorderRadius.circular(8),
                ),
                alignment: Alignment.center,
                child: const Icon(
                  Icons.comment_outlined,
                  size: 17,
                  color: Color(0xFF0077D7),
                ),
              ),
              const SizedBox(width: 10),
              const Text(
                'Inspection Comments',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF111827),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            comment,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w400,
              color: Color(0xFF334155),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFrequencyBadge(String frequency) {
    final normalized = frequency.trim();
    if (normalized.isEmpty) return const SizedBox.shrink();

    Color textColor;

    switch (normalized.toLowerCase()) {
      case 'daily':
        textColor = const Color(0xFF000000);
        break;
      case 'weekly':
        textColor = const Color(0xFF795548);
        break;
      case 'monthly':
        textColor = const Color(0xFF1E3A8A);
        break;
      default:
        textColor = const Color(0xFF334155);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Text(
        normalized,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ),
    );
  }

  Widget _buildInspectionReason(RouteInspectionItem item) {
    final note = item.note.trim();
    if (note.isEmpty) return const SizedBox.shrink();

    String displayReason = note;
    final lower = note.toLowerCase();
    if (lower.startsWith('reason :')) {
      displayReason = note.substring(8).trim();
    } else if (lower.startsWith('reason:')) {
      displayReason = note.substring(7).trim();
    }

    if (!item.isPass || lower != 'check passed.') {
      return Text.rich(
        TextSpan(
          children: [
            const TextSpan(
              text: "Reason : ",
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: Color(0xFF111827),
              ),
            ),
            TextSpan(
              text: displayReason.isNotEmpty
                  ? displayReason
                  : (item.isPass ? "Check passed." : "Check failed."),
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: Color(0xFF6B7280),
              ),
            ),
          ],
        ),
      );
    }

    return Text(
      note,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        color: Color(0xFF6B7280),
      ),
    );
  }

  Widget _buildDetailColumn(String label, String value,
      {bool isStaff = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w700,
            color: isStaff ? const Color(0xFF0077D7) : const Color(0xFF9CA3AF),
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: isStaff ? 14 : 13,
            fontWeight: isStaff ? FontWeight.w600 : FontWeight.w500,
            color: const Color(0xFF111827),
          ),
        ),
      ],
    );
  }

  Widget _buildFilterTabButton({
    required String label,
    required bool isSelected,
    bool isFailed = false,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: isSelected
              ? (isFailed ? const Color(0xFFFEE2E2) : Colors.white)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 3,
                    offset: const Offset(0, 1),
                  ),
                ]
              : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            color: isSelected
                ? (isFailed ? const Color(0xFFDC2626) : const Color(0xFF111827))
                : const Color(0xFF6B7280),
          ),
        ),
      ),
    );
  }

  Widget _buildInspectionStatusIcon(RouteInspectionItem item) {
    return Padding(
      padding: const EdgeInsets.only(top: 2),
      child: (item.isPass || item.isFixed)
          ? Container(
              width: 26,
              height: 26,
              decoration: BoxDecoration(
                color: item.isFixed
                    ? const Color(0xFF0E9F6E)
                    : const Color(0xFF10B981),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: item.isFixed
                      ? const Color(0xFF0E9F6E)
                      : const Color(0xFF10B981),
                  width: 0.8,
                ),
              ),
              alignment: Alignment.center,
              child: const Icon(
                Icons.check_rounded,
                size: 16,
                color: Colors.white,
              ),
            )
          : Container(
              width: 26,
              height: 26,
              decoration: BoxDecoration(
                color: const Color(0xFFFEF2F2),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: const Color(0xFFFCA5A5),
                  width: 0.8,
                ),
              ),
              alignment: Alignment.center,
              child: Text(
                item.number.toString(),
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFFDC2626),
                ),
              ),
            ),
    );
  }

  Widget _buildPassFailBadge(bool isPass) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: isPass ? const Color(0xFFDCFCE7) : const Color(0xFFFEE2E2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        isPass ? "• Pass" : "• Fail",
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: isPass ? const Color(0xFF16A34A) : const Color(0xFFDC2626),
        ),
      ),
    );
  }

  Widget _buildFixedBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFDEF7EC),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Text(
        "• Fixed",
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: Color(0xFF03543F),
        ),
      ),
    );
  }

  Widget _buildBulkFixActionBar(List<RouteInspectionItem> inspections) {
    final unfixedFailedItems =
        inspections.where((i) => !i.isPass && !i.isFixed).toList();
    if (unfixedFailedItems.isEmpty) return const SizedBox.shrink();

    final selectedItems = unfixedFailedItems
        .where((i) => _selectedFailedNumbers.contains(i.number))
        .toList();
    final bool allSelected = selectedItems.length == unfixedFailedItems.length;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Wrap(
        spacing: 12,
        runSpacing: 8,
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          InkWell(
            onTap: () {
              setState(() {
                if (allSelected) {
                  _selectedFailedNumbers.removeAll(
                    unfixedFailedItems.map((e) => e.number),
                  );
                } else {
                  _selectedFailedNumbers.addAll(
                    unfixedFailedItems.map((e) => e.number),
                  );
                }
              });
            },
            borderRadius: BorderRadius.circular(6),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 4),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 20,
                    height: 20,
                    child: Checkbox(
                      value: allSelected,
                      activeColor: const Color(0xFF0077D7),
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                      onChanged: (_) {
                        setState(() {
                          if (allSelected) {
                            _selectedFailedNumbers.removeAll(
                              unfixedFailedItems.map((e) => e.number),
                            );
                          } else {
                            _selectedFailedNumbers.addAll(
                              unfixedFailedItems.map((e) => e.number),
                            );
                          }
                        });
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "Select All (${selectedItems.length}/${unfixedFailedItems.length})",
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF374151),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (selectedItems.isNotEmpty) ...[
                Tooltip(
                  message: "Clear selection",
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        _selectedFailedNumbers.clear();
                      });
                    },
                    borderRadius: BorderRadius.circular(6),
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: const Color(0xFFE5E7EB)),
                      ),
                      child: const Icon(
                        Icons.close_rounded,
                        size: 16,
                        color: Colors.red,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
              ],
              ElevatedButton.icon(
                onPressed: () => selectedItems.isNotEmpty
                    ? _showFixedItemsDialog(
                        items: selectedItems,
                        customTitle: "Mark Selected Items as Fixed",
                        customSubtitle:
                            "${selectedItems.length} failed item(s) selected",
                        confirmLabel: "Fixed",
                      )
                    : _showFixedItemsDialog(
                        items: unfixedFailedItems,
                        customTitle: "Fix All Failed Items",
                        customSubtitle:
                            "All ${unfixedFailedItems.length} failed item(s) will be marked as fixed",
                        confirmLabel: "Fix All",
                      ),
                icon: const Icon(Icons.build_rounded, size: 14),
                label: Text(
                  selectedItems.isNotEmpty
                      ? "Fixed (${selectedItems.length})"
                      : "Fix All (${unfixedFailedItems.length})",
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0077D7),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFailedItemCheckbox({
    required RouteInspectionItem item,
    required bool isChecked,
  }) {
    return Padding(
      padding: const EdgeInsets.only(top: 3),
      child: SizedBox(
        width: 22,
        height: 22,
        child: Checkbox(
          value: isChecked,
          activeColor: const Color(0xFF0077D7),
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
          onChanged: (checked) {
            setState(() {
              if (checked == true) {
                _selectedFailedNumbers.add(item.number);
              } else {
                _selectedFailedNumbers.remove(item.number);
              }
            });
          },
        ),
      ),
    );
  }

  Widget _buildFixedButton(RouteInspectionItem item) {
    return InkWell(
      onTap: () => _showFixedDialog(item),
      borderRadius: BorderRadius.circular(6),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: const Color(0xFF0077D7),
          borderRadius: BorderRadius.circular(6),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF0077D7).withValues(alpha: 0.2),
              blurRadius: 4,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.build_rounded,
              size: 11,
              color: Colors.white,
            ),
            SizedBox(width: 4),
            Text(
              "Fixed",
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageList(BuildContext context, List<String> photos) {
    if (photos.isEmpty) return const SizedBox.shrink();

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children:
          photos.map((url) => _buildClickableThumbnail(context, url)).toList(),
    );
  }

  Widget _buildClickableThumbnail(BuildContext context, String photoUrl) {
    final trimmed = photoUrl.trim();
    if (trimmed.isEmpty) return const SizedBox.shrink();

    final bool isNetwork =
        trimmed.startsWith("http://") || trimmed.startsWith("https://");

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => _showImagePopup(context, trimmed),
        child: Tooltip(
          message: "Click to preview image",
          child: Container(
            width: 82,
            height: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: const Color(0xFFE5E7EB),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 4,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(7),
              child: isNetwork
                  ? Image.network(
                      trimmed,
                      fit: BoxFit.cover,
                      loadingBuilder: (ctx, child, progress) {
                        if (progress == null) return child;
                        return Container(
                          color: const Color(0xFFF3F4F6),
                          alignment: Alignment.center,
                          child: const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Color(0xFF3B82F6),
                              ),
                            ),
                          ),
                        );
                      },
                      errorBuilder: (ctx, err, stack) => Container(
                        color: const Color(0xFFFEE2E2),
                        alignment: Alignment.center,
                        child: const Icon(
                          Icons.broken_image_rounded,
                          color: Color(0xFFDC2626),
                          size: 18,
                        ),
                      ),
                    )
                  : Image.asset(
                      trimmed,
                      fit: BoxFit.cover,
                      errorBuilder: (ctx, err, stack) =>
                          const SizedBox.shrink(),
                    ),
            ),
          ),
        ),
      ),
    );
  }

  void _showImagePopup(BuildContext context, String imageUrl) {
    final bool isNetwork =
        imageUrl.startsWith("http://") || imageUrl.startsWith("https://");

    showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.75),
      builder: (ctx) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Stack(
            alignment: Alignment.topRight,
            children: [
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    constraints: const BoxConstraints(
                      maxWidth: 800,
                      maxHeight: 650,
                    ),
                    color: Colors.black,
                    child: InteractiveViewer(
                      panEnabled: true,
                      minScale: 0.8,
                      maxScale: 4.0,
                      child: isNetwork
                          ? Image.network(
                              imageUrl,
                              fit: BoxFit.contain,
                              loadingBuilder: (context, child, progress) {
                                if (progress == null) return child;
                                return const SizedBox(
                                  width: 200,
                                  height: 200,
                                  child: Center(
                                    child: CircularProgressIndicator(
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        Colors.white,
                                      ),
                                    ),
                                  ),
                                );
                              },
                              errorBuilder: (_, __, ___) => const Padding(
                                padding: EdgeInsets.all(32),
                                child: Text(
                                  'Image failed to load',
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            )
                          : Image.asset(
                              imageUrl,
                              fit: BoxFit.contain,
                              errorBuilder: (_, __, ___) => const Padding(
                                padding: EdgeInsets.all(32),
                                child: Text(
                                  'Image failed to load',
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 10,
                right: 10,
                child: MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: GestureDetector(
                    onTap: () => Navigator.of(ctx).pop(),
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: const BoxDecoration(
                        color: Colors.black54,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.close_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  bool get _isRouteFixed {
    final failedItems = _currentInspections.where((i) => !i.isPass).toList();
    if (failedItems.isNotEmpty && failedItems.every((i) => i.isFixed)) {
      return true;
    }
    return widget.route.status.toLowerCase() == "fixed";
  }

  Widget _buildRouteStatusBadge(String status) {
    final isFixed = _isRouteFixed;
    final isCompleted = status.toLowerCase() == "completed";

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: isFixed
            ? const Color(0xFFDEF7EC)
            : (isCompleted ? const Color(0xFFDCFCE7) : const Color(0xFFFEF3C7)),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        isFixed ? "• Fixed" : "• $status",
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: isFixed
              ? const Color(0xFF16A34A)
              : (isCompleted
                  ? const Color(0xFF16A34A)
                  : const Color(0xFFD97706)),
        ),
      ),
    );
  }
}
