import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../Providers/ServiceAgrementProvider.dart';


class PaginationForServiceAgreemenetTaskWidget extends StatelessWidget {
  String callType;

  PaginationForServiceAgreemenetTaskWidget({required this.callType, super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ServiceAgreementProvider>(
      builder: (context, val, child) {
        int totalPages = (val.pendingTaskDocCount / val.pendingTaskPageSize).ceil();
        int currentPage = val.pendingTaskCurrentPageIndex;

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
                children: buildPagination(currentPage, totalPages, val),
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

  List<Widget> buildPagination(int currentPage, int totalPages, ServiceAgreementProvider servicePro) {
    List<Widget> widgets = [];

    int visiblePages = 5;
    int startPage = 1;
    int endPage = totalPages;

    if (totalPages <= visiblePages) {
      startPage = 1;
      endPage = totalPages;
    } else {
      if (currentPage <= 3) {
        startPage = 1;
        endPage = 5;
      } else if (currentPage >= totalPages - 2) {
        startPage = totalPages - 4;
        endPage = totalPages;
      } else {
        startPage = currentPage - 2;
        endPage = currentPage + 2;
      }
    }

    if (startPage > 1) {
      widgets.add(_pageNumber(1, currentPage,servicePro));
      if (startPage > 2) {
        widgets.add(_dots());
      }
    }

    for (int i = startPage; i <= endPage; i++) {
      widgets.add(_pageNumber(i, currentPage,servicePro));
    }

    if (endPage < totalPages) {
      if (endPage < totalPages - 1) {
        widgets.add(_dots());
      }
      widgets.add(_pageNumber(totalPages, currentPage, servicePro));
    }

    return widgets;
  }

  Widget _pageNumber(int page, int currentPage, ServiceAgreementProvider servicePro) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: InkWell(
        onTap: (){
          if ((currentPage - 4) <= page && page <= (currentPage + 4)) {
            servicePro.fetchActivityAtPage(page, callType);
          }
        },
        child: Text(
          page.toString(),
          style: TextStyle(
            fontWeight: page == currentPage ? FontWeight.bold : FontWeight.normal,
            color: page == currentPage ? const Color(0xffEE2724) : Colors.black,
          ),
        ),
      ),
    );
  }

  Widget _dots() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.0),
      child: Text("..."),
    );
  }

}

///
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
//
// import '../../../../../Providers/ServiceAgrementProvider.dart';
//
//
// class PaginationForServiceAgreemenetTaskWidget extends StatelessWidget {
//   String callType;
//
//   PaginationForServiceAgreemenetTaskWidget({required this.callType, super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Consumer<ServiceAgreementProvider>(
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