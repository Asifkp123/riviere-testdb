import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../Controllers/pendingTasksProvider.dart';

class PaginationForPendingTaskWidget extends StatelessWidget {
  final String callType;

  PaginationForPendingTaskWidget({required this.callType, super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<PendingTasksProvider>(
      builder: (context, val, child) {
        int totalPages = (val.pendingTaskDocCount / val.pendingTaskPageSize).ceil();
        int currentPage = val.pendingTaskCurrentPageIndex;

        print("totalPages= $totalPages, currentPage= $currentPage");

        if (totalPages <= 1) return const SizedBox.shrink(); // Hide if only 1 page

        List<Widget> pageWidgets = [];

        int startPage, endPage;
        if (totalPages <= 5) {
          startPage = 1;
          endPage = totalPages;
        } else {
          if (currentPage < 2) {
            startPage = 1;
            endPage = 5;
          } else if (currentPage > totalPages - 3) {
            startPage = totalPages - 4;
            endPage = totalPages;
          } else {
            startPage = currentPage - 1;
            endPage = currentPage + 3;
          }
        }

        // Ensure bounds
        startPage = startPage.clamp(1, totalPages);
        endPage = endPage.clamp(1, totalPages);

        // First page
        if (startPage > 1) {
          pageWidgets.add(_buildPageNumber(context, val, 1));
          if (startPage > 2) {
            pageWidgets.add(const Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.0),
              child: Text("..."),
            ));
          }
        }

        // Main range
        for (int i = startPage; i <= endPage; i++) {
          pageWidgets.add(_buildPageNumber(context, val, i));
        }

        // Last page
        if (endPage < totalPages) {
          if (endPage < totalPages - 1) {
            pageWidgets.add(const Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.0),
              child: Text("..."),
            ));
          }
          pageWidgets.add(_buildPageNumber(context, val, totalPages));
        }

        return Container(
          height: MediaQuery.of(context).size.height / 12,
          padding: EdgeInsets.only(left: MediaQuery.of(context).size.height / 97),
          decoration: const BoxDecoration(color: Colors.white),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Previous Arrow
              InkWell(
                onTap: () {
                  if (currentPage > 0) {
                    val.fetchActivityAtPage(currentPage - 1, callType);
                  }
                },
                child: const Icon(Icons.arrow_back_ios_rounded, size: 15),
              ),

              const SizedBox(width: 20),

              // Page Numbers
              Row(children: pageWidgets),

              const SizedBox(width: 20),

              // Next Arrow
              InkWell(
                onTap: () {
                  if (currentPage < totalPages - 1) {
                    val.fetchActivityAtPage(currentPage + 1, callType);
                  }
                },
                child: const Icon(Icons.arrow_forward_ios_outlined, size: 15),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPageNumber(BuildContext context, PendingTasksProvider val, int pageNum) {
    final bool isCurrent = (val.pendingTaskCurrentPageIndex + 1) == pageNum;
    return GestureDetector(
      onTap: () {
        if (!isCurrent) {
          val.fetchActivityAtPage(pageNum - 1, callType); // -1 because index starts from 0
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4.0),
        child: Text(
          pageNum.toString(),
          style: TextStyle(
            fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
            color: isCurrent ? const Color(0xffEE2724) : Colors.black,
          ),
        ),
      ),
    );
  }
}


// class PaginationForPendingTaskWidget extends StatelessWidget {
//    String callType;
//
//   PaginationForPendingTaskWidget({required this.callType, super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Consumer<PendingTasksProvider>(
//       builder: (context, val, child) {
//         int totalPages = (val.pendingTaskDocCount / val.pendingTaskPageSize).ceil();
//         int currentPage = val.pendingTaskCurrentPageIndex;
//
//         return Container(
//           height: MediaQuery.of(context).size.height / 12,
//           padding: EdgeInsets.only(left: MediaQuery.of(context).size.height / 97),
//           decoration: const BoxDecoration(color: Colors.white),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               InkWell(
//                 onTap: () {
//                   print("Previous");
//                   val.fetchPreviousActivity();
//                 },
//                 child: const Icon(Icons.arrow_back_ios_rounded, size: 15),
//               ),
//               const SizedBox(width: 20),
//               Row(
//                 children: List.generate(
//                   totalPages > 5 ? 5 : totalPages,
//                       (index) {
//                     int pageNum = index + 1;
//                     if (totalPages > 5) {
//                       if (currentPage <= 3) {
//                         pageNum = index + 1;
//                       } else if (currentPage >= totalPages - 2) {
//                         pageNum = totalPages - 4 + index;
//                       } else {
//                         pageNum = currentPage - 2 + index;
//                       }
//                     }
//                     if (pageNum > totalPages || pageNum < 1) return const SizedBox.shrink();
//                     return Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                       child: Text(
//                         pageNum.toString(),
//                         style: TextStyle(
//                           fontWeight: pageNum == currentPage ? FontWeight.bold : FontWeight.normal,
//                           color: pageNum == currentPage ? const Color(0xffEE2724) : Colors.black,
//                         ),
//                       ),
//                     );
//                   },
//                 )
//                   ..insert(
//                     currentPage > 3 && currentPage < totalPages - 2 && totalPages > 5 ? 2 : 0,
//                     const Padding(
//                       padding: EdgeInsets.symmetric(horizontal: 4.0),
//                       child: Text("..."),
//                     ),
//                   )
//                   ..insert(
//                     currentPage <= 3 && totalPages > 5 ? 3 : 0,
//                     const Padding(
//                       padding: EdgeInsets.symmetric(horizontal: 4.0),
//                       child: Text("..."),
//                     ),
//                   ),
//               ),
//               const SizedBox(width: 20),
//               InkWell(
//                 onTap: () {
//                   print("Next");
//                   val.fetchNextActivity(callType);
//                 },
//                 child: const Icon(Icons.arrow_forward_ios_outlined, size: 15),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }