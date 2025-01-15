import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/dashboardScreenControllerForGM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/generalcontroller.dart';
import 'package:riviere/Providers/MainProvider.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Constants/my_functions.dart';
import '../../../../../../Widgets/searchBar_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../SalesManager/Widgets/custom_autocomplete_search.dart';
import '../../../../Widgets/regionFilterButton.dart';

class RouteScreenGM extends StatelessWidget {
  const RouteScreenGM({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenControllerForGM>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final List<String> Route = [
      '101',
      '102',
      '103',
      '104',
      '105',

    ];
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            sizedBoxHT10,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 17),
              child: Container(
                height: 60,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                        color: CupertinoColors.inactiveGray.withOpacity(0.34))),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    InkWell(
                      onTap: () {
                        provider.backToPreviousScreen();
                      },
                      child: Container(
                        height: 30,
                        width: 30,
                        decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(
                                color: CupertinoColors.inactiveGray
                                    .withOpacity(0.34)),
                            shape: BoxShape.circle),
                        child: Icon(
                          Icons.arrow_back_ios_new,
                          color: grey4F4F,
                          size: 16,
                        ),
                      ),
                    ),
                    sizedBoxWT15,
                    Expanded(
                      flex: 3,
                      child: Text_Widget(
                        text: "Route",
                        fontSize: 13,
                        fontweight: FontWeight.w600,
                        color: black1111,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 4,
              ),
              child: Container(
                width: width,
                height: height,
                decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                        color: CupertinoColors.inactiveGray.withOpacity(0.34))),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 9, vertical: 10),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Consumer<GeneralController>(
                            builder: (context, generalValue, child) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 2),
                            child: Row(
                              children: [
                                RegionFilterButton(
                                  label: "All",
                                  isSelected:
                                      generalValue.selectedFilterBtn == "All",
                                  onTap: () =>
                                      generalValue.updateFilterBtn("All "),
                                ),
                                sizedBoxWT10,
                                RegionFilterButton(
                                  label: "Dubai",
                                  isSelected:
                                      generalValue.selectedFilterBtn == "Dubai",
                                  onTap: () =>
                                      generalValue.updateFilterBtn("Dubai"),
                                ),
                                sizedBoxWT10,
                                RegionFilterButton(
                                  label: "Abu Dhabi",
                                  isSelected: generalValue.selectedFilterBtn ==
                                      "Abu Dhabi",
                                  onTap: () =>
                                      generalValue.updateFilterBtn("Abu Dhabi"),
                                ),
                                sizedBoxWT10,
                                RegionFilterButton(
                                  label: "Al Ain",
                                  isSelected: generalValue.selectedFilterBtn ==
                                      "Al Ain",
                                  onTap: () =>
                                      generalValue.updateFilterBtn("Al Ain"),
                                ),
                                sizedBoxWT10,
                                RegionFilterButton(
                                  label: "Sharjah",
                                  isSelected: generalValue.selectedFilterBtn ==
                                      "Sharjah",
                                  onTap: () =>
                                      generalValue.updateFilterBtn("Sharjah"),
                                ),
                                sizedBoxWT10,
                                RegionFilterButton(
                                  label: "Ajman",
                                  isSelected:
                                      generalValue.selectedFilterBtn == "Ajman",
                                  onTap: () =>
                                      generalValue.updateFilterBtn("Ajman"),
                                ),
                              ],
                            ),
                          );
                        }),
                        sizedBoxHT10,
                        Row(
                          children: [
                            // Container(
                            //   width: width / 3.3,
                            //   height: height / 14,
                            //   decoration: BoxDecoration(
                            //     color: transparent,
                            //     borderRadius: BorderRadius.circular(10),
                            //     border: Border.all(
                            //         color: Color(0xFF9B9B9B), width: 0.34),
                            //   ),
                            //   child: TextField(
                            //     decoration: InputDecoration(
                            //       prefixIcon: Icon(Icons.search,
                            //           color: grey9B9B, size: 20),
                            //       hintText: "Search Route",
                            //       hintStyle:
                            //           TextStyle(color: grey9B9B, fontSize: 16),
                            //       filled: true,
                            //       fillColor: Colors.transparent,
                            //       contentPadding: const EdgeInsets.symmetric(
                            //           vertical: 0, horizontal: 16),
                            //       alignLabelWithHint: true,
                            //       border: OutlineInputBorder(
                            //         borderRadius: BorderRadius.circular(30),
                            //         borderSide: BorderSide.none,
                            //       ),
                            //     ),
                            //   ),
                            // ),
                            ///
                            // Expanded(child:
                            // SizedBox(
                            //   child: SearchBar_Widget(
                            //     length: width / 4,
                            //     borderRadius: width / 160,
                            //     borderColor: whiteEBEB,
                            //     label: 'Search Route',
                            //     iconSize: width / 80,
                            //     iconColor: grey8787,
                            //     fontSize: 16,
                            //     textColor: grey8787,
                            //   ),
                            //
                            // ),
                            // ),
                            ///
                            Container(
                              width: 524,
                              decoration: BoxDecoration(
                                color: whiteF5F5,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child:
                             CustomSearchAutocomplete(
                                hintText: 'Search Route',
                                options: [
                                  'Route 1',
                                  'Route 2',
                                  'Route 3',
                                  'Route 4',
                                  'Route 5',
                                  'Main Route',
                                  'Secondary Route',
                                ],
                                onSelected: (String selection) {
                                  // Handle the selected option
                                  print('Selected route: $selection');
                                },
                                borderRadius: 12.0,
                                borderColor: whiteEBEB,
                                backgroundColor: Colors.white,
                                hintTextStyle: TextStyle(color: Colors.grey, fontSize: 16),
                                optionStyle: TextStyle(color: Colors.black, fontSize: 14),
                              ),


                            )
                          ],
                        ),
                        sizedBoxHT12,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            SizedBox(
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    height: 12,
                                    width: 12,
                                    decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: blueDBF3,
                                        border: Border.all(
                                            color: black0000.withOpacity(0.04),
                                            width: 1)),
                                  ),
                                  SizedBox(
                                    width: 3,
                                  ),
                                  Text("Total",
                                      style: GoogleFonts.inter(
                                        color: grey5454,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ))
                                ],
                              ),
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            SizedBox(
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    height: 12,
                                    width: 12,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: green34C7,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 3,
                                  ),
                                  Text("Delivered",
                                      style: GoogleFonts.inter(
                                        color: grey5454,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ))
                                ],
                              ),
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            SizedBox(
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    height: 12,
                                    width: 12,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: blue32AD,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 3,
                                  ),
                                  Text("Pending",
                                      style: GoogleFonts.inter(
                                        color: grey5454,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ))
                                ],
                              ),
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            SizedBox(
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    height: 12,
                                    width: 12,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: redFF3B30,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 3,
                                  ),
                                  Text("Cancelled",
                                      style: GoogleFonts.inter(
                                        color: grey5454,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ))
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 12,
                        ),
                        Consumer<MainProvider>(
                          builder: (context, provider, _) {
                            return SizedBox(
                              child: ListView.separated(
                                separatorBuilder:
                                    (BuildContext context, int index) {
                                  return SizedBox(
                                    height: 10,
                                  );
                                },
                                itemCount: provider.routeProgressBars.length,
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                itemBuilder: (context, index) {
                                  final progressBarItem =
                                      provider.routeProgressBars[index];
                                  return InkWell(
                                    onTap: () {
                                      // callNext(const RouteDetailsScreen(), context);
                                    },
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        // Progress Bar for each item
                                        Container(
                                          width: width,
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 8, vertical: 10),
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(6),
                                              color: whiteFFFF),
                                          child: Row(
                                            children: [
                                              Container(
                                                // height:30,
                                                // width:30,
                                                padding: EdgeInsets.all(5),
                                                decoration: BoxDecoration(
                                                  color: blue008E
                                                      .withOpacity(0.15),
                                                  shape: BoxShape.circle,
                                                ),
                                                child: Image.asset(
                                                  "assets/images/routeimg.png",
                                                  scale: 4,
                                                ),
                                              ),
                                              SizedBox(
                                                width: 5,
                                              ),
                                              Text("Route 102",
                                                  style: GoogleFonts.inter(
                                                    color: black1111,
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 12,
                                                  )),
                                              SizedBox(
                                                width: 5,
                                              ),
                                              Expanded(
                                                child: Stack(
                                                  children: [
                                                    Container(
                                                      width: width / 1.5,
                                                      height: 30,
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(4),
                                                        color: Colors.grey[300],
                                                      ),
                                                    ),
                                                    Row(
                                                      children: [
                                                        // First Section
                                                        Expanded(
                                                          flex: progressBarItem
                                                              .percentage1
                                                              .toInt(),
                                                          child: Container(
                                                            height: 30,
                                                            decoration:
                                                                BoxDecoration(
                                                              color: green34C7,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .horizontal(
                                                                left: Radius
                                                                    .circular(
                                                                        4),
                                                                right: Radius
                                                                    .circular(
                                                                  progressBarItem.percentage2 ==
                                                                              0 &&
                                                                          progressBarItem.percentage3 ==
                                                                              0
                                                                      ? 4
                                                                      : 0,
                                                                ),
                                                              ),
                                                            ),
                                                            child: Align(
                                                              alignment: Alignment
                                                                  .centerLeft,
                                                              child: progressBarItem
                                                                          .percentage1 !=
                                                                      0
                                                                  ? Padding(
                                                                      padding: const EdgeInsets
                                                                          .only(
                                                                          left:
                                                                              3),
                                                                      child: Text(
                                                                          "${progressBarItem.percentage1.toStringAsFixed(0)}",
                                                                          style:
                                                                              GoogleFonts.inter(
                                                                            color:
                                                                                whiteFFFF,
                                                                            fontWeight:
                                                                                FontWeight.w600,
                                                                            fontSize:
                                                                                12,
                                                                          )),
                                                                    )
                                                                  : SizedBox(),
                                                            ),
                                                          ),
                                                        ),
                                                        // Second Section
                                                        Expanded(
                                                          flex: progressBarItem
                                                              .percentage2
                                                              .toInt(),
                                                          child: Container(
                                                            height: 30,
                                                            color: redFF3B30,
                                                            child: Align(
                                                              alignment: Alignment
                                                                  .centerLeft,
                                                              child: progressBarItem
                                                                          .percentage2 !=
                                                                      0
                                                                  ? Padding(
                                                                      padding: const EdgeInsets
                                                                          .only(
                                                                          left:
                                                                              3),
                                                                      child: Text(
                                                                          "${progressBarItem.percentage2.toStringAsFixed(0)}",
                                                                          style:
                                                                              GoogleFonts.inter(
                                                                            color:
                                                                                whiteFFFF,
                                                                            fontWeight:
                                                                                FontWeight.w600,
                                                                            fontSize:
                                                                                12,
                                                                          )),
                                                                    )
                                                                  : SizedBox(),
                                                            ),
                                                          ),
                                                        ),
                                                        // Third Section
                                                        Expanded(
                                                          flex: progressBarItem
                                                              .percentage3
                                                              .toInt(),
                                                          child: Container(
                                                            height: 30,
                                                            decoration:
                                                                BoxDecoration(
                                                              color: blue32AD,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .horizontal(
                                                                right: Radius
                                                                    .circular(
                                                                        4),
                                                                left: Radius
                                                                    .circular(
                                                                  progressBarItem.percentage1 ==
                                                                              0 &&
                                                                          progressBarItem.percentage2 ==
                                                                              0
                                                                      ? 4
                                                                      : 0,
                                                                ),
                                                              ),
                                                            ),
                                                            child: Align(
                                                              alignment: Alignment
                                                                  .centerLeft,
                                                              child: progressBarItem
                                                                          .percentage3 !=
                                                                      0
                                                                  ? Padding(
                                                                      padding: const EdgeInsets
                                                                          .only(
                                                                          left:
                                                                              3),
                                                                      child: Text(
                                                                          "${progressBarItem.percentage3.toStringAsFixed(0)}",
                                                                          style:
                                                                              GoogleFonts.inter(
                                                                            color:
                                                                                whiteFFFF,
                                                                            fontWeight:
                                                                                FontWeight.w600,
                                                                            fontSize:
                                                                                12,
                                                                          )),
                                                                    )
                                                                  : SizedBox(),
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              SizedBox(
                                                width: 5,
                                              ),
                                              Container(
                                                // height: 10,
                                                padding: EdgeInsets.symmetric(
                                                    horizontal: 8, vertical: 5),
                                                decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                    color: blueDBF3),
                                                child: Text("180",
                                                    style: GoogleFonts.inter(
                                                      color: black1111,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 12,
                                                    )),
                                              )
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class CustomSearchAutocomplete extends StatelessWidget {
  final String hintText;
  final List<String> options;
  final void Function(String) onSelected;
  final double borderRadius;
  final Color? borderColor;
  final Color? backgroundColor;
  final TextStyle? hintTextStyle;
  final TextStyle? optionStyle;

  const CustomSearchAutocomplete({
    super.key,
    required this.hintText,
    required this.options,
    required this.onSelected,
    this.borderRadius = 8.0,
    this.borderColor,
    this.backgroundColor,
    this.hintTextStyle,
    this.optionStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: backgroundColor ?? Colors.white,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(color: borderColor ?? greyEBEB),
      ),
      child: Autocomplete<String>(
        optionsBuilder: (TextEditingValue textEditingValue) {
          if (textEditingValue.text.isEmpty) {
            return options;
          }
          return options.where((String option) {
            return option
                .toLowerCase()
                .contains(textEditingValue.text.toLowerCase());
          });
        },
        fieldViewBuilder: (
            BuildContext context,
            TextEditingController fieldTextEditingController,
            FocusNode fieldFocusNode,
            VoidCallback onFieldSubmitted,
            ) {
          return TextField(
            focusNode: fieldFocusNode,
            controller: fieldTextEditingController,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.search, color: Colors.grey),
              hintText: hintText,
              hintStyle: hintTextStyle ??
                  GoogleFonts.poppins(
                    textStyle: const TextStyle(
                      color: Colors.grey,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(borderRadius),
                borderSide: BorderSide(width: 0.5, color: Colors.transparent),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(borderRadius),
                borderSide: BorderSide(width: 0.5, color: Colors.transparent),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(borderRadius),
                borderSide: BorderSide(width: 0.5, color: Colors.transparent),
              ),
            ),
          );
        },
        onSelected: onSelected,
          optionsViewBuilder: (
              BuildContext context,
              AutocompleteOnSelected<String> onSelected,
              Iterable<String> options,
              ) {
            return Align(
              alignment: Alignment.topLeft,
              child: Material(
                color: backgroundColor ?? Colors.white,
                child: Container(
                  width: MediaQuery.of(context).size.width - 30,
                  constraints: BoxConstraints(
                    maxHeight: 200, // Adjust the maximum height as needed
                  ),
                  child: ListView.builder(
                    padding: const EdgeInsets.all(10.0),
                    itemCount: options.length,
                    itemBuilder: (BuildContext context, int index) {
                      final String option = options.elementAt(index);
                      return GestureDetector(
                        onTap: () => onSelected(option),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: Text(
                            option,
                            style: optionStyle ??
                                const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF545454),
                                ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            );
          }
///
        // optionsViewBuilder: (
        //     BuildContext context,
        //     AutocompleteOnSelected<String> onSelected,
        //     Iterable<String> options,
        //     ) {
        //   return Align(
        //     alignment: Alignment.topLeft,
        //     child: Material(
        //       color: backgroundColor ?? Colors.white,
        //       child: Container(
        //         width: MediaQuery.of(context).size.width - 30,
        //         height: 50,
        //         child: ListView.builder(
        //           padding: const EdgeInsets.all(10.0),
        //           itemCount: options.length,
        //           itemBuilder: (BuildContext context, int index) {
        //             final String option = options.elementAt(index);
        //             return GestureDetector(
        //               onTap: () => onSelected(option),
        //               child: Container(
        //                 padding: const EdgeInsets.symmetric(vertical: 10),
        //                 child: Text(
        //                   option,
        //                   style: optionStyle ??
        //                       const TextStyle(
        //                         fontSize: 14,
        //                         fontWeight: FontWeight.w500,
        //                         color:  Color(0xFF545454),
        //                         // color:  Color,
        //                       ),
        //                 ),
        //               ),
        //             );
        //           },
        //         ),
        //       ),
        //     ),
        //   );
        // },
      ),
    );
  }
}
