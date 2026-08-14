import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/widgets/alertBox/confirmDeleteBox.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/report_section_widgets.dart';
import '../../controllers/pagination_provider.dart';
import '../../widgets/custom_dropdown_widget.dart';
import 'location_widgets.dart';

class AddLocationScreen extends StatelessWidget {
  String addedBy;
  AddLocationScreen({super.key, required this.addedBy});

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(builder: (context1, values, child) {
      return Scaffold(
          body: Container(
        color: whiteFFFF,
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
              decoration: BoxDecoration(
                color: whiteFFFF,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Text_Widget(
                    text: "Locations",
                    fontSize: 22,
                    fontweight: wt500,
                    color: black1111,
                  ),
                  const Spacer(),
                  Consumer<AdminProvider>(builder: (context1, value1, child) {
                    if (!value1.canAdd('location')) return const SizedBox.shrink();
                    return PrimaryButton_Widget(
                      text: 'Add Location',
                      fontSize: 19,
                      fontweight: wt500,
                      onPressed: () {
                        value1.clearLocationsForAdmin();
                        callNext(
                            CreateLocationScreen(
                              from: 'NEW',
                              oldId: '',
                              addedBy: addedBy,
                            ),
                            context);
                      },
                      height: 50,
                    );
                  })
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: whiteFFFF,
                boxShadow: [
                  BoxShadow(
                    color: Color(0x1A000000),
                    offset: Offset(1, 4),
                    blurRadius: 15,
                    spreadRadius: 0,
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  // SizedBox(
                  //   width: 800,
                  //   child: Consumer<AdminProvider>(
                  //     builder: (context, provider, _) {
                  //       return FilterButtonsForAdmin(
                  //         unSelectedColor: whiteFFFF,
                  //         borderColor: grey9B9B,
                  //         unSelectedTextColor: grey5454,
                  //         items: [
                  //           FilterItem(
                  //               name: "All", count: provider.locationDocCount),
                  //           ...provider.regionModelList.map(
                  //                 (region) => FilterItem(
                  //               name: region.regionName,
                  //               count: provider.locationAllDocCount,
                  //             ),
                  //           ),
                  //         ],
                  //         onItemSelected: (item) {
                  //           if(provider.selectedRegions=="All"){
                  //             provider.selectedRoute='';
                  //             provider.fetchInitialLocations();
                  //           }else{
                  //             provider.selectedRoute='';
                  //             provider.fetchInitialLocations(region: item.name);
                  //
                  //           }
                  //
                  //           // provider.fetchAllLocations();
                  //         }
                  //           // print("Selected Region: ${item.name}");
                  //           // print("Selected Region: ${item.count}");
                  //           // // provider.fetchInitialLocations(region: item.name,);
                  //           // // provider.searchLocations();
                  //           // print("Selected Rdrfgtegion: ${item.name}");
                  //       );
                  //     },
                  //   ),
                  // ),
                  SizedBox(
                    width: 250,
                    height: 45,
                    child: CustomDropdownWidget(
                      title: '',
                      height: 45,
                      showTitle: false,
                      borderColor: grey9B9B,
                      borderRadius: 30,
                      width: 250,
                      label: 'Select Region',
                      textColor: grey5454,
                      fontSize: 12,
                      fontWeight: wt400,
                      selectedValue: values.selectedRegions,
                      onChanged: (val) async {
                        values.setSelectedRegionReport(val!);
                        if (val == "All") {
                          values.fetchInitialLocations();
                        } else {
                          values.fetchInitialLocations(
                              region: val, route: values.selectedBuildRoute);
                        }
                      },
                      items: values.regionModelList
                          .map((e) => e.regionName ?? '')
                          .toList(),
                      showShadow: true,
                    ),
                  ),
                  const SizedBox(width: 10),

                  /// ROUTE DROPDOWN
                  SizedBox(
                    width: 200,
                    child: SizedBox(
                      width: 200,
                      child: Consumer<AdminProvider>(
                        builder: (context1, adminProvider, child) {
                          // final routes = rValue
                          //     .getRouteNumbers(
                          //         context1, rValue.selectedRegions)
                          //     .toSet()
                          //     .toList();
                          return CustomDropdownButton(
                            width: 200,
                            key: ValueKey(adminProvider.selectedRegions),
                            initialValue: adminProvider.selectedBuildRoute,
                            onChanged: (v) => adminProvider
                                .setSelectedBuildRoute(v ?? 'Route'),
                            hintText: "Select Routes",
                            options: adminProvider.getRouteNumbers(
                                context, adminProvider.selectedRegions),
                            onSelected: (String? selection) {
                              if (selection != null) {
                                adminProvider.setSelectedLocationRoutes(
                                    selection, adminProvider.selectedRegions);
                              }
                            },
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  SizedBox(
                    width: 250,
                    height: 45,
                    child: Container(
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: TextField(
                        controller: values.locationSearchController,
                        onChanged: (val) {
                          values.searchLocations();
                        },
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: black1111,
                          fontWeight: wt400,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Search Location',
                          hintStyle: GoogleFonts.poppins(
                            fontSize: 12,
                            color: grey5454,
                            fontWeight: wt400,
                          ),
                          prefixIcon: const Icon(
                            Icons.search,
                            color: grey5454,
                            size: 20,
                          ),
                          suffixIcon:
                              values.locationSearchController.text.isNotEmpty
                                  ? IconButton(
                                      padding: EdgeInsets.zero,
                                      icon: const Icon(
                                        Icons.clear,
                                        color: grey5454,
                                        size: 18,
                                      ),
                                      onPressed: () {
                                        values.locationSearchController.clear();
                                        values.searchLocations();
                                      },
                                    )
                                  : null,
                          contentPadding: const EdgeInsets.symmetric(
                              vertical: 11, horizontal: 16),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: const BorderSide(color: grey9B9B),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: const BorderSide(color: grey9B9B),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide:
                                const BorderSide(color: blue3F9D, width: 1.5),
                          ),
                        ),
                      ),
                    ),
                  ),
                  // SizedBox(
                  //   width: 200,
                  //   child: Consumer<AdminProvider>(
                  //     builder: (context456, provider, _) {
                  //       final routes = provider
                  //           .getRouteNumbers(
                  //           context1, provider.selectedRegions)
                  //           .toSet()
                  //           .toList();
                  //
                  //       return CustomDropdown(
                  //         // key: ValueKey(provider.selectedRoute),
                  //         title: "",
                  //         hintText: "Select Route",
                  //         options: routes,
                  //         value: provider.selectedBuildRoute.isEmpty
                  //             ? null
                  //             : provider
                  //             .selectedBuildRoute,
                  //         onSelected: (String? selection) {
                  //           if (selection != null) {
                  //             print("Selected Route: $selection");
                  //             provider.setSelectedLocationRoutes(selection,provider.selectedRegions);
                  //           }
                  //         },
                  //         borderRadius: 30,
                  //         borderColor: grey9B9B,
                  //         showShadow: true,
                  //         showTitle: false,
                  //       );
                  //
                  //     },
                  //   ),
                  // ),

                  const Spacer(),

                  GestureDetector(
                    onTap: () {
                      print("Tapped on the reset button ");
                      values.resetSelection();
                      values.searchLocations();
                      values.fetchInitialLocations(
                          region: '', route: values.selectedBuildRoute);
                    },
                    child: Container(
                      height: 45,
                      width: 45,
                      decoration: BoxDecoration(
                        border: Border.all(color: grey5454),
                        borderRadius: BorderRadius.circular(30),
                        color: whiteFFFF,
                      ),
                      child: Center(
                          child: Icon(
                        Icons.replay,
                        color: black0000,
                        size: 30,
                      )),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Consumer<AdminProvider>(
                  builder: (context1, value1, child) {
                    // ✅ Show loader when data is loading
                    if (value1.isLoadingLocations) {
                      return const Center(
                        child: SizedBox(
                          height: 30,
                          width: 30,
                          child: CircularProgressIndicator(
                            color: blueDBF3FF,
                          ),
                        ),
                      );
                    }

                    // ✅ Show "no locations" message
                    if (value1.filterLocationsList.isEmpty) {
                      return Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: whiteFFFF,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.1),
                              spreadRadius: 2,
                              blurRadius: 2,
                              offset: const Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text_Widget(
                                text: 'No locations found!',
                                fontSize: 16,
                                fontweight: wt500,
                                textAlign: TextAlign.center,
                                color: grey5454,
                              ),
                              SizedBox(height: 5),
                              Text_Widget(
                                text:
                                    'No locations available for the selected route and region.',
                                fontSize: 14,
                                fontweight: wt400,
                                textAlign: TextAlign.center,
                                color: grey9B9B,
                              ),
                            ],
                          ),
                        ),
                      );
                    }


                    return NotificationListener<ScrollNotification>(
                      onNotification: (scrollInfo) {
                        if (scrollInfo.metrics.pixels >=
                            scrollInfo.metrics.maxScrollExtent - 200 &&
                            !value1.isFetchingMoreLocations &&
                            value1.hasMoreLocations) {
                          value1.fetchInitialLocations(
                            region: value1.selectedRegions,
                            route: value1.selectedBuildRoute,
                            isLoadMore: true,
                          );
                        }
                        return false;
                      },
                      child: ListView.separated(
                        itemCount: value1.filterLocationsList.length +
                            (value1.isFetchingMoreLocations ? 1 : 0),
                        shrinkWrap: true,
                        itemBuilder: (context3, index) {
                          if (index >= value1.filterLocationsList.length) {
                            return const Padding(
                              padding: EdgeInsets.symmetric(vertical: 16),
                              child: Center(
                                child: SizedBox(
                                  height: 24,
                                  width: 24,
                                  child: CircularProgressIndicator(strokeWidth: 2),
                                ),
                              ),
                            );
                          }

                          var loc = value1.filterLocationsList[index];
                          return Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: whiteFFFF,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.1),
                                  spreadRadius: 2,
                                  blurRadius: 2,
                                  offset: const Offset(0, 1),
                                ),
                              ],
                            ),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Row(
                                        children: [
                                          Image.asset('assets/adminImages/building.png', scale: 4),
                                          sizedBoxWT10,
                                          Text_Widget(
                                            text: ' Location',
                                            fontSize: 16,
                                            fontweight: wt400,
                                            color: black1111,
                                          ),
                                          sizedBoxWT10,
                                          Text_Widget(
                                            text: loc.locationName,
                                            fontSize: 16,
                                            fontweight: wt500,
                                            color: black1111,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: Row(
                                        children: [
                                          Image.asset('assets/web/adminImages/region.png', scale: 4),
                                          sizedBoxWT10,
                                          const Text_Widget(
                                            text: 'Region',
                                            fontSize: 16,
                                            fontweight: FontWeight.w400,
                                            color: black1111,
                                          ),
                                          sizedBoxWT10,
                                          Text_Widget(
                                            text: loc.regionName,
                                            fontSize: 16,
                                            fontweight: wt500,
                                            color: black1111,
                                          ),
                                          const Spacer(),
                                          if (value1.canEdit('location'))InkWell(
                                            onTap: () {
                                              value1.isLoadingAddLocation = false;
                                              value1.editLocationForAdmin(
                                                  loc.locationId.replaceFirst("L", ""));
                                              print("${loc.locationId}ertyui");
                                              callNext(
                                                CreateLocationScreen(
                                                  from: "EDIT",
                                                  oldId: loc.locationId,
                                                  addedBy: addedBy,
                                                ),
                                                context,
                                              );
                                            },
                                            child: Container(
                                              padding: const EdgeInsets.symmetric(
                                                  horizontal: 5, vertical: 5),
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius: BorderRadius.circular(30),
                                                border:
                                                Border.all(color: const Color(0xFF2C3F9D)),
                                              ),
                                              child: Image.asset(
                                                "assets/editIcons.png",
                                                scale: 5,
                                              ),
                                            ),
                                          ),if (value1.canEdit('location') &&
                                            value1.canDelete('location'))
                                          const SizedBox(width: 10),
                                          if (value1.canDelete('location'))InkWell(
                                            onTap: () {
                                              showDeleteConfirmationDialog(
                                                context,
                                                loc.locationId.replaceFirst("L", ""),
                                                "deleteLocation",
                                                addedBy,
                                              );
                                            },
                                            child: Container(
                                              padding: const EdgeInsets.symmetric(
                                                  horizontal: 5, vertical: 5),
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius: BorderRadius.circular(20),
                                                border: Border.all(color: red04700),
                                              ),
                                              child: const Icon(
                                                Icons.delete_outline_outlined,
                                                color: Colors.red,
                                                size: 20,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                sizedBoxHT10,
                                Row(
                                  children: [
                                    Image.asset('assets/adminImages/building.png', scale: 4),
                                    sizedBoxWT10,
                                    Text_Widget(
                                      text: ' Route',
                                      fontSize: 16,
                                      fontweight: wt400,
                                      color: black1111,
                                    ),
                                    sizedBoxWT10,
                                    Text_Widget(
                                      text: loc.routeNo,
                                      fontSize: 16,
                                      fontweight: wt500,
                                      color: black1111,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        },
                        separatorBuilder: (context, index) => sizedBoxHT10,
                      ),
                    );
                  },
                ),
              ),
            ),

            // Padding(
            //     padding: const EdgeInsets.only(top: 10),
            //     child:
            // _buildPagination(context)),
          ],
        ),
      ));
    });
  }
}

Widget _buildPagination(BuildContext context) {
  return Consumer<PaginationProvider>(
    builder: (context, paginationProvider, child) {
      final adminController = Provider.of<AdminProvider>(context);
      final int totalItems = adminController.filteredLocationsModelList.length;
      const int itemsPerPage = 10;
      final int totalPages = (totalItems / itemsPerPage).ceil();
      final int currentPage = paginationProvider.currentPage;

      // if (kDebugMode) {
      //   print('Pagination: Total Items: $totalItems, Total Pages: $totalPages, Current Page: $currentPage');
      // }

      return Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width - 32,
        ),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildPageButton(
                icon: Icons.chevron_left,
                onPressed: currentPage > 1
                    ? () {
                        if (kDebugMode) {
                          print(
                              'Previous button pressed, currentPage: $currentPage');
                        }
                        paginationProvider.previousPage(totalItems: totalItems);
                      }
                    : null,
              ),
              ...List.generate(
                totalPages > 5 ? 5 : totalPages,
                (index) {
                  int startPage = currentPage > 3 ? currentPage - 2 : 1;
                  if (startPage + 4 > totalPages)
                    startPage = (totalPages - 4).clamp(1, totalPages);
                  final pageNumber = startPage + index;
                  return _buildPageButton(
                    text: pageNumber.toString(),
                    isSelected: pageNumber == currentPage,
                    onPressed: () {
                      if (kDebugMode) {
                        print('Selecting page: $pageNumber');
                      }
                      paginationProvider.setPage(pageNumber,
                          totalItems: totalItems);
                    },
                  );
                },
              ),
              _buildPageButton(
                icon: Icons.chevron_right,
                onPressed: currentPage < totalPages
                    ? () {
                        if (kDebugMode) {
                          print(
                              'Next button pressed, currentPage: $currentPage, totalPages: $totalPages');
                        }
                        paginationProvider.nextPage(totalItems);
                      }
                    : null,
              ),
            ],
          ),
        ),
      );
    },
  );
}

