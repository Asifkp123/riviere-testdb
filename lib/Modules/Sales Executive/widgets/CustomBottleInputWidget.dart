import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../Constants/myColors.dart';
//
// class CustomBottleInputWidget extends StatelessWidget {
//   final Color backgroundColor;
//   final String bottleImagePath;
//   final Color quantityBoxColor;
//   final String bottleText;
//   final double? bottleImgScale;
//   final String quantityHint;
//   final TextEditingController? controller;
//   final Function(String)? onChanged;
//   final double? imageScale;
//
//   const CustomBottleInputWidget({
//     super.key,
//     required this.backgroundColor,
//     required this.bottleImagePath,
//     required this.quantityBoxColor,
//     required this.bottleText,
//     this.quantityHint = '0',
//     this.controller,
//     this.onChanged,
//     this.imageScale = 4.0,
//     this.bottleImgScale = 4.0,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(10),
//         color: backgroundColor,
//
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Expanded(
//             child: Row(
//               children: [
//                 Image.asset(
//                   bottleImagePath,
//                   scale: 4,
//                   errorBuilder: (context, error, stackTrace) =>
//                   const Icon(Icons.error),
//                 ),
//                 const SizedBox(width: 5),
//                 Expanded(
//                   child: Text(
//                     bottleText,
//                     style: const TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.w600,
//                       color: Colors.black,
//                     ),
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Container(
//             margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
//             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(5),
//               color: quantityBoxColor,
//             ),
//             child: Row(
//               mainAxisSize: MainAxisSize.min,
//               mainAxisAlignment: MainAxisAlignment.center,
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(left: 4),
//                   child: ConstrainedBox(
//                     constraints: const BoxConstraints(
//                       maxWidth: 80,
//                       minHeight: 28,
//                       maxHeight: 35,
//                     ),
//                     child: TextField(
//                       controller: controller,
//                       onChanged: onChanged,
//                       textAlign: TextAlign.left,
//                       decoration: InputDecoration(
//                         hintText: quantityHint,
//                         hintStyle: TextStyle(
//                           color: Colors.grey[600],
//                           fontSize: 14,
//                         ),
//                         border: InputBorder.none,
//                         isDense: true,
//                         contentPadding: const EdgeInsets.symmetric(vertical: 6),
//                       ),
//                       keyboardType: TextInputType.number,
//                       inputFormatters: [
//                         FilteringTextInputFormatter.digitsOnly,
//                       ],
//                       style: const TextStyle(fontSize: 14),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//

class CustomBottleInputWidget extends StatelessWidget {
  final Color backgroundColor;
  final String bottleImagePath;
  final Color quantityBoxColor;
  final String bottleText;
  final double? bottleImgScale;
  final String quantityHint;
  final TextEditingController? controller;
  final Function(String)? onChanged;
  final double? imageScale;

  const CustomBottleInputWidget({
    super.key,
    required this.backgroundColor,
    required this.bottleImagePath,
    required this.quantityBoxColor,
    required this.bottleText,
    this.quantityHint = '0',
    this.controller,
    this.onChanged,
    this.imageScale = 4.0,
    this.bottleImgScale = 4.0,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: backgroundColor,
        border: Border.all(
          color: Colors.green, // Green border color
          width: 1,         // Border width
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                Container(
                  height: height / 19,
                  width: width / 10,
                  margin: const EdgeInsets.only(right: 10),
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(9),
                    boxShadow: const [
                      BoxShadow(
                        color: grey0D0D,
                        blurRadius: 1,
                        spreadRadius: 1,
                      ),
                    ],
                    color: whiteFFFF,
                  ),
                  child: Image.asset(
                    bottleImagePath,
                    scale: 4,
                    errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.error),
                  ),
                ),
                const SizedBox(width: 5),
                Expanded(
                  child: Text(
                    bottleText,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: Colors.black,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              color: quantityBoxColor,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 4),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: 80,
                      minHeight: 28,
                      maxHeight: 35,
                    ),
                    child: TextField(
                      controller: controller,
                      onChanged: onChanged,
                      textAlign: TextAlign.left,
                      decoration: InputDecoration(
                        hintText: quantityHint,
                        hintStyle: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 14,
                        ),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(vertical: 6),
                      ),
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
