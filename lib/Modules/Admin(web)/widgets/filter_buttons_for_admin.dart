import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';

import '../controllers/admin_controllers.dart';

// class   FilterItem {
//   final String name;
//   final int count;
//
//   FilterItem({required this.name, required this.count});
// }
//
//
// class FilterButtonsForAdmin extends StatelessWidget {
//   final List<FilterItem> items;
//   final Function(FilterItem) onItemSelected;
//   final double borderRadius;
//   final Color unSelectedColor;
//   final Color borderColor;
//   final Color unSelectedTextColor;
//
//   const FilterButtonsForAdmin({
//     super.key,
//     required this.items,
//     required this.onItemSelected,
//     this.borderRadius = 30,
//     required this.unSelectedColor,
//     required this.borderColor,
//     required this.unSelectedTextColor
//
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     final selectedCity = Provider.of<AdminController>(context).selectedCity;
//     var width = MediaQuery.of(context).size.width;
//     return Column(
//       children: [
//         SingleChildScrollView(
//           scrollDirection: Axis.horizontal,
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.start,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: items.map((item) {
//               final bool isSelected = selectedCity == item.name;
//
//               return GestureDetector(
//                 onTap: () {
//                   Provider.of<AdminController>(context, listen: false)
//                       .setSelectedCity(item.name);
//                 },
//                 child: Padding(
//                   padding: EdgeInsets.only(right: width/80),
//                   child: Container(
//                     height: 41,
//                     padding: EdgeInsets.symmetric(horizontal: width/80),
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(borderRadius),
//                       boxShadow: const [
//                         BoxShadow(
//                           color: Color(0x1A000000),
//                           offset: Offset(0, 4),
//                           blurRadius: 10,
//                           spreadRadius: -2,
//                         ),
//                         BoxShadow(
//                           color: Color(0x33000000),
//                           offset: Offset(0, 4),
//                           blurRadius: 10,
//                           spreadRadius: -2,
//                         ),
//                       ],
//                       border: Border.all(
//                         color: isSelected ? blue3F9D : borderColor,
//                         width: 1,
//                       ),
//                       color: isSelected ? blue3F9D : unSelectedColor,
//                     ),
//                     child: Center(
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.start,
//                         children: [
//                           Text(
//                             item.name,
//                             style: GoogleFonts.poppins(
//                               textStyle: TextStyle(
//                                   fontSize: width / 91.42,
//                                   color: isSelected ? whiteFFFF : unSelectedTextColor,
//                                   fontWeight: wt400),
//                             ),
//                           ),
//                           if (isSelected) ...[
//                             const SizedBox(width: 8),
//                             Container(
//                               width: width / 41.23,
//                               height: 22,
//                               padding: const EdgeInsets.symmetric(horizontal: 2),
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(18),
//                                 color: const Color(0x26FFFFFF),
//                               ),
//                               child: Center(
//                                 child: Text(
//                                   '${item.count}',
//                                   style: GoogleFonts.poppins(
//                                     textStyle: TextStyle(
//                                       color: whiteFFFF,
//                                       fontSize: width / 91.42,
//                                       fontWeight: wt400,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               );
//             }).toList(),
//           ),
//         ),
//       ],
//     );
//   }
// }

class FilterItem {

  final String name;
  final int count;

  FilterItem({required this.name, required this.count});
}
class StatusFilterItem {
  final String name;
  final int count;

  StatusFilterItem({required this.name, required this.count});
}
class FilterButtonsForAdmin extends StatelessWidget {
  final List<FilterItem> items;
  final Function(FilterItem) onItemSelected;
  final double borderRadius;
  final Color unSelectedColor;
  final Color borderColor;
  final Color unSelectedTextColor;
  final bool isStatusFilter;

  const FilterButtonsForAdmin({
    super.key,
    required this.items,
    required this.onItemSelected,
    this.borderRadius = 30,
    required this.unSelectedColor,
    required this.borderColor,
    required this.unSelectedTextColor,
    this.isStatusFilter = false,
  });

  @override
  Widget build(BuildContext context) {
    final adminController = Provider.of<AdminProvider>(context);
    final adminController2 = Provider.of<AdminWebProvider>(context);
    final selectedCity = adminController2.selectedCity;
    final selectedIndex = adminController.selectedIndex;
    var width = MediaQuery.of(context).size.width;

    return Column(
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: items.map((item) {
              final bool isSelected = isStatusFilter
                  ? selectedIndex == items.indexOf(item)
                  : adminController.selectedRegions   == item.name;
             // print (isSelected.toString()+"regionsss");
             //  print("${isSelected} - ${item.name} - Selected Region: ${adminController.selectedRegions}");
              return GestureDetector(
                onTap: () {
                  if (isStatusFilter) {
                    Provider.of<AdminProvider>(context, listen: false)
                        .setSelectedIndex(items.indexOf(item));
                  } else {
                    Provider.of<AdminProvider>(context, listen: false)
                  .setSelectedLocRegions(item.name, context);
                  }
                  onItemSelected(item);
                },
                child: Padding(
                  padding: EdgeInsets.only(right: width / 80),
                  child: Container(
                    height: 41,
                    padding: EdgeInsets.symmetric(horizontal: width / 80),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(borderRadius),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x1A000000),
                          offset: Offset(0, 4),
                          blurRadius: 10,
                          spreadRadius: -2,
                        ),
                        BoxShadow(
                          color: Color(0x33000000),
                          offset: Offset(0, 4),
                          blurRadius: 10,
                          spreadRadius: -2,
                        ),
                      ],
                      border: Border.all(
                        color: isSelected ? blue3F9D : borderColor,
                        width: 1,
                      ),
                      color: isSelected ? blue3F9D : unSelectedColor,
                    ),
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            item.name,
                            style: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                  fontSize: 15,
                                  color: isSelected
                                      ? whiteFFFF
                                      : unSelectedTextColor,
                                  fontWeight: wt400),
                            ),
                          ),
                          if (isSelected) ...[
                            const SizedBox(width: 8),
                            Container(
                              width: width / 41.23,
                              height: 22,
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 2),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(18),
                                color: const Color(0x26FFFFFF),
                              ),
                              child: Center(
                                child: Text(
                                  '${item.count}',
                                  style: GoogleFonts.poppins(
                                    textStyle: TextStyle(
                                      color: whiteFFFF,
                                      fontSize: 15,
                                      fontWeight: wt400,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
class FilterButtonsForAdmin2 extends StatelessWidget {
  final List<StatusFilterItem> items;
  final Function(StatusFilterItem) onItemSelected;
  final double borderRadius;
  final Color unSelectedColor;
  final Color borderColor;
  final Color unSelectedTextColor;
  final bool isStatusFilter;

  const FilterButtonsForAdmin2({
    super.key,
    required this.items,
    required this.onItemSelected,
    this.borderRadius = 30,
    required this.unSelectedColor,
    required this.borderColor,
    required this.unSelectedTextColor,
    this.isStatusFilter = false,
  });

  @override
  Widget build(BuildContext context) {

    var width = MediaQuery.of(context).size.width;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Consumer<AdminProvider>(
        builder: (ctx,adminController,child) {
          return Row(
            children: items.map((item) {

              bool isSelected = adminController.selectedDsrStatus == item.name;

              return GestureDetector(
                onTap: () {
                  adminController.setSelectedStatus(item.name);
                  onItemSelected(item);
                },
                child: Padding(
                  padding: EdgeInsets.only(right: width / 80),
                  child: Container(
                    height: 41,
                    padding: EdgeInsets.symmetric(horizontal: width / 80),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(borderRadius),
                      border: Border.all(
                        color: isSelected ? blue3F9D : borderColor,
                      ),
                      color: isSelected ? blue3F9D : unSelectedColor,
                    ),
                    child: Row(
                      children: [

                        Text(
                          item.name,
                          style: GoogleFonts.poppins(
                            textStyle: TextStyle(
                              fontSize: 15,
                              color: isSelected
                                  ? whiteFFFF
                                  : unSelectedTextColor,
                            ),
                          ),
                        ),

                        // if (isSelected) ...[
                        //   const SizedBox(width: 8),
                        //
                        //   Container(
                        //     width: width / 41.23,
                        //     height: 22,
                        //     decoration: BoxDecoration(
                        //       borderRadius: BorderRadius.circular(18),
                        //       color: const Color(0x26FFFFFF),
                        //     ),
                        //     child: Center(
                        //       child: Text(
                        //         '${item.count}',
                        //         style: GoogleFonts.poppins(
                        //           textStyle: TextStyle(
                        //             color: whiteFFFF,
                        //             fontSize: 15,
                        //           ),
                        //         ),
                        //       ),
                        //     ),
                        //   ),
                        // ]
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          );
        }
      ),
    );
  }
}

class FilterButtonsForAdminWithCount extends StatelessWidget {
  final List<FilterItem> items;
  final Function(FilterItem) onItemSelected;
  final double borderRadius;
  final Color unSelectedColor;
  final Color borderColor;
  final Color unSelectedTextColor;
  final bool isStatusFilter;

  const FilterButtonsForAdminWithCount({
    super.key,
    required this.items,
    required this.onItemSelected,
    this.borderRadius = 30,
    required this.unSelectedColor,
    required this.borderColor,
    required this.unSelectedTextColor,
    this.isStatusFilter = false,
  });

  @override
  Widget build(BuildContext context) {
    final adminController = Provider.of<AdminProvider>(context);
    final selectedCity = adminController.selectedCity;
    final selectedIndex = adminController.selectedIndex;
    var width = MediaQuery.of(context).size.width;

    return Column(
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: items.map((item) {
              final bool isSelected = isStatusFilter
                  ? selectedIndex == items.indexOf(item)
                  : selectedCity == item.name;

              return GestureDetector(
                onTap: () {
                  if (isStatusFilter) {
                    Provider.of<AdminProvider>(context, listen: false)
                        .setSelectedIndex(items.indexOf(item));
                  } else {
                    Provider.of<AdminProvider>(context, listen: false)
                        .setSelectedCity(item.name);
                  }
                  onItemSelected(item);
                },
                child: Padding(
                  padding: EdgeInsets.only(right: width / 80),
                  child: Container(
                    height: 41,
                    padding: EdgeInsets.symmetric(horizontal: width / 80),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(borderRadius),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x1A000000),
                          offset: Offset(0, 4),
                          blurRadius: 10,
                          spreadRadius: -2,
                        ),
                        BoxShadow(
                          color: Color(0x33000000),
                          offset: Offset(0, 4),
                          blurRadius: 10,
                          spreadRadius: -2,
                        ),
                      ],
                      border: Border.all(
                        color: isSelected ? blue3F9D : borderColor,
                        width: 1,
                      ),
                      color: isSelected ? blue3F9D : unSelectedColor,
                    ),
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            item.name,
                            style: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                  fontSize: 15,
                                  color: isSelected
                                      ? whiteFFFF
                                      : unSelectedTextColor,
                                  fontWeight: wt400),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            width: width / 41.23,
                            height: 22,
                            padding: const EdgeInsets.symmetric(horizontal: 2),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(18),
                              color: isSelected
                                  ? const Color(0x26FFFFFF)
                                  : greyEBEB,
                            ),
                            child: Center(
                              child: Text(
                                '${item.count}',
                                style: GoogleFonts.poppins(
                                  textStyle: TextStyle(
                                    color: isSelected ? whiteFFFF : black0000,
                                    fontSize: 15,
                                    fontWeight: wt400,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
class FilterButtonsForWithUnderline extends StatelessWidget {
  final Color unSelectedTextColor;
  final Color borderColor;
  final double borderRadius;
  final List<dynamic> items;
  final Function(dynamic) onItemSelected;
  final bool isStatusFilter;

  const FilterButtonsForWithUnderline({
    Key? key,
    required this.unSelectedTextColor,
    required this.borderColor,
    required this.borderRadius,
    required this.items,
    required this.onItemSelected,
    required this.isStatusFilter,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final adminController = Provider.of<AdminProvider>(context);
    final selectedCity = adminController.selectedCity;
    final selectedIndex = adminController.selectedIndex;
    var width = MediaQuery.of(context).size.width;

    const Color blue3F9D = Color(0xFF3F9DFF);
    const FontWeight wt400 = FontWeight.w400;

    // print('FilterButtonsForWithUnderline build, items: ${items.map((i) => i.toString()).toList()}');

    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: items.map((item) {
              final bool isSelected = isStatusFilter
                  ? selectedIndex == items.indexOf(item)
                  : selectedCity == item.customerName;

              return GestureDetector(
                onTap: () {
                  print('Button tapped: ${item.toString()}, index=${items.indexOf(item)}, '
                      'timestamp=${DateTime.now()}');
                  // Only call onItemSelected, let it handle setSelectedIndex
                  onItemSelected(item);
                },
                child: Column(
                  children: [
                    Container(
                      height: 41,
                      padding: EdgeInsets.symmetric(horizontal: width / 80),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(borderRadius),
                        border: Border.all(
                          color: borderColor,
                          width: 1,
                        ),
                      ),
                      child: Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              item.customerName ?? item.toString(),
                              style: GoogleFonts.poppins(
                                textStyle: TextStyle(
                                  fontSize: 15,
                                  color: isSelected ? blue3F9D : unSelectedTextColor,
                                  fontWeight: wt400,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (isSelected)
                      Container(
                        height: 2,
                        width: (item.customerName ?? item.toString()).length * 10.0,
                        color: blue3F9D,
                      ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
class FilterButtonsForAdminZone extends StatelessWidget {
  final List<FilterItem> items;
  final Function(FilterItem) onItemSelected;
  final double borderRadius;
  final Color unSelectedColor;
  final Color borderColor;
  final Color unSelectedTextColor;
  final bool isStatusFilter;

  const FilterButtonsForAdminZone({
    super.key,
    required this.items,
    required this.onItemSelected,
    this.borderRadius = 30,
    required this.unSelectedColor,
    required this.borderColor,
    required this.unSelectedTextColor,
    this.isStatusFilter = false,
  });

  @override
  Widget build(BuildContext context) {
    final adminController = Provider.of<AdminProvider>(context);
    final width = MediaQuery.of(context).size.width;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: items.map((item) {
          final bool isSelected = isStatusFilter
              ? adminController.selectedIndex == items.indexOf(item)
              : adminController.selectedRegionToFilter == item.name;
          print("${isSelected} - ${item.name} - Selected Region: ${adminController.selectedRegionToFilter}");
          return GestureDetector(
            onTap: () {
              if (isStatusFilter) {
                Provider.of<AdminProvider>(context, listen: false)
                    .setSelectedIndex(items.indexOf(item));
              } else {
                Provider.of<AdminProvider>(context, listen: false)
                    .setSelectedZonesRegionsToFilter(item.name, context);
              }
              onItemSelected(item);
            },
            child: Padding(
              padding: EdgeInsets.only(right: width / 80),
              child: Container(
                height: 41,
                padding: EdgeInsets.symmetric(horizontal: width / 80),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(borderRadius),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x1A000000),
                      offset: Offset(0, 4),
                      blurRadius: 10,
                      spreadRadius: -2,
                    ),
                    BoxShadow(
                      color: Color(0x33000000),
                      offset: Offset(0, 4),
                      blurRadius: 10,
                      spreadRadius: -2,
                    ),
                  ],
                  border: Border.all(
                    color: isSelected ? blue3F9D : borderColor,
                    width: 1,
                  ),
                  color: isSelected ? blue3F9D : unSelectedColor,
                ),
                child: Center(
                  child: Row(
                    children: [
                      Text(
                        item.name,
                        style: GoogleFonts.poppins(
                          textStyle: TextStyle(
                            fontSize: 15,
                            color: isSelected ? whiteFFFF : unSelectedTextColor,
                            fontWeight: wt400,
                          ),
                        ),
                      ),
                      if (isSelected) ...[
                        const SizedBox(width: 8),
                        Container(
                          width: 22, // Simplified to a fixed size for consistency
                          height: 22,
                          padding: const EdgeInsets.symmetric(horizontal: 2),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18),
                            color: const Color(0x26FFFFFF),
                          ),
                          child: Center(
                            child: Text(
                              '${item.count}',
                              style: GoogleFonts.poppins(
                                textStyle: TextStyle(
                                  color: whiteFFFF,
                                  fontSize: 13, // Slightly smaller for better fit
                                  fontWeight: wt400,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
class FilterButtonsForAdminBuilding extends StatelessWidget {
  final List<FilterItem> items;
  final Function(FilterItem) onItemSelected;
  final double borderRadius;
  final Color unSelectedColor;
  final Color borderColor;
  final Color unSelectedTextColor;
  final bool isStatusFilter;

  const FilterButtonsForAdminBuilding({
    super.key,
    required this.items,
    required this.onItemSelected,
    this.borderRadius = 30,
    required this.unSelectedColor,
    required this.borderColor,
    required this.unSelectedTextColor,
    this.isStatusFilter = false,
  });

  @override
  Widget build(BuildContext context) {
    final adminController = Provider.of<AdminProvider>(context);
    final width = MediaQuery.of(context).size.width;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: items.map((item) {
          final bool isSelected = isStatusFilter
              ? adminController.selectedIndex == items.indexOf(item)
              : adminController.selectedRegions == item.name;
          print("${isSelected} - ${item.name} - Selected Region: ${adminController.selectedRegion}");
          return GestureDetector(
            onTap: () {
              if (isStatusFilter) {
                Provider.of<AdminProvider>(context, listen: false)
                    .setSelectedIndex(items.indexOf(item));
              } else {
                Provider.of<AdminProvider>(context, listen: false)
                    .setSelectedBuildingRegions(item.name, context);
              }
              onItemSelected(item);
            },
            child: Padding(
              padding: EdgeInsets.only(right: width / 80),
              child: Container(
                height: 41,
                padding: EdgeInsets.symmetric(horizontal: width / 80),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(borderRadius),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x1A000000),
                      offset: Offset(0, 4),
                      blurRadius: 10,
                      spreadRadius: -2,
                    ),
                    BoxShadow(
                      color: Color(0x33000000),
                      offset: Offset(0, 4),
                      blurRadius: 10,
                      spreadRadius: -2,
                    ),
                  ],
                  border: Border.all(
                    color: isSelected ? blue3F9D : borderColor,
                    width: 1,
                  ),
                  color: isSelected ? blue3F9D : unSelectedColor,
                ),
                child: Center(
                  child: Row(
                    children: [
                      Text(
                        item.name,
                        style: GoogleFonts.poppins(
                          textStyle: TextStyle(
                            fontSize: 15,
                            color: isSelected ? whiteFFFF : unSelectedTextColor,
                            fontWeight: wt400,
                          ),
                        ),
                      ),
                      if (isSelected) ...[
                        const SizedBox(width: 8),
                        Container(
                          // width: 22, // Simplified to a fixed size for consistency
                          height: 23,
                          padding: const EdgeInsets.symmetric(horizontal: 7),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18),
                            color: const Color(0x26FFFFFF),
                          ),
                          child: Center(
                            child: Text(
                              '${item.count}',
                              style: GoogleFonts.poppins(
                                textStyle: TextStyle(
                                  color: whiteFFFF,
                                  fontSize: 13, // Slightly smaller for better fit
                                  fontWeight: wt400,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
