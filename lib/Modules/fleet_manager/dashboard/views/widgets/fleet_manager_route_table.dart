import 'package:flutter/material.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

/// Inspection detail item model for a driver checklist entry.
class RouteInspectionItem {
  final int number;
  final String? itemId;
  final String title;
  final String note;
  final String? time;
  final String? secondaryStatus;
  final bool isPass;
  final String? photoAsset;
  final List<String> photos;
  final bool isFixed;
  final String? fixedRemark;
  final String inspectionFrequency;

  const RouteInspectionItem({
    required this.number,
    this.itemId,
    required this.title,
    required this.note,
    this.time,
    this.secondaryStatus,
    required this.isPass,
    this.photoAsset,
    this.photos = const [],
    this.isFixed = false,
    this.fixedRemark,
    this.inspectionFrequency = '',
  });

  RouteInspectionItem copyWith({
    int? number,
    String? itemId,
    String? title,
    String? note,
    String? time,
    String? secondaryStatus,
    bool? isPass,
    String? photoAsset,
    List<String>? photos,
    bool? isFixed,
    String? fixedRemark,
    String? inspectionFrequency,
  }) {
    return RouteInspectionItem(
      number: number ?? this.number,
      itemId: itemId ?? this.itemId,
      title: title ?? this.title,
      note: note ?? this.note,
      time: time ?? this.time,
      secondaryStatus: secondaryStatus ?? this.secondaryStatus,
      isPass: isPass ?? this.isPass,
      photoAsset: photoAsset ?? this.photoAsset,
      photos: photos ?? this.photos,
      isFixed: isFixed ?? this.isFixed,
      fixedRemark: fixedRemark ?? this.fixedRemark,
      inspectionFrequency: inspectionFrequency ?? this.inspectionFrequency,
    );
  }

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
  final int fixedCount;
  final DateTime? rawDate;
  final List<RouteInspectionItem>? inspectionItems;
  final String? submittedTime;
  final String? driverNote;
  final String? extraComments;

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
    this.fixedCount = 0,
    this.rawDate,
    this.inspectionItems,
    this.submittedTime,
    this.driverNote,
    this.extraComments,
  });

  bool get hasExtraComments =>
      extraComments != null &&
      extraComments!.trim().isNotEmpty &&
      extraComments!.trim() != "-";

  bool get isFixed =>
      fixedCount > 0 ||
      (inspectionItems != null && inspectionItems!.any((i) => i.isFixed)) ||
      status.trim().toLowerCase() == "fixed";

  RouteChecklistItem copyWith({
    int? slNo,
    String? routeNo,
    String? day,
    String? date,
    String? status,
    String? vehicle,
    String? staff,
    String? region,
    String? id,
    int? passedCount,
    int? failedCount,
    int? fixedCount,
    DateTime? rawDate,
    List<RouteInspectionItem>? inspectionItems,
    String? submittedTime,
    String? driverNote,
    String? extraComments,
  }) {
    return RouteChecklistItem(
      slNo: slNo ?? this.slNo,
      routeNo: routeNo ?? this.routeNo,
      day: day ?? this.day,
      date: date ?? this.date,
      status: status ?? this.status,
      vehicle: vehicle ?? this.vehicle,
      staff: staff ?? this.staff,
      region: region ?? this.region,
      id: id ?? this.id,
      passedCount: passedCount ?? this.passedCount,
      failedCount: failedCount ?? this.failedCount,
      fixedCount: fixedCount ?? this.fixedCount,
      rawDate: rawDate ?? this.rawDate,
      inspectionItems: inspectionItems ?? this.inspectionItems,
      submittedTime: submittedTime ?? this.submittedTime,
      driverNote: driverNote ?? this.driverNote,
      extraComments: extraComments ?? this.extraComments,
    );
  }
}

/// Table widget displaying all routes and their checklist statuses with pagination controls.
class FleetManagerRouteTable extends StatelessWidget {
  final List<RouteChecklistItem> items;
  final int currentPage;
  final int totalPages;
  final int? totalCount;
  final ValueChanged<int> onPageChanged;
  final ValueChanged<RouteChecklistItem>? onRouteTap;
  final RouteChecklistItem? selectedRoute;
  final bool showPagination;
  final bool showPassColumn;
  final bool showExtraCommentsColumn;

  const FleetManagerRouteTable({
    super.key,
    required this.items,
    this.currentPage = 1,
    this.totalPages = 1,
    this.totalCount,
    required this.onPageChanged,
    this.onRouteTap,
    this.selectedRoute,
    this.showPagination = true,
    this.showPassColumn = true,
    this.showExtraCommentsColumn = false,
  });

  bool _isRouteSelected(RouteChecklistItem item) {
    final selected = selectedRoute;
    if (selected == null) return false;
    final selectedId = selected.id?.trim() ?? '';
    final itemId = item.id?.trim() ?? '';
    if (selectedId.isNotEmpty && itemId.isNotEmpty) {
      return selectedId == itemId;
    }
    return selected.routeNo == item.routeNo &&
        selected.date == item.date &&
        selected.vehicle == item.vehicle &&
        selected.staff == item.staff;
  }