Widget _buildPageButton({
  String? text,
  IconData? icon,
  bool isSelected = false,
  VoidCallback? onPressed,
}) {
  // print('Building page button: text=$text, isSelected=$isSelected');
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 4.0),
    child: GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: isSelected ? blue3F9D : whiteFFFF,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: grey9B9B),
        ),
        child: Center(
          child: text != null
              ? Text_Widget(
                  text: text,
                  fontSize: 16,
                  fontweight: FontWeight.w500,
                  color: isSelected ? whiteFFFF : black1111,
                )
              : Icon(
                  icon,
                  color: isSelected ? whiteFFFF : black1111,
                  size: 24,
                ),
        ),
      ),
    ),
  );
}

// Add location section

class CreateLocationScreen extends StatelessWidget {
  String from, oldId, addedBy;
  CreateLocationScreen(
      {super.key,
      required this.from,
      required this.oldId,
      required this.addedBy});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Consumer2<AdminProvider, PaginationProvider>(
          builder: (context34, adminPro, paginationPro, child) {
        return Center(
          child: Container(
            width: 450,
            height: 420,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: whiteFFFF,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  spreadRadius: 2,
                  blurRadius: 5,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Appbar_Widget(
                  title: 'Add Location',
                  fontSize: 22,
                  fontWeight: wt600,
                ),
                sizedBoxHT5,
                Expanded(
                  child: Column(
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Row(
                          children: [
                            Text_Widget(
                              text: '   Region',
                              fontSize: 12,
                              fontweight: wt400,
                              color: grey5454,
                            ),
                            const Text(
                              ' *',
                              style: TextStyle(color: Colors.red),
                            )
                          ],
                        ),
                      ),
                      sizedBoxHT5,
                      buildLocationRegionDropdown(context, adminPro),
                    ],
                  ),
                ),
                sizedBoxHT10,
                Expanded(
                  child: Column(
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Row(
                          children: [
                            Text_Widget(
                                text: '   Route',
                                color: grey5454,
                                fontSize: 12,
                                fontweight: FontWeight.w400),
                            Text(
                              ' *',
                              style: TextStyle(color: Colors.red),
                            )
                          ],
                        ),
                      ),
                      sizedBoxHT5,
                      buildLocationRouteDropdown(context, adminPro)
                    ],
                  ),
                ),
                sizedBoxHT10,
                Expanded(
                  child: Column(
                    children: [
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: Row(
                          children: [
                            Text_Widget(
                                text: '   Location',
                                color: grey5454,
                                fontSize: 12,
                                fontweight: FontWeight.w400),
                            Text(
                              ' *',
                              style: TextStyle(color: Colors.red),
                            )
                          ],
                        ),
                      ),
                      sizedBoxHT5,
                      TextField(
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                        controller: adminPro.locationNameController,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: greyEBEB,
                          border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(8)),
                          hintText: 'Location Name',
                          hintStyle: GoogleFonts.poppins(
                            fontSize: 12,
                            color: Colors.grey,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                sizedBoxHT20,
                Row(
                  children: [
                    Expanded(
                      child: adminPro.isLoadingAddLocation
                          ? const Center(
                              child: SizedBox(
                                  height: 24,
                                  width: 24,
                                  child: CircularProgressIndicator(
                                      color: blue3F9D)),
                            )
                          : PrimaryButton_Widget(
                              text: 'Save',
                              onPressed: () {
                                if (adminPro.selectedLocRegion.isEmpty ||
                                    adminPro.selectedLocRoute.isEmpty ||
                                    adminPro.locationNameController.text
                                        .trim()
                                        .isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text_Widget(
                                        text: "All fields are required!",
                                        fontSize: 14,
                                        color: whiteFFFF,
                                        fontweight: FontWeight.w400,
                                      ),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                  return;
                                }

                                if (from == "NEW") {
                                  adminPro.addLocationsForAdmin(
                                      context, from, "", addedBy);
                                  // paginationPro.currentPage=1;
                                } else {
                                  adminPro.addLocationsForAdmin(
                                      context, from, oldId, addedBy);
                                }
                              },
                            ),
                    )
                  ],
                )
              ],
            ),
          ),
        );
      }),
    );
  }
}
