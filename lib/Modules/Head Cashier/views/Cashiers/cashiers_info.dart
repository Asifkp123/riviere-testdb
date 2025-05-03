import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/headCashierDashboardScreenController.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../Admin(web)/models/adminModels.dart';
import '../../Controllers/HeadCashierMainProvider.dart';

class CashiersDetailsScreen extends StatelessWidget {
  StaffDetailsClass? staff;
  CashiersDetailsScreen({super.key,required this.staff});
  List<String> names = ["Total Routes", "Completed", "Pending Routes"];
  List<String> count = ["60", "62", "2"];
  List<String> gridcount = [
    "Total Sales Amount",
    "Total Recieved Amount",
    "Total Recieved Amount",
    "Total Recieved Amount",
    "Total Recieved Amount",
    "Total Recieved Amount",
    "Total Recieved Amount",
    "Total Recieved Amount",
    "Total Recieved Amount",
    "Total Recieved Amount",
    "Total Recieved Amount",
    "Total Recieved Amount",
  ];
  List<String> gridname = [
    "13,360 AED",
    "10,460 AED",
    "10,460 AED",
    "10,460 AED",
    "10,460 AED",
    "10,460 AED",
    "10,460 AED",
    "10,460 AED",
    "10,460 AED",
    "10,460 AED",
    "10,460 AED",
    "10,460 AED",
  ];
  List<String> headimage = [
    "",
    "",
    "assets/images/cash Icon.png",
    "assets/images/credit-card-svgrepo-com (1) 1.png",
    "assets/images/mobile_off_24dp_E8EAED_FILL0_wght300_GRAD0_opsz24 1.png",
    "assets/images/smartphone_24dp_E8EAED_FILL0_wght300_GRAD0_opsz24 1.png",
    "assets/images/credit_card_24dp_E8EAED_FILL0_wght300_GRAD0_opsz24 1.png",
    "assets/images/credit red.png",
    "assets/images/credit green.png",
    "assets/images/company-enterprise-icon 1.png",
    "assets/finantialManager/maintenancecharge.png",
    "assets/images/lsicon_coupon-outline.png",
  ];
  List<String> headname = [
    "",
    "",
    "Sales By Cash",
    "Sales By Credit",
    "Sales By Offline Coupon",
    "Sales By Online Coupon",
    "Sales By Card",
    "Penalty",
    "Company Adjustment",
    "Corporate Customers",
    "Maintenance Charge",
    "Coupon Book Sale",
  ];

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HeadCashierDashboardScreenProvider>(context, listen: false);
    final value = Provider.of<HeadCashierMainProvider>(context, listen: false);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      child: SingleChildScrollView(
        child: Container(
          decoration: BoxDecoration(
            color: whiteFFFF,
            boxShadow: [
              BoxShadow(
                offset: const Offset(0, 100),
                blurRadius: 100,
                spreadRadius: -100,
                color: Colors.black.withOpacity(0.1),
              ),
              BoxShadow(
                offset: const Offset(0, 400),
                blurRadius: 400,
                spreadRadius: -200,
                color: Colors.black.withOpacity(0.2),
              ),
            ],
          ),
          child: Column(
            children: [
              const SizedBox(
                height: 20,
              ),
              Row(
                children: [
                  InkWell(
                      onTap: () {
                        provider.backToPreviousHeadCashierTabSubScreen();
                      },
                      child: const Icon(
                        Icons.arrow_back_ios_new,
                        color: grey4F4F,
                        size: 18,
                      )),
                  SizedBox(
                    width: width / 21,
                  ),
                  Container(
                    decoration:
                        BoxDecoration(borderRadius: BorderRadius.circular(10)),
                    child: staff?.staffImage != null && staff!.staffImage.isNotEmpty
                        ? Image.network(
                      "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${staff?.staffImage}",
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Image.asset(
                          "assets/person.png",
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                        );
                      },
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Center(
                          child: CircularProgressIndicator(
                            value: loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded /
                                loadingProgress.expectedTotalBytes!
                                : null,
                          ),
                        );
                      },
                    )
                        : Image.asset(
                      "assets/person.png",
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                    ),
                  ),
                  sizedBoxWT8,
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(
                        text: staff?.staffName ?? 'No Name',
                        fontSize: 14,
                        fontweight: FontWeight.w500,
                        color: Colors.black,
                      ),
                      sizedBoxHT5,
                      Text_Widget(
                        text: "EMP ID :${staff?.staffEmployeeId ?? 'No EMP ID'}",
                        fontSize: 10,
                        fontweight: FontWeight.w400,
                        color: grey5454,
                      )
                    ],
                  ),
                  SizedBox(
                    width: width / 24,
                  ),
                  // Container(
                  //   width: width / 6.2,
                  //   height: height / 17,
                  //   decoration: BoxDecoration(
                  //     borderRadius: BorderRadius.circular(30),
                  //     border: Border.all(color: const Color(0xFF9B9B9B)),
                  //     boxShadow: [
                  //       BoxShadow(
                  //         color: Colors.black.withOpacity(0.1),
                  //         blurRadius: 4,
                  //         offset: const Offset(0, 2),
                  //       ),
                  //       BoxShadow(
                  //         color: Colors.black.withOpacity(0.2),
                  //         blurRadius: 6,
                  //         spreadRadius: -0.25,
                  //         offset: const Offset(0, 4),
                  //       ),
                  //     ],
                  //   ),
                  //   child: Consumer<HeadCashierMainProvider>(
                  //     builder: (context, provider, _) {
                  //       return Stack(
                  //         children: [
                  //           // Search bar with dropdown icon inside
                  //           Autocomplete<String>(
                  //             optionsBuilder: (TextEditingValue textEditingValue) {
                  //               if (textEditingValue.text.isEmpty) {
                  //                 return const Iterable<String>.empty();
                  //               }
                  //
                  //               List<String> options = [];
                  //
                  //               if (provider.isSearchingExecutive) {
                  //                 // Executive search
                  //                 for (var executive in provider.executivesList) {
                  //                   if (executive.staffName.toLowerCase().contains(textEditingValue.text.toLowerCase())) {
                  //                     options.add(executive.staffName);
                  //                   }
                  //                   if (executive.staffEmployeeId.toLowerCase().contains(textEditingValue.text.toLowerCase())) {
                  //                     options.add(executive.staffEmployeeId);
                  //                   }
                  //                 }
                  //               } else {
                  //                 // Route search
                  //                 for (var route in provider.routesList) {
                  //                   if (route.routeNo.toLowerCase().contains(textEditingValue.text.toLowerCase())) {
                  //                     options.add(route.routeNo);
                  //                   }
                  //                 }
                  //               }
                  //
                  //               return Set<String>.from(options).toList();
                  //             },
                  //             fieldViewBuilder: (
                  //                 BuildContext context,
                  //                 TextEditingController textEditingController,
                  //                 FocusNode focusNode,
                  //                 VoidCallback onFieldSubmitted,
                  //                 ) {
                  //               return TextField(
                  //                 controller: textEditingController,
                  //                 focusNode: focusNode,
                  //                 onChanged: (value) {
                  //                   if (provider.isSearchingExecutive) {
                  //                     provider.searchExecutives(value);
                  //                   } else {
                  //                     provider.searchRoutes(value);
                  //                   }
                  //                 },
                  //                 decoration: InputDecoration(
                  //                   contentPadding: const EdgeInsets.only(top: 2, bottom: 10, left: 0, right: 0),
                  //                   prefixIcon: Row(
                  //                     mainAxisSize: MainAxisSize.min,
                  //                     children: [
                  //                       // Dropdown icon inside the search bar
                  //                       PopupMenuButton<bool>(
                  //                         onSelected: (bool value) {
                  //                           provider.setSearchMode(value);
                  //                         },
                  //                         icon: Icon(
                  //                           Icons.arrow_drop_down,
                  //                           color: const Color(0xFF9B9B9B),
                  //                           size: width / 70,
                  //                         ),
                  //                         itemBuilder: (BuildContext context) => [
                  //                           const PopupMenuItem<bool>(
                  //                             value: true,
                  //                             child: Text(
                  //                               "Executive",
                  //                               style: TextStyle(
                  //                                 fontWeight: FontWeight.bold,
                  //                               ),
                  //                             ),
                  //                           ),
                  //                           const PopupMenuItem<bool>(
                  //                             value: false,
                  //                             child: Text(
                  //                               "Route",
                  //                               style: TextStyle(
                  //                                 fontWeight: FontWeight.bold,
                  //                               ),
                  //                             ),
                  //                           ),
                  //                         ],
                  //                       ),
                  //                       // Search icon
                  //                       Icon(
                  //                         Icons.search,
                  //                         color: const Color(0xFF9B9B9B),
                  //                         size: width / 70,
                  //                       ),
                  //                     ],
                  //                   ),
                  //                   suffixIcon: IconButton(
                  //                     icon: Icon(
                  //                       Icons.close,
                  //                       color: const Color(0xFF9B9B9B),
                  //                       size: width / 70,
                  //                     ),
                  //                     onPressed: () {
                  //                       textEditingController.clear();
                  //                       if (provider.isSearchingExecutive) {
                  //                         provider.searchExecutives('');
                  //                       } else {
                  //                         provider.searchRoutes('');
                  //                       }
                  //                     },
                  //                   ),
                  //                   hintText: provider.isSearchingExecutive
                  //                       ? "Search Exec..."
                  //                       : "Search Route...",
                  //                   hintStyle: TextStyle(
                  //                     color: const Color(0xFF9B9B9B),
                  //                     fontSize: width / 125,
                  //                   ),
                  //                   filled: true,
                  //                   fillColor: Colors.white,
                  //                   border: OutlineInputBorder(
                  //                     borderRadius: BorderRadius.circular(30),
                  //                     borderSide: BorderSide.none,
                  //                   ),
                  //                 ),
                  //               );
                  //             },
                  //             onSelected: (String selection) {
                  //               if (provider.isSearchingExecutive) {
                  //                 provider.searchExecutives(selection);
                  //               } else {
                  //                 provider.searchRoutes(selection);
                  //               }
                  //               provider.setHasSearched(true);
                  //             },
                  //           ),
                  //         ],
                  //       );
                  //     },
                  //   ),
                  // ),
                  Container(
                    width: width / 6.2,
                    height: height / 17,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: const Color(0xFF9B9B9B)),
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
                    child: Consumer<HeadCashierMainProvider>(
                      builder: (context, provider, _) {
                        return Stack(
                          children: [
                            // Search bar with dropdown icon inside
                            Autocomplete<String>(
                              optionsBuilder: (TextEditingValue textEditingValue) {
                                if (textEditingValue.text.isEmpty || !provider.isModeSelected) {
                                  return const Iterable<String>.empty(); // Don't show any suggestions until a mode is selected
                                }

                                List<String> options = [];

                                if (provider.isSearchingExecutive) {
                                  // Executive search
                                  for (var executive in provider.executivesList) {
                                    if (executive.staffName.toLowerCase().contains(textEditingValue.text.toLowerCase())) {
                                      options.add(executive.staffName);
                                    }
                                    if (executive.staffEmployeeId.toLowerCase().contains(textEditingValue.text.toLowerCase())) {
                                      options.add(executive.staffEmployeeId);
                                    }
                                  }
                                } else {
                                  // Route search
                                  for (var route in provider.routesList) {
                                    if (route.routeNo.toLowerCase().contains(textEditingValue.text.toLowerCase())) {
                                      options.add(route.routeNo);
                                    }
                                  }
                                }

                                return Set<String>.from(options).toList();
                              },
                              fieldViewBuilder: (
                                  BuildContext context,
                                  TextEditingController textEditingController,
                                  FocusNode focusNode,
                                  VoidCallback onFieldSubmitted,
                                  ) {
                                return TextField(
                                  controller: textEditingController,
                                  focusNode: focusNode,
                                  onChanged: (value) {
                                    if (provider.isSearchingExecutive) {
                                      provider.searchExecutives(value);
                                    } else {
                                      provider.searchRoutes(value);
                                    }
                                  },
                                  decoration: InputDecoration(
                                    contentPadding: const EdgeInsets.only(top: 2, bottom: 10, left: 0, right: 0),
                                    prefixIcon: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        // Dropdown icon inside the search bar
                                        PopupMenuButton<bool>(
                                          onSelected: (bool value) {
                                            provider.setSearchMode(value,textEditingController);
                                          },
                                          icon: Icon(
                                            Icons.arrow_drop_down,
                                            color: const Color(0xFF9B9B9B),
                                            size: width / 70,
                                          ),
                                          itemBuilder: (BuildContext context) => [
                                            const PopupMenuItem<bool>(
                                              value: true,
                                              child: Text(
                                                "Executive",
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                            const PopupMenuItem<bool>(
                                              value: false,
                                              child: Text(
                                                "Route",
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        // Search icon
                                        Icon(
                                          Icons.search,
                                          color: const Color(0xFF9B9B9B),
                                          size: width / 70,
                                        ),
                                      ],
                                    ),
                                    suffixIcon: IconButton(
                                      icon: Icon(
                                        Icons.close,
                                        color: const Color(0xFF9B9B9B),
                                        size: width / 70,
                                      ),
                                      onPressed: () {
                                        textEditingController.clear();
                                        if (provider.isSearchingExecutive) {
                                          provider.searchExecutives('');
                                        } else {
                                          provider.searchRoutes('');
                                        }
                                      },
                                    ),
                                    hintText: provider.hasSearched
                                        ? (provider.isSearchingExecutive ? "Search Exec..." : "Search Route...")
                                        : "Search...", // From previous requirement
                                    hintStyle: TextStyle(
                                      color: const Color(0xFF9B9B9B),
                                      fontSize: width / 125,
                                    ),
                                    filled: true,
                                    fillColor: Colors.white,
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(30),
                                      borderSide: BorderSide.none,
                                    ),
                                  ),
                                );
                              },
                              onSelected: (String selection) {
                                if (provider.isSearchingExecutive) {
                                  provider.searchExecutives(selection);
                                } else {
                                  provider.searchRoutes(selection);
                                  // Find the routeId corresponding to the selected routeNo
                                  final selectedRoute = provider.routesList.firstWhere(
                                        (route) => route.routeNo == selection,
                                    orElse: () => RouteDetails('', '', '', '', '', '', DateTime.now()),
                                  );
                                  if (selectedRoute.routeId.isNotEmpty) {
                                    provider.getSalesmen(selection, selectedRoute.routeId);
                                    print("Routeeeeeee"+selection);
                                    print("RouteeeeeeeId"+selectedRoute.routeId);
                                  }
                                }
                                provider.setHasSearched(true);
                              },
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                  SizedBox(
                    width: width / 98,
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () {},
                    child: Container(
                      width: width / 10.5,
                      height: height / 17,
                      decoration: BoxDecoration(
                        color: blue3F9D,
                        borderRadius: BorderRadius.circular(28),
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
                          Text_Widget(
                            text: "Search",
                            fontSize: width / 118,
                            fontweight: wt500,
                            color: Colors.white,
                          ),
                          sizedBoxWT5,
                          Icon(
                            Icons.search,
                            color: whiteFFFF,
                            size: width / 50,
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    width: width / 98,
                  ),
                  Consumer<MainProvider>(builder: (context, value, child) {
                    return ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        elevation: 0,
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      onPressed: () {
                        value.selectCusFromDate(context);
                      },
                      child: Container(
                        width: width / 9.3,
                        height: height / 17,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: Color(0xFF9B9B9B)),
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
                            Text_Widget(
                              text: "Today  |",
                              fontSize: width / 118,
                              fontweight: FontWeight.w500,
                            ),
                            SizedBox(width: 8),
                            Icon(Icons.calendar_month_outlined,
                                color: Colors.black, size: width / 70),
                          ],
                        ),
                      ),
                    );
                  }),
                  SizedBox(
                    width: width / 98,
                  ),
                  Center(
                    child: InkWell(
                      onTap: () {},
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              offset: Offset(0, 4),
                              blurRadius: 8,
                              spreadRadius: 0,
                            ),
                          ],
                        ),
                        child: Center(
                            child: Image.asset(
                          "assets/images/vscode-icons_file-type-pdf2.png",
                          scale: 4,
                        )),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: width / 98,
                  ),
                  Center(
                    child: InkWell(
                      onTap: () {},
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              offset: Offset(0, 4),
                              blurRadius: 8,
                              spreadRadius: 0,
                            ),
                          ],
                        ),
                        child: Center(
                            child: Image.asset(
                          "assets/images/vscode-icons_file-type-excel.png",
                          scale: 4,
                        )),
                      ),
                    ),
                  ),
                ],
              ),
              sizedBoxHT25,
              Consumer<HeadCashierMainProvider>(
                builder: (context, value, child) {
                  return !value.isSearchingExecutive &&
                      (value.sectionASalesmanName.isNotEmpty || value.sectionBSalesmanName.isNotEmpty)
                      ? Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      value.sectionASalesmanName.isNotEmpty
                          ? GestureDetector(
                        onTap: () {
                          if (value.sectionBSalesmanName.isNotEmpty) {
                            value.switchSalesmanSection();
                          }
                        },
                        child: Container(
                          width: width / 6.2,
                          padding: const EdgeInsets.all(10),
                          margin: const EdgeInsets.only(bottom: 5),
                          decoration: BoxDecoration(
                            color: value.selectedSalesmanSection == "Section A"
                                ? const Color(0xff0051C2)
                                : Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Text(
                            value.sectionASalesmanName,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: value.selectedSalesmanSection == "Section A"
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),
                        ),
                      )
                          : const SizedBox(),
                      const SizedBox(width: 10),
                      value.sectionBSalesmanName.isNotEmpty
                          ? GestureDetector(
                        onTap: () {
                          if (value.sectionASalesmanName.isNotEmpty) {
                            value.switchSalesmanSection();
                          }
                        },
                        child: Container(
                          width: width / 6.2,
                          padding: const EdgeInsets.all(10),
                          margin: const EdgeInsets.only(bottom: 5),
                          decoration: BoxDecoration(
                            color: value.selectedSalesmanSection == "Section B"
                                ? const Color(0xff0051C2)
                                : Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Text(
                            value.sectionBSalesmanName,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: value.selectedSalesmanSection == "Section B"
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),
                        ),
                      )
                          : const SizedBox(),
                    ],
                  )
                      : const SizedBox.shrink();
                },
              ),
             sizedBoxHT20,
              Consumer<HeadCashierMainProvider>(
                  builder: (context, value,child) {
                    bool hasSearchResults = value.hasSearched &&
                        (value.isSearchingExecutive
                            ? value.filteredExecutivesList.isNotEmpty
                            : value.filteredRoutesList.isNotEmpty);

                    return hasSearchResults
                        ? GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        // childAspectRatio: 3.5,
                        crossAxisSpacing: 14,
                        crossAxisCount: 3,
                        mainAxisSpacing: 14,
                        mainAxisExtent: 140),
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: headname.length,
                    shrinkWrap: true,
                    itemBuilder: (BuildContext context, int index) {
                      return InkWell(
                        onTap: () {
                          if (index == 0) {
                            provider.showHeadCashierTotalSales();
                          } else if (index == 1) {
                            provider.showHeadCashierTotalReceived();
                          } else if (index == 2) {
                            provider.showSalesByCashScreenHC();
                          } else if (index == 3) {
                            provider.showSalesByCreditScreenHC();
                          } else if (index == 4) {
                            provider.showOfflineCouponScreenHC();
                          } else if (index == 5) {
                            provider.showOnlineCouponScreenHC();
                          } else if (index == 6) {
                            provider.showSalesByCardScreenHC();
                          } else if (index == 7) {
                            provider.showPenaltyScreenHC();
                          } else if (index == 8) {
                            provider.showCompanyAdjustmentScreenHC();
                          } else if (index == 9) {
                            provider.showCorporateCustomersScreenHC();
                          } else if (index == 10) {
                            provider.showMaintenanceChargeScreenHC();
                          } else if (index == 11) {
                            provider.showCouponBookSaleScreenHC();
                          }
                          // gridcount[index]==0?callNext(const TotalSalesAmountForHeadCashiers(), context):null;
                          // print('dnfdkjdf'+gridcount[index]);
                        },
                        child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(18),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.2),
                                  spreadRadius: 2,
                                  blurRadius: 13.5,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                              image: const DecorationImage(
                                  image: AssetImage(
                                    "assets/images/bachgroundmain.png",
                                  ),
                                  fit: BoxFit.fill),
                            ),
                            child: index == 0 || index == 1
                                ? Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Text_Widget(
                                          text: gridname[index],
                                          fontSize: 32,
                                          fontweight: wt800,
                                          color: index == 0
                                              ? blue3F9D
                                              : index == 1
                                                  ? greenC346
                                                  : Colors.black),
                                      sizedBoxHT8,
                                      Text_Widget(
                                          text: gridcount[index],
                                          fontSize: 12,
                                          fontweight: wt500,
                                          color: index == 2
                                              ? Colors.red
                                              : Colors.black),
                                    ],
                                  )
                                : Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 5),
                                        decoration: BoxDecoration(
                                          color: whiteEBEB,
                                          borderRadius: BorderRadius.circular(20),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Image.asset(
                                              headimage[index],
                                              scale: 3.8,
                                            ),
                                            SizedBox(width: 5), // Adjust spacing
                                            Text_Widget(
                                              text: headname[index],
                                              fontSize: 14,
                                              fontweight: wt600,
                                            ),
                                          ],
                                        ),
                                      ),
                                      sizedBoxHT28,
                                      Row(
                                        children: [
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text_Widget(
                                                  text: "20",
                                                  fontSize: 24,
                                                  fontweight: wt600,
                                                  color: index == 0
                                                      ? orange770A
                                                      : index == 1
                                                          ? blueAFC2
                                                          : index == 2
                                                              ? orange770A
                                                              : index == 3
                                                                  ? blueAFC2
                                                                  : index == 4
                                                                      ? blue51C2
                                                                      : index == 5
                                                                          ? green500
                                                                          : index ==
                                                                                  6
                                                                              ? green71000
                                                                              : index == 7
                                                                                  ? red70000
                                                                                  : index == 8
                                                                                      ? greenC5000
                                                                                      : index == 9
                                                                                          ? blue8ED0
                                                                                          : index == 10
                                                                                              ? greenA500
                                                                                              : index == 11
                                                                                                  ? violet13A2
                                                                                                  : blue51C2),
                                              Text_Widget(
                                                text: "Count",
                                                fontSize: 12,
                                                fontweight: wt500,
                                                color: grey5454,
                                              ),
                                            ],
                                          ),
                                          SizedBox(
                                            width: width / 16,
                                          ),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  Text_Widget(
                                                      text: "170",
                                                      fontSize: 24,
                                                      fontweight: wt600,
                                                      color: index == 0
                                                          ? orange770A
                                                          : index == 1
                                                              ? blueAFC2
                                                              : index == 2
                                                                  ? orange770A
                                                                  : index == 3
                                                                      ? blueAFC2
                                                                      : index == 4
                                                                          ? blue51C2
                                                                          : index ==
                                                                                  5
                                                                              ? green500
                                                                              : index == 6
                                                                                  ? green71000
                                                                                  : index == 7
                                                                                      ? red70000
                                                                                      : index == 8
                                                                                          ? greenC5000
                                                                                          : index == 9
                                                                                              ? blue8ED0
                                                                                              : index == 10
                                                                                                  ? greenA500
                                                                                                  : index == 11
                                                                                                      ? violet13A2
                                                                                                      : blue51C2),
                                                  Text_Widget(
                                                      text: "AED",
                                                      fontSize: 16,
                                                      fontweight: wt600,
                                                      color: grey5454),
                                                ],
                                              ),
                                              Text_Widget(
                                                text: "Payments",
                                                fontSize: 12,
                                                fontweight: wt500,
                                                color: grey5454,
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
                                  )),
                      );
                    },
                  ):Center(
                        child: Text(
                        "Select Route or Executive",
                        style: TextStyle(
                        fontSize: 15,
                        fontWeight: wt400,
                        color: Colors.black,
                    ),
                    )
                    );
                }
              ),
              sizedBoxHT12,
            ],
          ),
        ),
      ),
    );
  }
}