  @override
  Widget build(BuildContext context) {
    final bool isExtraCommentsTab = showExtraCommentsColumn;
    final double minTableWidth = isExtraCommentsTab
        ? 1060.0
        : (showPassColumn ? 940.0 : 820.0);
    const int slNoFlex = 1;
    const int routeFlex = 2;
    const int regionFlex = 2;
    final int dayFlex = isExtraCommentsTab ? 1 : (showPassColumn ? 2 : 1);
    const int dateFlex = 2;
    const int vehicleFlex = 2;
    final int staffFlex = isExtraCommentsTab ? 2 : (showPassColumn ? 3 : 2);
    const int commentsFlex = 4;
    const int failFlex = 1;
    const int statusFlex = 2;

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
                    _buildHeaderCell("Sl No", flex: slNoFlex),
                    _buildHeaderCell("Route No.", flex: routeFlex),
                    _buildHeaderCell("Region", flex: regionFlex),
                    _buildHeaderCell("Day", flex: dayFlex),
                    _buildHeaderCell("Date", flex: dateFlex),
                    _buildHeaderCell("Vehicle", flex: vehicleFlex),
                    _buildHeaderCell("Staff", flex: staffFlex),
                    if (showExtraCommentsColumn)
                      _buildHeaderCell("Extra Comments", flex: commentsFlex),
                    if (showPassColumn && !showExtraCommentsColumn)
                      _buildHeaderCell("Pass", flex: 1),
                    _buildHeaderCell("Fail", flex: failFlex),
                    _buildHeaderCell("Status", flex: statusFlex),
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
                  final bool isSelected = _isRouteSelected(item);
                  return Material(
                    color: isSelected
                        ? const Color(0xFFD6E9FA)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(8),
                      onTap:
                          onRouteTap != null ? () => onRouteTap!(item) : null,
                      hoverColor: isSelected
                          ? const Color(0xFFC5E0F8)
                          : const Color(0xFFF9FAFB),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 11,
                        ),
                        child: Row(
                        children: [
                          Expanded(
                            flex: slNoFlex,
                            child: Text_Widget(
                              text: item.slNo.toString(),
                              fontSize: font12,
                              fontweight: wt600,
                              color: black1111,
                            ),
                          ),
                          Expanded(
                            flex: routeFlex,
                            child: Text_Widget(
                              text: item.routeNo,
                              fontSize: font12,
                              fontweight: wt600,
                              color: black1111,
                            ),
                          ),
                          Expanded(
                            flex: regionFlex,
                            child: Text_Widget(
                              text: item.region.trim().isNotEmpty
                                  ? item.region
                                  : "-",
                              fontSize: font12,
                              fontweight: wt400,
                              color: grey7070,
                            ),
                          ),
                          Expanded(
                            flex: dayFlex,
                            child: Text_Widget(
                              text: item.day,
                              fontSize: font12,
                              fontweight: wt400,
                              color: grey7070,
                            ),
                          ),
                          Expanded(
                            flex: dateFlex,
                            child: Text_Widget(
                              text: item.date,
                              fontSize: font12,
                              fontweight: wt400,
                              color: grey7070,
                            ),
                          ),
                          Expanded(
                            flex: vehicleFlex,
                            child: Text_Widget(
                              text: item.vehicle,
                              fontSize: font12,
                              fontweight: wt600,
                              color: black1111,
                            ),
                          ),
                          Expanded(
                            flex: staffFlex,
                            child: Text_Widget(
                              text: item.staff,
                              fontSize: font12,
                              fontweight: wt400,
                              color: grey7070,
                            ),
                          ),
                          if (showExtraCommentsColumn)
                            Expanded(
                              flex: commentsFlex,
                              child: Tooltip(
                                message: (item.extraComments != null &&
                                        item.extraComments!.isNotEmpty &&
                                        item.extraComments != "-")
                                    ? item.extraComments!
                                    : (item.driverNote ?? "-"),
                                child: Text_Widget(
                                  text: (item.extraComments != null &&
                                          item.extraComments!.isNotEmpty &&
                                          item.extraComments != "-")
                                      ? item.extraComments!
                                      : (item.driverNote ?? "-"),
                                  fontSize: font12,
                                  fontweight: wt500,
                                  color: black1111,
                                  textOverflow: TextOverflow.ellipsis,
                                  maxLine: 1,
                                ),
                              ),
                            ),
                          if (showPassColumn && !showExtraCommentsColumn)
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
                            flex: failFlex,
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: _buildCountBadge(
                                count: item.failedCount,
                                isPass: false,
                              ),
                            ),
                          ),
                          Expanded(
                            flex: statusFlex,
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Builder(
                                builder: (context) {
                                  final bool allFailuresFixed =
                                      item.inspectionItems != null &&
                                          item.inspectionItems!
                                              .any((i) => !i.isPass) &&
                                          item.inspectionItems!
                                              .where((i) => !i.isPass)
                                              .every((i) => i.isFixed);
                                  return _buildStatusBadge(
                                    item.status,
                                    isFixed: allFailuresFixed,
                                  );
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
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

  Widget _buildStatusBadge(String status, {bool isFixed = false}) {
    final bool effectiveFixed = isFixed || status.toLowerCase() == "fixed";
    final isCompleted = status.toLowerCase() == "completed";

    final Color bgColor = effectiveFixed
        ? const Color(0xFFDEF7EC)
        : (isCompleted ? const Color(0xFFDEF7EC) : const Color(0xFFFEF3C7));
    final Color dotColor = effectiveFixed
        ? const Color(0xFF0E9F6E)
        : (isCompleted ? const Color(0xFF0E9F6E) : const Color(0xFFD97706));
    final Color textColor = effectiveFixed
        ? const Color(0xFF03543F)
        : (isCompleted ? const Color(0xFF03543F) : const Color(0xFF92400E));
    final String label =
        effectiveFixed ? "Fixed" : (isCompleted ? "Completed" : "Pending");

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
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
              color: dotColor,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: font10,
              fontWeight: wt600,
              color: textColor,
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


    if (hasCount) {
      return Text(
        count.toString(),
        style: TextStyle(
          fontSize: font11,
          fontWeight: wt600,
          color: textColor,
        ),
      );
    }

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

