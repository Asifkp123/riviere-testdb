import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/report_section_widgets.dart';
import '../../widgets/alertBox/confirmDeleteBox.dart';
import '../../widgets/custom_dropdown_widget.dart';

class AddBuildingScreen extends StatelessWidget {
  AddBuildingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    final provider = Provider.of<AdminProvider>(context);
    // provider.getBuildingDetails();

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
                    offset: const Offset(0, 4), // changes position of shadow
                  ),
                ],
              ),
              child: Row(
                children: [
                  Text_Widget(
                    text: "Buildings",
                    fontSize: 22,
                    fontweight: wt500,
                  ),
                  const Spacer(),
                  Consumer<AdminProvider>(builder: (context1, value1, child) {
                    if (!value1.hasPermission('buildings', 'add')) {
                      return const SizedBox.shrink();
                    }
                    return PrimaryButton_Widget(
                      text: 'Add Building',
                      fontSize: 19,
                      fontweight: wt500,
                      onPressed: () {
                        callNext(
                            CreateBuildingScreen(
                              from: '',
                              regionId: '',
                              regionName: '',
                              routeName: '',
                            ),
                            context);
                        value1.clearBuildingValues();
                        value1.clearBuildingScreen();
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
                  //   width: width/1.7,
                  //   child: Align(
                  //     alignment: Alignment.centerLeft,
                  //     child: Consumer<AdminProvider>(
                  //         builder: (context, value, child) {
                  //       return FilterButtonsForAdminBuilding(
                  //         unSelectedColor: whiteFFFF,
                  //         borderColor: grey9B9B,
                  //         unSelectedTextColor: grey5454,
                  //         items: [
                  //           ///  "All" Button: Displays Total Count
                  //           // FilterItem(
                  //           //     name: "All",
                  //           //     count: value.filteredbuldingDetailsList.length),
                  //
                  //           FilterItem(
                  //             name: "All",
                  //             count: value.filteredBuildingDetailsList.length,
                  //           ),
                  //
                  //
                  //           ///  Region Buttons: Shows Actual Count per Region
                  //           // ...value.buildingregionCounts.entries.map(
                  //           //   (entry) {
                  //           //     return FilterItem(
                  //           //         name: entry.key, count: entry.value);
                  //           //   },
                  //           // ).toList(),
                  //
                  //           ...value.regionModelList.map((regionModel) {
                  //             final regionName = regionModel.regionName ?? '';
                  //             final regionCount = value.buildingRegionCounts[regionName] ?? 0;
                  //             return FilterItem(name: regionName, count: regionCount);
                  //           }).toList(),
                  //
                  //         ],
                  //
                  //         // items: [
                  //         //   FilterItem(name: 'All',
                  //         //       count: value.locationsModelList.length
                  //         //           ),
                  //         //   FilterItem(name: 'Abu Dhabi',
                  //         //       count: value.locationsModelList.length),
                  //         //   FilterItem(name: 'Dubai',
                  //         //       count: value.locationsModelList.length),
                  //         //   FilterItem(name: 'Ajman',
                  //         //       count: value.locationsModelList.length),
                  //         //   FilterItem(name: 'Al Ain',
                  //         //       count: value.locationsModelList.length),
                  //         // ],
                  //         onItemSelected: (item) {
                  //           print('Selected Region: ${item.name}');
                  //           value.getRouteNumbers(context, item.name);
                  //           values.updateBuildingregion(
                  //             item.name,
                  //           );
                  //           values
                  //               .searchBuilding(); // Re-filter after updating selected regions
                  //         },
                  //       );
                  //     }),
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
                        print('Selected Region: $val');
                        values.getRouteNumbers(context, val!);
                        values.updateBuildingregion(
                          val,
                        );
                        values.getLocationByRegionAdmin(context, val);
                        values
                            .searchBuilding(); // Re-filter after updating selected regions
                      },
                      items: values.regionModelList
                          .map((e) => e.regionName ?? '')
                          .toList(),
                      showShadow: true,
                    ),
                  ),
                  sizedBoxWT10,

                  SizedBox(
                    width: width / 7.5,
                    child: Consumer<AdminProvider>(
                        builder: (context1, rValue, child) {
                      return SizedBox(
                        width: width / 7.5,
                        child: Consumer<AdminProvider>(
                          builder: (context1, adminProvider, child) {
                            // final routes = rValue
                            //     .getRouteNumbers(
                            //         context1, rValue.selectedRegions)
                            //     .toSet()
                            //     .toList();
                            return CustomDropdownButton(
                              width: width / 7.5,
                              key: ValueKey(adminProvider.selectedRegions),
                              initialValue: adminProvider.selectedBuildRoute,
                              onChanged: (v) => adminProvider
                                  .setSelectedBuildRoute(v ?? 'Route'),
                              hintText: "Select Routes",
                              options: adminProvider.getRouteNumbers(
                                  context, adminProvider.selectedRegions),
                              onSelected: (String? selection) {
                                if (selection != null) {
                                  adminProvider
                                      .setSelectedBuildRoutes(selection);
                                }
                              },
                            );
                          },
                        ),
                      );
                    }),
                  ),

                  sizedBoxWT10,

                  SizedBox(
                    width: width / 7.5,
                    child: Consumer<AdminProvider>(
                        builder: (context1, rValue, child) {
                      return SizedBox(
                        width: width / 7.5,
                        child: Consumer<AdminProvider>(
                          builder: (context1, adminProvider, child) {
                            // final routes = rValue
                            //     .getRouteNumbers(
                            //         context1, rValue.selectedRegions)
                            //     .toSet()
                            //     .toList();
                            return CustomDropdownButton(
                              width: width / 7.5,
                              key: ValueKey(adminProvider.selectedRegions),
                              initialValue: adminProvider.selectedBuildLocation,
                              onChanged: (v) => adminProvider
                                  .setSelectedBuildLocation(v ?? 'Location'),
                              hintText: "Select Location",
                              options: adminProvider.availableLoc,
                              onSelected: (String? selection) {
                                if (selection != null) {
                                  adminProvider
                                      .setSelectedBuildLocation(selection);
                                }
                              },
                            );
                          },
                        ),
                      );
                    }),
                  ),

                  const SizedBox(width: 10),
                  // Building Name search field
                  SizedBox(
                    width: 200,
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
                        controller: values.searchBuildingNameController,
                        onChanged: (val) {
                          values.searchBuildingsLocally();
                        },
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: black1111,
                          fontWeight: wt400,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Search Building Name',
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
                          suffixIcon: values
                                  .searchBuildingNameController.text.isNotEmpty
                              ? IconButton(
                                  padding: EdgeInsets.zero,
                                  icon: const Icon(
                                    Icons.clear,
                                    color: grey5454,
                                    size: 18,
                                  ),
                                  onPressed: () {
                                    values.searchBuildingNameController.clear();
                                    values.searchBuildingsLocally();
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

                  const SizedBox(width: 10),
                  // Building Number search field
                  SizedBox(
                    width: 150,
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
                        controller: values.searchBuildingNumberController,
                        onChanged: (val) {
                          values.searchBuildingsLocally();
                        },
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: black1111,
                          fontWeight: wt400,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Search Number',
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
                          suffixIcon: values.searchBuildingNumberController.text
                                  .isNotEmpty
                              ? IconButton(
                                  padding: EdgeInsets.zero,
                                  icon: const Icon(
                                    Icons.clear,
                                    color: grey5454,
                                    size: 18,
                                  ),
                                  onPressed: () {
                                    values.searchBuildingNumberController
                                        .clear();
                                    values.searchBuildingsLocally();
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

                  const Spacer(),
                  // Reset Button
                  GestureDetector(
                    onTap: () {
                      print("Tapped on the reset button ");
                      values.resetBuildingSelection();
                    },
                    child: Container(
                      height: 45,
                      width: 45,
                      decoration: BoxDecoration(
                        border: Border.all(color: grey5454),
                        borderRadius: BorderRadius.circular(30),
                        color: whiteFFFF,
                      ),
                      child: const Center(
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
                child:
                    Consumer<AdminProvider>(builder: (context1, value1, child) {
                  bool hasbuildings = value1.selectedBuildRoute.isEmpty ||
                      value1.filteredBuildingDetailsList.any((build) =>
                          build.route == value1.selectedBuildRoute &&
                          (value1.selectedRegions
                                  .contains(build.buldingRegion) ||
                              value1.selectedRegions.contains("All")));
                  if (value1.listBuildingDetailsLoader) {
                    return const Padding(
                      padding: EdgeInsets.all(32.0),
                      child: Center(
                        child:
                            CircularProgressIndicator(color: Color(0xFF3F9DFF)),
                      ),
                    );
                  }
                  if (!hasbuildings && value1.selectedBuildRoute.isNotEmpty) {
                    // Show no locations message in a container that looks like a list item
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
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text_Widget(
                                    text: 'No buildings found!',
                                    fontSize: 16,
                                    fontweight: wt500,
                                    textAlign: TextAlign.center,
                                    color: grey5454,
                                  ),
                                  sizedBoxHT5,
                                  Text_Widget(
                                    text:
                                        'No buildins available for the selected route and region.',
                                    fontSize: 14,
                                    fontweight: wt400,
                                    textAlign: TextAlign.center,
                                    color: grey9B9B,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }
                  return value1.filteredBuildingDetailsList.isNotEmpty
                      ? ListView.separated(
                          shrinkWrap: true,
                          itemBuilder: (context, index) => Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  color: whiteFFFF,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.1),
                                      spreadRadius: 2,
                                      blurRadius: 2,
                                      offset: const Offset(
                                          0, 1), // changes position of shadow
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
                                              Expanded(
                                                child: Row(
                                                  children: [
                                                    Image.asset(
                                                      'assets/web/adminImages/region.png',
                                                      scale: 4,
                                                    ),
                                                    sizedBoxWT10,
                                                    Text_Widget(
                                                      text: 'Region',
                                                      fontSize: 16,
                                                      fontweight: wt400,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Expanded(
                                                child: Text_Widget(
                                                  text: value1
                                                      .filteredBuildingDetailsList[
                                                          index]
                                                      .buldingRegion,
                                                  fontSize: 16,
                                                  fontweight: wt500,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Expanded(
                                          child: Row(
                                            children: [
                                              Expanded(
                                                child: Row(
                                                  children: [
                                                    Image.asset(
                                                        'assets/web/adminImages/buildingnumber.png',
                                                        scale: 4),
                                                    sizedBoxWT10,
                                                    Text_Widget(
                                                      text: '  Building Number',
                                                      fontSize: 16,
                                                      fontweight: wt400,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Expanded(
                                                child: Row(
                                                  children: [
                                                    Text_Widget(
                                                      text: value1
                                                          .filteredBuildingDetailsList[
                                                              index]
                                                          .buildingNumber,
                                                      fontSize: 16,
                                                      fontweight: wt500,
                                                    ),
                                                    const Spacer(),
                                                    if (value1.hasPermission('buildings', 'edit'))
                                                      InkWell(
                                                        onTap: () async {
                                                          final building = value1
                                                                  .filteredBuildingDetailsList[
                                                              index];

                                                          value1.updateBuildingRegion(
                                                              building
                                                                  .buldingRegion);

                                                          value1
                                                              .updateBuildingRoute(
                                                                  building.route);

                                                          await value1
                                                              .loadLocationsForRoute(
                                                                  building.route);

                                                          value1
                                                              .updateBuildingLocation(
                                                                  building
                                                                      .location);

                                                          value1.buildingNameController
                                                                  .text =
                                                              building
                                                                  .buildingName;
                                                          value1.buildingNumberController
                                                                  .text =
                                                              building
                                                                  .buildingNumber;
                                                          value1.buildingLatitudeController
                                                                  .text =
                                                              building
                                                                  .buildingLatitude
                                                                  .toString();
                                                          value1.buildingLongitudeController
                                                                  .text =
                                                              building
                                                                  .buildingLongitude
                                                                  .toString();
                                                          value1.buildingStreetNameController
                                                                  .text =
                                                              building
                                                                  .buildingStreetName;

                                                          callNext(
                                                              UpdateBuildings(
                                                                buildingId: building
                                                                    .buildingId,
                                                                buildingRegion:
                                                                    building
                                                                        .buldingRegion,
                                                              ),
                                                              context);
                                                        },
                                                        child: Container(
                                                          padding:
                                                              const EdgeInsets
                                                                  .symmetric(
                                                                  horizontal: 5,
                                                                  vertical: 5),
                                                          decoration:
                                                              BoxDecoration(
                                                            color: Colors.white,
                                                            // Fill color white
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(30),
                                                            border: Border.all(
                                                                color: const Color(
                                                                    0xFF2C3F9D)),
                                                          ),
                                                          child: Row(
                                                            children: [
                                                              Image.asset(
                                                                "assets/editIcons.png",
                                                                scale: 5,
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                    sizedBoxHT10,
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Row(
                                            children: [
                                              Expanded(
                                                child: Row(
                                                  children: [
                                                    Image.asset(
                                                      'assets/web/adminImages/region.png',
                                                      scale: 4,
                                                    ),
                                                    sizedBoxWT10,
                                                    Text_Widget(
                                                      text: 'Route',
                                                      fontSize: 16,
                                                      fontweight: wt400,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Expanded(
                                                child: Text_Widget(
                                                  text: value1
                                                      .filteredBuildingDetailsList[
                                                          index]
                                                      .route,
                                                  fontSize: 16,
                                                  fontweight: wt500,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Expanded(
                                          child: Row(
                                            children: [
                                              Expanded(
                                                child: Row(
                                                  children: [
                                                    Image.asset(
                                                        'assets/adminImages/location.png',
                                                        scale: 4),
                                                    sizedBoxWT10,
                                                    Text_Widget(
                                                      text: 'Latitude',
                                                      fontSize: 16,
                                                      fontweight: wt400,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Expanded(
                                                child: Row(
                                                  children: [
                                                    Text_Widget(
                                                      text: value1
                                                          .filteredBuildingDetailsList[
                                                              index]
                                                          .buildingLatitude
                                                          .toString(),
                                                      fontSize: 16,
                                                      fontweight: wt500,
                                                    ),
                                                    const Spacer(),
                                                    if (value1.hasPermission('buildings', 'delete'))
                                                      InkWell(
                                                        onTap: () {
                                                          showDeleteConfirmationDialogForBuilding(
                                                            context,
                                                            sub:
                                                                "Are you sure you want to delete the building?",
                                                            cancelText: "Cancel",
                                                            okText: "Delete",
                                                            onOkPressed: () {
                                                              if (value1
                                                                  .deleteBuildingsLoader) {
                                                                return;
                                                              }
                                                              final building =
                                                                  value1.filteredBuildingDetailsList[
                                                                      index];
                                                              value1.deletedBuildings(
                                                                  building
                                                                      .buildingId,
                                                                  context);
                                                            },
                                                          );
                                                        },
                                                        child: Container(
                                                          padding:
                                                              const EdgeInsets
                                                                  .symmetric(
                                                                  horizontal: 5,
                                                                  vertical: 5),
                                                          decoration:
                                                              BoxDecoration(
                                                            color: Colors.white,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(20),
                                                            border: Border.all(
                                                                color: red04700),
                                                          ),
                                                          child: const Row(
                                                            children: [
                                                              Icon(
                                                                Icons
                                                                    .delete_outline_outlined,
                                                                color: Colors.red,
                                                                size: 20,
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                    sizedBoxHT10,
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Row(
                                            children: [
                                              Expanded(
                                                child: Row(
                                                  children: [
                                                    Image.asset(
                                                        'assets/adminImages/building.png',
                                                        scale: 4),
                                                    sizedBoxWT10,
                                                    Text_Widget(
                                                      text: ' Location',
                                                      fontSize: 16,
                                                      fontweight: wt400,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Expanded(
                                                child: Text_Widget(
                                                  text: value1
                                                      .filteredBuildingDetailsList[
                                                          index]
                                                      .location,
                                                  fontSize: 16,
                                                  fontweight: wt500,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Expanded(
                                          child: Row(
                                            children: [
                                              Expanded(
                                                child: Row(
                                                  children: [
                                                    Image.asset(
                                                        'assets/adminImages/location.png',
                                                        scale: 4),
                                                    sizedBoxWT10,
                                                    Text_Widget(
                                                      text: 'Longitude',
                                                      fontSize: 16,
                                                      fontweight: wt400,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Expanded(
                                                child: Row(
                                                  children: [
                                                    Text_Widget(
                                                      text: value1
                                                          .filteredBuildingDetailsList[
                                                              index]
                                                          .buildingLongitude
                                                          .toString(),
                                                      fontSize: 16,
                                                      fontweight: wt500,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                    sizedBoxHT10,
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Row(
                                            children: [
                                              Expanded(
                                                child: Row(
                                                  children: [
                                                    Image.asset(
                                                        'assets/adminImages/building.png',
                                                        scale: 4),
                                                    sizedBoxWT10,
                                                    Text_Widget(
                                                      text: ' Building Name',
                                                      fontSize: 16,
                                                      fontweight: wt400,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Expanded(
                                                child: Text_Widget(
                                                  text: value1
                                                      .filteredBuildingDetailsList[
                                                          index]
                                                      .buildingName,
                                                  fontSize: 16,
                                                  fontweight: wt500,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Expanded(
                                          child: Row(
                                            children: [
                                              Expanded(
                                                child: Row(
                                                  children: [
                                                    Image.asset(
                                                        'assets/web/adminImages/address.png',
                                                        scale: 4),
                                                    sizedBoxWT10,
                                                    Row(
                                                      children: [
                                                        Text_Widget(
                                                          text: 'Street Name',
                                                          fontSize: 16,
                                                          fontweight: wt400,
                                                        ),
                                                        // Text(
                                                        //   ' *',
                                                        //   style: TextStyle(color: Colors.red),
                                                        // )
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Expanded(
                                                child: Text_Widget(
                                                  text: value1
                                                      .filteredBuildingDetailsList[
                                                          index]
                                                      .buildingStreetName,
                                                  fontSize: 16,
                                                  fontweight: wt500,
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                      ],
                                    )
                                  ],
                                ),
                              ),
                          separatorBuilder: (context, index) => sizedBoxHT10,
                          itemCount: value1.filteredBuildingDetailsList.length)
                      : const Center(
                          child: Text(
                            "No buildings found",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 23,
                            ),
                          ),
                        );
                }),
              ),
            ),
          ],
        ),
      ));
    });
  }
}

// Add buildings
class CreateBuildingScreen extends StatelessWidget {
  String from, regionId, regionName, routeName;
  CreateBuildingScreen(
      {required this.from,
      required this.regionId,
      required this.regionName,
      required this.routeName,
      super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(builder: (context2, addBuilding, child) {
      return Scaffold(
        backgroundColor: whiteFFFF,
        body: Center(
          child: Container(
            width: 781,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: whiteFFFF,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1), // Shadow color
                  spreadRadius: 2, // Spread radius
                  blurRadius: 5, // Blur radius
                  offset:
                      const Offset(0, 1), // Changes the position of the shadow
                ),
              ],
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Appbar_Widget(
                  title: 'Add Building',
                  fontSize: 22,
                  fontWeight: wt600,
                ),
                sizedBoxHT5,
                Row(
                  children: [
                    from == "routescreen"
                        ? const SizedBox()
                        : Expanded(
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
                                      ),
                                      const Text(
                                        ' *',
                                        style: TextStyle(color: Colors.red),
                                      )
                                    ],
                                  ),
                                ),
                                sizedBoxHT5,
                                Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10),
                                    decoration: BoxDecoration(
                                        color: greyEBEB,
                                        borderRadius:
                                            BorderRadius.circular(10)),
                                    height: 50,
                                    width: 400,
                                    child: Consumer<AdminProvider>(
                                      builder:
                                          (context, categoryProvider, child) {
                                        return DropdownButtonHideUnderline(
                                          child: DropdownButton<String>(
                                            value: categoryProvider
                                                    .selectedBuildingRegion
                                                    .isNotEmpty
                                                ? categoryProvider
                                                    .selectedBuildingRegion
                                                : null,
                                            hint: const Text("Select Region"),
                                            items: categoryProvider
                                                .regionModelList
                                                .map((region) {
                                              return DropdownMenuItem<String>(
                                                value: region.regionName,
                                                child: Text(region.regionName,
                                                    style: const TextStyle(
                                                        fontSize: 16,
                                                        color: Colors.black)),
                                              );
                                            }).toList(),
                                            onChanged: (value) {
                                              categoryProvider
                                                  .updateBuildingRegion(
                                                value!,
                                              );
                                            },
                                            icon: const Icon(
                                                Icons
                                                    .keyboard_arrow_down_outlined,
                                                color: Colors.black),
                                          ),
                                        );
                                      },
                                    )),
                              ],
                            ),
                          ),
                    sizedBoxWT15,
                    Expanded(
                      child: Column(
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Row(
                              children: [
                                Text_Widget(
                                  text: '   Building Number',
                                  fontSize: 12,
                                  fontweight: wt400,
                                ),
                                const Text(
                                  ' *',
                                  style: TextStyle(color: Colors.red),
                                )
                              ],
                            ),
                          ),
                          sizedBoxHT5,
                          Container(
                            child: TextField(
                              controller: addBuilding.buildingNumberController,
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: greyEBEB,
                                border: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                    borderRadius: BorderRadius.circular(8)),
                                hintText: 'Enter Building Number',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                sizedBoxHT10,
                from == "routescreen"
                    ? Row(
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Row(
                                    children: [
                                      Text_Widget(
                                        text: '   Latitude',
                                        fontSize: 12,
                                        fontweight: wt400,
                                      ),
                                      // Text(
                                      //   ' *',
                                      //   style: TextStyle(color: Colors.red),
                                      // )
                                    ],
                                  ),
                                ),
                                sizedBoxHT5,
                                Container(
                                  child: TextField(
                                    keyboardType: TextInputType.number,
                                    controller:
                                        addBuilding.buildingLatitudeController,
                                    decoration: InputDecoration(
                                      filled: true,
                                      fillColor: greyEBEB,
                                      border: OutlineInputBorder(
                                          borderSide: BorderSide.none,
                                          borderRadius:
                                              BorderRadius.circular(8)),
                                      hintText: 'Enter Latitude',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          sizedBoxWT15,
                          Expanded(
                            child: Column(
                              children: [
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Row(
                                    children: [
                                      Text_Widget(
                                        text: '   Longitude',
                                        fontSize: 12,
                                        fontweight: wt400,
                                      ),
                                      // Text(
                                      //   ' *',
                                      //   style: TextStyle(color: Colors.red),
                                      // )
                                    ],
                                  ),
                                ),
                                sizedBoxHT5,
                                Container(
                                  child: TextField(
                                    keyboardType: TextInputType.number,
                                    controller:
                                        addBuilding.buildingLongitudeController,
                                    decoration: InputDecoration(
                                      filled: true,
                                      fillColor: greyEBEB,
                                      border: OutlineInputBorder(
                                          borderSide: BorderSide.none,
                                          borderRadius:
                                              BorderRadius.circular(8)),
                                      hintText: 'Enter Longitude',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      )
                    : Row(
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Row(
                                    children: [
                                      Text_Widget(
                                        text: '   Route',
                                        fontSize: 12,
                                        fontweight: wt400,
                                      ),
                                      const Text(
                                        ' *',
                                        style: TextStyle(color: Colors.red),
                                      )
                                    ],
                                  ),
                                ),
                                sizedBoxHT5,
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10),
                                  decoration: BoxDecoration(
                                    color: greyEBEB,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  height: 50,
                                  width: 400,
                                  child: Consumer<AdminProvider>(
                                    builder:
                                        (context, categoryProvider, child) {
                                      // Get filtered routes for the selected region
                                      List<String> filteredRoutes =
                                          categoryProvider
                                                  .selectedBuildingRegion
                                                  .isNotEmpty
                                              ? categoryProvider
                                                  .getRoutesByRegion(
                                                      context,
                                                      categoryProvider
                                                          .selectedBuildingRegion)
                                              : [];

                                      return DropdownButtonHideUnderline(
                                        child: DropdownButton<String>(
                                          value: categoryProvider
                                                      .selectedBuildingRoute
                                                      .isNotEmpty &&
                                                  filteredRoutes.contains(
                                                      categoryProvider
                                                          .selectedBuildingRoute)
                                              ? categoryProvider
                                                  .selectedBuildingRoute
                                              : null,
                                          hint: const Text("Select Route"),
                                          items: filteredRoutes.isEmpty
                                              ? [
                                                  const DropdownMenuItem<
                                                      String>(
                                                    value: null,
                                                    enabled: false,
                                                    // Disable interaction with this item
                                                    child: Text(
                                                      "No Route Found",
                                                      style: TextStyle(
                                                          fontSize: 16,
                                                          color:
                                                              Colors.black54),
                                                    ),
                                                  ),
                                                ]
                                              : filteredRoutes.map((route) {
                                                  return DropdownMenuItem<
                                                      String>(
                                                    value: route,
                                                    child: Text(
                                                      route,
                                                      style: const TextStyle(
                                                          fontSize: 16,
                                                          color: Colors.black),
                                                    ),
                                                  );
                                                }).toList(),
                                          onChanged: (value) {
                                            if (!filteredRoutes.isEmpty &&
                                                value != null) {
                                              print("Selected route: $value");
                                              categoryProvider
                                                  .updateBuildingRoute(value);
                                            }
                                            // Do nothing if filteredRoutes is empty or value is null
                                          },
                                          icon: const Icon(
                                            Icons.keyboard_arrow_down_outlined,
                                            color: Colors.black,
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                          sizedBoxWT15,
                          Expanded(
                            child: Column(
                              children: [
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Row(
                                    children: [
                                      Text_Widget(
                                        text: '   Latitude',
                                        fontSize: 12,
                                        fontweight: wt400,
                                      ),
                                      // Text(
                                      //   ' *',
                                      //   style: TextStyle(color: Colors.red),
                                      // )
                                    ],
                                  ),
                                ),
                                sizedBoxHT5,
                                Container(
                                  child: TextField(
                                    keyboardType: TextInputType.number,
                                    controller:
                                        addBuilding.buildingLatitudeController,
                                    decoration: InputDecoration(
                                      filled: true,
                                      fillColor: greyEBEB,
                                      border: OutlineInputBorder(
                                          borderSide: BorderSide.none,
                                          borderRadius:
                                              BorderRadius.circular(8)),
                                      hintText: 'Enter Latitude',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                sizedBoxHT10,
                from == "routescreen"
                    ? const SizedBox()
                    : Row(
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Row(
                                    children: [
                                      Text_Widget(
                                        text: '   Location',
                                        fontSize: 12,
                                        fontweight: wt400,
                                      ),
                                      const Text(
                                        ' *',
                                        style: TextStyle(color: Colors.red),
                                      )
                                    ],
                                  ),
                                ),
                                sizedBoxHT5,
                                // Location Dropdown
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10),
                                  decoration: BoxDecoration(
                                    color: greyEBEB,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  height: 50,
                                  width: 400,
                                  child: Consumer<AdminProvider>(
                                    builder:
                                        (context, categoryProvider, child) {
                                      // Get filtered locations for the selected route
                                      // List<String> filteredLocations =
                                      //     categoryProvider
                                      //             .selectedBuildingRoute.isNotEmpty
                                      //         ? categoryProvider.getLocationByRoute(
                                      //             context,
                                      //             categoryProvider
                                      //                 .selectedBuildingRoute)
                                      //         : [];

                                      List<String> filteredLocations =
                                          categoryProvider.selectedBuildingRoute
                                                  .isNotEmpty
                                              ? categoryProvider
                                                  .getLocationByRoute(
                                                      context,
                                                      categoryProvider
                                                          .selectedBuildingRoute,
                                              categoryProvider.selectedBuildingRegion)
                                                  .toSet()
                                                  .toList()
                                              : [];

                                      // Reset the selected location if the route changes and the current location isn't in the new list
                                      if (categoryProvider.selectedBuildingRoute.isNotEmpty &&
                                          categoryProvider
                                              .selectedBuildingLocation
                                              .isNotEmpty &&
                                          !filteredLocations.contains(
                                              categoryProvider
                                                  .selectedBuildingLocation)) {
                                        Future.microtask(() => categoryProvider
                                            .updateBuildingLocation(''));
                                      }

                                      return DropdownButtonHideUnderline(
                                        child: DropdownButton<String>(
                                          value: categoryProvider
                                                      .selectedBuildingLocation
                                                      .isNotEmpty &&
                                                  filteredLocations.contains(
                                                      categoryProvider
                                                          .selectedBuildingLocation)
                                              ? categoryProvider
                                                  .selectedBuildingLocation
                                              : null,
                                          hint: const Text("Select Location"),
                                          // "Select Location" in Malayalam
                                          items: filteredLocations.isEmpty
                                              ? [
                                                  const DropdownMenuItem<
                                                      String>(
                                                    value: null,
                                                    enabled: false,
                                                    // Disable interaction with this item
                                                    child: Text(
                                                      "No Location Found",
                                                      style: TextStyle(
                                                          fontSize: 16,
                                                          color:
                                                              Colors.black54),
                                                    ),
                                                  ),
                                                ]
                                              : filteredLocations
                                                  .map((location) {
                                                  return DropdownMenuItem<
                                                      String>(
                                                    value: location,
                                                    child: Text(
                                                      location,
                                                      style: const TextStyle(
                                                          fontSize: 16,
                                                          color: Colors.black),
                                                    ),
                                                  );
                                                }).toList(),
                                          onChanged: (value) {
                                            if (!filteredLocations.isEmpty &&
                                                value != null) {
                                              print(
                                                  "Selected location: $value");
                                              categoryProvider
                                                  .updateBuildingLocation(
                                                      value);
                                            }
                                            // Do nothing if filteredLocations is empty or value is null
                                          },
                                          icon: const Icon(
                                            Icons.keyboard_arrow_down_outlined,
                                            color: Colors.black,
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                          sizedBoxWT15,
                          Expanded(
                            child: Column(
                              children: [
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Row(
                                    children: [
                                      Text_Widget(
                                        text: '   Longitude',
                                        fontSize: 12,
                                        fontweight: wt400,
                                      ),
                                      // Text(
                                      //   ' *',
                                      //   style: TextStyle(color: Colors.red),
                                      // )
                                    ],
                                  ),
                                ),
                                sizedBoxHT5,
                                Container(
                                  child: TextField(
                                    keyboardType: TextInputType.number,
                                    controller:
                                        addBuilding.buildingLongitudeController,
                                    decoration: InputDecoration(
                                      filled: true,
                                      fillColor: greyEBEB,
                                      border: OutlineInputBorder(
                                          borderSide: BorderSide.none,
                                          borderRadius:
                                              BorderRadius.circular(8)),
                                      hintText: 'Enter Longitude',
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
                    Expanded(
                      child: Column(
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Row(
                              children: [
                                Text_Widget(
                                  text: '   Building Name',
                                  fontSize: 12,
                                  fontweight: wt400,
                                ),
                                const Text(
                                  ' *',
                                  style: TextStyle(color: Colors.red),
                                )
                              ],
                            ),
                          ),
                          sizedBoxHT5,
                          Container(
                            child: TextField(
                              controller: addBuilding.buildingNameController,
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: greyEBEB,
                                border: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                    borderRadius: BorderRadius.circular(8)),
                                hintText: 'Enter Building Name',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    sizedBoxWT15,
                    Expanded(
                      child: Column(
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Row(
                              children: [
                                Text_Widget(
                                  text: '   Street Name',
                                  fontSize: 12,
                                  fontweight: wt400,
                                ),
                                const Text(
                                  ' *',
                                  style: TextStyle(color: Colors.red),
                                )
                              ],
                            ),
                          ),
                          sizedBoxHT5,
                          Container(
                            child: TextField(
                              controller:
                                  addBuilding.buildingStreetNameController,
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: greyEBEB,
                                border: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                    borderRadius: BorderRadius.circular(8)),
                                hintText: 'Enter Street Name',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                //section dropdown
                // from == "routescreen"
                //     ? const SizedBox()
                //     :
                Consumer<AdminProvider>(
                  builder: (context, staffValue, child) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 14),
                        Padding(
                          padding: const EdgeInsets.only(left: 8.0),
                          child: RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: 'Route Section',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey[600],
                                  ),
                                ),
                                // const TextSpan(
                                //   text: '*',
                                //   style: TextStyle(
                                //     fontSize: 12,
                                //     color: Colors.red,
                                //   ),
                                // ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 1),
                        Container(
                          height: 59,
                          width: double.infinity,
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 3, vertical: 8),
                          decoration: BoxDecoration(
                            color: greyEBEB,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: staffValue.selectedSection.isNotEmpty
                                  ? staffValue.selectedSection
                                  : null,
                              hint: const Text(
                                "Select Section",
                                style: TextStyle(color: Colors.black),
                              ),
                              items: staffValue.sectionOptions.map((section) {
                                return DropdownMenuItem<String>(
                                  value: section,
                                  child: Text(
                                    section,
                                    style: const TextStyle(
                                        fontSize: 16, color: Colors.black),
                                  ),
                                );
                              }).toList(),
                              onChanged: (value) {
                                staffValue.updateSection(value!);
                              },
                              icon: const Icon(
                                Icons.keyboard_arrow_down_outlined,
                                color: Colors.black,
                              ),
                              isExpanded: true,
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),

                sizedBoxHT20,
                from == "routescreen"
                    ? Row(
                        children: [
                          Expanded(
                            child: PrimaryButton_Widget(
                              text: 'Add',
                              onPressed: () {
                                if (addBuilding
                                        .buildingNameController.text.isEmpty ||
                                    addBuilding.buildingNumberController.text
                                        .isEmpty ||
                                    addBuilding.buildingStreetNameController
                                        .text.isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Please fill all fields'),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                } else {
                                  addBuilding.addBuildingsFromRoute(
                                      regionId, regionName, routeName);
                                  addBuilding.clearBuildingValues();
                                  back(context);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content:
                                          Text('Building successfully added'),
                                      backgroundColor: Colors.green,
                                    ),
                                  );
                                }
                              },
                            ),
                          )
                        ],
                      )
                    : Row(
                        children: [
                          Expanded(
                            child: PrimaryButton_Widget(
                              text: 'Add',
                              onPressed: () {
                                if (addBuilding.addBuildingLoader) {
                                  return;
                                }
                                if (addBuilding
                                        .buildingNameController.text.isEmpty ||
                                    addBuilding.buildingNumberController.text
                                        .isEmpty ||
                                    addBuilding
                                        .selectedBuildingRegion.isEmpty ||
                                    addBuilding.selectedBuildingRoute.isEmpty ||
                                    addBuilding
                                        .selectedBuildingLocation.isEmpty ||
                                    // addBuilding
                                    //     .buildingLatitudeController.text.isEmpty ||
                                    // addBuilding
                                    //     .buildingLongitudeController.text.isEmpty ||
                                    addBuilding.buildingStreetNameController
                                        .text.isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Please fill all fields'),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                } else {
                                  addBuilding.addBuildings(context);
                                }
                              },
                              child: addBuilding.addBuildingLoader
                                  ? const SizedBox(
                                      width: 25,
                                      height: 25,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 3,
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                                Colors.white),
                                      ),
                                    )
                                  : null,
                            ),
                          )
                        ],
                      )
              ],
            ),
          ),
        ),
      );
    });
  }
}

// Update Buildings
class UpdateBuildings extends StatelessWidget {
  final String buildingId;
  final String buildingRegion;

  UpdateBuildings({
    super.key,
    required this.buildingId,
    required this.buildingRegion,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(builder: (context1, building, child) {
      return Scaffold(
        backgroundColor: whiteFFFF,
        body: Center(
          child: Container(
            width: 781,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: whiteFFFF,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1), // Shadow color
                  spreadRadius: 2, // Spread radius
                  blurRadius: 5, // Blur radius
                  offset:
                      const Offset(0, 1), // Changes the position of the shadow
                ),
              ],
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Appbar_Widget(
                  title: 'Edit Building',
                  fontSize: 22,
                  fontWeight: wt600,
                ),
                sizedBoxHT5,
                Row(
                  children: [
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
                                ),
                                const Text(
                                  ' *',
                                  style: TextStyle(color: Colors.red),
                                )
                              ],
                            ),
                          ),
                          sizedBoxHT5,
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            decoration: BoxDecoration(
                                color: greyEBEB,
                                borderRadius: BorderRadius.circular(10)),
                            height: 50,
                            width: 400,
                            child: Consumer<AdminProvider>(
                              builder: (context, categoryProvider, child) {
                                return DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    value: categoryProvider
                                            .selectedBuildingRegion.isNotEmpty
                                        ? categoryProvider
                                            .selectedBuildingRegion
                                        : null,
                                    items: categoryProvider.regionModelList
                                        .map((region) {
                                      return DropdownMenuItem<String>(
                                        value: region.regionName,
                                        child: Text(region.regionName),
                                      );
                                    }).toList(),
                                    onChanged: (value) {
                                      if (value != null) {
                                        categoryProvider
                                            .updateBuildingRegion(value);
                                      }
                                    },
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    sizedBoxWT15,
                    Expanded(
                      child: Column(
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Row(
                              children: [
                                Text_Widget(
                                  text: '   Route',
                                  fontSize: 12,
                                  fontweight: wt400,
                                ),
                                const Text(
                                  ' *',
                                  style: TextStyle(color: Colors.red),
                                )
                              ],
                            ),
                          ),
                          sizedBoxHT5,
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            decoration: BoxDecoration(
                                color: greyEBEB,
                                borderRadius: BorderRadius.circular(10)),
                            height: 50,
                            width: 400,
                            child: Consumer<AdminProvider>(
                              builder: (context, categoryProvider, child) {
                                // Get filtered routes for the selected region
                                List<String> filteredRoutes = categoryProvider
                                        .selectedBuildingRegion.isNotEmpty
                                    ? categoryProvider.getRoutesByRegion(
                                        context,
                                        categoryProvider.selectedBuildingRegion)
                                    : [];

                                return DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    value: categoryProvider
                                            .selectedBuildingRoute.isNotEmpty
                                        ? categoryProvider.selectedBuildingRoute
                                        : null,
                                    items: categoryProvider
                                        .getRoutesByRegion(
                                      context,
                                      categoryProvider.selectedBuildingRegion,
                                    )
                                        .map((route) {
                                      return DropdownMenuItem<String>(
                                        value: route,
                                        child: Text(route),
                                      );
                                    }).toList(),
                                    onChanged: (value) {
                                      if (value != null) {
                                        categoryProvider
                                            .updateBuildingRoute(value);
                                      }
                                    },
                                  ),
                                );
                              },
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
                    Expanded(
                      child: Column(
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Row(
                              children: [
                                Text_Widget(
                                  text: '   Location',
                                  fontSize: 12,
                                  fontweight: wt400,
                                ),
                                const Text(
                                  ' *',
                                  style: TextStyle(color: Colors.red),
                                )
                              ],
                            ),
                          ),
                          sizedBoxHT5,
                          // Location Dropdown
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            decoration: BoxDecoration(
                                color: greyEBEB,
                                borderRadius: BorderRadius.circular(10)),
                            height: 50,
                            width: 400,
                            child: Consumer<AdminProvider>(
                              builder: (context, categoryProvider, child) {
                                // Get filtered locations for the selected route
                                List<String> filteredLocations =
                                    categoryProvider
                                            .selectedBuildingRoute.isNotEmpty
                                        ? categoryProvider.getLocationByRoute(
                                            context,
                                            categoryProvider
                                                .selectedBuildingRoute,
                                    categoryProvider.selectedBuildingRegion)
                                        : [];

                                // Reset the selected location if the route changes and the current location isn't in the new list
                                if (categoryProvider
                                        .selectedBuildingRoute.isNotEmpty &&
                                    categoryProvider
                                        .selectedBuildingLocation.isNotEmpty &&
                                    !filteredLocations.contains(categoryProvider
                                        .selectedBuildingLocation)) {
                                  // Use Future.microtask to avoid rebuilding during build
                                  Future.microtask(() => categoryProvider
                                      .updateBuildingLocation(''));
                                }

                                return DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    value: categoryProvider
                                            .selectedBuildingLocation.isNotEmpty
                                        ? categoryProvider
                                            .selectedBuildingLocation
                                        : null,
                                    items: categoryProvider
                                        .getLocationByRoute(
                                      context,
                                      categoryProvider.selectedBuildingRoute,
                                        categoryProvider.selectedBuildingRegion
                                    )
                                        .map((location) {
                                      return DropdownMenuItem<String>(
                                        value: location,
                                        child: Text(location),
                                      );
                                    }).toList(),
                                    onChanged: (value) {
                                      if (value != null) {
                                        categoryProvider
                                            .updateBuildingLocation(value);
                                      }
                                    },
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    sizedBoxWT15,
                    Expanded(
                      child: Column(
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Row(
                              children: [
                                Text_Widget(
                                  text: '   Latitude',
                                  fontSize: 12,
                                  fontweight: wt400,
                                ),
                                // Text(
                                //   ' *',
                                //   style: TextStyle(color: Colors.red),
                                // )
                              ],
                            ),
                          ),
                          sizedBoxHT5,
                          Container(
                            child: TextField(
                              keyboardType: TextInputType.number,
                              controller: building.buildingLatitudeController,
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: greyEBEB,
                                border: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                    borderRadius: BorderRadius.circular(8)),
                                hintText: 'Enter Latitude',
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
                    Expanded(
                      child: Column(
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Row(
                              children: [
                                Text_Widget(
                                  text: '   Building Name',
                                  fontSize: 12,
                                  fontweight: wt400,
                                ),
                                const Text(
                                  ' *',
                                  style: TextStyle(color: Colors.red),
                                )
                              ],
                            ),
                          ),
                          sizedBoxHT5,
                          Container(
                            child: TextField(
                              controller: building.buildingNameController,
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: greyEBEB,
                                border: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                    borderRadius: BorderRadius.circular(8)),
                                hintText: 'Enter Building Name',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    sizedBoxWT15,
                    Expanded(
                      child: Column(
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Row(
                              children: [
                                Text_Widget(
                                  text: '   Longitude',
                                  fontSize: 12,
                                  fontweight: wt400,
                                ),
                                // Text(
                                //   ' *',
                                //   style: TextStyle(color: Colors.red),
                                // )
                              ],
                            ),
                          ),
                          sizedBoxHT5,
                          Container(
                            child: TextField(
                              keyboardType: TextInputType.number,
                              controller: building.buildingLongitudeController,
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: greyEBEB,
                                border: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                    borderRadius: BorderRadius.circular(8)),
                                hintText: 'Enter Longitude',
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
                    Expanded(
                      child: Column(
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Row(
                              children: [
                                Text_Widget(
                                  text: '   Building Number',
                                  fontSize: 12,
                                  fontweight: wt400,
                                ),
                                const Text(
                                  ' *',
                                  style: TextStyle(color: Colors.red),
                                )
                              ],
                            ),
                          ),
                          sizedBoxHT5,
                          Container(
                            child: TextField(
                              controller: building.buildingNumberController,
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: greyEBEB,
                                border: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                    borderRadius: BorderRadius.circular(8)),
                                hintText: 'Enter Building Number',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    sizedBoxWT15,
                    Expanded(
                      child: Column(
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Row(
                              children: [
                                Text_Widget(
                                  text: '   Street Name',
                                  fontSize: 12,
                                  fontweight: wt400,
                                ),
                                const Text(
                                  ' *',
                                  style: TextStyle(color: Colors.red),
                                )
                              ],
                            ),
                          ),
                          sizedBoxHT5,
                          Container(
                            child: TextField(
                              controller: building.buildingStreetNameController,
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: greyEBEB,
                                border: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                    borderRadius: BorderRadius.circular(8)),
                                hintText: 'Enter Street Name',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                sizedBoxHT20,
                Row(
                  children: [
                    Expanded(
                      child: PrimaryButton_Widget(
                        text: 'Update',
                        onPressed: () async {
                          if (building.addBuildingLoader) {
                            return;
                          }
                          if (building.buildingNameController.text.isEmpty ||
                              building.buildingNumberController.text.isEmpty ||
                              // building
                              //     .buildingLatitudeController.text.isEmpty ||
                              // building
                              //     .buildingLongitudeController.text.isEmpty ||
                              // // building
                              //     .buildingStreetNameController.text.isEmpty ||
                              building.selectedBuildingRegion.isEmpty ||
                              building.selectedBuildingRoute.isEmpty ||
                              building.selectedBuildingLocation.isEmpty ||
                              building
                                  .buildingStreetNameController.text.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("All fields are required!",
                                    style: TextStyle(color: Colors.white)),
                                backgroundColor: Colors.red,
                              ),
                            );
                          } else {
                            await building.editBuilding(buildingId);
                            back(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Building successfully updated'),
                                backgroundColor: Colors.green,
                              ),
                            );
                          }
                        },
                        child: building.addBuildingLoader
                            ? const SizedBox(
                                width: 25,
                                height: 25,
                                child: CircularProgressIndicator(
                                  strokeWidth: 3,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.white),
                                ),
                              )
                            : null,
                      ),
                    )
                  ],
                )
              ],
            ),
          ),
        ),
      );
    });
  }
}
