import 'package:flutter/material.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

/// Inspection detail item model for a driver checklist entry.
class RouteInspectionItem {
  final int number;
  final String title;
  final String note;
  final String? time;
  final String? secondaryStatus;
  final bool isPass;
  final String? photoAsset;
  final List<String> photos;

  const RouteInspectionItem({
    required this.number,
    required this.title,
    required this.note,
    this.time,
    this.secondaryStatus,
    required this.isPass,
    this.photoAsset,
    this.photos = const [],
  });

  List<String> get effectivePhotos {
    if (photos.isNotEmpty) return photos;
    if (photoAsset != null && photoAsset!.trim().isNotEmpty) {
      return [photoAsset!.trim()];
    }
    return const [];
  }
}

/// Data model representing a route checklist entry.
class RouteChecklistItem {
  final int slNo;
  final String routeNo;
  final String day;
  final String date;
  final String status; // 'Completed' or 'Pending'
  final String vehicle;
  final String staff;
  final String region;
  final String? id;
  final int passedCount;
  final int failedCount;
  final DateTime? rawDate;
  final List<RouteInspectionItem>? inspectionItems;
  final String? submittedTime;
  final String? driverNote;

  const RouteChecklistItem({
    required this.slNo,
    required this.routeNo,
    required this.day,
    required this.date,
    required this.status,
    this.vehicle = "",
    required this.staff,
    this.region = "",
    this.id,
    this.passedCount = 0,
    this.failedCount = 0,
    this.rawDate,
    this.inspectionItems,
    this.submittedTime,
    this.driverNote,
  });
}

/// Table widget displaying all routes and their checklist statuses with pagination controls.
class FleetManagerRouteTable extends StatelessWidget {
  final List<RouteChecklistItem> items;
  final int currentPage;
  final int totalPages;
  final int? totalCount;
  final ValueChanged<int> onPageChanged;
  final ValueChanged<RouteChecklistItem>? onRouteTap;
  final bool showPagination;

  const FleetManagerRouteTable({
    super.key,
    required this.items,
    this.currentPage = 1,
    this.totalPages = 1,
    this.totalCount,
    required this.onPageChanged,
    this.onRouteTap,
    this.showPagination = true,
  });

