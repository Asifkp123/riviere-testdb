import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../Controllers/CustomerCareWebMainProvider.dart';

class PaginationForActiveCustomerTaskWidget extends StatelessWidget {
  const PaginationForActiveCustomerTaskWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CustomerCareWebMainProvider>(
      builder: (context, val, child) {
        int totalPages = (val.customerDocCount / val.customerPageSize).ceil();
        int currentPage = val.customerCurrentPageIndex + 1; // display as 1-based

        return Container(
          height: MediaQuery.of(context).size.height / 12,
          padding: EdgeInsets.only(left: MediaQuery.of(context).size.height / 97),
          decoration: const BoxDecoration(color: Colors.white),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              InkWell(
                onTap: () {

                  if (val.customerCurrentPageIndex > 0) {
                    val.fetchCustomersAtPage(val.customerCurrentPageIndex - 1, context,'');
                  }
                },
                child: const Icon(Icons.arrow_back_ios_rounded, size: 15),
              ),
              const SizedBox(width: 20),
              Row(
                children: buildPagination(currentPage, totalPages, val, context),
              ),
              const SizedBox(width: 20),
              InkWell(
                onTap: () {

                  if (val.customerCurrentPageIndex < totalPages - 1) {
                    val.fetchCustomersAtPage(val.customerCurrentPageIndex + 1, context,'');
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

  List<Widget> buildPagination(int currentPage, int totalPages, CustomerCareWebMainProvider val, BuildContext context) {
    List<Widget> widgets = [];

    int visiblePages = 5;
    int startPage = 1;
    int endPage = totalPages;

    if (totalPages > visiblePages) {
      if (currentPage <= 3) {
        startPage = 1;
        endPage = visiblePages;
      } else if (currentPage >= totalPages - 2) {
        startPage = totalPages - 4;
        endPage = totalPages;
      } else {
        startPage = currentPage - 2;
        endPage = currentPage + 2;
      }
    }

    if (startPage > 1) {
      widgets.add(_pageNumber(1, currentPage, totalPages, val, context));
      if (startPage > 2) widgets.add(_dots());
    }

    for (int i = startPage; i <= endPage; i++) {
      widgets.add(_pageNumber(i, currentPage, totalPages, val, context));
    }

    if (endPage < totalPages) {
      if (endPage < totalPages - 1) widgets.add(_dots());
      widgets.add(_pageNumber(totalPages, currentPage, totalPages, val, context));
    }

    return widgets;
  }

  Widget _pageNumber(int page, int currentPage, int totalPages, CustomerCareWebMainProvider val, BuildContext context) {
    return GestureDetector(
      onTap: () {
        print("mmmmmmmmmmmmmmmmmmm val.customerCurrentPageIndex ${val.customerCurrentPageIndex} page=$page currentPage=$currentPage ");
        if(totalPages <=5){
          if (page != currentPage && page <= totalPages) {
            val.fetchCustomersAtPage(page - 1, context,''); // convert to 0-based index
          }
        }
        else if (page != currentPage && page != totalPages) {
          val.fetchCustomersAtPage(page - 1, context,''); // convert to 0-based index
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4.0),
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



// class PaginationForActiveCustomerTaskWidget extends StatelessWidget {
//
//   const PaginationForActiveCustomerTaskWidget({ super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Consumer<CustomerCareWebMainProvider>(
//       builder: (context, val, child) {
//         int totalPages = val.totalPages;
//         int currentPage = val.currentPage;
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
//                   // val.fetchPreviousActivity();
//                   val.currentPage > 1
//                       ? val.previousPage()
//                       : null;
//                 },
//                 child: const Icon(Icons.arrow_back_ios_rounded, size: 15),
//               ),
//               const SizedBox(width: 20),
//               Row(
//                 children: buildPagination(currentPage, totalPages),
//               ),
//               const SizedBox(width: 20),
//               InkWell(
//                 onTap: () {
//                   print("Next");
//                   // val.fetchNextActivity(callType);
//                   val.currentPage < val.totalPages
//                       ? val.nextPage()
//                       : null;
//                 },
//                 child: const Icon(Icons.arrow_forward_ios_outlined, size: 15),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
//
//   List<Widget> buildPagination(int currentPage, int totalPages) {
//     List<Widget> widgets = [];
//
//     int visiblePages = 5;
//     int startPage = 1;
//     int endPage = totalPages;
//
//     if (totalPages <= visiblePages) {
//       startPage = 1;
//       endPage = totalPages;
//     } else {
//       if (currentPage <= 3) {
//         startPage = 1;
//         endPage = 5;
//       } else if (currentPage >= totalPages - 2) {
//         startPage = totalPages - 4;
//         endPage = totalPages;
//       } else {
//         startPage = currentPage - 2;
//         endPage = currentPage + 2;
//       }
//     }
//
//     if (startPage > 1) {
//       widgets.add(_pageNumber(1, currentPage));
//       if (startPage > 2) {
//         widgets.add(_dots());
//       }
//     }
//
//     for (int i = startPage; i <= endPage; i++) {
//       widgets.add(_pageNumber(i, currentPage));
//     }
//
//     if (endPage < totalPages) {
//       if (endPage < totalPages - 1) {
//         widgets.add(_dots());
//       }
//       widgets.add(_pageNumber(totalPages, currentPage));
//     }
//
//     return widgets;
//   }
//
//   Widget _pageNumber(int page, int currentPage) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 4.0),
//       child: Text(
//         page.toString(),
//         style: TextStyle(
//           fontWeight: page == currentPage ? FontWeight.bold : FontWeight.normal,
//           color: page == currentPage ? const Color(0xffEE2724) : Colors.black,
//         ),
//       ),
//     );
//   }
//
//   Widget _dots() {
//     return const Padding(
//       padding: EdgeInsets.symmetric(horizontal: 4.0),
//       child: Text("..."),
//     );
//   }
//
// }