import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/activityLogsProvider.dart';


class ActivityLogPaginationWidget extends StatelessWidget {
  final String callType;

  const ActivityLogPaginationWidget({
    Key? key,
    required this.callType,
  }) : super(key: key);

  // @override
  // Widget build(BuildContext context) {
  //   final double height = MediaQuery.of(context).size.height;
  //
  //   return Consumer<ActivityLogsProvider>(
  //     builder: (context, val, child) {
  //       int totalPages = (val.activityLogsDocCount / val.activityLogsPageSize).ceil();
  //       int currentPage = val.activityLogsCurrentPageIndex;
  //
  //       // For small total page counts (like 4), just show all pages
  //       List<Widget> pageNumbers = [];
  //
  //       if (totalPages <= 5) {
  //         // If we have 5 or fewer pages, just show all of them
  //         for (int i = 1; i <= totalPages; i++) {
  //           pageNumbers.add(_buildPageNumber(context, i, currentPage, val, callType));
  //         }
  //       } else {
  //         // For larger page counts, use the more complex logic
  //
  //         // Always show first page
  //         pageNumbers.add(_buildPageNumber(context, 1, currentPage, val, callType));
  //
  //         // Show ellipsis if needed
  //         if (currentPage > 3) {
  //           pageNumbers.add(_buildEllipsis());
  //         }
  //
  //         // Show pages around current page
  //         int startPage = math.max(2, currentPage - 1);
  //         int endPage = math.min(totalPages - 1, currentPage + 1);
  //
  //         for (int i = startPage; i <= endPage; i++) {
  //           if (i == 1) continue; // Skip if it's the first page (already shown)
  //           pageNumbers.add(_buildPageNumber(context, i, currentPage, val, callType));
  //         }
  //
  //         // Show ellipsis if needed
  //         if (currentPage < totalPages - 2) {
  //           pageNumbers.add(_buildEllipsis());
  //         }
  //
  //         // Always show last page
  //         pageNumbers.add(_buildPageNumber(context, totalPages, currentPage, val, callType));
  //       }
  //
  //       return Container(
  //         height: height / 12,
  //         padding: EdgeInsets.only(left: height / 97),
  //         decoration: BoxDecoration(
  //           color: Colors.white,
  //         ),
  //         child: Row(
  //           mainAxisAlignment: MainAxisAlignment.center,
  //           children: [
  //             // Back button
  //             InkWell(
  //               onTap: () {
  //                 if (currentPage > 1) {
  //                   val.fetchPreviousActivity();
  //                 }
  //               },
  //               child: Icon(
  //                 Icons.arrow_back_ios_rounded,
  //                 size: 15,
  //                 color: currentPage > 1 ? Colors.black : Colors.grey,
  //               ),
  //             ),
  //
  //             SizedBox(width: 20),
  //
  //             // Page numbers
  //             Row(
  //               mainAxisSize: MainAxisSize.min,
  //               children: pageNumbers,
  //             ),
  //
  //             SizedBox(width: 20),
  //
  //             // Forward button
  //             InkWell(
  //               onTap: () {
  //                 if (currentPage < totalPages) {
  //                   val.fetchNextActivity(callType);
  //                 }
  //               },
  //               child: Icon(
  //                 Icons.arrow_forward_ios_outlined,
  //                 size: 15,
  //                 color: currentPage < totalPages ? Colors.black : Colors.grey,
  //               ),
  //             ),
  //           ],
  //         ),
  //       );
  //     },
  //   );
  // }
  //
  // // Helper method to build page number
  // Widget _buildPageNumber(BuildContext context, int pageNum, int currentPage, ActivityLogsProvider provider, String callType) {
  //   bool isSelected = pageNum == currentPage;
  //
  //   return Padding(
  //     padding: const EdgeInsets.symmetric(horizontal: 4.0),
  //     child: InkWell(
  //       onTap: () {
  //         // Handle page selection using available methods
  //         if (pageNum != currentPage) {
  //           if (pageNum > currentPage) {
  //             // Need to move forward
  //             for (int i = currentPage; i < pageNum; i++) {
  //               provider.fetchNextActivity(callType);
  //             }
  //           } else if (pageNum < currentPage) {
  //             // Need to move backward
  //             for (int i = pageNum; i < currentPage; i++) {
  //               provider.fetchPreviousActivity();
  //             }
  //           }
  //         }
  //       },
  //       child: Text(
  //         pageNum.toString(),
  //         style: TextStyle(
  //           fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
  //           color: isSelected ? Color(0xffEE2724) : Colors.black,
  //         ),
  //       ),
  //     ),
  //   );
  // }
  //
  // // Helper method to build ellipsis
  // Widget _buildEllipsis() {
  //   return const Padding(
  //     padding: EdgeInsets.symmetric(horizontal: 4.0),
  //     child: Text("..."),
  //   );
  // }


  Widget build(BuildContext context) {
    return Consumer<ActivityLogsProvider>(
      builder: (context, val, child) {
        int totalPages = (val.activityLogsDocCount / val.activityLogsPageSize).ceil();
        int currentPage = val.activityLogsCurrentPageIndex;

        return Container(
          height: MediaQuery.of(context).size.height / 12,
          padding: EdgeInsets.only(left: MediaQuery.of(context).size.height / 97),
          decoration: const BoxDecoration(color: Colors.white),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              InkWell(
                onTap: () {
                  print("Previous");
                  val.fetchPreviousActivity();
                },
                child: const Icon(Icons.arrow_back_ios_rounded, size: 15),
              ),
              const SizedBox(width: 20),
              Row(
                children: List.generate(
                  totalPages > 5 ? 5 : totalPages,
                      (index) {
                    int pageNum = index + 1;
                    if (totalPages > 5) {
                      if (currentPage <= 3) {
                        pageNum = index + 1;
                      } else if (currentPage >= totalPages - 2) {
                        pageNum = totalPages - 4 + index;
                      } else {
                        pageNum = currentPage - 2 + index;
                      }
                    }
                    if (pageNum > totalPages || pageNum < 1) return const SizedBox.shrink();
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                      child: InkWell(
                        onTap: () {
                          if (pageNum != currentPage) {
                            val.fetchActivityAtPage(pageNum - 1, callType);
                          }
                        },
                        child: Text(
                          pageNum.toString(),
                          style: TextStyle(
                            fontWeight: pageNum == currentPage ? FontWeight.bold : FontWeight.normal,
                            color: pageNum == currentPage ? const Color(0xffEE2724) : Colors.black,
                          ),
                        ),
                      ),
                    );
                  },
                )
                  // ..insert(
                  //   currentPage > 3 && currentPage < totalPages - 2 && totalPages > 5 ? 2 : 0,
                  //   const Padding(
                  //     padding: EdgeInsets.symmetric(horizontal: 4.0),
                  //     child: Text("..."),
                  //   ),
                  // )
                  // ..insert(
                  //   currentPage <= 3 && totalPages > 5 ? 3 : 0,
                  //   const Padding(
                  //     padding: EdgeInsets.symmetric(horizontal: 4.0),
                  //     child: Text("..."),
                  //   ),
                  // ),
              ),
              const SizedBox(width: 20),
              InkWell(
                onTap: () {
                  print("Next");
                  val.fetchNextActivity(callType);
                },
                child: const Icon(Icons.arrow_forward_ios_outlined, size: 15),
              ),
            ],
          ),
        );
      },
    );
  }

}

