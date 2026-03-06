import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/salesManager_Widget_Screen.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/widgets/approvedFOCRequestsScreen.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/searchBar_Widget.dart';
import '../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Widgets/CustomTabBar_ForRoute.dart';
import '../../controllers/salesManager/salesManagerMainProvider.dart';
import '../../modalClass/MissingAndExcessModel.dart';

class MissingExcessAdjustmentScreen extends StatelessWidget {
  String regionId;
  MissingExcessAdjustmentScreen({super.key, required this.regionId});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    MainProvider mainPro = MainProvider();
    return Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
          title: "Missing / Excess Adjustments",
          fontSize: 16,
          fontWeight: wt500,
          onBackPressed: () {
            Navigator.pop(context);
          },
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Consumer<MainProvider>(builder: (context58, value, child) {
              String selectedCategory =
                  value.selectedRouteCategoryForMissingOrExcessAdjust;

              return Column(
                children: [
                  Consumer<SalesManagerMainProvider>(
                      builder: (context58, salesManagerPro, child) {
                    return CustomToggleSwitchForRoute(
                      categories: const ['Missing', 'Excess'],
                      selectedCategory: selectedCategory,
                      onCategorySelected: (category) {
                        if (salesManagerPro.isLoadingMissing) {
                          print("Still loading... ignoring duplicate click");
                          return;
                        }
                        if (category == "Missing") {
                          value.resetShortageToDefault();
                        }
                        value
                            .setRouteCategoryForMissingOrExcessAdjust(category);
                        DateTime day = DateTime.now();
                        DateTime firstDate =
                            DateTime(day.year, day.month, day.day);
                        DateTime endDate = firstDate.add(const Duration(
                            hours: 23, seconds: 59, minutes: 59));
                        if (category == "Excess") {
                          salesManagerPro.fetchExcessProducts(
                              firstDate, endDate, regionId, 'All','route');
                          salesManagerPro.clearExcessControllers();
                        } else {
                          salesManagerPro.clearMissingControllers();
                          salesManagerPro.fetchMissingProducts(firstDate,
                              endDate, regionId, 'All', 'route', "Pending");
                        }
                      },
                      onToggleIndexChanged: (index) {
                        value.setPageIndex;
                      },
                    );
                  }),

                  sizedBoxHT15,
                  // Consumer<SalesManagerMainProvider>(
                  //   builder: (context32, salesManagerPro, child) {
                  //     return Container(
                  //       width: width,
                  //       height: 40,
                  //       padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                  //       decoration: BoxDecoration(
                  //         color: Colors.white,
                  //         border: Border.all(color: Colors.white),
                  //         borderRadius: BorderRadius.circular(14),
                  //       ),
                  //       child: TypeAheadField<RoutesForSalesManagerModel>(
                  //         builder: (context, controller, focusNode) {
                  //           // Initialize controller with the selected route
                  //           controller.text = salesManagerPro.selectedRoute.isNotEmpty ? salesManagerPro.selectedRoute : '';
                  //           return TextField(
                  //             controller: controller,
                  //             focusNode: focusNode,
                  //             style: GoogleFonts.poppins(
                  //               fontSize: 14,
                  //               color: Colors.black,
                  //             ),
                  //             decoration: InputDecoration(
                  //               hintText: "Route",
                  //               hintStyle: GoogleFonts.poppins(
                  //                 height: 1.4,
                  //                 fontSize: 14,
                  //                 color: Colors.black,
                  //               ),
                  //               border: InputBorder.none,
                  //               contentPadding: const EdgeInsets.symmetric(vertical: 8),
                  //               suffixIcon: const Icon(Icons.keyboard_arrow_down), // Dropdown icon
                  //             ),
                  //             // Prevent re-selection of the same route
                  //             onTap: () {
                  //               // Clear the controller text to allow fresh suggestions
                  //               if (controller.text == salesManagerPro.selectedRoute) {
                  //                 controller.clear();
                  //               }
                  //             },
                  //           );
                  //         },
                  //         constraints: const BoxConstraints(maxHeight: 200), // Scrollable suggestion height
                  //         decorationBuilder: (context, child) {
                  //           return Container(
                  //             decoration: BoxDecoration(
                  //               color: Colors.white,
                  //               borderRadius: BorderRadius.circular(14),
                  //               boxShadow: [
                  //                 BoxShadow(
                  //                   color: Colors.black.withOpacity(0.1),
                  //                   spreadRadius: 1,
                  //                   blurRadius: 4,
                  //                   offset: const Offset(0, 2),
                  //                 ),
                  //               ],
                  //             ),
                  //             child: child,
                  //           );
                  //         },
                  //         suggestionsCallback: (pattern) async {
                  //           // Return Future<List> for compatibility
                  //           return salesManagerPro.salesManagerRoutes
                  //               .where((route) => route.routeName.toLowerCase().contains(pattern.toLowerCase()))
                  //               .toList();
                  //         },
                  //         itemBuilder: (context, RoutesForSalesManagerModel suggestion) {
                  //           return ListTile(
                  //             title: Text(
                  //               suggestion.routeName,
                  //               style: const TextStyle(
                  //                 fontSize: 14,
                  //                 fontFamily: "Poppins",
                  //                 color: Colors.black,
                  //               ),
                  //             ),
                  //           );
                  //         },
                  //         onSelected: (RoutesForSalesManagerModel suggestion) {
                  //           // Update the selected route
                  //           salesManagerPro.selectRouteNumber(suggestion.routeName);
                  //           DateTime day = DateTime.now();
                  //           DateTime firstDate = DateTime(day.year, day.month, day.day);
                  //           DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                  //           if (value.selectedRouteCategoryForMissingOrExcessAdjust == "Missing") {
                  //             salesManagerPro.fetchMissingProducts(firstDate, endDate, regionId, suggestion.routeName,"Pending");
                  //           } else {
                  //             salesManagerPro.fetchExcessProducts(firstDate, endDate, regionId, suggestion.routeName);
                  //           }
                  //           // Close the suggestions after selection to prevent re-selection
                  //           FocusScope.of(context).unfocus();
                  //         },
                  //         emptyBuilder: (context) => const Padding(
                  //           padding: EdgeInsets.all(8.0),
                  //           child: Text(
                  //             'No routes found',
                  //             style: TextStyle(
                  //               fontSize: 14,
                  //               fontFamily: "Poppins",
                  //               color: Colors.black,
                  //             ),
                  //           ),
                  //         ),
                  //         // Disable multiple selections explicitly
                  //         hideOnEmpty: true,
                  //         hideOnError: true,
                  //         hideOnLoading: true,
                  //         // Ensure suggestions are shown only when typing
                  //         // suggestionsController: (controller) {
                  //         //   controller.close(); // Close suggestions after selection
                  //         // },
                  //       ),
                  //     );
                  //   },
                  // ),
                  Consumer2<SalesManagerMainProvider,MainProvider>(
                    builder: (context32, salesManagerPro,mainPro, child) {
                      return Container(
                        width: width,
                        height: 40,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 15, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(color: Colors.white),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: TypeAheadField(
                          builder: (context, controller, focusNode) {
                            controller.text =
                                salesManagerPro.selectedName.isNotEmpty
                                    ? salesManagerPro.selectedName
                                    : '';

                            return TextField(
                              controller: controller,
                              focusNode: focusNode,
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                color: Colors.black,
                              ),
                              decoration: InputDecoration(
                                hintText: "Route / Staff",
                                hintStyle: GoogleFonts.poppins(
                                  height: 1.4,
                                  fontSize: 14,
                                  color: Colors.black,
                                ),
                                border: InputBorder.none,
                                contentPadding:
                                    const EdgeInsets.symmetric(vertical: 8),
                                suffixIcon:
                                    const Icon(Icons.keyboard_arrow_down),
                              ),
                              onTap: () {
                                if (controller.text ==
                                    salesManagerPro.selectedName) {
                                  controller.clear();
                                }
                              },
                            );
                          },
                          constraints: const BoxConstraints(maxHeight: 200),
                          decorationBuilder: (context, child) {
                            return Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(14),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    spreadRadius: 1,
                                    blurRadius: 4,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: child,
                            );
                          },
                          suggestionsCallback: (pattern) async {
                            if (pattern.isEmpty || pattern == salesManagerPro.selectedName) {
                              return salesManagerPro.combinedRouteAndStaffList;
                            }

                            return salesManagerPro.combinedRouteAndStaffList
                                .where((item) => item.displayName
                                    .toLowerCase()
                                    .contains(pattern.toLowerCase()))
                                .toList();
                          },
                          itemBuilder: (context, suggestion) {
                            return ListTile(
                              title: Text(
                                suggestion.displayName,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontFamily: "Poppins",
                                  color: Colors.black,
                                ),
                              ),
                            );
                          },
                          onSelected: (suggestion) {
                            if (suggestion.type == 'route') {
                              salesManagerPro.selectRouteNumber(
                                  suggestion.displayName,
                                  type: suggestion.type, displayName:suggestion.displayName, );
                            }
                            else{
                              salesManagerPro.selectRouteNumber(
                                  suggestion.id,
                                  type: suggestion.type,displayName: suggestion.displayName,);
                            }

                            DateTime day = DateTime.now();
                            DateTime firstDate =
                                DateTime(day.year, day.month, day.day);
                            print(mainPro.selectedShortageSubTab);
                            print('mainPro.selectedShortageSubTab');
                            DateTime endDate = firstDate.add(const Duration(
                                hours: 23, minutes: 59, seconds: 59));
                            if (suggestion.type == 'route') {
                              if (value
                                      .selectedRouteCategoryForMissingOrExcessAdjust ==
                                  "Missing") {
                                salesManagerPro.fetchMissingProducts(
                                    firstDate,
                                    endDate,
                                    regionId,
                                    suggestion.displayName,
                                    suggestion.type,
                                    mainPro.selectedShortageSubTab);
                                salesManagerPro.fetchMissingCounts(
                                    firstDate,
                                    endDate,
                                    regionId,
                                    suggestion.displayName,
                                    suggestion.type,);
                              } else {
                                salesManagerPro.fetchExcessProducts(firstDate,
                                    endDate, regionId, suggestion.displayName,suggestion.type);
                              }
                            } else {
                              if (value
                                      .selectedRouteCategoryForMissingOrExcessAdjust ==
                                  "Missing") {
                                salesManagerPro.fetchMissingProducts(
                                    firstDate,
                                    endDate,
                                    regionId,
                                    suggestion.id,
                                    suggestion.type,
                                    mainPro.selectedShortageSubTab);
                                salesManagerPro.fetchMissingCounts(
                                    firstDate,
                                    endDate,
                                    regionId,
                                    suggestion.id,
                                    suggestion.type,
                                );
                              } else {
                                salesManagerPro.fetchExcessProducts(firstDate,
                                    endDate, regionId, suggestion.id,suggestion.type);
                              }
                            }
                            FocusScope.of(context).unfocus();
                          },
                          emptyBuilder: (context) => const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              'No routes found',
                              style: TextStyle(
                                fontSize: 14,
                                fontFamily: "Poppins",
                                color: Colors.black,
                              ),
                            ),
                          ),
                          hideOnEmpty: true,
                          hideOnError: true,
                          hideOnLoading: true,
                        ),
                      );
                    },
                  ),
                  _getContentForSelectedCategoryForMissingOrExcess(
                      value.selectedRouteCategoryForMissingOrExcessAdjust,
                      regionId,
                      context)
                ],
              );
            }),
          ),
        ));
  }
}

