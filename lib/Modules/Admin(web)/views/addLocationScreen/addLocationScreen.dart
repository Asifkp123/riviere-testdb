import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/widgets/filter_buttons_for_admin.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class AddLocationScreen extends StatelessWidget {
  AddLocationScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
                    text: "Add Location",
                    fontSize: 22,
                    fontweight: wt500,
                  ),
                  Spacer(),
                  Consumer<AdminProvider>(builder: (context1, value1, child) {
                    return PrimaryButton_Widget(
                      text: 'Add Location',
                      fontSize: 19,
                      fontweight: wt500,
                      onPressed: () {},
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
                  Align(
                    alignment: Alignment.centerLeft,
                    child: FilterButtonsForAdmin(
                      unSelectedColor: whiteFFFF,
                      borderColor: grey9B9B,
                      unSelectedTextColor: grey5454,
                      items: [
                        FilterItem(name: 'All', count: 15),
                        FilterItem(name: 'Dubai', count: 15),
                        FilterItem(name: 'Abu Dhabi', count: 10),
                        FilterItem(name: 'Sharjah', count: 5),
                        FilterItem(name: 'Ajman', count: 5),
                        FilterItem(name: 'Al Ain', count: 5),
                      ],
                      onItemSelected: (item) {
                        values.setSelectedCity(item.name);
                      },
                    ),
                  ),
                  sizedBoxWT5,
                  SizedBox(
                    width: 200,
                    child: CustomAutocomplete(
                      height: 44,
                      title: "",
                      hintText: "Select Routes",
                      options: ['101', '102', '103', '104', '105'],
                      onSelected: (String selection) {},
                      borderRadius: 30,
                      borderColor: grey9B9B,
                      showShadow: true,
                      showTitle: false,
                    ),
                  ),
                  Spacer(),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 18),
                    height: 45,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        color: blue3F9D),
                    child: Center(
                        child: Row(
                      children: [
                        Icon(
                          Icons.search,
                          color: whiteFFFF,
                          size: 18,
                        ),
                        sizedBoxWT10,
                        Text_Widget(
                          text: 'Download',
                          fontSize: 14,
                          fontweight: wt500,
                          color: whiteFFFF,
                        ),
                      ],
                    )),
                  ),
                  sizedBoxWT10,
                  Container(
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
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child:
                    Consumer<AdminProvider>(builder: (context1, value1, child) {
                  return ListView.separated(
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
                                              text: 'Mariana - Dubai',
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
                                              ],
                                            ),
                                          ),
                                          Expanded(
                                            child: Row(
                                              children: [
                                                Text_Widget(
                                                  text: 'Dubai',
                                                  fontSize: 16,
                                                  fontweight: wt500,
                                                ),
                                                Spacer(),
                                                InkWell(
                                                  onTap: () {},
                                                  child: Container(
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 5,
                                                            vertical: 5),
                                                    decoration: BoxDecoration(
                                                      color: Colors
                                                          .white, // Fill color white
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              30),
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
                                                SizedBox(
                                                  width: 10,
                                                ),
                                                InkWell(
                                                  onTap: () {
                                                    showDialog(
                                                      context: context,
                                                      builder: (BuildContext
                                                          context) {
                                                        return AlertDialog(
                                                          title: Text(
                                                              "Confirm Delete"),
                                                          content: Text(
                                                              "Are you sure you want to delete this building?"),
                                                          actions: [
                                                            TextButton(
                                                              onPressed: () {
                                                                // Close the dialog and do not delete
                                                                Navigator.of(
                                                                        context)
                                                                    .pop();
                                                              },
                                                              child: Text(
                                                                  "Cancel"),
                                                            ),
                                                            TextButton(
                                                              onPressed: () {
                                                                back(context);
                                                              },
                                                              child: Text("OK"),
                                                            ),
                                                          ],
                                                        );
                                                      },
                                                    );
                                                  },
                                                  child: Container(
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 5,
                                                            vertical: 5),
                                                    decoration: BoxDecoration(
                                                      color: Colors.white,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              20),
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
                                    ),
                                  ],
                                ),
                                sizedBoxHT10,
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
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
                                                  text: ' Route',
                                                  fontSize: 16,
                                                  fontweight: wt400,
                                                ),
                                              ],
                                            ),
                                          ),
                                          Expanded(
                                            child: Text_Widget(
                                              text: '100 - Route 100',
                                              fontSize: 16,
                                              fontweight: wt500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Expanded(child: Container())
                                  ],
                                ),
                              ],
                            ),
                          ),
                      separatorBuilder: (context, index) => sizedBoxHT10,
                      itemCount: 5);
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
                                              .selectedRegion.isNotEmpty
                                          ? categoryProvider.selectedRegion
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
                                        categoryProvider.updateRegion(value!);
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
                            child: Text_Widget(
                              text: '   Latitude',
                              fontSize: 12,
                              fontweight: wt400,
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
                            child: Text_Widget(
                              text: '   Longitude',
                              fontSize: 12,
                              fontweight: wt400,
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
                    sizedBoxWT15,
                    Expanded(
                      child: Column(
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text_Widget(
                              text: '   Address',
                              fontSize: 12,
                              fontweight: wt400,
                            ),
                          ),
                          sizedBoxHT5,
                          Container(
                            child: TextField(
                              controller: addBuilding.buildingAddressController,
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: greyEBEB,
                                border: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                    borderRadius: BorderRadius.circular(8)),
                                hintText: 'Enter Address',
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
                        text: 'Save',
                        onPressed: () {
                          if (addBuilding.buildingNameController.text.isEmpty ||
                              addBuilding
                                  .buildingNumberController.text.isEmpty ||
                              addBuilding.selectedRegion.isEmpty ||
                              addBuilding
                                  .buildingLatitudeController.text.isEmpty ||
                              addBuilding
                                  .buildingLongitudeController.text.isEmpty ||
                              addBuilding
                                  .buildingAddressController.text.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Please fill all fields'),
                                backgroundColor: Colors.red,
                              ),
                            );
                          } else {
                            addBuilding.addBuildings();
                            addBuilding.getBuildingDetails();
                            addBuilding.clearBuildingValues();
                            back(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Building successfully added'),
                                backgroundColor: Colors.grey,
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
                                            .selectedRegion.isNotEmpty
                                        ? categoryProvider.selectedRegion
                                        : buildingRegion, // default selected region see..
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
                                      categoryProvider.updateRegion(value!);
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
                            child: Text_Widget(
                              text: '   Latitude',
                              fontSize: 12,
                              fontweight: wt400,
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
                            child: Text_Widget(
                              text: '   Longitude',
                              fontSize: 12,
                              fontweight: wt400,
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
                            child: Text_Widget(
                              text: '   Address',
                              fontSize: 12,
                              fontweight: wt400,
                            ),
                          ),
                          sizedBoxHT5,
                          Container(
                            child: TextField(
                              controller: building.buildingAddressController,
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: greyEBEB,
                                border: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                    borderRadius: BorderRadius.circular(8)),
                                hintText: 'Enter Address',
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
                              building
                                  .buildingLatitudeController.text.isEmpty ||
                              building
                                  .buildingLongitudeController.text.isEmpty ||
                              building.buildingAddressController.text.isEmpty ||
                              building.selectedRegion.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("All fields are required!",
                                    style: TextStyle(color: Colors.white)),
                                backgroundColor: Colors.red,
                              ),
                            );
                          } else {
                            await building.editedBuildingDetails(buildingId);
                            back(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Building successfully updated'),
                                backgroundColor: Colors.grey,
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
