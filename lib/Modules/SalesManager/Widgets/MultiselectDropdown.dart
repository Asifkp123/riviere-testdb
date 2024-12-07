import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';

import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../controllers/Route_Controllers.dart';




// class MultiSelectDropdown extends StatelessWidget {
//   final String title;
//   final List<String> items;
//   final double fontSize;
//   final FontWeight fontWeight;
//   final Color textColor;
//   final String providerMethod;
//   final List<String>? images;
//
//   const MultiSelectDropdown({
//     super.key,
//     required this.title,
//     required this.items,
//     required this.providerMethod,
//     this.fontSize = 14,
//     this.fontWeight = FontWeight.normal,
//     this.textColor = Colors.black,
//     this.images,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Consumer<RouteProvider>(
//       builder: (context, routeProvider, child) {
//         List<String> selectedItems = _getSelectedItems(routeProvider);
//         int maxSelections = routeProvider.getMaxSelections(providerMethod);
//
//         return Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             GestureDetector(
//               onTap: () => routeProvider.toggleDropdown(providerMethod),
//               child: Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.grey.shade300),
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(
//                       _getDisplayText(selectedItems, maxSelections),
//                       style: TextStyle(
//                         color: textColor,
//                         fontSize: fontSize,
//                         fontWeight: fontWeight,
//                       ),
//                     ),
//                     Icon(
//                       routeProvider.isDropdownOpen(providerMethod)
//                           ? Icons.keyboard_arrow_up
//                           : Icons.keyboard_arrow_down,
//                       color: Colors.grey,
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             if (routeProvider.isDropdownOpen(providerMethod))
//               Container(
//                 decoration: BoxDecoration(
//                   color: whiteFFFF,
//                   border: Border.all(color: Colors.grey.shade300),
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: Column(
//                   children: [
//                     // Max selections warning
//                     if (selectedItems.length >= maxSelections)
//                       Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Text(
//                           'Maximum $maxSelections selections allowed',
//                           style: TextStyle(
//                             color: Colors.red,
//                             fontSize: 12,
//                           ),
//                         ),
//                       ),
//
//                     // Items list
//                     ...items.asMap().map((index, item) {
//                       return MapEntry(
//                         index,
//                         GestureDetector(
//                           onTap: () {
//
//                             if (selectedItems.length < maxSelections ||
//                                 selectedItems.contains(item)) {
//                               routeProvider.toggleItemSelection(providerMethod, item);
//                             }
//                           },
//                           child: Container(
//                             padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
//                             decoration: BoxDecoration(
//                               border: Border(
//                                   bottom: index < items.length - 1
//                                       ? BorderSide(color: Colors.grey.shade300)
//                                       : BorderSide.none
//                               ),
//                               color: selectedItems.contains(item)
//                                   ? Colors.blue.shade50
//                                   : null,
//                             ),
//                             child: Row(
//                               children: [
//                                 // Optional image
//                                 if (images != null && images!.length > index)
//                                   Container(
//                                     margin: const EdgeInsets.only(right: 10),
//                                     width: 40,
//                                     height: 40,
//                                     decoration: BoxDecoration(
//                                       image: DecorationImage(
//                                         image: AssetImage(images![index]),
//                                         fit: BoxFit.cover,
//                                       ),
//                                     ),
//                                   ),
//
//                                 // Text
//                                 Expanded(
//                                   child: Text(
//                                     item,
//                                     style: TextStyle(
//                                       fontSize: fontSize,
//                                       fontWeight: fontWeight,
//                                       color: textColor,
//                                     ),
//                                   ),
//                                 ),
//
//                                 // Round Checkbox
//                                 Container(
//                                   width: 24,
//                                   height: 24,
//                                   decoration: BoxDecoration(
//                                     shape: BoxShape.circle,
//                                     border: Border.all(
//                                       color: selectedItems.contains(item)
//                                           ? Colors.blue
//                                           : Colors.grey,
//                                       width: 2,
//                                     ),
//                                   ),
//                                   child: selectedItems.contains(item)
//                                       ? Center(
//                                     child: Container(
//                                       width: 14,
//                                       height: 14,
//                                       decoration: BoxDecoration(
//                                         shape: BoxShape.circle,
//                                         color: Colors.blue,
//                                       ),
//                                     ),
//                                   )
//                                       : null,
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       );
//                     }).values.toList(),
//                   ],
//                 ),
//               ),
//           ],
//         );
//       },
//     );
//   }
//
//   // Get selected items based on provider method
//   List<String> _getSelectedItems(RouteProvider routeProvider) {
//     switch (providerMethod) {
//       case 'multiRoutes':
//         return routeProvider.selectedMultiRoutes;
//       case 'multiDays':
//         return routeProvider.selectedMultiDays;
//       default:
//         return [];
//     }
//   }
//
//   // Generate display text with max selections
//   String _getDisplayText(List<String> selectedItems, int maxSelections) {
//     if (selectedItems.isEmpty) return title;
//     if (selectedItems.length == 1) return selectedItems.first;
//     return '${selectedItems.length}/$maxSelections selected';
//   }
// }

class MultiSelectDropdown extends StatelessWidget {
  final String title;
  final List<String> items;
  final double fontSize;
  final FontWeight fontWeight;
  final Color textColor;
  final Alignment? titleAlignment;

  const MultiSelectDropdown({
    super.key,
    required this.title,
    required this.items,
    this.fontSize = 16,
    this.fontWeight = FontWeight.w500,
    this.textColor = Colors.black,
    this.titleAlignment
  });

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<RouteProvider>(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null)
          Align(
            alignment: titleAlignment ?? const Alignment(-0.88, 0),
            child: Text(
              title!,
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  color: grey5454,
                  fontSize: font13,
                  fontWeight: wt400,
                ),
              ),
            ),
          ),
        const SizedBox(
          height: 2,
        ),
        GestureDetector(
          onTap: provider.toggleDropdown,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  provider.getDisplayText(title),
                  style: TextStyle(
                    color: textColor,
                    fontSize: fontSize,
                    fontWeight: fontWeight,
                  ),
                ),
                Icon(
                  provider.isDropdownOpen
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  color: Colors.grey,
                ),
              ],
            ),
          ),
        ),
        if (provider.isDropdownOpen)
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: [
                if (provider.selectedItems.length >= provider.maxSelections)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      'Maximum ${provider.maxSelections} selections allowed',
                      style: const TextStyle(
                        color: Colors.red,
                        fontSize: 12,
                      ),
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.only(left: 12),
                  child: Row(
                    children: [
                      Image.asset("assets/images/corporate_fare.png",
                          scale: 4,color: blue3F9D,),
                      const SizedBox(width: 5),
                      Text(
                        '4',
                        style: TextStyle(
                          fontSize: fontSize,
                          fontWeight: fontWeight,
                          color: blue3F9D,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Image.asset('assets/icons/user-group.png', scale: 4,color: blue3F9D,),
                      const SizedBox(width: 5),
                      Text(
                        '13',
                        style: TextStyle(
                          fontSize: fontSize,
                          fontWeight: fontWeight,
                          color: blue3F9D,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Image.asset('assets/images/emptyBottle.png',
                          scale: 4,color: blue3F9D,),
                      const SizedBox(width: 5),
                      Text(
                        '18',
                        style: TextStyle(
                          fontSize: fontSize,
                          fontWeight: fontWeight,
                          color: blue3F9D,
                        ),
                      ),
                    ],
                  ),
                ),
                ...items.map((item) {
                  return GestureDetector(
                    onTap: () => provider.toggleItemSelection(item),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 8, horizontal: 12),
                      decoration: BoxDecoration(
                        color: provider.selectedItems.contains(item)
                            ? greenFFE8
                            : null,
                      ),
                      child: Row(
                        children: [
                          Image.asset("assets/images/corporate_fare.png",
                              scale: 4),
                          const SizedBox(width: 5),
                          Text(
                            item,
                            style: TextStyle(
                              fontSize: fontSize,
                              fontWeight: fontWeight,
                              color: textColor,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Image.asset('assets/icons/user-group.png', scale: 4,color: black1111,),
                          const SizedBox(width: 5),
                          Text(
                            '4',
                            style: TextStyle(
                              fontSize: fontSize,
                              fontWeight: fontWeight,
                              color: textColor,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Image.asset('assets/images/emptyBottle.png',
                              scale: 4),
                          const SizedBox(width: 5),
                          Text(
                            '2',
                            style: TextStyle(
                              fontSize: fontSize,
                              fontWeight: fontWeight,
                              color: textColor,
                            ),
                          ),
                          const Spacer(),
                          Container(
                            width: 20,
                            height: 20,
                            decoration: BoxDecoration(
                              color: provider.selectedItems.contains(item)?greenC346:Colors.transparent,
                              border: Border.all(color: provider.selectedItems.contains(item)?Colors.transparent:greyF6F6E),
                              shape: BoxShape.circle,
                            ),
                            child:  provider.selectedItems.contains(item) ?const Icon(
                              Icons.check,
                              color: whiteFFFF,
                              size: 15,
                            ):null,
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
      ],
    );
  }
}
