// import 'dart:math' as math;
//
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../Controllers/cashierSettlementProvider.dart';
//
// class PaginationForSettlementWidget extends StatelessWidget {
//   const PaginationForSettlementWidget({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final double height = MediaQuery.of(context).size.height;
//
//     return Consumer<CashierSettlementProvider>(
//       builder: (context, provider, child) {
//         int totalPages = (provider.totalDocs / provider.pageSize).ceil();
//         int currentPage = provider.currentPageIndex;
//
//         if (totalPages <= 0) {
//           return const SizedBox.shrink();
//         }
//
//         List<Widget> pageNumbers = [];
//
//         if (totalPages <= 5) {
//           for (int i = 1; i <= totalPages; i++) {
//             pageNumbers.add(_buildPageNumber(context, i, currentPage, provider));
//           }
//         } else {
//           pageNumbers.add(_buildPageNumber(context, 1, currentPage, provider));
//
//           if (currentPage > 3) {
//             pageNumbers.add(_buildEllipsis());
//           }
//
//           int startPage = math.max(2, currentPage - 1);
//           int endPage = math.min(totalPages - 1, currentPage + 1);
//
//           for (int i = startPage; i <= endPage; i++) {
//             if (i == 1) continue;
//             pageNumbers.add(_buildPageNumber(context, i, currentPage, provider));
//           }
//
//           if (currentPage < totalPages - 2) {
//             pageNumbers.add(_buildEllipsis());
//           }
//
//           pageNumbers.add(_buildPageNumber(context, totalPages, currentPage, provider));
//         }
//
//         return Container(
//           height: height / 12,
//           padding: EdgeInsets.only(left: height / 97),
//           decoration: const BoxDecoration(
//             color: Colors.white,
//           ),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               InkWell(
//                 onTap: () {
//                   if (currentPage > 1) {
//                     provider.fetchPreviousPage();
//                   }
//                 },
//                 child: Icon(
//                   Icons.arrow_back_ios_rounded,
//                   size: 15,
//                   color: currentPage > 1 ? Colors.black : Colors.grey,
//                 ),
//               ),
//               const SizedBox(width: 20),
//               Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: pageNumbers,
//               ),
//               const SizedBox(width: 20),
//               InkWell(
//                 onTap: () {
//                   if (currentPage < totalPages) {
//                     provider.fetchNextPage();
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
//   Widget _buildPageNumber(BuildContext context, int pageNum, int currentPage, CashierSettlementProvider provider) {
//     bool isSelected = pageNum == currentPage;
//
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 4.0),
//       child: InkWell(
//         onTap: () {
//           if (pageNum != currentPage) {
//             provider.fetchSettlements(pageNumber: pageNum);
//           }
//         },
//         child: Text(
//           pageNum.toString(),
//           style: TextStyle(
//             fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
//             color: isSelected ? const Color(0xffEE2724) : Colors.black,
//             fontSize: 14,
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildEllipsis() {
//     return const Padding(
//       padding: EdgeInsets.symmetric(horizontal: 4.0),
//       child: Text("...", style: TextStyle(fontSize: 14)),
//     );
//   }
// }


import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../Controllers/cashierSettlementProvider.dart';

class PaginationForSettlementWidget extends StatelessWidget {
  const PaginationForSettlementWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final double height = MediaQuery.of(context).size.height;

    return Consumer<CashierSettlementProvider>(
      builder: (context, provider, child) {
        int totalPages = (provider.totalDocs / provider.pageSize).ceil();
        int currentPage = provider.currentPageIndex;

        if (totalPages <= 0) {
          return const SizedBox.shrink();
        }

        List<Widget> pageNumbers = [];

        if (totalPages <= 5) {
          for (int i = 1; i <= totalPages; i++) {
            pageNumbers.add(_buildPageNumber(context, i, currentPage, provider));
          }
        } else {
          pageNumbers.add(_buildPageNumber(context, 1, currentPage, provider));

          if (currentPage > 3) {
            pageNumbers.add(_buildEllipsis());
          }

          int startPage = math.max(2, currentPage - 1);
          int endPage = math.min(totalPages - 1, currentPage + 1);

          for (int i = startPage; i <= endPage; i++) {
            if (i == 1) continue;
            pageNumbers.add(_buildPageNumber(context, i, currentPage, provider));
          }

          if (currentPage < totalPages - 2) {
            pageNumbers.add(_buildEllipsis());
          }

          pageNumbers.add(_buildPageNumber(context, totalPages, currentPage, provider));
        }

        return Container(
          height: height / 12,
          padding: EdgeInsets.only(left: height / 97),
          decoration: const BoxDecoration(
            color: Colors.white,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Previous page button - regular icon, no loading indicator
              InkWell(
                onTap: () {
                  if (currentPage > 1 && !provider.isLoading) {
                    provider.fetchPreviousPage();
                  }
                },
                child: Icon(
                  Icons.arrow_back_ios_rounded,
                  size: 15,
                  color: currentPage > 1 && !provider.isLoading ? Colors.black : Colors.grey,
                ),
              ),
              const SizedBox(width: 20),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: pageNumbers,
              ),
              const SizedBox(width: 20),
              // Next page button with loading indicator
              provider.isLoading && provider.loadingArrowDirection == 'next'
                  ? SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Theme.of(context).primaryColor),
                ),
              )
                  : InkWell(
                onTap: () {
                  if (currentPage < totalPages && !provider.isLoading) {
                    provider.loadingArrowDirection = 'next';
                    provider.fetchNextPage();
                  }
                },
                child: Icon(
                  Icons.arrow_forward_ios_outlined,
                  size: 15,
                  color: currentPage < totalPages && !provider.isLoading ? Colors.black : Colors.grey,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPageNumber(BuildContext context, int pageNum, int currentPage, CashierSettlementProvider provider) {
    bool isSelected = pageNum == currentPage;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: InkWell(
        onTap: () {
          if (pageNum != currentPage && !provider.isLoading) {
            provider.fetchSettlements(pageNumber: pageNum);
          }
        },
        child: Text(
          pageNum.toString(),
          style: TextStyle(
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: isSelected ? const Color(0xffEE2724) : Colors.black,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  Widget _buildEllipsis() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.0),
      child: Text("...", style: TextStyle(fontSize: 14)),
    );
  }
}