
import 'package:flutter/material.dart';

class FirestorePaginationWidget extends StatelessWidget {
  final int totalDocCount;
  final int pageSize;
  final int currentPageIndex;
  final bool isLoading;
  final String callType;
  final Function(int pageIndex, String callType) onPageSelected;
  final Function() onPreviousPage;
  final Function(String callType) onNextPage;
  final Color selectedColor;
  final Color unselectedColor;
  final Color borderColor;
  final Color textColor;
  final Color selectedTextColor;

  const FirestorePaginationWidget({
    Key? key,
    required this.totalDocCount,
    required this.pageSize,
    required this.currentPageIndex,
    required this.isLoading,
    required this.callType,
    required this.onPageSelected,
    required this.onPreviousPage,
    required this.onNextPage,
    this.selectedColor = const Color(0xFF3F9DFF),
    this.unselectedColor = Colors.white,
    this.borderColor = const Color(0xFF9B9B9B),
    this.textColor = const Color(0xFF111111),
    this.selectedTextColor = Colors.white,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final int totalPages = (totalDocCount / pageSize).ceil();
    final int displayPage = currentPageIndex + 1; // Convert 0-based to 1-based for display

    // print('Pagination Widget: totalDocs=$totalDocCount, pageSize=$pageSize, '
    //     'totalPages=$totalPages, currentIndex=$currentPageIndex, displayPage=$displayPage');

    if (totalPages <= 0) {
      return const SizedBox.shrink();
    }

    return Container(
      constraints: BoxConstraints(
        maxWidth: MediaQuery.of(context).size.width,
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Previous Button
            _buildPageButton(
              icon: Icons.chevron_left,
              onPressed: currentPageIndex > 0 && !isLoading
                  ? () {
                // print('Previous button pressed, currentIndex: $currentPageIndex');
                onPreviousPage();
              }
                  : null,
            ),

            // Page Number Buttons
            ...List.generate(
              totalPages > 5 ? 5 : totalPages,
                  (index) {
                // Calculate which page numbers to show
                int startPage = displayPage > 3 ? displayPage - 2 : 1;
                if (startPage + 4 > totalPages) {
                  startPage = (totalPages - 4).clamp(1, totalPages);
                }
                final pageNumber = startPage + index;
                final pageIndex = pageNumber - 1; // Convert back to 0-based index

                return _buildPageButton(
                  text: pageNumber.toString(),
                  isSelected: pageIndex == currentPageIndex,
                  onPressed: !isLoading
                      ? () {
                    // print('Selecting page: $pageNumber (index: $pageIndex)');
                    onPageSelected(pageIndex, callType);
                  }
                      : null,
                );
              },
            ),

            // Next Button
            _buildPageButton(
              icon: Icons.chevron_right,
              onPressed: currentPageIndex < totalPages - 1 && !isLoading
                  ? () {
                // print('Next button pressed, currentIndex: $currentPageIndex, totalPages: $totalPages');
                onNextPage(callType);
              }
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPageButton({
    String? text,
    IconData? icon,
    bool isSelected = false,
    VoidCallback? onPressed,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: GestureDetector(
        onTap: onPressed,
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: isSelected ? selectedColor : unselectedColor,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: onPressed == null ? borderColor.withOpacity(0.3) : borderColor,
            ),
          ),
          child: Center(
            child: text != null
                ? Text(
              text,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: isSelected ? selectedTextColor : textColor,
              ),
            )
                : Icon(
              icon,
              color: onPressed == null
                  ? (isSelected ? selectedTextColor : textColor).withOpacity(0.3)
                  : (isSelected ? selectedTextColor : textColor),
              size: 24,
            ),
          ),
        ),
      ),
    );
  }
}
