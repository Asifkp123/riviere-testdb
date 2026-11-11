import 'package:flutter/material.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

/// Filter widget for the Route Checklist table.
/// Contains:
/// 1. Card title ("Route checklist") & subtitle.
/// 2. Search box ("Search route no.").
/// 3. "Filter date" button.
/// 4. "Live data" dropdown button.
/// 5. Segmented status tabs ("All 128", "Pending 36", "Completed 92").
class FleetManagerFilterWidget extends StatelessWidget {
  final TextEditingController searchController;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onDateFilterPressed;
  final String selectedStatusTab;
  final ValueChanged<String> onStatusTabSelected;
  final int totalCount;
  final int pendingCount;
  final int completedCount;

  const FleetManagerFilterWidget({
    super.key,
    required this.searchController,
    required this.onSearchChanged,
    required this.onDateFilterPressed,
    required this.selectedStatusTab,
    required this.onStatusTabSelected,
    this.totalCount = 128,
    this.pendingCount = 36,
    this.completedCount = 92,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Top row: Title/Subtitle on Left, Search + Date + Live data on Right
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

            // Search route no.
            Container(
              width: 190,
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
                      controller: searchController,
                      onChanged: onSearchChanged,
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
            ),
            const SizedBox(width: 10),

            // Filter date button
            InkWell(
              onTap: onDateFilterPressed,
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
                  children: [
                    const Icon(
                      Icons.calendar_today_outlined,
                      size: 15,
                      color: grey8080,
                    ),
                    const SizedBox(width: 6),
                    Text_Widget(
                      text: "Filter date",
                      fontSize: font12,
                      fontweight: wt500,
                      color: grey7070,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 10),

            // Live data dropdown button
            Container(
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
                children: [
                  Text_Widget(
                    text: "Live data",
                    fontSize: font12,
                    fontweight: wt500,
                    color: grey7070,
                  ),
                  const SizedBox(width: 6),
                  const Icon(
                    Icons.keyboard_arrow_down_rounded,
                    size: 18,
                    color: grey8080,
                  ),
                ],
              ),
            ),
          ],
        ),

        const SizedBox(height: 20),

        // Status Tabs: All, Pending, Completed
        Row(
          children: [
            _buildStatusTab("All", totalCount),
            const SizedBox(width: 10),
            _buildStatusTab("Pending", pendingCount),
            const SizedBox(width: 10),
            _buildStatusTab("Completed", completedCount),
          ],
        ),
      ],
    );
  }

  Widget _buildStatusTab(String label, int count) {
    final isSelected = selectedStatusTab == label;

    return InkWell(
      onTap: () => onStatusTabSelected(label),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF0077D7) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: TextStyle(
                color: isSelected ? whiteFFFF : const Color(0xFF6B7280),
                fontSize: font12,
                fontWeight: isSelected ? wt600 : wt500,
              ),
            ),
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1.5),
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFF005FB0)
                    : const Color(0xFFE5E7EB),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                count.toString(),
                style: TextStyle(
                  color: isSelected ? whiteFFFF : const Color(0xFF4B5563),
                  fontSize: font10,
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

