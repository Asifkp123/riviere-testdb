import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/widgets/alertBox/confirmDeleteBox.dart';
import 'package:riviere/Modules/Admin(web)/widgets/filter_buttons_for_admin.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';


class AddZoneScreen extends StatelessWidget {
  String addedBy;
  AddZoneScreen({super.key,required this.addedBy});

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
                        text: "Add Zone",
                        fontSize: 22,
                        fontweight: wt500,
                        color: black1111,
                      ),
                      Spacer(),
                      Consumer<AdminProvider>(builder: (context1, value1, child) {
                        return PrimaryButton_Widget(
                          text: 'Add Zone',
                          fontSize: 19,
                          fontweight: wt500,
                          onPressed: () {
                            value1.clearZonesForAdmin();
                            callNext(CreateZoneScreen(from: 'NEW', oldId: '',addedBy: addedBy,), context);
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
                      SizedBox(
                        width:800,
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Consumer<AdminProvider>(
                              builder: (context,value,child) {
                                return FilterButtonsForAdminZone(
                                  unSelectedColor: whiteFFFF,
                                  borderColor: grey9B9B,
                                  unSelectedTextColor: grey5454,
                                  items:
                                  [
                                    ///  "All" Button: Displays Total Count
                                    FilterItem(name: "All", count: value.filteredZoneModelList.length),
                                    /// Region Buttons: Shows Filtered Count per Region
                                    ...value.regionCountsZones.entries.map((entry) {
                                      return FilterItem(
                                        name: entry.key,
                                        count: entry.value,
                                      );
                                    }).toList(),
                                  ],
                                    onItemSelected: (item) {
                                      value.setSelectedZonesRegions(item.name, context);
                                    },



                                  // items: [
                                  //   FilterItem(name: 'All',
                                  //       count: value.locationsModelList.length
                                  //           ),
                                  //   FilterItem(name: 'Abu Dhabi',
                                  //       count: value.locationsModelList.length),
                                  //   FilterItem(name: 'Dubai',
                                  //       count: value.locationsModelList.length),
                                  //   FilterItem(name: 'Ajman',
                                  //       count: value.locationsModelList.length),
                                  //   FilterItem(name: 'Al Ain',
                                  //       count: value.locationsModelList.length),
                                  // ],

                                );
                              }
                          ),
                        ),
                      ),
                      sizedBoxWT5,




                      Spacer(),
                      //serach buttton
                      Consumer<AdminProvider>(
                          builder: (context1, value1, child) {
                          return Container(
                            width: 210,
                            height: 50,
                            decoration: BoxDecoration(
                              color: whiteFFFF,
                              border: Border.all(color: grey9B9B),
                              borderRadius: BorderRadius.circular(30),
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
                            ),
                            child: TextField(
                              controller: value1.searchControllerZones,
                              onChanged: (value) {
                                print('Search input changed: $value');
                                value1.ZoneSearch(value); // Call search function on text change
                              },
                              // textAlign: TextAlign.start,
                              // textAlignVertical: TextAlignVertical.center,
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.symmetric(vertical: 15),
                                hintText: "Search here",

                                hintStyle: TextStyle(color: grey5454,fontSize: 16,fontWeight: wt400),
                                border: InputBorder.none,
                                prefixIcon: const Icon(Icons.search, color: black1111),
                              ),
                            ),
                          );
                        }
                      ),

                      // Reset Button
                      GestureDetector(
                        onTap: () {
                          print("Tapped on the reset button ");

                          values.resetSelectionZones();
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
                        // Check if filteredZoneModelList is empty after applying filters
                        return  value1.filteredZoneModelList.isEmpty?

                           Container(
                            padding: EdgeInsets.all(16),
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
                                    text: 'No zones found!',
                                    fontSize: 16,
                                    fontweight: wt500,
                                    textAlign: TextAlign.center,
                                    color: grey5454,
                                  ),
                                  sizedBoxHT5,
                                  Text_Widget(
                                    text: value1.searchControllerZones.text.isEmpty
                                        ? 'No zones available for the selected region.'
                                        : 'No zones match your search.',
                                    fontSize: 14,
                                    fontweight: wt400,
                                    textAlign: TextAlign.center,
                                    color: grey9B9B,
                                  ),
                                ],
                              ),
                            ),
                          ):

                         ListView.separated(
                          itemCount: value1.filteredZoneModelList.length,
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            var loc = value1.filteredZoneModelList[index];
                            return Container(
                              padding: EdgeInsets.all(16),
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
                                            Expanded(
                                              child: Row(
                                                children: [
                                                  Image.asset('assets/adminImages/building.png',
                                                      scale: 4),
                                                  sizedBoxWT10,
                                                  Text_Widget(
                                                    text: 'Zone',
                                                    fontSize: 16,
                                                    fontweight: wt400,
                                                    color: black1111,
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Expanded(
                                              child: Text_Widget(
                                                text: loc.zoneName,
                                                fontSize: 16,
                                                fontweight: wt500,
                                                color: black1111,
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
                                                          color: black1111,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Consumer<AdminProvider>(
                                              builder: (context1, eValue, child) {
                                                return Expanded(
                                                  child: Row(
                                                    children: [
                                                      Text_Widget(
                                                        text: loc.regionName,
                                                        fontSize: 16,
                                                        fontweight: wt500,
                                                        color: black1111,
                                                      ),
                                                      Spacer(),
                                                      InkWell(
                                                        onTap: () {
                                                          eValue.editZoneForAdmin(loc.zoneId);
                                                          callNext(
                                                            CreateZoneScreen(
                                                              from: "EDIT",
                                                              oldId: loc.zoneId,
                                                              addedBy: addedBy,
                                                            ),
                                                            context,
                                                          );
                                                        },
                                                        child: Container(
                                                          padding: EdgeInsets.symmetric(
                                                              horizontal: 5, vertical: 5),
                                                          decoration: BoxDecoration(
                                                            color: Colors.white,
                                                            borderRadius:
                                                            BorderRadius.circular(30),
                                                            border: Border.all(
                                                                color: Color(0xFF2C3F9D)),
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
                                                      SizedBox(width: 10),
                                                      InkWell(
                                                        onTap: () {
                                                          showDeleteConfirmationDialog(
                                                              context,
                                                              loc.zoneId,
                                                              "deleteZone",
                                                              addedBy);
                                                        },
                                                        child: Container(
                                                          padding: EdgeInsets.symmetric(
                                                              horizontal: 5, vertical: 5),
                                                          decoration: BoxDecoration(
                                                            color: Colors.white,
                                                            borderRadius:
                                                            BorderRadius.circular(20),
                                                            border:
                                                            Border.all(color: red04700),
                                                          ),
                                                          child: Row(
                                                            children: [
                                                              Icon(
                                                                Icons.delete_outline_outlined,
                                                                color: Colors.red,
                                                                size: 20,
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                );
                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  sizedBoxHT10,
                                ],
                              ),
                            );
                          },
                          separatorBuilder: (context, index) => sizedBoxHT10,
                        );
                      },
                    ),
                  ),
                ),

              ],
            ),
          ));
    });
  }
}

// Add buildings
class CreateZoneScreen extends StatelessWidget {
  String  from,oldId,addedBy;
  CreateZoneScreen({super.key,required this.from,required this.oldId,required this.addedBy});

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(builder: (context2, addBuilding, child) {
      return Scaffold(
        backgroundColor: whiteFFFF,
        body: Center(
          child: Container(
            width: 450,
            height: 420,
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
                  title: 'Add Zone',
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
                                  color: grey5454,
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
                            width: 420,
                            child: Consumer<AdminProvider>(
                              builder: (context, categoryProvider, child) {
                                return DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    value: categoryProvider.selectedRegion.isNotEmpty
                                        ? categoryProvider.selectedRegion
                                        : null,
                                    hint: Text_Widget(
                                        text: "Select Region",
                                        color: grey5454,
                                        fontSize: 12,
                                        fontweight: FontWeight.w400),
                                    items: categoryProvider.regionModelList.map((region) {
                                      return DropdownMenuItem<String>(
                                        value: region.regionName,
                                        child: Text(
                                          region.regionName,
                                          style: TextStyle(fontSize: 16, color: Colors.black),
                                        ),
                                      );
                                    }).toList(),
                                    onChanged: (value) {
                                      categoryProvider.updateZoneRegion(value!);
                                    },
                                    icon: Icon(Icons.keyboard_arrow_down_outlined, color: Colors.black),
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
                Consumer<AdminProvider>(
                    builder: (context, lValue, child) {
                      return Row(
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Row(
                                    children: [
                                      Text_Widget(
                                          text: '   Zone ',color: grey5454,fontSize: 12,fontweight: FontWeight.w400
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
                                    controller: lValue.zoneNameController,
                                    decoration: InputDecoration(
                                      filled: true,
                                      fillColor: greyEBEB,
                                      border: OutlineInputBorder(
                                          borderSide: BorderSide.none,
                                          borderRadius: BorderRadius.circular(8)),
                                      hintText: 'Zone Name',

                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    }),
                sizedBoxHT20,
                Consumer<AdminProvider>(
                    builder: (context, aValue, child) {
                      return Row(
                        children: [
                          Expanded(
                            child: PrimaryButton_Widget(
                              text: 'Save',
                              onPressed: () {
                                if (aValue.selectedRegion.isEmpty ||aValue.zoneNameController.text.trim().isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text_Widget(text: "All fields are required!",fontSize: 14,color: whiteFFFF,fontweight: FontWeight.w400,),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                  return;
                                }

                                if(from=="NEW"){
                                  aValue.addZoneForAdmin(context, from, "",addedBy);
                                }
                                else{
                                  aValue.addZoneForAdmin(context,from,oldId,addedBy);
                                }

                                aValue.clearZonesForAdmin();
                                aValue.getZonesForAdmin();

                              },

                            ),
                          )
                        ],
                      );
                    })
              ],
            ),
          ),
        ),
      );
    });
  }
}








