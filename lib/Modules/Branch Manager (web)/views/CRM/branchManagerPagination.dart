import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Providers/branch_manager_provider.dart';

class BranchManagerPaginationWidget extends StatelessWidget {
  final String callType;

  const BranchManagerPaginationWidget({
    Key? key,
    required this.callType,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double height = MediaQuery.of(context).size.height;

    return Consumer<BranchManagerProvider>(
      builder: (context, val, child) {
        int totalPages = (val.activityBranchDocCount / val.activityBranchPageSize).ceil();
        int currentPage = val.activityBranchCurrentPageIndex + 1; // Convert 0-based to 1-based for display

        // For small total page counts (like 4), just show all pages
        List<Widget> pageNumbers = [];

        if (totalPages <= 5) {
          // If we have 5 or fewer pages, just show all of them
          for (int i = 1; i <= totalPages; i++) {
            pageNumbers.add(_buildPageNumber(context, i, currentPage, val, callType));
          }
        } else {
          // For larger page counts, use the more complex logic

          // Always show first page
          pageNumbers.add(_buildPageNumber(context, 1, currentPage, val, callType));

          // Show ellipsis if needed
          if (currentPage > 3) {
            pageNumbers.add(_buildEllipsis());
          }

          // Show pages around current page
          int startPage = math.max(2, currentPage - 1);
          int endPage = math.min(totalPages - 1, currentPage + 1);

          for (int i = startPage; i <= endPage; i++) {
            if (i == 1) continue; // Skip if it's the first page (already shown)
            pageNumbers.add(_buildPageNumber(context, i, currentPage, val, callType));
          }

          // Show ellipsis if needed
          if (currentPage < totalPages - 2) {
            pageNumbers.add(_buildEllipsis());
          }

          // Always show last page
          pageNumbers.add(_buildPageNumber(context, totalPages, currentPage, val, callType));
        }

        return Container(
          // height: height / 12,
          padding: EdgeInsets.only(left: height / 97),
          decoration: BoxDecoration(
            color: Colors.white,
          ),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Back button
                InkWell(
                  onTap: () {
                    if (currentPage > 1) {
                      val.fetchPreviousActivity();
                    }
                  },
                  child: Icon(
                    Icons.arrow_back_ios_rounded,
                    size: 15,
                    color: currentPage > 1 ? Colors.black : Colors.grey,
                  ),
                ),

                SizedBox(width: 20),

                // Page numbers
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: pageNumbers,
                ),

                SizedBox(width: 20),

                // Forward button
                InkWell(
                  onTap: val.isFetching || currentPage >= totalPages
                      ? null // Disable tap when fetching or at the last page
                      : () {
                    val.fetchNextActivity(callType);
                  },

                  child: Icon(
                    Icons.arrow_forward_ios_outlined,
                    size: 15,
                    color: currentPage < totalPages ? Colors.black : Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Helper method to build page number
  Widget _buildPageNumber(BuildContext context, int pageNum, int currentPage, BranchManagerProvider provider, String callType) {
    bool isSelected = pageNum == currentPage;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: InkWell(
        onTap: () {
          // Handle page selection using direct page navigation
          if (pageNum != currentPage) {
            print("Page tapped: $pageNum");
            // Convert 1-based page number to 0-based index
            provider.fetchActivityAtPage(pageNum - 1, callType);
          }
        },
        child: Text(
          pageNum.toString(),
          style: TextStyle(
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: isSelected ? Color(0xffEE2724) : Colors.black,
          ),
        ),
      ),
    );
  }

  // Helper method to build ellipsis
  Widget _buildEllipsis() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.0),
      child: Text("..."),
    );
  }



}
