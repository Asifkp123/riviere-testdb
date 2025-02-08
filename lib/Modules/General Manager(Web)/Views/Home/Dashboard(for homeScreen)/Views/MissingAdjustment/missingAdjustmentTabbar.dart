import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/dashboardScreenControllerForGM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/generalcontroller.dart';

import '../../../../../../../Constants/SizedBox.dart';
import '../../../../../../../Constants/myColors.dart';
import '../../../../../../../Providers/MainProvider.dart';
import '../../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../Widgets/routeDropDownGM.dart';
import 'Widget/ExcessListGM.dart';
import 'Widget/MissingListGM.dart';

class MissingAdjustmentTabbar extends StatelessWidget {
  MissingAdjustmentTabbar({super.key});
  List<String> bottleCount = [
    "2",
    "3",
    "1",
    "4",
    "2",
    "3",
    "1",
    "4",
  ];

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForGM>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Consumer<MainProvider>(builder: (context2, mainPro, child) {
        return Consumer<GeneralProvider>(
            builder: (context3, branchValue, child) {
          return SingleChildScrollView(
            child: Column(
              children: [
                sizedBoxHT16,
                Container(
                  child: Padding(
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
                              color: CupertinoColors.inactiveGray
                                  .withOpacity(0.34))),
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
                          Text_Widget(
                            text: "Missing Adjustment",
                            fontSize: 18,
                            fontweight: FontWeight.w500,
                            color: black1111,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                sizedBoxHT15,
                Padding(
                  padding: EdgeInsets.symmetric(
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
                            color: CupertinoColors.inactiveGray
                                .withOpacity(0.34))),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 4,
                              ),
                            ),
                            sizedBoxHT10,
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 12),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Flexible(
                                    child: SizedBox(
                                        width: width / 2.31,
                                        child: CustomToggleMissingExcess(
                                          categories: const [
                                            'Missing',
                                            'Excess'
                                          ],
                                          selectedCategory: branchValue
                                              .selectedCategoryForMissingExcessPage,
                                          selectedContainerColor: blue8ED0,
                                          onCategorySelected: (category) {
                                            branchValue
                                                .setSelectedCattegory(category);
                                          },
                                          onToggleIndexChanged: (index) {
                                            branchValue
                                                .setPageIndexForMissingExcess(
                                                    index);
                                          },
                                        )),
                                  ),
                                  // Expanded(
                                  //   flex: 1,
                                  //   child: Row(
                                  //     children: [
                                  //       Flexible(
                                  //         flex: 1,
                                  //         child: Container(
                                  //             padding: EdgeInsets.symmetric(
                                  //                 vertical: 3),
                                  //             width: 150,
                                  //             // height: 48,
                                  //             decoration: BoxDecoration(
                                  //                 color: Colors.transparent,
                                  //                 borderRadius:
                                  //                 BorderRadius.circular(14),
                                  //                 border: Border.all(
                                  //                     color: CupertinoColors
                                  //                         .inactiveGray
                                  //                         .withOpacity(0.34),
                                  //                     width: 1)),
                                  //             child:
                                  //             const RoutDropDownButtonGM(
                                  //               items: [
                                  //                 "Dubai",
                                  //                 'Al Ain',
                                  //                 'Ajman'
                                  //               ],
                                  //               label: 'Region',
                                  //               textColor: black1111,
                                  //             )),
                                  //       ),
                                  //       sizedBoxWT30,
                                  //       Flexible(
                                  //         flex: 1,
                                  //         child: Container(
                                  //             padding: EdgeInsets.symmetric(
                                  //                 vertical: 3),
                                  //             width: 150,
                                  //             // height: 48,
                                  //             decoration: BoxDecoration(
                                  //                 color: Colors.transparent,
                                  //                 borderRadius:
                                  //                 BorderRadius.circular(14),
                                  //                 border: Border.all(
                                  //                     color: CupertinoColors
                                  //                         .inactiveGray
                                  //                         .withOpacity(0.34),
                                  //                     width: 1)),
                                  //             child:
                                  //             const RoutDropDownButtonGM(
                                  //               items: [
                                  //                 "Route 109",
                                  //                 'Route 110',
                                  //                 'Route 112'
                                  //               ],
                                  //               label: 'Route 109',
                                  //               textColor: black1111,
                                  //             )),
                                  //       ),
                                  //       sizedBoxWT30,
                                  //       Flexible(
                                  //         flex: 1,
                                  //         child: InkWell(
                                  //           onTap: () => branchValue
                                  //               .fromeDatepickerForMissingpage(
                                  //               context),
                                  //           child: Container(
                                  //             width: 150,
                                  //             // height: 48,
                                  //             padding:
                                  //             const EdgeInsets.symmetric(
                                  //                 vertical: 13,
                                  //                 horizontal: 16),
                                  //             decoration: BoxDecoration(
                                  //                 color: Colors.transparent,
                                  //                 borderRadius:
                                  //                 BorderRadius.circular(14),
                                  //                 border: Border.all(
                                  //                     color: CupertinoColors
                                  //                         .inactiveGray
                                  //                         .withOpacity(0.34),
                                  //                     width: 1)),
                                  //             child: Row(
                                  //               mainAxisAlignment:
                                  //               MainAxisAlignment
                                  //                   .spaceBetween,
                                  //               children: [
                                  //                 branchValue.selectedFromDateMissingpage !=
                                  //                     null
                                  //                     ? Text(DateFormat(
                                  //                     'dd/MM/yyyy')
                                  //                     .format(branchValue
                                  //                     .selectedFromDateMissingpage!))
                                  //                     : Flexible(
                                  //                   child: Text(
                                  //                     "From Date",
                                  //                     style: GoogleFonts
                                  //                         .poppins(
                                  //                       color: grey5454,
                                  //                       fontWeight:
                                  //                       FontWeight
                                  //                           .w400,
                                  //                       fontSize: 14,
                                  //                     ),
                                  //                     overflow:
                                  //                     TextOverflow
                                  //                         .ellipsis,
                                  //                   ),
                                  //                 ),
                                  //                 const Icon(
                                  //                   Icons.calendar_month,
                                  //                   color: grey5454,
                                  //                 ),
                                  //               ],
                                  //             ),
                                  //           ),
                                  //         ),
                                  //       ),
                                  //       sizedBoxWT30,
                                  //       Flexible(
                                  //         flex: 1,
                                  //         child: InkWell(
                                  //           onTap: () => branchValue
                                  //               .ToDatepickerForMissingpage(
                                  //               context),
                                  //           child: Container(
                                  //             width: 150,
                                  //             // height: 48,
                                  //             padding:
                                  //             const EdgeInsets.symmetric(
                                  //                 vertical: 13,
                                  //                 horizontal: 16),
                                  //             decoration: BoxDecoration(
                                  //                 color: Colors.transparent,
                                  //                 borderRadius:
                                  //                 BorderRadius.circular(14),
                                  //                 border: Border.all(
                                  //                     color: CupertinoColors
                                  //                         .inactiveGray
                                  //                         .withOpacity(0.34),
                                  //                     width: 1)),
                                  //             child: Row(
                                  //               mainAxisAlignment:
                                  //               MainAxisAlignment
                                  //                   .spaceBetween,
                                  //               children: [
                                  //                 branchValue.selectedToDateMissingpage !=
                                  //                     null
                                  //                     ? Text(DateFormat(
                                  //                     'dd/MM/yyyy')
                                  //                     .format(branchValue
                                  //                     .selectedToDateMissingpage!))
                                  //                     : Flexible(
                                  //                   child: Text(
                                  //                     "To Date",
                                  //                     style: GoogleFonts
                                  //                         .poppins(
                                  //                       color: grey5454,
                                  //                       fontWeight:
                                  //                       FontWeight
                                  //                           .w400,
                                  //                       fontSize: 14,
                                  //                     ),
                                  //                     overflow:
                                  //                     TextOverflow
                                  //                         .ellipsis,
                                  //                   ),
                                  //                 ),
                                  //                 const Icon(
                                  //                   Icons.calendar_month,
                                  //                   color: grey5454,
                                  //                 ),
                                  //               ],
                                  //             ),
                                  //           ),
                                  //         ),
                                  //       ),
                                  //     ],
                                  //   ),
                                  // ),
                                  sizedBoxWT20,
                                  Expanded(
                                    child: Row(
                                      children: [
                                        Flexible(
                                          flex: 1,
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 3),
                                            decoration: BoxDecoration(
                                              color: Colors.transparent,
                                              borderRadius:
                                                  BorderRadius.circular(14),
                                              border: Border.all(
                                                color: CupertinoColors
                                                    .inactiveGray
                                                    .withOpacity(0.34),
                                                width: 1,
                                              ),
                                            ),
                                            child: const RoutDropDownButtonGM(
                                              items: [
                                                "Dubai",
                                                "Al Ain",
                                                "Ajman"
                                              ],
                                              label: "Region",
                                              textColor: black1111,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Flexible(
                                          flex: 1,
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 3),
                                            decoration: BoxDecoration(
                                              color: Colors.transparent,
                                              borderRadius:
                                                  BorderRadius.circular(14),
                                              border: Border.all(
                                                color: CupertinoColors
                                                    .inactiveGray
                                                    .withOpacity(0.34),
                                                width: 1,
                                              ),
                                            ),
                                            child: const RoutDropDownButtonGM(
                                              items: [
                                                "Route 109",
                                                "Route 110",
                                                "Route 112"
                                              ],
                                              label: "Route 109",
                                              textColor: black1111,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Flexible(
                                          flex: 1,
                                          child: InkWell(
                                            onTap: () => branchValue
                                                .fromeDatepickerForMissingpage(
                                                    context),
                                            child: Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 13,
                                                      horizontal: 16),
                                              decoration: BoxDecoration(
                                                color: Colors.transparent,
                                                borderRadius:
                                                    BorderRadius.circular(14),
                                                border: Border.all(
                                                  color: CupertinoColors
                                                      .inactiveGray
                                                      .withOpacity(0.34),
                                                  width: 1,
                                                ),
                                              ),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  branchValue.selectedFromDateMissingpage !=
                                                          null
                                                      ? Text(
                                                          DateFormat(
                                                                  'dd/MM/yyyy')
                                                              .format(branchValue
                                                                  .selectedFromDateMissingpage!),
                                                        )
                                                      : Flexible(
                                                          child: Text(
                                                            "From Date",
                                                            style: GoogleFonts
                                                                .poppins(
                                                              color: grey5454,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400,
                                                              fontSize: 14,
                                                            ),
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                          ),
                                                        ),
                                                  const Icon(
                                                      Icons.calendar_month,
                                                      color: grey5454),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Flexible(
                                          flex: 1,
                                          child: InkWell(
                                            onTap: () => branchValue
                                                .ToDatepickerForMissingpage(
                                                    context),
                                            child: Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 13,
                                                      horizontal: 16),
                                              decoration: BoxDecoration(
                                                color: Colors.transparent,
                                                borderRadius:
                                                    BorderRadius.circular(14),
                                                border: Border.all(
                                                  color: CupertinoColors
                                                      .inactiveGray
                                                      .withOpacity(0.34),
                                                  width: 1,
                                                ),
                                              ),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  branchValue.selectedToDateMissingpage !=
                                                          null
                                                      ? Text(
                                                          DateFormat(
                                                                  'dd/MM/yyyy')
                                                              .format(branchValue
                                                                  .selectedToDateMissingpage!),
                                                        )
                                                      : Flexible(
                                                          child: Text(
                                                            "To Date",
                                                            style: GoogleFonts
                                                                .poppins(
                                                              color: grey5454,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400,
                                                              fontSize: 14,
                                                            ),
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                          ),
                                                        ),
                                                  const Icon(
                                                      Icons.calendar_month,
                                                      color: grey5454),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            branchValue.selectedCategoryForMissingExcessPage ==
                                    "Missing"
                                ? MissingbuildListGM(context, branchValue)
                                : ExcessgbuildListGM(
                                    context, branchValue, bottleCount),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        });
      }),
    );
  }
}

class CustomToggleMissingExcess extends StatefulWidget {
  final List<String> categories;
  final String selectedCategory;
  final Function(String) onCategorySelected;
  final Function(int) onToggleIndexChanged;
  final Color selectedContainerColor;

  const CustomToggleMissingExcess({
    Key? key,
    required this.categories,
    required this.selectedCategory,
    required this.onCategorySelected,
    required this.onToggleIndexChanged,
    this.selectedContainerColor = const Color(0xFF0095E5),
  }) : super(key: key);

  @override
  State<CustomToggleMissingExcess> createState() =>
      _CustomToggleMissingExcessState();
}

class _CustomToggleMissingExcessState extends State<CustomToggleMissingExcess> {
  late String _selectedCategory;

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.selectedCategory;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
      height: 50,
      decoration: BoxDecoration(
        color: Colors.grey.withOpacity(0.14),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: widget.categories.asMap().entries.map((entry) {
          final index = entry.key;
          final category = entry.value;
          final isSelected = _selectedCategory == category;

          return Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _selectedCategory = category;
                });
                widget.onCategorySelected(category);
                widget.onToggleIndexChanged(index);
              },
              child: Container(
                decoration: BoxDecoration(
                  color: isSelected
                      ? widget.selectedContainerColor
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                child: Text(
                  category,
                  style: TextStyle(
                    color: isSelected ? Colors.white : grey5454,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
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