  @override
  Widget build(BuildContext context) {
    const double minTableWidth = 840.0;

    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isHorizontalScrollNeeded =
            constraints.maxWidth < minTableWidth;
        final double tableWidth = isHorizontalScrollNeeded
            ? minTableWidth
            : constraints.maxWidth;

        final Widget tableContent = SizedBox(
          width: tableWidth,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Table Header
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF9FAFB),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    _buildHeaderCell("Sl No", flex: 1),
                    _buildHeaderCell("Route No.", flex: 2),
                    _buildHeaderCell("Day", flex: 2),
                    _buildHeaderCell("Date", flex: 2),
                    _buildHeaderCell("Vehicle", flex: 2),
                    _buildHeaderCell("Staff", flex: 3),
                    _buildHeaderCell("Pass", flex: 1),
                    _buildHeaderCell("Fail", flex: 1),
                    _buildHeaderCell("Status", flex: 2),
                  ],
                ),
              ),

              const SizedBox(height: 6),

              // Table Rows
              if (items.isEmpty)
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 40),
                  alignment: Alignment.center,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.inbox_outlined,
                        size: 40,
                        color: Color(0xFF9CA3AF),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "No route inspections found",
                        style: TextStyle(
                          fontSize: font13,
                          fontWeight: wt500,
                          color: const Color(0xFF6B7280),
                        ),
                      ),
                    ],
                  ),
                )
              else
                ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: items.length,
                separatorBuilder: (context, index) => const Divider(
                  height: 1,
                  color: Color(0xFFF3F4F6),
                ),
                itemBuilder: (context, index) {
                  final item = items[index];
                  return InkWell(
                    onTap:
                        onRouteTap != null ? () => onRouteTap!(item) : null,
                    hoverColor: const Color(0xFFF9FAFB),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 11,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 1,
                            child: Text_Widget(
                              text: item.slNo.toString(),
                              fontSize: font12,
                              fontweight: wt600,
                              color: black1111,
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Text_Widget(
                              text: item.routeNo,
                              fontSize: font12,
                              fontweight: wt600,
                              color: black1111,
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Text_Widget(
                              text: item.day,
                              fontSize: font12,
                              fontweight: wt400,
                              color: grey7070,
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Text_Widget(
                              text: item.date,
                              fontSize: font12,
                              fontweight: wt400,
                              color: grey7070,
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Text_Widget(
                              text: item.vehicle,
                              fontSize: font12,
                              fontweight: wt600,
                              color: black1111,
                            ),
                          ),
                          Expanded(
                            flex: 3,
                            child: Text_Widget(
                              text: item.staff,
                              fontSize: font12,
                              fontweight: wt400,
                              color: grey7070,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: _buildCountBadge(
                                count: item.passedCount,
                                isPass: true,
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: _buildCountBadge(
                                count: item.failedCount,
                                isPass: false,
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: _buildStatusBadge(item.status),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        );

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // If screen is smaller than min table width, enable smooth horizontal scrolling
            if (isHorizontalScrollNeeded)
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                child: tableContent,
              )
            else
              tableContent,

            if (showPagination) ...[
              const SizedBox(height: 16),
              // Pagination Bar (Responsive for narrow screens)
              _buildPaginationBar(isNarrow: constraints.maxWidth < 450),
            ],
          ],
        );
      },
    );
  }

  Widget _buildPaginationBar({required bool isNarrow}) {
    final int pagesToShow = totalPages > 5 ? 5 : totalPages;
    final paginationButtons = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Previous Button <
        InkWell(
          onTap:
              currentPage > 1 ? () => onPageChanged(currentPage - 1) : null,
          borderRadius: BorderRadius.circular(6),
          child: Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),
            child: Icon(
              Icons.chevron_left,
              size: 16,
              color:
                  currentPage > 1 ? black1111 : const Color(0xFFD1D5DB),
            ),
          ),
        ),
        const SizedBox(width: 6),

        // Dynamic Pages
        for (int p = 1; p <= pagesToShow; p++) ...[
          _buildPageButton(p),
          if (p < pagesToShow) const SizedBox(width: 6),
        ],

        // Next Button >
        InkWell(
          onTap: currentPage < totalPages
              ? () => onPageChanged(currentPage + 1)
              : null,
          borderRadius: BorderRadius.circular(6),
          child: Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),
            child: Icon(
              Icons.chevron_right,
              size: 16,
              color: currentPage < totalPages
                  ? black1111
                  : const Color(0xFFD1D5DB),
            ),
          ),
        ),
      ],
    );

    final int effectiveTotal = totalCount ?? items.length;
    final countText = items.isEmpty
        ? "Showing 0 routes"
        : "Showing ${items.length} of $effectiveTotal routes";

    if (isNarrow) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text_Widget(
            text: countText,
            fontSize: font11,
            fontweight: wt400,
            color: grey7070,
          ),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerRight,
            child: paginationButtons,
          ),
        ],
      );
    }

    return Row(
      children: [
        Text_Widget(
          text: countText,
          fontSize: font11,
          fontweight: wt400,
          color: grey7070,
        ),
        const Spacer(),
        paginationButtons,
      ],
    );
  }

  Widget _buildHeaderCell(String title, {required int flex}) {
    return Expanded(
      flex: flex,
      child: Text(
        title,
        style: TextStyle(
          fontSize: font11,
          fontWeight: wt600,
          color: const Color(0xFF6B7280),
        ),
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    final isCompleted = status.toLowerCase() == "completed";

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isCompleted ? const Color(0xFFDEF7EC) : const Color(0xFFFEF3C7),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isCompleted ? const Color(0xFF0E9F6E) : const Color(0xFFD97706),
            ),
          ),
          const SizedBox(width: 6),
          Text(
            isCompleted ? "Completed" : "Pending",
            style: TextStyle(
              fontSize: font10,
              fontWeight: wt600,
              color: isCompleted ? const Color(0xFF03543F) : const Color(0xFF92400E),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCountBadge({
    required int count,
    required bool isPass,
  }) {
    final bool hasCount = count > 0;
    final Color textColor = isPass
        ? (hasCount ? const Color(0xFF03543F) : const Color(0xFF9CA3AF))
        : (hasCount ? const Color(0xFF9B1C1C) : const Color(0xFF9CA3AF));

    return Text(
      count.toString(),
      style: TextStyle(
        fontSize: font11,
        fontWeight: wt600,
        color: textColor,
      ),
    );
  }

  Widget _buildPageButton(int page) {
    final isSelected = page == currentPage;

    return InkWell(
      onTap: () => onPageChanged(page),
      borderRadius: BorderRadius.circular(6),
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF0077D7) : whiteFFFF,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color: isSelected ? const Color(0xFF0077D7) : const Color(0xFFE5E7EB),
          ),
        ),
        child: Center(
          child: Text(
            page.toString(),
            style: TextStyle(
              fontSize: font11,
              fontWeight: isSelected ? wt700 : wt500,
              color: isSelected ? whiteFFFF : const Color(0xFF4B5563),
            ),
          ),
        ),
      ),
    );
  }
}

