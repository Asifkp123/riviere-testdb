import 'package:flutter/material.dart';

class DashBoardTabScreenGM extends StatelessWidget {
  const DashBoardTabScreenGM({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Column(
          children: [

          ],
        ),
      ),
    );
  }
}

// class AccountTabButton extends StatelessWidget {
//   AccountTabButton({
//     Key? key,
//   }) : super(key: key);
//
//   final List<String> TabName = [
//     'All',
//     'Abu Dhabi',
//     'Service',
//     'Complaints',
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     var width = MediaQuery.of(context).size.width;
//
//     return Consumer<MainProvider>(
//       builder: (context, value, child) {
//         return Row(
//           mainAxisAlignment: MainAxisAlignment.center, // Centered alignment
//           children: TabName.map((category) {
//             final isSelected = value.currentReportTab == category;
//             return Expanded(
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 8),
//                 child: GestureDetector(
//                   onTap: () {
//                     value.updateReportTab(category); // Dynamically update tab
//                   },
//                   child: Container(
//                     padding: EdgeInsets.symmetric(horizontal: 42, vertical: 11),
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(16),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.grey.withOpacity(0.2),
//                           spreadRadius: 1,
//                           blurRadius: 4,
//                           offset: Offset(0, 2),
//                         ),
//                       ],
//                       color: isSelected ? blue8ED0 : Colors.white,
//                     ),
//                     child: Center(
//                       child: Text_Widget(
//                         text: category,
//                         fontSize: 14,
//                         fontweight: wt600,
//                         color: isSelected ? whiteFFFF : black0000,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             );
//           }).toList(),
//         );
//       },
//     );
//   }
// }
