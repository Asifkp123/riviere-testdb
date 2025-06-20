import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../Controllers/CustomerCareWebMainProvider.dart';

class PaginationWidget extends StatelessWidget {
  final String callType;

  const PaginationWidget({
    Key? key,
    required this.callType,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double height = MediaQuery.of(context).size.height;

    return Consumer<CustomerCareWebMainProvider>(
      builder: (context, val, child) {
        int totalPages = (val.activityDocCount / val.activityPageSize).ceil();
        int currentPage = val.activityCurrentPageIndex;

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
  Widget _buildPageNumber(BuildContext context, int pageNum, int currentPage, CustomerCareWebMainProvider provider, String callType) {
    bool isSelected = pageNum == currentPage;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: InkWell(
        onTap: () {
          // Handle page selection using available methods
          if (pageNum != currentPage) {
            if (pageNum > currentPage) {
              // Need to move forward
              for (int i = currentPage; i < pageNum; i++) {
                provider.fetchNextActivity(callType);
              }
            } else if (pageNum < currentPage) {
              // Need to move backward
              for (int i = pageNum; i < currentPage; i++) {
                provider.fetchPreviousActivity();
              }
            }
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
///1
// class PaginationWidget extends StatelessWidget {
//   final String callType;
//
//   const PaginationWidget({
//     Key? key,
//     required this.callType,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     final double height = MediaQuery.of(context).size.height;
//
//     return Consumer<CustomerCareWebMainProvider>(
//       builder: (context, val, child) {
//         int totalPages = (val.activityDocCount / val.activityPageSize).ceil();
//         int currentPage = val.activityCurrentPageIndex;
//
//         // Build page numbers to display
//         List<Widget> pageNumbers = [];
//
//         // Always show first page
//         if (totalPages > 0) {
//           pageNumbers.add(_buildPageNumber(context, 1, currentPage));
//         }
//
//         // Show ellipsis if needed
//         if (currentPage > 3) {
//           pageNumbers.add(_buildEllipsis());
//         }
//
//         // Show pages around current page
//         for (int i = math.max(2, currentPage - 1); i <= math.min(totalPages - 1, currentPage + 1); i++) {
//           // Skip if it's the first page (already shown)
//           if (i == 1) continue;
//           pageNumbers.add(_buildPageNumber(context, i, currentPage));
//         }
//
//         // Show ellipsis if needed
//         if (currentPage < totalPages - 2) {
//           pageNumbers.add(_buildEllipsis());
//         }
//
//         // Always show last page if it's not already included
//         if (totalPages > 1 && currentPage != totalPages) {
//           pageNumbers.add(_buildPageNumber(context, totalPages, currentPage));
//         }
//
//         return Container(
//           height: height / 12,
//           padding: EdgeInsets.only(left: height / 97),
//           decoration: BoxDecoration(
//             color: Colors.white,
//           ),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               // Back button
//               InkWell(
//                 onTap: () {
//                   if (currentPage > 1) {
//                     val.fetchPreviousActivity();
//                   }
//                 },
//                 child: Icon(
//                   Icons.arrow_back_ios_rounded,
//                   size: 15,
//                   color: currentPage > 1 ? Colors.black : Colors.grey,
//                 ),
//               ),
//
//               SizedBox(width: 20),
//
//               // Page numbers
//               Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: pageNumbers,
//               ),
//
//               SizedBox(width: 20),
//
//               // Forward button
//               InkWell(
//                 onTap: () {
//                   if (currentPage < totalPages) {
//                     val.fetchNextActivity(callType);
//                   }
//                 },
//                 child: Icon(
//                   Icons.arrow_forward_ios_outlined,
//                   size: 15,
//                   color: currentPage < totalPages ? Colors.black : Colors.grey,
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
//
//   // Helper method to build page number
//   Widget _buildPageNumber(BuildContext context, int pageNum, int currentPage) {
//     bool isSelected = pageNum == currentPage;
//
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 4.0),
//       child: InkWell(
//         onTap: () {
//           // Handle page selection
//           if (pageNum != currentPage) {
//             final provider = Provider.of<CustomerCareWebMainProvider>(
//                 context,
//                 listen: false
//             );
//             provider.setActivityCurrentPageIndex(pageNum);
//             provider.fetchActivityByPageNumber(callType, pageNum);
//           }
//         },
//         child: Text(
//           pageNum.toString(),
//           style: TextStyle(
//             fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
//             color: isSelected ? Color(0xffEE2724) : Colors.black,
//           ),
//         ),
//       ),
//     );
//   }
//
//   // Helper method to build ellipsis
//   Widget _buildEllipsis() {
//     return const Padding(
//       padding: EdgeInsets.symmetric(horizontal: 4.0),
//       child: Text("..."),
//     );
//   }
// }
///old
// class PaginationWidget extends StatelessWidget {
//   final String callType;
//
//   const PaginationWidget({
//     Key? key,
//     required this.callType,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     final double height = MediaQuery.of(context).size.height;
//
//     return Consumer<CustomerCareWebMainProvider>(
//       builder: (context, val, child) {
//         int totalPages = (val.activityDocCount / val.activityPageSize).ceil();
//
//         return Container(
//           height: height / 12,
//           padding: EdgeInsets.only(left: height / 97),
//           decoration: BoxDecoration(
//             color: Colors.white,
//           ),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               InkWell(
//                 onTap: () {
//                   val.fetchPreviousActivity();
//                 },
//                 child: Icon(Icons.arrow_back_ios_rounded, size: 15),
//               ),
//               SizedBox(width: 20),
//               Row(
//                 children: [
//                   if (val.activityCurrentPageIndex > 1)
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                       child: Text(
//                         '1',
//                         style: TextStyle(
//                           fontWeight: 1 == val.activityCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
//                           color: 1 == val.activityCurrentPageIndex ? Color(0xffEE2724) : Colors.black,
//                         ),
//                       ),
//                     ),
//                   if (val.activityCurrentPageIndex > 2)
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                       child: Text(
//                         '2',
//                         style: TextStyle(
//                           fontWeight: 2 == val.activityCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
//                           color: 2 == val.activityCurrentPageIndex ? Color(0xffEE2724) : Colors.black,
//                         ),
//                       ),
//                     ),
//
//                   if (val.activityCurrentPageIndex > 3 && totalPages > 5)
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                       child: Text("..."),
//                     ),
//
//                   if (val.activityCurrentPageIndex > 3)
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                       child: Text(
//                         (val.activityCurrentPageIndex - 2).toString(),
//                         style: TextStyle(
//                           fontWeight: (val.activityCurrentPageIndex - 2) == val.activityCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
//                           color: (val.activityCurrentPageIndex - 2) == val.activityCurrentPageIndex ? Color(0xffEE2724) : Colors.black,
//                         ),
//                       ),
//                     ),
//                   if (val.activityCurrentPageIndex > 2)
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                       child: Text(
//                         (val.activityCurrentPageIndex - 1).toString(),
//                         style: TextStyle(
//                           fontWeight: (val.activityCurrentPageIndex - 1) == val.activityCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
//                           color: (val.activityCurrentPageIndex - 1) == val.activityCurrentPageIndex ? Color(0xffEE2724) : Colors.black,
//                         ),
//                       ),
//                     ),
//
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                     child: Text(
//                       val.activityCurrentPageIndex.toString(),
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         color: Color(0xffEE2724),
//                       ),
//                     ),
//                   ),
//
//                   if (val.activityCurrentPageIndex < totalPages)
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                       child: Text(
//                         (val.activityCurrentPageIndex + 1).toString(),
//                         style: TextStyle(
//                           fontWeight: (val.activityCurrentPageIndex + 1) == val.activityCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
//                           color: (val.activityCurrentPageIndex + 1) == val.activityCurrentPageIndex ? Color(0xffEE2724) : Colors.black,
//                         ),
//                       ),
//                     ),
//
//                   if (val.activityCurrentPageIndex < totalPages - 1)
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                       child: Text(
//                         (val.activityCurrentPageIndex + 2).toString(),
//                         style: TextStyle(
//                           fontWeight: (val.activityCurrentPageIndex + 2) == val.activityCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
//                           color: (val.activityCurrentPageIndex + 2) == val.activityCurrentPageIndex ? Color(0xffEE2724) : Colors.black,
//                         ),
//                       ),
//                     ),
//
//                   if (val.activityCurrentPageIndex < totalPages - 3)
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                       child: Text("..."),
//                     ),
//                   if (val.activityCurrentPageIndex < totalPages - 1 && totalPages > 2)
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                       child: Text(
//                         totalPages.toString(),
//                         style: TextStyle(
//                           fontWeight: totalPages == val.activityCurrentPageIndex ? FontWeight.bold : FontWeight.normal,
//                           color: totalPages == val.activityCurrentPageIndex ? Color(0xffEE2724) : Colors.black,
//                         ),
//                       ),
//                     ),
//                 ],
//               ),
//
//               SizedBox(width: 20),
//
//               InkWell(
//                 onTap: () {
//                   val.fetchNextActivity(callType);
//                 },
//                 child: Icon(Icons.arrow_forward_ios_outlined, size: 15),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }