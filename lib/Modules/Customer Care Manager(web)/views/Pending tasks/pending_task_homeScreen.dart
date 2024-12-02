import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/Pending%20tasks/pending_task_call_back.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/Pending%20tasks/pending_task_cancelledOrders.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/widgets/customTabsWithSpacesForAssignedtoCallCenter.dart';
import 'package:riviere/Providers/MainProvider.dart';
import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../widgets/CustomPendingTaskTabBar.dart';
import 'dart:math' as math;

class PendingTaskHomeScreen extends StatelessWidget {
  const PendingTaskHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context);
    double screenWidth = size.size.width;
    double tabWidth = (screenWidth - 32 - 20) / 3;
    tabWidth = tabWidth.clamp(150.0, 288.0);

    final mProvider = Provider.of<MainProvider>(context);
    final selectedCategory = mProvider.selectedPTCategory;

    return LayoutBuilder(
        builder: (context, constraints) {



          // Define breakpoints
          final isDesktop = constraints.maxWidth > 1200;
          final isTablet = constraints.maxWidth <= 1200 && constraints.maxWidth > 600;
          final isMobile = constraints.maxWidth <= 600;

          final double standardFontSize = isDesktop ? 14.0 : (isTablet ? 13.0 : 12.0);
          final double standardIconSize = isDesktop ? 18.0 : (isTablet ? 16.0 : 14.0);
          const double standardHeight = 41.0;
          const double standardHeightHeader = 82.0;
          final double standardPadding = isDesktop ? 16.0 : (isTablet ? 12.0 : 8.0);
          const double standardBorderRadius = 30.0;

          return Scaffold(
            backgroundColor: whiteF4F4,
            body: Padding(
              padding: EdgeInsets.all(standardPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  sizedBoxHT10,
                  // Header container
                  Container(
                    height: standardHeightHeader,
                    padding: EdgeInsets.symmetric(
                      horizontal: standardPadding,
                      vertical: standardPadding / 2,
                    ),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(
                          standardBorderRadius),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        MouseRegion(
                          cursor: SystemMouseCursors.click,
                          child: Icon(
                            Icons.arrow_back_ios_new,
                            color: grey4F4F,
                            size: standardIconSize,
                          ),
                        ),
                        SizedBox(width: standardPadding),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: Text_Widget(
                            text: "Pending Task",
                            fontSize: standardFontSize * 1.2,
                            fontweight: FontWeight.w600,
                            color: black1111,
                          ),
                        ),
                      ],
                    ),
                  ),
                  sizedBoxHT20,
                  CustomPendingTaskTabs(
                    onCategorySelected: (category) =>
                        mProvider.setSelectedCategory(category), pendingTasksFrom: false,
                  ),
                  if (selectedCategory !=
                      'Assigned to Call Center') sizedBoxHT20,
                  if (selectedCategory != 'Assigned to Call Center')
                    Consumer<MainProvider>(
                        builder: (context, mProvider, child) {
                          final selectedCategory = mProvider.selectedPTCategory;
                          if (selectedCategory == 'Assigned to Call Center') {
                            return const SizedBox.shrink();
                          }

                          return Column(
                            children: [
                              Container(
                                width: double.infinity,
                                constraints: BoxConstraints(
                                  maxWidth: constraints.maxWidth - (standardPadding * 2),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    // Search field
                                    Flexible(
                                      flex: 3,
                                      child: buildSearchField(
                                        45,
                                        30,
                                        constraints.maxWidth * 0.011,
                                        constraints.maxWidth * 0.012,
                                      ),
                                    ),

                                    // Date fields group
                                    Flexible(
                                      flex: 8,
                                      child: Row(
                                        children: buildDateFields(
                                          context,
                                          mProvider,
                                          41.0,  // height
                                          30.0,  // borderRadius
                                          18.0,  // iconSize
                                          14.0,  // fontSize
                                          0.0,   // width
                                        ).map((widget) => Expanded(
                                          child: widget,
                                        )).toList(),
                                      ),
                                    ),

                                    // Region Dropdown
                                    Flexible(
                                      flex: 2,
                                      child: Consumer<MainProvider>(
                                        builder: (context, value1, child) {
                                          return buildDropdownField(
                                            'Select Region',
                                            ['Region 1', 'Region 2', 'Region 3'],
                                            value1.selectedRegionNotifier,
                                                (value) {},
                                            double.infinity,
                                            41.0,  // height
                                            14.0,  // fontSize (though we're using fixed size now)
                                            18.0,  // iconSize
                                          );
                                        },
                                      ),
                                    ),

                                    // Route Dropdown
                                    Flexible(
                                      flex: 2,
                                      child: Container(
                                        margin: const EdgeInsets.only(right: 8),
                                        child: Consumer<MainProvider>(
                                          builder: (context, value2, child) {
                                            return buildDropdownField(
                                              'Select Route',
                                              ['Route 1', 'Route 2', 'Route 3'],
                                              value2.selectedRouteNotifier,
                                                  (value) {},
                                              double.infinity,
                                              41.0,  // height
                                              14.0,  // fontSize (though we're using fixed size now)
                                              18.0,  // iconSize
                                            );
                                          },
                                        ),
                                      ),
                                    ),

                                    // Search Button
                                    Flexible(
                                      flex: 2,
                                      child: Container(
                                        margin: const EdgeInsets.only(right: 8),
                                        child: buildSearchButton(
                                          41,
                                          30,
                                          14.0,
                                          18.0,
                                        ),
                                      ),
                                    ),

                                    // Replay Button
                                    Flexible(
                                      flex: 1,
                                      child: Consumer<MainProvider>(
                                        builder: (context, value, child) {
                                          return buildReplayButton(
                                            value,
                                            41,
                                            constraints.maxWidth * 0.011,
                                          );
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          );
                        }
                    ),
                  sizedBoxHT20,
                  _getContentForSelectedCategory(
                    Provider
                        .of<MainProvider>(context)
                        .selectedPTCategory,
                    Provider.of<MainProvider>(context),
                  ),
                  buildPagination(
                    context,
                    Provider.of<MainProvider>(context),
                  ),
                ],
              ),
            ),
          );
        }
    );
  }



  Widget buildDropdownField(
      String hint,
      List<String> items,
      ValueNotifier<String?> selectedValue,
      Function(String?) onChanged,
      double width,
      double height,
      double fontSize,
      double iconSize,
      ) {
    // Fixed font size for consistency
    const double fixedFontSize = 14.0;

    return Container(
      height: height,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        color: whiteFFFF,
        border: Border.all(color: grey9B9B),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 6,
            spreadRadius: -0.25,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: DropdownButtonHideUnderline(
        child: ButtonTheme(
          alignedDropdown: true,
          child: DropdownButton<String>(
            value: selectedValue.value,
            isExpanded: true,
            hint: Text(
              hint,
              style: const TextStyle(
                fontSize: fixedFontSize,  // Fixed font size
                color: grey5454,
              ),
              overflow: TextOverflow.ellipsis,
            ),
            icon: Icon(
                Icons.keyboard_arrow_down,
                size: iconSize,
                color: grey5454
            ),
            style: const TextStyle(
              fontSize: fixedFontSize,  // Fixed font size
              color: grey5454,
            ),
            dropdownColor: whiteFFFF,
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            items: items.map((String item) {
              return DropdownMenuItem<String>(
                value: item,
                child: Text(
                  item,
                  style: const TextStyle(
                    fontSize: fixedFontSize,  // Fixed font size
                    color: grey5454,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              );
            }).toList(),
            onChanged: onChanged,
          ),
        ),
      ),
    );
  }



  List<Widget> buildDateFields(
      BuildContext context,
      MainProvider mProvider,
      double height,
      double borderRadius,
      double iconSize,
      double fontSize,
      double width,
      ) {
    // Define fixed font size
    const double fixedFontSize = 14.0;

    return [
      Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        child: buildDateField(
          context,
          mProvider.formattedCusFromDate,
              () => mProvider.selectCusFromDate(context),
          height,
          borderRadius,
          iconSize,
          fixedFontSize,  // Use fixed font size
          width,
        ),
      ),
      Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        child: buildDateField(
          context,
          mProvider.formattedCusToDate,
              () => mProvider.selectCusToDate(context),
          height,
          borderRadius,
          iconSize,
          fixedFontSize,  // Use fixed font size
          width,
        ),
      ),
      Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        child: buildDateField(
          context,
          mProvider.formattedCusWeek,
              () => mProvider.selectCusWeekDate(context),
          height,
          borderRadius,
          iconSize,
          fixedFontSize,  // Use fixed font size
          width,
        ),
      ),
      Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        child: buildDateField(
          context,
          mProvider.formattedCusMonth,
              () => mProvider.selectCusMonthDate(context),
          height,
          borderRadius,
          iconSize,
          fixedFontSize,  // Use fixed font size
          width,
        ),
      ),
    ];
  }

  Widget buildDateField(
      BuildContext context,
      String dateText,
      VoidCallback onTap,
      double height,
      double borderRadius,
      double iconSize,
      double fontSize,
      double? width,
      ) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        color: whiteFFFF,
        border: Border.all(color: grey9B9B),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 6,
            spreadRadius: -0.25,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(borderRadius),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                    Icons.calendar_month_outlined,
                    size: iconSize,
                    color: grey5454
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    dateText,
                    style: const TextStyle(
                      fontSize: 14.0,  // Hardcoded to exactly 14
                      color: grey5454,
                    ),
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,  // Center align the text
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildSearchButton(double height, double borderRadius, double iconSize, double fontSize) {
    const double fixedFontSize = 14.0;
    const double fixedIconSize = 18.0;
    return Container(
      height: height,
      // padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: blue3F9D,
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 6,
            spreadRadius: -0.25,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.search, color: whiteFFFF, size: fixedIconSize),
          sizedBoxWT5,
          const Text_Widget(
            text: "Search",
            fontSize: fixedFontSize,
            fontweight: FontWeight.w500,
            color: Colors.white,
          ),
        ],
      ),
    );
  }

  Widget buildReplayButton(MainProvider value, double size, double iconSize) {
    return InkWell(
      onTap: () {
        value.rePlayCus();
      },
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: blue3F9D,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 6,
              spreadRadius: -0.25,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Icon(Icons.replay, color: whiteFFFF, size: iconSize),
      ),
    );
  }

  Widget _getContentForSelectedCategory(String category,MainProvider mProvider) {
    switch (category) {
      case "Call Back":
        return const PendingTaskCallBack();
      case "Assigned to Call Center":
        return const Expanded(child: CustomTabsForAssignedToCallCenter());
      case "Cancelled Orders":
        return const PendingTaskCancelledOrders();
      default:
        return const Center(child: Text("No Orders Available"));
    }
  }

  Widget buildSearchField(double height, double borderRadius, double iconSize, double fontSize) {
    return Container(
      height: height,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        color: whiteFFFF,
        border: Border.all(color: grey9B9B),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 6,
            spreadRadius: -0.25,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        style: TextStyle(fontSize: fontSize),
        decoration: InputDecoration(
          prefixIcon: Icon(Icons.search, color: grey9B9B, size: iconSize),
          hintText: "Search Customer Name , Id",
          hintStyle: TextStyle(color: grey9B9B, fontSize: 14),
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 8),
          alignLabelWithHint: true,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget buildPagination(BuildContext context, MainProvider mProvider) {
    return Consumer<MainProvider>(
      builder: (context, val, child) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          decoration: const BoxDecoration(
            color: whiteFFFF,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _paginationButton(
                icon: Icons.arrow_back_ios_rounded,
                onTap: mProvider.previousPage,
              ),
              sizedBoxWT5,
              _buildPageNumbers(mProvider),
              sizedBoxWT5,
              _paginationButton(
                icon: Icons.arrow_forward_ios_rounded,
                onTap: mProvider.nextPage,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _paginationButton({required IconData icon, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Icon(icon, size: 15),
    );
  }

  Widget _buildPageNumbers(MainProvider mProvider) {
    List<Widget> pageNumbers = [];
    for (int i = 1; i <= mProvider.totalPages; i++) {
      pageNumbers.add(Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4.0),
        child: Text(
          '$i',
          style: TextStyle(
            fontWeight: i == mProvider.currentPage ? FontWeight.bold : FontWeight.normal,
            color: i == mProvider.currentPage ? const Color(0xffEE2724) : Colors.black,
          ),
        ),
      ));
    }
    return Row(children: pageNumbers);
  }
}



// class PendingTaskHomeScreen extends StatelessWidget {
//   const PendingTaskHomeScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return LayoutBuilder(
//       builder: (context, constraints) {
//         // Define breakpoints
//         final isDesktop = constraints.maxWidth > 1200;
//         final isTablet = constraints.maxWidth <= 1200 && constraints.maxWidth > 600;
//         final isMobile = constraints.maxWidth <= 600;
//
//         // Responsive measurements
//         final standardFontSize = isDesktop ? 14.0 : (isTablet ? 13.0 : 12.0);
//         final standardIconSize = isDesktop ? 18.0 : (isTablet ? 16.0 : 14.0);
//         final standardHeight = isDesktop ? 41.0 : (isTablet ? 38.0 : 35.0);
//         final standardHeightHeader = isDesktop ? 82.0 : (isTablet ? 70.0 : 60.0);
//         final standardPadding = isDesktop ? 16.0 : (isTablet ? 12.0 : 8.0);
//         const standardBorderRadius = 30.0;
//
//         return Scaffold(
//           backgroundColor: whiteF4F4,
//           body: SingleChildScrollView(
//             child: Padding(
//               padding: EdgeInsets.all(standardPadding),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const SizedBox(height: 10),
//                   _buildHeader(standardHeightHeader, standardPadding, standardIconSize, standardFontSize),
//                   const SizedBox(height: 20),
//                   _buildTabsSection(context),
//                   const SizedBox(height: 20),
//                   _buildFilterSection(context, constraints, standardHeight, standardFontSize, standardIconSize, isMobile),
//                   const SizedBox(height: 20),
//                   _buildContent(context),
//                   _buildPagination(context),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   Widget _buildHeader(double height, double padding, double iconSize, double fontSize) {
//     return Container(
//       height: height,
//       padding: EdgeInsets.symmetric(
//         horizontal: padding,
//         vertical: padding / 2,
//       ),
//       decoration: BoxDecoration(
//         color: whiteFFFF,
//         borderRadius: BorderRadius.circular(30),
//       ),
//       child: Row(
//         children: [
//           MouseRegion(
//             cursor: SystemMouseCursors.click,
//             child: Icon(
//               Icons.arrow_back_ios_new,
//               color: grey4F4F,
//               size: iconSize,
//             ),
//           ),
//           SizedBox(width: padding),
//           Text_Widget(
//             text: "Pending Task",
//             fontSize: fontSize * 1.2,
//             fontweight: FontWeight.w600,
//             color: black1111,
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildFilterSection(BuildContext context, BoxConstraints constraints,
//       double height, double fontSize, double iconSize, bool isMobile) {
//     if (isMobile) {
//       return _buildMobileFilters(context, height, fontSize, iconSize);
//     }
//     return _buildDesktopFilters(context, constraints, height, fontSize, iconSize);
//   }
//
//   Widget _buildMobileFilters(BuildContext context, double height, double fontSize, double iconSize) {
//     return Column(
//       children: [
//         // Search field
//         buildSearchField(height, 30, iconSize, fontSize),
//         const SizedBox(height: 8),
//
//         // Date fields in a scrollable row
//         SingleChildScrollView(
//           scrollDirection: Axis.horizontal,
//           child: Row(
//             children: buildDateFields(
//               context,
//               Provider.of<MainProvider>(context),
//               height,
//               30.0,
//               iconSize,
//               fontSize,
//               0.0,
//             ),
//           ),
//         ),
//         const SizedBox(height: 8),
//
//         // Dropdowns
//         Row(
//           children: [
//             Expanded(
//               child: Consumer<MainProvider>(
//                 builder: (context, value, child) {
//                   return buildDropdownField(
//                     'Select Region',
//                     ['Region 1', 'Region 2', 'Region 3'],
//                     value.selectedRegionNotifier,
//                         (value) {},
//                     double.infinity,
//                     height,
//                     fontSize,
//                     iconSize,
//                   );
//                 },
//               ),
//             ),
//             const SizedBox(width: 8),
//             Expanded(
//               child: Consumer<MainProvider>(
//                 builder: (context, value, child) {
//                   return buildDropdownField(
//                     'Select Route',
//                     ['Route 1', 'Route 2', 'Route 3'],
//                     value.selectedRouteNotifier,
//                         (value) {},
//                     double.infinity,
//                     height,
//                     fontSize,
//                     iconSize,
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 8),
//
//         // Search and Replay buttons
//         Row(
//           children: [
//             Expanded(
//               flex: 4,
//               child: buildSearchButton(height, 30, iconSize, fontSize),
//             ),
//             const SizedBox(width: 8),
//             Expanded(
//               flex: 1,
//               child: Consumer<MainProvider>(
//                 builder: (context, value, child) {
//                   return buildReplayButton(value, height, iconSize);
//                 },
//               ),
//             ),
//           ],
//         ),
//       ],
//     );
//   }
//
//   Widget _buildDesktopFilters(BuildContext context, BoxConstraints constraints,
//       double height, double fontSize, double iconSize) {
//     return Container(
//       width: double.infinity,
//       child: Row(
//         children: [
//           Expanded(
//             flex: 3,
//             child: buildSearchField(height, 30, iconSize, fontSize),
//           ),
//           const SizedBox(width: 8),
//           ...buildDateFields(
//             context,
//             Provider.of<MainProvider>(context),
//             height,
//             30.0,
//             iconSize,
//             fontSize,
//             0.0,
//           ).map((widget) => Expanded(flex: 2, child: widget)),
//           const SizedBox(width: 8),
//           Expanded(
//             flex: 2,
//             child: Consumer<MainProvider>(
//               builder: (context, value, child) {
//                 return buildDropdownField(
//                   'Select Region',
//                   ['Region 1', 'Region 2', 'Region 3'],
//                   value.selectedRegionNotifier,
//                       (value) {},
//                   double.infinity,
//                   height,
//                   fontSize,
//                   iconSize,
//                 );
//               },
//             ),
//           ),
//           const SizedBox(width: 8),
//           Expanded(
//             flex: 2,
//             child: Consumer<MainProvider>(
//               builder: (context, value, child) {
//                 return buildDropdownField(
//                   'Select Route',
//                   ['Route 1', 'Route 2', 'Route 3'],
//                   value.selectedRouteNotifier,
//                       (value) {},
//                   double.infinity,
//                   height,
//                   fontSize,
//                   iconSize,
//                 );
//               },
//             ),
//           ),
//           const SizedBox(width: 8),
//           Expanded(
//             flex: 2,
//             child: buildSearchButton(height, 30, iconSize, fontSize),
//           ),
//           const SizedBox(width: 8),
//           SizedBox(
//             width: height,
//             child: Consumer<MainProvider>(
//               builder: (context, value, child) {
//                 return buildReplayButton(value, height, iconSize);
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//   Widget buildDropdownField(
//       String hint,
//       List<String> items,
//       ValueNotifier<String?> selectedValue,
//       Function(String?) onChanged,
//       double width,
//       double height,
//       double fontSize,
//       double iconSize,
//       ) {
//     // Fixed font size for consistency
//     const double fixedFontSize = 14.0;
//
//     return Container(
//       height: height,
//       margin: const EdgeInsets.symmetric(horizontal: 4),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(30),
//         color: whiteFFFF,
//         border: Border.all(color: grey9B9B),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.1),
//             blurRadius: 4,
//             offset: const Offset(0, 2),
//           ),
//           BoxShadow(
//             color: Colors.black.withOpacity(0.2),
//             blurRadius: 6,
//             spreadRadius: -0.25,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: DropdownButtonHideUnderline(
//         child: ButtonTheme(
//           alignedDropdown: true,
//           child: DropdownButton<String>(
//             value: selectedValue.value,
//             isExpanded: true,
//             hint: Text(
//               hint,
//               style: const TextStyle(
//                 fontSize: fixedFontSize,  // Fixed font size
//                 color: grey5454,
//               ),
//               overflow: TextOverflow.ellipsis,
//             ),
//             icon: Icon(
//                 Icons.keyboard_arrow_down,
//                 size: iconSize,
//                 color: grey5454
//             ),
//             style: const TextStyle(
//               fontSize: fixedFontSize,  // Fixed font size
//               color: grey5454,
//             ),
//             dropdownColor: whiteFFFF,
//             padding: const EdgeInsets.symmetric(horizontal: 8.0),
//             items: items.map((String item) {
//               return DropdownMenuItem<String>(
//                 value: item,
//                 child: Text(
//                   item,
//                   style: const TextStyle(
//                     fontSize: fixedFontSize,  // Fixed font size
//                     color: grey5454,
//                   ),
//                   overflow: TextOverflow.ellipsis,
//                 ),
//               );
//             }).toList(),
//             onChanged: onChanged,
//           ),
//         ),
//       ),
//     );
//   }
//
//
//
//   List<Widget> buildDateFields(
//       BuildContext context,
//       MainProvider mProvider,
//       double height,
//       double borderRadius,
//       double iconSize,
//       double fontSize,
//       double width,
//       ) {
//     // Define fixed font size
//     const double fixedFontSize = 14.0;
//
//     return [
//       Container(
//         margin: const EdgeInsets.symmetric(horizontal: 4),
//         child: buildDateField(
//           context,
//           mProvider.formattedCusFromDate,
//               () => mProvider.selectCusFromDate(context),
//           height,
//           borderRadius,
//           iconSize,
//           fixedFontSize,  // Use fixed font size
//           width,
//         ),
//       ),
//       Container(
//         margin: const EdgeInsets.symmetric(horizontal: 4),
//         child: buildDateField(
//           context,
//           mProvider.formattedCusToDate,
//               () => mProvider.selectCusToDate(context),
//           height,
//           borderRadius,
//           iconSize,
//           fixedFontSize,  // Use fixed font size
//           width,
//         ),
//       ),
//       Container(
//         margin: const EdgeInsets.symmetric(horizontal: 4),
//         child: buildDateField(
//           context,
//           mProvider.formattedCusWeek,
//               () => mProvider.selectCusWeekDate(context),
//           height,
//           borderRadius,
//           iconSize,
//           fixedFontSize,  // Use fixed font size
//           width,
//         ),
//       ),
//       Container(
//         margin: const EdgeInsets.symmetric(horizontal: 4),
//         child: buildDateField(
//           context,
//           mProvider.formattedCusMonth,
//               () => mProvider.selectCusMonthDate(context),
//           height,
//           borderRadius,
//           iconSize,
//           fixedFontSize,  // Use fixed font size
//           width,
//         ),
//       ),
//     ];
//   }
//
//   Widget buildDateField(
//       BuildContext context,
//       String dateText,
//       VoidCallback onTap,
//       double height,
//       double borderRadius,
//       double iconSize,
//       double fontSize,
//       double? width,
//       ) {
//     return Container(
//       height: height,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(borderRadius),
//         color: whiteFFFF,
//         border: Border.all(color: grey9B9B),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.1),
//             blurRadius: 4,
//             offset: const Offset(0, 2),
//           ),
//           BoxShadow(
//             color: Colors.black.withOpacity(0.2),
//             blurRadius: 6,
//             spreadRadius: -0.25,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Material(
//         color: Colors.transparent,
//         child: InkWell(
//           onTap: onTap,
//           borderRadius: BorderRadius.circular(borderRadius),
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 8.0),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Icon(
//                     Icons.calendar_month_outlined,
//                     size: iconSize,
//                     color: grey5454
//                 ),
//                 const SizedBox(width: 4),
//                 Expanded(
//                   child: Text(
//                     dateText,
//                     style: const TextStyle(
//                       fontSize: 14.0,  // Hardcoded to exactly 14
//                       color: grey5454,
//                     ),
//                     overflow: TextOverflow.ellipsis,
//                     textAlign: TextAlign.center,  // Center align the text
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget buildSearchButton(double height, double borderRadius, double iconSize, double fontSize) {
//     const double fixedFontSize = 14.0;
//     const double fixedIconSize = 18.0;
//     return Container(
//       height: height,
//       // padding: const EdgeInsets.symmetric(horizontal: 12),
//       decoration: BoxDecoration(
//         color: blue3F9D,
//         borderRadius: BorderRadius.circular(borderRadius),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.1),
//             blurRadius: 4,
//             offset: const Offset(0, 2),
//           ),
//           BoxShadow(
//             color: Colors.black.withOpacity(0.2),
//             blurRadius: 6,
//             spreadRadius: -0.25,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: const Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(Icons.search, color: whiteFFFF, size: fixedIconSize),
//
//           Text_Widget(
//             text: "Search",
//             fontSize: fixedFontSize,
//             fontweight: FontWeight.w500,
//             color: Colors.white,
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget buildReplayButton(MainProvider value, double size, double iconSize) {
//     return InkWell(
//       onTap: () {
//         value.rePlayCus();
//       },
//       child: Container(
//         width: size,
//         height: size,
//         decoration: BoxDecoration(
//           shape: BoxShape.circle,
//           color: blue3F9D,
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.1),
//               blurRadius: 4,
//               offset: const Offset(0, 2),
//             ),
//             BoxShadow(
//               color: Colors.black.withOpacity(0.2),
//               blurRadius: 6,
//               spreadRadius: -0.25,
//               offset: const Offset(0, 4),
//             ),
//           ],
//         ),
//         child: Icon(Icons.replay, color: whiteFFFF, size: iconSize),
//       ),
//     );
//   }
//
//   Widget _getContentForSelectedCategory(String category,MainProvider mProvider) {
//     switch (category) {
//       case "Call Back":
//         return const PendingTaskCallBack();
//       case "Assigned to Call Center":
//         return const Expanded(child: CustomTabsForAssignedToCallCenter());
//       case "Cancelled Orders":
//         return const PendingTaskCancelledOrders();
//       default:
//         return const Center(child: Text("No Orders Available"));
//     }
//   }
//
//   Widget buildSearchField(double height, double borderRadius, double iconSize, double fontSize) {
//     return Container(
//       height: height,
//       margin: const EdgeInsets.symmetric(horizontal: 4),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(borderRadius),
//         color: whiteFFFF,
//         border: Border.all(color: grey9B9B),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.1),
//             blurRadius: 4,
//             offset: const Offset(0, 2),
//           ),
//           BoxShadow(
//             color: Colors.black.withOpacity(0.2),
//             blurRadius: 6,
//             spreadRadius: -0.25,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: TextField(
//         style: TextStyle(fontSize: fontSize),
//         decoration: InputDecoration(
//           prefixIcon: Icon(Icons.search, color: grey9B9B, size: iconSize),
//           hintText: "Search Customer Name , Id",
//           hintStyle: TextStyle(color: grey9B9B, fontSize: fontSize),
//           filled: true,
//           fillColor: Colors.white,
//           contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 8),
//           alignLabelWithHint: true,
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(borderRadius),
//             borderSide: BorderSide.none,
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget buildPagination(BuildContext context, MainProvider mProvider) {
//     return Consumer<MainProvider>(
//       builder: (context, val, child) {
//         return Container(
//           padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//           decoration: const BoxDecoration(
//             color: whiteFFFF,
//           ),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               _paginationButton(
//                 icon: Icons.arrow_back_ios_rounded,
//                 onTap: mProvider.previousPage,
//               ),
//               sizedBoxWT5,
//               _buildPageNumbers(mProvider),
//               sizedBoxWT5,
//               _paginationButton(
//                 icon: Icons.arrow_forward_ios_rounded,
//                 onTap: mProvider.nextPage,
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
//
//   Widget _paginationButton({required IconData icon, required VoidCallback onTap}) {
//     return InkWell(
//       onTap: onTap,
//       child: Icon(icon, size: 15),
//     );
//   }
//
//   Widget _buildPageNumbers(MainProvider mProvider) {
//     List<Widget> pageNumbers = [];
//     for (int i = 1; i <= mProvider.totalPages; i++) {
//       pageNumbers.add(Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 4.0),
//         child: Text(
//           '$i',
//           style: TextStyle(
//             fontWeight: i == mProvider.currentPage ? FontWeight.bold : FontWeight.normal,
//             color: i == mProvider.currentPage ? const Color(0xffEE2724) : Colors.black,
//           ),
//         ),
//       ));
//     }
//     return Row(children: pageNumbers);
//   }
//
//   // Add these methods to your PendingTaskHomeScreen class
//
//   Widget _buildTabsSection(BuildContext context) {
//     final mProvider = Provider.of<MainProvider>(context);
//     return CustomPendingTaskTabs(
//       onCategorySelected: (category) => mProvider.setSelectedCategory(category),
//       pendingTasksFrom: false,
//     );
//   }
//
//   Widget _buildContent(BuildContext context) {
//     final mProvider = Provider.of<MainProvider>(context);
//     return _getContentForSelectedCategory(
//       mProvider.selectedPTCategory,
//       mProvider,
//     );
//   }
//
//   Widget _buildPagination(BuildContext context) {
//     return Consumer<MainProvider>(
//       builder: (context, mProvider, child) {
//         return Container(
//           padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//           decoration: const BoxDecoration(
//             color: whiteFFFF,
//           ),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               _paginationButton(
//                 icon: Icons.arrow_back_ios_rounded,
//                 onTap: mProvider.previousPage,
//               ),
//               sizedBoxWT5,
//               _buildPageNumbers(mProvider),
//               sizedBoxWT5,
//               _paginationButton(
//                 icon: Icons.arrow_forward_ios_rounded,
//                 onTap: mProvider.nextPage,
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
//
// }
