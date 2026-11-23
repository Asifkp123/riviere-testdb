import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'fleet_manager_route_table.dart';
import 'fleet_manager_responsive_helper.dart';

/// View showing Route Details and the driver's checklist updates.
class FleetManagerRouteDetailsView extends StatefulWidget {
  final RouteChecklistItem route;
  final VoidCallback onBack;
  final bool onlyFailedItems;

  const FleetManagerRouteDetailsView({
    super.key,
    required this.route,
    required this.onBack,
    this.onlyFailedItems = false,
  });

  @override
  State<FleetManagerRouteDetailsView> createState() =>
      _FleetManagerRouteDetailsViewState();
}

class _FleetManagerRouteDetailsViewState
    extends State<FleetManagerRouteDetailsView> {
  late bool _filterFailedOnly;

  @override
  void initState() {
    super.initState();
    _filterFailedOnly = widget.onlyFailedItems;
  }

  @override
  void didUpdateWidget(covariant FleetManagerRouteDetailsView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.onlyFailedItems != widget.onlyFailedItems) {
      _filterFailedOnly = widget.onlyFailedItems;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = FleetResponsive.isDesktop(context);
    final isMobile = FleetResponsive.isMobile(context);
    final horizontalPadding = isDesktop ? 32.0 : (isMobile ? 14.0 : 20.0);
    final topPadding = isDesktop ? 24.0 : (isMobile ? 14.0 : 18.0);

    final List<RouteInspectionItem> allInspections =
        widget.route.inspectionItems ?? [];
    final List<RouteInspectionItem> failedInspections =
        allInspections.where((item) => !item.isPass).toList();
    final List<RouteInspectionItem> inspections =
        _filterFailedOnly ? failedInspections : allInspections;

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
              final bool isWideBanner = bannerConstraints.maxWidth >= 760;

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
                      _buildDetailColumn("STAFF", widget.route.staff, isStaff: true),
                      _buildDetailColumn("DAY", widget.route.day),
                      _buildDetailColumn("DATE", widget.route.date),
                      _buildDetailColumn("VEHICLE", widget.route.vehicle),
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
                      _filterFailedOnly
                          ? "Driver checklist (Failed Items)"
                          : "Driver checklist",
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
                    if (allInspections.isNotEmpty) ...[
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
                              isSelected: !_filterFailedOnly,
                              onTap: () {
                                setState(() {
                                  _filterFailedOnly = false;
                                });
                              },
                            ),
                            const SizedBox(width: 4),
                            _buildFilterTabButton(
                              label: "Failed (${failedInspections.length})",
                              isSelected: _filterFailedOnly,
                              isFailed: true,
                              onTap: () {
                                setState(() {
                                  _filterFailedOnly = true;
                                });
                              },
                            ),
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
                            _filterFailedOnly
                                ? "Driver checklist (Failed Items)"
                                : "Driver checklist",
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
                          _filterFailedOnly
                              ? Icons.check_circle_outline_rounded
                              : Icons.checklist_rtl_rounded,
                          size: 24,
                          color: _filterFailedOnly
                              ? const Color(0xFF10B981)
                              : const Color(0xFF9CA3AF),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        _filterFailedOnly
                            ? "No failed inspection items"
                            : "No inspection items recorded",
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF374151),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _filterFailedOnly
                            ? "All checklist items for this route passed successfully."
                            : (widget.route.status.toLowerCase() == "pending"
                                ? "This route's checklist inspection is currently pending submission by the driver."
                                : "No checklist items were submitted for this inspection."),
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF6B7280),
                        ),
                      ),
                    ],
                  ),
                )
              else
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
                  if (isMobile) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildInspectionStatusIcon(item),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.title,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF111827),
                                    ),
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
                                      item.secondaryStatus!,
                                      style: const TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xFF9CA3AF),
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
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _buildPassFailBadge(item.isPass),
                              if (!item.isPass && item.effectivePhotos.isNotEmpty)
                                _buildImageList(context, item.effectivePhotos),
                            ],
                          ),
                        ),
                      ],
                    );
                  }

                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildInspectionStatusIcon(item),
                      const SizedBox(width: 14),

                      // Title & Description
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.title,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF111827),
                              ),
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
                                item.secondaryStatus!,
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xFF9CA3AF),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),

                      const SizedBox(width: 16),

                      // Right Badge (Pass / Fail)
                      _buildPassFailBadge(item.isPass),

                      // Photo Evidence Thumbnail List (only shown for Fail items with photos)
                      if (!item.isPass && item.effectivePhotos.isNotEmpty) ...[
                        const SizedBox(width: 14),
                        _buildImageList(context, item.effectivePhotos),
                      ],
                    ],
                  );
                },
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

  Widget _buildDetailColumn(String label, String value, {bool isStaff = false}) {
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
      child: item.isPass
          ? Container(
              width: 26,
              height: 26,
              decoration: BoxDecoration(
                color: const Color(0xFF10B981),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: const Color(0xFF10B981),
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

  Widget _buildImageList(BuildContext context, List<String> photos) {
    if (photos.isEmpty) return const SizedBox.shrink();

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: photos
          .map((url) => _buildClickableThumbnail(context, url))
          .toList(),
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
                      errorBuilder: (ctx, err, stack) => const SizedBox.shrink(),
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
          insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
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

  Widget _buildRouteStatusBadge(String status) {
    final isCompleted = status.toLowerCase() == "completed";
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: isCompleted
            ? const Color(0xFFDCFCE7)
            : const Color(0xFFFEF3C7),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        "• $status",
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: isCompleted
              ? const Color(0xFF16A34A)
              : const Color(0xFFD97706),
        ),
      ),
    );
  }
}

