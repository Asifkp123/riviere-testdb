// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
//
// import '../Controllers/cashierSettlementProvider.dart';
//
// class PaginationForSettlementWidget extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Consumer<CashierSettlementProvider>(
//       builder: (context, val, child) {
//         int totalPages = (val.settlementDocCount / val.settlementPageSize).ceil();
//         int currentPage = val.settlementCurrentPageIndex;
//
//         return Container(
//           height: MediaQuery.of(context).size.height / 12,
//           padding: EdgeInsets.symmetric(horizontal: 16),
//           color: Colors.white,
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               InkWell(
//                 onTap: () {
//                   if (currentPage > 1) {
//                     // val.fetchSettlements(isRefresh: true, isNext: false);
//                     val.fetchSettlements(isRefresh: true, );
//                   }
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
//                 ),
//               ),
//               const SizedBox(width: 20),
//               InkWell(
//                 onTap: () {
//                   if (currentPage < totalPages) {
//                     val.fetchSettlements(isRefresh: true, isNext: true);
//                   }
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