class CouponCard extends StatelessWidget {
  const CouponCard({super.key, required this.couponCode, required this.count});
  final String couponCode;
  final String count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        image: DecorationImage(
            image: AssetImage(
              'assets/icons/FrameBg1.png',
            ),
            fit: BoxFit.cover),
        color: Color(0xFFFDf8FE),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            spreadRadius: 1,
            blurRadius: 7,
            offset: Offset(0, 1), // changes position of shadow
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Coupon $couponCode AED",
              style: TextStyle(
                  fontSize: 14, color: black0000, fontWeight: FontWeight.w600)),
          sizedBoxHT10,
          Row(
            children: [
              CircleAvatar(
                radius: 16,
                child: Center(
                  child: Image.asset(
                    'assets/icons/coupan.png',
                    scale: 4,
                    color: Color(0xFF9913A2),
                  ),
                ),
              ),
              Text(count,
                  style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF9913A2))),
            ],
          ),
        ],
      ),
    );
  }
}

class CouponCardSection extends StatelessWidget {
  const CouponCardSection({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView(
      shrinkWrap: true,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4, mainAxisExtent: 100, crossAxisSpacing: 16),
      children: [
        CouponCard(couponCode: '375', count: '180'),
        CouponCard(couponCode: '380', count: '180'),
        CouponCard(couponCode: '385', count: '180'),
        CouponCard(couponCode: '390', count: '180'),
      ],
    );
  }
}
