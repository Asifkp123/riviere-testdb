import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Admin(web)/controllers/pagination_provider.dart';
import '../../Controllers/AllCallTypeProviderCustomerCareManager.dart';
import '../../Controllers/pendingTasksProvider.dart';

class PaginationForPendingTaskWidget extends StatelessWidget {
  final String callType;

  PaginationForPendingTaskWidget({required this.callType, super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<PendingTasksProvider>(
      builder: (context, val, child) {
        if (val.pendingTaskPageSize <= 0 || val.pendingTaskDocCount <= 0) {
          return const SizedBox.shrink();
        }

        int totalPages = (val.pendingTaskDocCount / val.pendingTaskPageSize).ceil();
        int currentPage = val.pendingTaskCurrentPageIndex;

        print("totalPages=$totalPages, currentPage=$currentPage");
        print("docCount=${val.pendingTaskDocCount}, pageSize=${val.pendingTaskPageSize}");

        // if (totalPages <= 1) return const SizedBox.shrink();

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

        startPage = startPage.clamp(1, totalPages);
        endPage = endPage.clamp(1, totalPages);

        if (startPage > 1) {
          pageWidgets.add(_buildPageNumber(context, val, 1));
          if (startPage > 2) {
            pageWidgets.add(const Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.0),
              child: Text("..."),
            ));
          }
        }

        for (int i = startPage; i <= endPage; i++) {
          pageWidgets.add(_buildPageNumber(context, val, i));
        }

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
              InkWell(
                onTap: val.isLoadingFetchpendingTask || currentPage <= 0
                    ? null
                    : () {
                  print("Navigating to previous page: ${currentPage - 1}");
                  // val.fetchActivityAtPage(
                  //     - 1, callType);
                  val.fetchActivityAtPage(currentPage - 1, callType);
                },
                child: Icon(
                  Icons.arrow_back_ios_rounded,
                  size: 15,
                  color: val.isLoadingFetchpendingTask || currentPage <= 0
                      ? Colors.grey
                      : Colors.black,
                ),
              ),
              const SizedBox(width: 20),
              Row(children: pageWidgets),
              const SizedBox(width: 20),
              InkWell(
                onTap: val.isLoadingFetchpendingTask || currentPage >= totalPages - 1
                    ? null
                    : () {
                  print("Navigating to next page: ${currentPage + 1}");
                  val.fetchActivityAtPage(currentPage + 1, callType);
                },
                child: Icon(
                  Icons.arrow_forward_ios_outlined,
                  size: 15,
                  color: val.isLoadingFetchpendingTask || currentPage >= totalPages - 1
                      ? Colors.grey
                      : Colors.black,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPageNumber(BuildContext context, PendingTasksProvider val, int pageNum) {
    final bool isCurrent = val.pendingTaskCurrentPageIndex == pageNum - 1;
    print("Page $pageNum, isCurrent: $isCurrent, currentPageIndex: ${val.pendingTaskCurrentPageIndex}");
    return GestureDetector(
      onTap: val.isLoadingFetchpendingTask || isCurrent
          ? null
          : () {
        print("Navigating to page: ${pageNum - 1}");
        val.fetchActivityAtPage(pageNum - 1, callType);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4.0),
        child: Text(
          pageNum.toString(),
          style: TextStyle(
            fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
            color: isCurrent
                ? const Color(0xffEE2724)
                : val.isLoadingFetchpendingTask
                ? Colors.grey
                : Colors.black,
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
class PaginationForPhoneOrderActivityWidget extends StatelessWidget {
  final String callType;

  const PaginationForPhoneOrderActivityWidget({
    required this.callType,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<AllCallTypeProviderCustomerCareManager>(
      builder: (context, val, child) {
        if (val.activityPageSize <= 0 || val.activityDocCount <= 0) {
          return const SizedBox.shrink();
        }

        final int totalPages =
        (val.activityDocCount / val.activityPageSize).ceil();
        final int currentPage = val.activityCurrentPageIndex;

        if (totalPages <= 1) return const SizedBox.shrink();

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

        startPage = startPage.clamp(1, totalPages);
        endPage = endPage.clamp(1, totalPages);

        /// FIRST PAGE + ...
        if (startPage > 1) {
          pageWidgets.add(_buildPageNumber(context, val, 1));
          if (startPage > 2) {
            pageWidgets.add(const Padding(
              padding: EdgeInsets.symmetric(horizontal: 4),
              child: Text("..."),
            ));
          }
        }

        /// PAGE NUMBERS
        for (int i = startPage; i <= endPage; i++) {
          pageWidgets.add(_buildPageNumber(context, val, i));
        }

        /// ... + LAST PAGE
        if (endPage < totalPages) {
          if (endPage < totalPages - 1) {
            pageWidgets.add(const Padding(
              padding: EdgeInsets.symmetric(horizontal: 4),
              child: Text("..."),
            ));
          }
          pageWidgets.add(_buildPageNumber(context, val, totalPages));
        }

        return Container(
          height: MediaQuery.of(context).size.height / 12,
          padding:
          EdgeInsets.only(left: MediaQuery.of(context).size.height / 97),
          color: Colors.white,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              /// PREVIOUS
              InkWell(
                onTap: val.isLoadingFetchActivity || currentPage <= 0
                    ? null
                    : () {
                  val.fetchPhoneOrderActivityAtPage(
                    currentPage - 1,
                    callType,
                  );
                },
                child: Icon(
                  Icons.arrow_back_ios_rounded,
                  size: 15,
                  color: val.isLoadingFetchActivity || currentPage <= 0
                      ? Colors.grey
                      : Colors.black,
                ),
              ),
              const SizedBox(width: 20),

              Row(children: pageWidgets),

              const SizedBox(width: 20),

              /// NEXT
              InkWell(
                onTap: val.isLoadingFetchActivity ||
                    currentPage >= totalPages - 1
                    ? null
                    : () {
                  val.fetchPhoneOrderActivityAtPage(
                    currentPage + 1,
                    callType,
                  );
                },
                child: Icon(
                  Icons.arrow_forward_ios_outlined,
                  size: 15,
                  color: val.isLoadingFetchActivity ||
                      currentPage >= totalPages - 1
                      ? Colors.grey
                      : Colors.black,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPageNumber(
      BuildContext context,
      AllCallTypeProviderCustomerCareManager val,
      int pageNum,
      ) {
    final bool isCurrent =
        val.activityCurrentPageIndex == pageNum - 1;

    return GestureDetector(
      onTap: val.isLoadingFetchActivity || isCurrent
          ? null
          : () {
        val.fetchPhoneOrderActivityAtPage(
          pageNum - 1,
          callType,
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Text(
          pageNum.toString(),
          style: TextStyle(
            fontWeight:
            isCurrent ? FontWeight.bold : FontWeight.normal,
            color: isCurrent
                ? const Color(0xffEE2724)
                : val.isLoadingFetchActivity
                ? Colors.grey
                : Colors.black,
          ),
        ),
      ),
    );
  }
}
