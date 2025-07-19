import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../widgets/alertBox/confirmDeleteBox.dart';

class AddBuildingScreen extends StatelessWidget {
  AddBuildingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AdminProvider>(context);
    provider.getBuildingDetails();
    return Consumer<AdminProvider>(builder: (context1, values, child) {
      return Scaffold(
          body: Container(
        color: whiteFFFF,
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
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
                    text: "Add Building",
                    fontSize: 22,
                    fontweight: wt500,
                  ),
                  Spacer(),
                  Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: blueF3FF,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Row(
                      children: [
                        Text_Widget(
                          text: 'Total Building',
                          fontSize: 14,
                          fontweight: wt500,
                        ),
                        SizedBox(
                          width: 15,
                        ),
                        Text_Widget(
                          text: values.buldingDetailsList.length.toString(),
                          fontSize: 14,
                          fontweight: wt600,
                        ),
                      ],
                    ),
                  ),
                  sizedBoxWT15,
                  Consumer<AdminProvider>(builder: (context1, value1, child) {
                    return PrimaryButton_Widget(
                      text: 'Add Building',
                      fontSize: 19,
                      fontweight: wt500,
                      onPressed: () {
                        callNext(CreateBuildingScreen(), context);
                        value1.clearBuildingValues();
                      },
                      height: 50,
                    );
                  })
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child:
                    Consumer<AdminProvider>(builder: (context1, value1, child) {

                  return

                    value1.buldingDetailsList.isNotEmpty
                      ? ListView.separated(
                          shrinkWrap: true,
                          itemBuilder: (context, index) => Container(
                                padding: EdgeInsets.all(16),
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
                                                      'assets/adminImages/region.png',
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
                                                      .buldingDetailsList[index]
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
                                                        'assets/adminImages/buildingnumber.png',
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
                                                          .buldingDetailsList[
                                                              index]
                                                          .buildingNumber,
                                                      fontSize: 16,
                                                      fontweight: wt500,
                                                    ),
                                                    Spacer(),
                                                    InkWell(
                                                      onTap: () async {
                                                        final building = value1
                                                                .buldingDetailsList[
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
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                                horizontal: 5,
                                                                vertical: 5),
                                                        decoration:
                                                            BoxDecoration(
                                                          color: Colors
                                                              .white, // Fill color white
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(30),
                                                          border: Border.all(
                                                              color: Color(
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
                                                      'assets/adminImages/region.png',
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
                                                      .buldingDetailsList[index]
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
                                                          .buldingDetailsList[
                                                              index]
                                                          .buildingLatitude
                                                          .toString(),
                                                      fontSize: 16,
                                                      fontweight: wt500,
                                                    ),
                                                    Spacer(),
                                                    InkWell(
                                                      onTap: () {
                                                        showDeleteConfirmationDialoggg(
                                                          context,
                                                          sub:
                                                              "Are you sure you want to delete the building?",
                                                          cancelText: "Cancel",
                                                          okText: "Delete",
                                                          onOkPressed: () {
                                                            final building =
                                                                value1.buldingDetailsList[
                                                                    index];
                                                            value1.deletedBuildings(
                                                                building
                                                                    .buildingId,
                                                                context);
                                                            back(context);
                                                          },
                                                        );
                                                      },
                                                      child: Container(
                                                        padding: EdgeInsets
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
                                                        child: Row(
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
                                                      .buldingDetailsList[index]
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
                                                          .buldingDetailsList[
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
                                                      .buldingDetailsList[index]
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
                                                        'assets/adminImages/address.png',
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
                                                      .buldingDetailsList[index]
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
                          itemCount: value1.buldingDetailsList.length)
                      : Center(
                          child: Text(
                            "List is Empty",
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
  CreateBuildingScreen({super.key});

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
                  offset: Offset(0, 1), // Changes the position of the shadow
                ),
              ],
            ),
            padding: EdgeInsets.all(16),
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
                                Text(
                                  ' *',
                                  style: TextStyle(color: Colors.red),
                                )
                              ],
                            ),
                          ),
                          sizedBoxHT5,
                          Container(
                              padding: EdgeInsets.symmetric(horizontal: 10),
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
                                      hint: Text("Select Region"),
                                      items: categoryProvider.regionModelList
                                          .map((region) {
                                        return DropdownMenuItem<String>(
                                          value: region.regionName,
                                          child: Text(region.regionName,
                                              style: TextStyle(
                                                  fontSize: 16,
                                                  color: Colors.black)),
                                        );
                                      }).toList(),
                                      onChanged: (value) {
                                        categoryProvider.updateBuildingRegion(
                                          value!,
                                        );
                                      },
                                      icon: Icon(
                                          Icons.keyboard_arrow_down_outlined,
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
                                Text(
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
                                  text: '   Route',
                                  fontSize: 12,
                                  fontweight: wt400,
                                ),
                                Text(
                                  ' *',
                                  style: TextStyle(color: Colors.red),
                                )
                              ],
                            ),
                          ),
                          sizedBoxHT5,
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 10),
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
                                if (filteredRoutes.isEmpty) {
                                  return DropdownButtonHideUnderline(
                                    child: DropdownButton<String>(
                                      value: null,
                                      hint: Text("No Route Found"),
                                      items: [],
                                      onChanged: null, // Disable the dropdown
                                      icon: Icon(
                                        Icons.keyboard_arrow_down_outlined,
                                        color: Colors.black,
                                      ),
                                    ),
                                  );
                                }
                                return DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    value: categoryProvider
                                            .selectedBuildingRoute.isNotEmpty
                                        ? categoryProvider.selectedBuildingRoute
                                        : null,
                                    hint: Text("Select Route"),
                                    items: filteredRoutes.map((route) {
                                      return DropdownMenuItem<String>(
                                        value: route,
                                        child: Text(route,
                                            style: TextStyle(
                                                fontSize: 16,
                                                color: Colors.black)),
                                      );
                                    }).toList(),
                                    onChanged: (value) {
                                      print("eeeeeeee");
                                      categoryProvider.updateBuildingRoute(
                                        value!,
                                      );
                                    },
                                    icon: Icon(
                                        Icons.keyboard_arrow_down_outlined,
                                        color: Colors.black),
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
                              controller:
                                  addBuilding.buildingLatitudeController,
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
                                  text: '   Location',
                                  fontSize: 12,
                                  fontweight: wt400,
                                ),
                                Text(
                                  ' *',
                                  style: TextStyle(color: Colors.red),
                                )
                              ],
                            ),
                          ),
                          sizedBoxHT5,
                          // Location Dropdown
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 10),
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
                                                .selectedBuildingRoute)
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
                                if (filteredLocations.isEmpty) {
                                  return DropdownButtonHideUnderline(
                                    child: DropdownButton<String>(
                                      value: null,
                                      hint: Text("No Location Found"),
                                      items: [],
                                      onChanged: null, // Disable the dropdown
                                      icon: Icon(
                                        Icons.keyboard_arrow_down_outlined,
                                        color: Colors.black,
                                      ),
                                    ),
                                  );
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
                                    hint: Text(
                                        "Select Location"), // "Select Location" in Malayalam
                                    items: filteredLocations.map((location) {
                                      return DropdownMenuItem<String>(
                                        value: location,
                                        child: Text(location,
                                            style: TextStyle(
                                                fontSize: 16,
                                                color: Colors.black)),
                                      );
                                    }).toList(),
                                    onChanged: (value) {
                                      if (value != null) {
                                        categoryProvider
                                            .updateBuildingLocation(value);
                                      }
                                    },
                                    icon: Icon(
                                        Icons.keyboard_arrow_down_outlined,
                                        color: Colors.black),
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
                              controller:
                                  addBuilding.buildingLongitudeController,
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
                                  text: '   Building Name',
                                  fontSize: 12,
                                  fontweight: wt400,
                                ),
                                Text(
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
                                Text(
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
                Consumer<AdminProvider>(
                  builder: (context, staffValue, child) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 14),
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
                                TextSpan(
                                  text: '*',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.red,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 1),
                        Container(
                          height: 59,
                          width: double.infinity,
                          margin: EdgeInsets.symmetric(horizontal: 4),
                          padding: EdgeInsets.symmetric(horizontal: 3, vertical: 8),
                          decoration: BoxDecoration(
                            color: greyEBEB,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: staffValue.selectedSection.isNotEmpty
                                  ? staffValue.selectedSection
                                  : null,
                              hint: Text(
                                "Select Section",
                                style: TextStyle(color: Colors.black),
                              ),
                              items: staffValue.sectionOptions.map((section) {
                                return DropdownMenuItem<String>(
                                  value: section,
                                  child: Text(
                                    section,
                                    style: TextStyle(fontSize: 16, color: Colors.black),
                                  ),
                                );
                              }).toList(),
                              onChanged: (value) {
                                staffValue.updateSection(value!);
                              },
                              icon: Icon(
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
                Row(
                  children: [
                    Expanded(
                      child: PrimaryButton_Widget(
                        text: 'Add',
                        onPressed: () {
                          if (addBuilding.buildingNameController.text.isEmpty ||
                              addBuilding
                                  .buildingNumberController.text.isEmpty ||
                              addBuilding.selectedBuildingRegion.isEmpty ||
                              addBuilding.selectedBuildingRoute.isEmpty ||
                              addBuilding.selectedBuildingLocation.isEmpty ||
                              // addBuilding
                              //     .buildingLatitudeController.text.isEmpty ||
                              // addBuilding
                              //     .buildingLongitudeController.text.isEmpty ||
                              addBuilding
                                  .buildingStreetNameController.text.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Please fill all fields'),
                                backgroundColor: Colors.red,
                              ),
                            );
                          } else {
                            addBuilding.addBuildings();
                            addBuilding.clearBuildingValues();
                            back(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Building successfully added'),
                                backgroundColor: Colors.green,
                              ),
                            );
                          }
                        },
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
                  offset: Offset(0, 1), // Changes the position of the shadow
                ),
              ],
            ),
            padding: EdgeInsets.all(16),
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
                                Text(
                                  ' *',
                                  style: TextStyle(color: Colors.red),
                                )
                              ],
                            ),
                          ),
                          sizedBoxHT5,
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 10),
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
                                Text(
                                  ' *',
                                  style: TextStyle(color: Colors.red),
                                )
                              ],
                            ),
                          ),
                          sizedBoxHT5,
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 10),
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
                                Text(
                                  ' *',
                                  style: TextStyle(color: Colors.red),
                                )
                              ],
                            ),
                          ),
                          sizedBoxHT5,
                          // Location Dropdown
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 10),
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
                                                .selectedBuildingRoute)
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
                                Text(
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
                                Text(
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
                                Text(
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
                              building.selectedBuildingLocation.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("All fields are required!",
                                    style: TextStyle(color: Colors.white)),
                                backgroundColor: Colors.red,
                              ),
                            );
                          } else {
                            await building.editBuilding(buildingId);
                            back(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Building successfully updated'),
                                backgroundColor: Colors.green,
                              ),
                            );
                          }
                        },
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