Widget _getContentForSelectedCategoryForMissingOrExcess(
    String category, String regionId, BuildContext context) {
  switch (category) {
    case "Missing":
      return missingViewScreen(context, regionId);
    case "Excess":
      return excessViewScreen(context, regionId);
    default:
      return const Center(child: Text("No Data Available"));
  }
}

class DropDownButton_Widget extends StatefulWidget {
  final List<String> items;
  final double? fontSize;
  final String? label;
  final Color? textColor;
  final String? title;
  final FontWeight? fontWeight;
  final String? initialValue;
  final Function(String?)? onChanged;
  final Alignment? titleAlignment;
  final TextStyle? itemStyle;
  final bool showPrefixIcon;
  final double? width;
  final Color? borderColor;
  final double? borderRadius;
  final double? height;

  const DropDownButton_Widget(
      {super.key,
      required this.items,
      this.fontSize,
      this.label,
      this.title,
      this.textColor,
      this.fontWeight,
      this.initialValue,
      this.onChanged,
      this.titleAlignment,
      this.itemStyle,
      this.showPrefixIcon = false,
      this.width,
      this.borderColor,
      this.borderRadius,
      this.height});

  @override
  State<DropDownButton_Widget> createState() => _DropDownButton_WidgetState();
}

class _DropDownButton_WidgetState extends State<DropDownButton_Widget> {
  String? selectedBuilding;

