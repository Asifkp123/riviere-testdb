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

      return PopScope(
        canPop: false,
        child: Scaffold(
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
                          text: "Zone",
                          fontSize: 22,
                          fontweight: wt500,
                          color: black1111,
                        ),
                        const Spacer(),
                        Consumer<AdminProvider>(builder: (context1, value1, child) {
                          return PrimaryButton_Widget(
                            text: 'Add Zone',
                            fontSize: 19,
                            fontweight: wt500,
                            onPressed: () {
                              callNext(CreateZoneScreen(from: 'NEW', oldId: '',addedBy: addedBy,), context);
                              value1.clearZonesForAdmin();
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
                          width: 800,
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Consumer<AdminProvider>(
                              builder: (context, value, child) {
                                return FilterButtonsForAdminZone(
                                  unSelectedColor: whiteFFFF,
                                  borderColor: grey9B9B,
                                  unSelectedTextColor: grey5454,
                                  items: [
                                    /// "All" Button: Displays Total Count
                                    FilterItem(name: "All", count: value.zoneModelList.length),
                                    /// Region Buttons: Shows Filtered Count per Region, excluding "All"
                                    ...value.regionCountsZones.entries
                                        .where((entry) => entry.key != "All") // Exclude "All" entry
                                        .map((entry) {
                                      return FilterItem(
                                        name: entry.key,
                                        count: entry.value,
                                      );
                                    }).toList(),
                                  ],
                                  onItemSelected: (item) {
                                    value.setSelectedZonesRegionsToFilter(item.name, context);
                                  },
                                );
                              },
                            ),
                          ),
                        ),
                        sizedBoxWT5,




                        const Spacer(),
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
                                  // print('Search input changed: $value');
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
                          sizedBoxWT15,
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
                      child: Consumer<AdminProvider>(
                        builder: (context1, value1, child) {
                          // Check if filteredZoneModelList is empty after applying filters
                          if(value1.fetchZoneLoader){
                            return const Padding(
                              padding: EdgeInsets.all(12.0),
                              child: Center(
                                child: CircularProgressIndicator(color: Color(0xFF3F9DFF)),
                              ),
                            );
                          }
                          return  value1.filteredZoneModelList.isNotEmpty?
                          ListView.separated(
                            itemCount: value1.filteredZoneModelList.length,
                            shrinkWrap: true,
                            itemBuilder: (context, index) {
                              var loc = value1.filteredZoneModelList[index];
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
                                                            'assets/web/adminImages/region.png',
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
                                                        const Spacer(),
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
                                                            padding: const EdgeInsets.symmetric(
                                                                horizontal: 5, vertical: 5),
                                                            decoration: BoxDecoration(
                                                              color: Colors.white,
                                                              borderRadius:
                                                              BorderRadius.circular(30),
                                                              border: Border.all(
                                                                  color: const Color(0xFF2C3F9D)),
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
                                                        const SizedBox(width: 10),
                                                        InkWell(
                                                          onTap: () {
                                                            showDeleteConfirmationDialog(
                                                                context,
                                                                loc.zoneId,
                                                                "deleteZone",
                                                                addedBy);
                                                          },
                                                          child: Container(
                                                            padding: const EdgeInsets.symmetric(
                                                                horizontal: 5, vertical: 5),
                                                            decoration: BoxDecoration(
                                                              color: Colors.white,
                                                              borderRadius:
                                                              BorderRadius.circular(20),
                                                              border:
                                                              Border.all(color: red04700),
                                                            ),
                                                            child: const Row(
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
                          ):
                          Container(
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
                          );
                        },
                      ),
                    ),
                  ),

                ],
              ),
            )),
      );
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
            height: 380,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: whiteFFFF,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1), // Shadow color
                  spreadRadius: 2, // Spread radius
                  blurRadius: 5, // Blur radius
                  offset: const Offset(0, 1), // Changes the position of the shadow
                ),
              ],
            ),
            padding: const EdgeInsets.all(16),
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
                              borderRadius: BorderRadius.circular(10),
                            ),
                            height: 50,
                            width: 420,
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: addBuilding.regionModelList.any((region) =>
                                region.regionName == addBuilding.selectedRegion)
                                    ? addBuilding.selectedRegion
                                    : null,
                                hint: Text_Widget(
                                  text: addBuilding.regionModelList.isEmpty
                                      ? "No regions available"
                                      : "Select Region",
                                  color: grey5454,
                                  fontSize: 12,
                                  fontweight: FontWeight.w400,
                                ),
                                items: addBuilding.regionModelList.isEmpty
                                    ? []
                                    : addBuilding.regionModelList.map((region) {
                                  return DropdownMenuItem<String>(
                                    value: region.regionName,
                                    child: Text(
                                      region.regionName,
                                      style: const TextStyle(fontSize: 16, color: Colors.black),
                                    ),
                                  );
                                }).toList(),
                                onChanged: addBuilding.regionModelList.isEmpty
                                    ? null // Disable dropdown if no regions
                                    : (value) {
                                  addBuilding.updateZoneRegion(value!);
                                },
                                icon: const Icon(Icons.keyboard_arrow_down_outlined, color: Colors.black),
                              ),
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
                                const Align(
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
                sizedBoxHT25,
                Consumer<AdminProvider>(
                    builder: (context, aValue, child) {
                      return Row(
                        children: [
                          Expanded(
                            child: PrimaryButton_Widget(
                              height: 49,
                              text: 'Save',
                              fontSize: 17,
                              fontweight: FontWeight.w500,
                              onPressed: () {
                                if(aValue.addZoneLoader){
                                  return;
                                }
                                if (aValue.selectedRegion =="All" ||aValue.zoneNameController.text.trim().isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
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

                                // aValue.getZonesForAdmin();

                              },
                              child: aValue.addZoneLoader
                                  ? const SizedBox(
                                width: 25,
                                height: 25,
                                child: CircularProgressIndicator(
                                  strokeWidth: 3,
                                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                ),
                              )
                                  : null,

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








