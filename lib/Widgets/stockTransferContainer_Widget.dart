// import 'package:flutter/cupertino.dart';
// import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
//
// import '../Constants/SizedBox.dart';
// import '../Constants/fontSize.dart';
// import '../Constants/fontWeights.dart';
// import '../Constants/myColors.dart';
//
// class StockTransferContainer_Widget extends StatelessWidget {
//   final String? title; // Make title nullable
//   final Color? backgroundColor;
//   final IconData? icon;
//   final Color? color;
//   final double? size;
//   final int? filledCount;
//   final int? emptyCount;
//   final List<Map<String, String>> items;
//
//
//   const StockTransferContainer_Widget({
//     super.key,
//     this.title, // Make title optional
//     this.backgroundColor,
//     this.icon,
//     this.color,
//     this.size,
//     this.filledCount,
//     this.emptyCount,
//     required this.items,
//
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(8),
//       margin: const EdgeInsets.symmetric(vertical: 8),
//       decoration: BoxDecoration(
//         color: backgroundColor ?? yellowFFC1,
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Column(
//         children: [
//           if (title != null) // Check if title is not null
//             Column(
//               children: [
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Spacer(),
//                     Text_Widget(
//                       text: title!,
//                       fontSize: font16,
//                       fontweight: wt500,
//                     ),
//                     Spacer(),
//                     Icon(icon,
//                       color: color??grey5D5D,size: size??26,),
//                   ],
//                 ),
//                 sizedBoxHT10,
//               ],
//             ),
//           Container(
//             decoration: BoxDecoration(
//               border: Border(
//                 bottom: BorderSide(
//                   color: grey9B9B,
//                   width: 1.0,
//                 ),
//               ),
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text_Widget(
//                   text: 'Filled',
//                   fontSize: font22,
//                   fontweight: wt500,
//                 ),
//                 Text_Widget(
//                   text: filledCount??44,
//                   fontSize: font22,
//                   fontweight: wt500,
//                 ),
//               ],
//             ),
//           ),
//           sizedBoxHT10,
//           Container(
//             decoration: BoxDecoration(
//               border: Border(
//                 bottom: BorderSide(
//                   color: grey9B9B,
//                   width: 1.0,
//                 ),
//               ),
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text_Widget(
//                   text: 'Empty',
//                   fontSize: font22,
//                   fontweight: wt500,
//                 ),
//                 Text_Widget(
//                   text: emptyCount??'5',
//                   fontSize: font22,
//                   fontweight: wt500,
//                 ),
//               ],
//             ),
//           ),
//           sizedBoxHT10,
//           Wrap(
//             spacing: 8.0, // Horizontal spacing between items
//             runSpacing: 8.0, // Vertical spacing between rows
//             children: items.map((item) {
//               return Container(
//                 padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(8),
//                   color: whiteFFFF  ,
//                 ),
//                 child: Text_Widget(
//                   text: '${item['label']} ${item['count']}',
//                   fontSize: 14.0,
//                   fontweight: FontWeight.w500,
//                 ),
//               );
//             }).toList(),
//           ),
//           sizedBoxHT3,
//         ],
//       ),
//     );
//   }
// }