  @override
  void initState() {
    super.initState();
    selectedBuilding = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (widget.title != null)
          Align(
            alignment: widget.titleAlignment ?? const Alignment(-0.88, 0),
            child: Text(
              widget.title!,
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  color: grey5454,
                  fontSize: font13,
                  fontWeight: wt400,
                ),
              ),
            ),
          ),
        if (widget.title != null) const SizedBox(height: 1),
        Container(
          height: widget.height ?? 45,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 10),
            border: Border.all(color: widget.borderColor ?? Colors.transparent),
          ),
          child: DropdownButtonFormField<String>(
            decoration: InputDecoration(
              prefixIcon: widget.showPrefixIcon
                  ? Image.asset('assets/icons/coupan.png', scale: 4)
                  : null,
              hintStyle: TextStyle(
                color: grey9B9B,
                fontSize: font14,
                fontWeight: FontWeight.w400,
              ),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(
                vertical: 5,
                horizontal: 12,
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: Colors.transparent),
                borderRadius: BorderRadius.circular(widget.borderRadius ?? 15),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(widget.borderRadius ?? 15),
              ),
            ),
            hint: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                widget.label ?? "",
                style: TextStyle(
                  color: widget.textColor ?? grey9B9B,
                  fontSize: widget.fontSize ?? font14,
                  fontWeight: widget.fontWeight ?? FontWeight.w400,
                ),
              ),
            ),
            value: selectedBuilding,
            isExpanded: true,
            icon: const Icon(
              Icons.keyboard_arrow_down_outlined,
              color: Colors.black,
            ),
            iconSize: 24,
            style: widget.itemStyle ??
                GoogleFonts.poppins(
                  textStyle: TextStyle(color: black0000, fontSize: font12),
                ),
            onChanged: (String? newValue) {
              setState(() {
                selectedBuilding = newValue;
              });
              if (widget.onChanged != null) {
                widget.onChanged!(newValue);
              }
            },
            items: widget.items.map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(
                  value,
                  style: TextStyle(fontSize: font12),
                ),
              );
            }).toList(),
            dropdownColor: whiteFFFF,
          ),
        ),
      ],
    );
  }
}
