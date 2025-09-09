import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/views/Routes/homeScreen/statistics_view_screen.dart';
import 'package:riviere/Providers/MainProvider.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Widgets/searchBar_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Widgets/CustomTabBar_ForRoute.dart';
import '../../../controllers/salesManager/salesManagerMainProvider.dart';
import 'normal_view_screen.dart';

// class RoutesHomeScreen extends StatelessWidget {
//   String addedById;
//   String addedByName;
//   String addedByPhone;
//   String addedRegion;
//   String addedRegionId;
//    RoutesHomeScreen({super.key,required this.addedById,required this.addedByName,required this.addedByPhone,required this.addedRegion,required this.addedRegionId});
//   @override
//   Widget build(BuildContext context) {
//     final managerProvider = Provider.of<SalesManagerMainProvider>(context);
//     return Scaffold(
//       backgroundColor: whiteF4F4,
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//         child: Consumer<MainProvider>(builder: (context, value, child) {
//           String selectedCategory = value.selectedRouteCategory;
//           return Column(
//             children: [
//               CustomToggleSwitchForRoute(
//                 categories: const ['Normal View', "Table View"],
//                 selectedCategory: selectedCategory,
//                 onCategorySelected: (category) {
//                   value.setRouteCategory(category);
//                 },
//                 onToggleIndexChanged: (index) {
//                   managerProvider.searchController.clear();
//                   managerProvider.searchRoutes('');
//                   value.setPageIndex(index);
//                 },
//
//               ),
//               sizedBoxHT15,
//                SearchBar_Widget(
//                 label: "Search Route",
//                 textColor: grey9B9B,
//                 iconColor: grey5454,
//                 controller: managerProvider.searchController,
//                  onChanged: (value) {
//                    managerProvider.searchRoutes(value);
//                  },
//                  // suffixIcon: IconButton(
//                  //   icon: Icon(Icons.clear),
//                  //   onPressed: () {
//                  //     managerProvider.searchController.clear();
//                  //     managerProvider.searchRoutes('');
//                  //   },
//                  // ),
//               ),
//               sizedBoxHT15,
//
//               Expanded(
//                 child:
//                     _getContentForSelectedCategory(selectedCategory, context),
//               )
//             ],
//           );
//         }),
//       ),
//     );
//   }
//
//   Widget _getContentForSelectedCategory(String category, BuildContext context) {
//     switch (category) {
//       case "Normal View":
//         return normalViewScreen(context,addedById,addedByName,addedByPhone,addedRegion,addedRegionId);
//       case "Table View":
//         return statisticsViewScreen(context,addedById,addedByName,addedByPhone,addedRegion,addedRegionId);
//       default:
//         return const Center(child: Text("No Data Available"));
//     }
//   }
// }

class RoutesHomeScreen extends StatelessWidget {
  final String addedById;
  final String addedByName;
  final String addedByPhone;
  final String addedRegion;
  final String addedRegionId;

  RoutesHomeScreen({
    super.key,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.addedRegion,
    required this.addedRegionId,
  });

  @override
  Widget build(BuildContext context) {
    final managerProvider = Provider.of<SalesManagerMainProvider>(context);

    return Scaffold(
      backgroundColor: whiteF4F4,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Consumer<MainProvider>(
          builder: (context, value, child) {
            return Column(
              children: [
                // Search bar
                SearchBar_Widget(
                  label: "Search Route",
                  textColor: grey9B9B,
                  iconColor: grey5454,
                  controller: managerProvider.searchController,
                  onChanged: (value) {
                    managerProvider.searchRoutes(value);
                  },
                ),
                sizedBoxHT10,
                Expanded(
                  child: normalViewScreen(
                    context,
                    addedById,
                    addedByName,
                    addedByPhone,
                    addedRegion,
                    addedRegionId,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class SearchBar_Widget extends StatelessWidget {
  final double? length;
  final double? boxHeight;
  final Color? iconColor;
  final String? label;
  final String? hintText;
  final Color? textColor;
  final TextEditingController? controller;
  final void Function()? onTap;
  final void Function(String)? onSubmitted;
  final void Function(String)? onChanged;
  final void Function(String)? onClear;
  final Widget? suffixIcon;
  final String? selectedContainer; // New parameter
  final Widget? containerWidget;
  final Color? borderColor;
  final double? borderRadius;
  final double? iconSize;
  final double? fontSize;
  final bool? readOnly;

  const SearchBar_Widget({
    super.key,
    this.length,
    this.boxHeight,
    this.iconColor,
    this.label,
    this.textColor,
    this.hintText,
    this.suffixIcon,
    this.controller,
    this.onChanged,
    this.selectedContainer,
    this.containerWidget,
    this.borderRadius,
    this.borderColor,
    this.iconSize,
    this.fontSize,
    this.onTap,
    this.onSubmitted,
    this.readOnly,
    this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return SizedBox(
        height: boxHeight ?? 50,
        width: length ?? width / 1,
        child: TextField(
          onSubmitted: onSubmitted,
          readOnly: readOnly ?? false,
          onTap: onTap,
          controller: controller,
          onChanged: onChanged,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.only(bottom: 11),
            filled: true,
            fillColor: whiteFFFF,
            hintText: label,
            hintStyle: GoogleFonts.poppins(
              textStyle: TextStyle(
                fontSize: fontSize ?? font14,
                fontWeight: wt400,
                color: textColor ?? grey5454,
              ),
            ),
            prefixIcon: containerWidget ??
                Icon(
                  Icons.search,
                  color: iconColor ?? black0000,
                  size: iconSize,
                ),
            suffixIcon: suffixIcon,
            border: OutlineInputBorder(
              borderSide: BorderSide(
                color: borderColor ?? greyDEDEDE,
                width: 1.0,
              ),
              borderRadius: BorderRadius.circular(
                (borderRadius ?? 12),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: borderColor ?? greyDEDEDE,
                width: 1.0,
              ),
              borderRadius: BorderRadius.circular(
                (borderRadius ?? 12),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius ?? 12),
              borderSide: BorderSide(
                color: borderColor ?? greyDEDEDE,
                width: 1,
              ),
            ),
          ),
        ));
  }
}
