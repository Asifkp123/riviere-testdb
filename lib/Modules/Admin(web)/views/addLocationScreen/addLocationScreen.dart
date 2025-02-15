import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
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

import '../../controllers/databaseFuctionsController.dart';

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
                      onPressed: () {
                        callNext(CreateLocationScreen(from: 'NEW', oldId: '',), context);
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
                    child:
                    Consumer<DatabaseFunctionProvider>(
                      builder: (context1,rValue,child) {
                        return CustomAutocomplete(
                          height: 44,
                          title: "",
                          hintText: "Select Routes",
                          options: rValue.getRouteNumbers(),
                          onSelected: (String selection) {
                            print("Selected Route:$selection");
                          },
                          borderRadius: 30,
                          borderColor: grey9B9B,
                          showShadow: true,
                          showTitle: false,
                        );
                      }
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
                          text: 'Search',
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
                child: Consumer<AdminProvider>(
                    builder: (context1, value1, child) {
                  return ListView.separated(
                    itemCount: value1.locationsModelList.length,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      var loc = value1.locationsModelList[index];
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
                                          text: loc.locationName,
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
                                      Consumer<AdminProvider>(
                                        builder: (context1,eValue,child,) {
                                          return Expanded(
                                            child: Row(
                                              children: [
                                                Text_Widget(
                                                  text: loc.regionName,
                                                  fontSize: 16,
                                                  fontweight: wt500,
                                                ),
                                                Spacer(),
                                                InkWell(
                                                  onTap: () {

                                                    eValue.editLocationForAdmin(loc.locationId);
                                                    callNext(CreateLocationScreen(from: "EDIT", oldId: loc.locationId), context);

                                                  },
                                                  child: Container(
                                                    padding: EdgeInsets.symmetric(
                                                        horizontal: 5, vertical: 5),
                                                    decoration: BoxDecoration(
                                                      color: Colors
                                                          .white, // Fill color white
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
                                                SizedBox(
                                                  width: 10,
                                                ),
                                                InkWell(
                                                  onTap: () {
                                                    showDeleteConfirmationDialog(context, loc.locationId, "deleteLocation");

                                                  },
                                                  child: Container(
                                                    padding: EdgeInsets.symmetric(
                                                        horizontal: 5, vertical: 5),
                                                    decoration: BoxDecoration(
                                                      color: Colors.white,
                                                      borderRadius:
                                                          BorderRadius.circular(20),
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
                                          );
                                        }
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
                                          text: loc.routeNo,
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
                      );
                    },
                    separatorBuilder: (context, index) => sizedBoxHT10,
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
class CreateLocationScreen extends StatelessWidget {
  String  from,oldId;
  CreateLocationScreen({super.key,required this.from,required this.oldId});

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
                  title: 'Add Location',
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
                              width: 420,
                              child: Consumer<AdminProvider>(
                                builder: (context, categoryProvider, child) {
                                  return DropdownButtonHideUnderline(
                                    child: DropdownButton<String>(
                                      value: categoryProvider
                                              .selectedLocRegion.isNotEmpty
                                          ? categoryProvider.selectedLocRegion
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
                                        categoryProvider
                                            .updateLocRegion(value!);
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
                              width: 420,
                              child: Consumer<DatabaseFunctionProvider>(
                                builder: (context,routeValue,child) {
                                  return Consumer<AdminProvider>(
                                    builder: (context, categoryProvider, child) {
                                      return DropdownButtonHideUnderline(
                                        child: DropdownButton<String>(
                                          value: categoryProvider
                                                  .selectedLocRoute.isNotEmpty
                                              ? categoryProvider.selectedLocRoute
                                              : null,
                                          hint: Text("Select Route"),
                                          items: routeValue.routeDetailsList
                                              .map((route) {
                                            return DropdownMenuItem<String>(
                                              value: route.routeNo,
                                              child: Text(route.routeNo,
                                                  style: TextStyle(
                                                      fontSize: 16,
                                                      color: Colors.black)),
                                            );
                                          }).toList(),
                                          onChanged: (value) {
                                            categoryProvider.updateLocRoute(value!);
                                          },
                                          icon: Icon(
                                              Icons.keyboard_arrow_down_outlined,
                                              color: Colors.black),
                                        ),
                                      );
                                    },
                                  );
                                }
                              )),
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
                            Container(
                              child: TextField(
                                controller: lValue.locationNameController,
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: greyEBEB,
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide.none,
                                      borderRadius: BorderRadius.circular(8)),
                                  hintText: 'Location Name',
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
                            if (aValue.locationNameController.text.trim().isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("Fields are required to be filled!"),
                                  backgroundColor: Colors.red,
                                ),
                              );
                              return;
                            }
                            if(from=="NEW"){
                              aValue.addLocationsForAdmin(context, from, "");
                            }
                            else{
                              aValue.addLocationsForAdmin(context,from,oldId);
                            }

                            aValue.clearLocationsForAdmin();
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
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:provider/provider.dart';
// import 'package:riviere/Constants/SizedBox.dart';
// import 'package:riviere/Constants/fontWeights.dart';
// import 'package:riviere/Constants/myColors.dart';
// import 'package:riviere/Constants/my_functions.dart';
// import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
// import 'package:riviere/Modules/Admin(web)/widgets/alertBox/confirmDeleteBox.dart';
// import 'package:riviere/Modules/Admin(web)/widgets/filter_buttons_for_admin.dart';
// import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
// import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
// import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
// import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
//
// import '../../controllers/databaseFuctionsController.dart';
//
// class AddLocationScreen extends StatelessWidget {
//   AddLocationScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Consumer<AdminProvider>(builder: (context1, values, child) {
//       return Scaffold(
//           body: Container(
//         color: whiteFFFF,
//         child: Column(
//           children: [
//             Container(
//               padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
//               decoration: BoxDecoration(
//                 color: whiteFFFF,
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.grey.withOpacity(0.1),
//                     spreadRadius: 1,
//                     blurRadius: 2,
//                     offset: const Offset(0, 4), // changes position of shadow
//                   ),
//                 ],
//               ),
//               child: Row(
//                 children: [
//                   Text_Widget(
//                     text: "Add Location",
//                     fontSize: 22,
//                     fontweight: wt500,
//                   ),
//                   Spacer(),
//                   Consumer<AdminProvider>(builder: (context1, value1, child) {
//                     return PrimaryButton_Widget(
//                       text: 'Add Location',
//                       fontSize: 19,
//                       fontweight: wt500,
//                       onPressed: () {
//                         callNext(CreateLocationScreen(from: 'NEW', oldId: '',), context);
//                       },
//                       height: 50,
//                     );
//                   })
//                 ],
//               ),
//             ),
//             Container(
//               padding: const EdgeInsets.all(16),
//               decoration: const BoxDecoration(
//                 color: whiteFFFF,
//                 boxShadow: [
//                   BoxShadow(
//                     color: Color(0x1A000000),
//                     offset: Offset(1, 4),
//                     blurRadius: 15,
//                     spreadRadius: 0,
//                   ),
//                 ],
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.start,
//                 children: [
//                   Align(
//                     alignment: Alignment.centerLeft,
//                     child: FilterButtonsForAdmin(
//                       unSelectedColor: whiteFFFF,
//                       borderColor: grey9B9B,
//                       unSelectedTextColor: grey5454,
//                       items: [
//                         FilterItem(name: 'All', count: 15),
//                         FilterItem(name: 'Dubai', count: 15),
//                         FilterItem(name: 'Abu Dhabi', count: 10),
//                         FilterItem(name: 'Sharjah', count: 5),
//                         FilterItem(name: 'Ajman', count: 5),
//                         FilterItem(name: 'Al Ain', count: 5),
//                       ],
//                       onItemSelected: (item) {
//                         values.setSelectedCity(item.name);
//                       },
//                     ),
//                   ),
//                   sizedBoxWT5,
//                   SizedBox(
//                     width: 200,
//                     child:
//                     Consumer<DatabaseFunctionProvider>(
//                       builder: (context1,rValue,child) {
//                         return CustomAutocomplete(
//                           height: 44,
//                           title: "",
//                           hintText: "Select Routes",
//                           options: rValue.getRouteNumbers(),
//                           onSelected: (String selection) {
//                             print("Selected Route:$selection");
//                           },
//                           borderRadius: 30,
//                           borderColor: grey9B9B,
//                           showShadow: true,
//                           showTitle: false,
//                         );
//                       }
//                     ),
//                   ),
//                   Spacer(),
//                   Container(
//                     padding: EdgeInsets.symmetric(horizontal: 18),
//                     height: 45,
//                     decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(30),
//                         color: blue3F9D),
//                     child: Center(
//                         child: Row(
//                       children: [
//                         Icon(
//                           Icons.search,
//                           color: whiteFFFF,
//                           size: 18,
//                         ),
//                         sizedBoxWT10,
//                         Text_Widget(
//                           text: 'Search',
//                           fontSize: 14,
//                           fontweight: wt500,
//                           color: whiteFFFF,
//                         ),
//                       ],
//                     )),
//                   ),
//                   sizedBoxWT10,
//                   Container(
//                     height: 45,
//                     width: 45,
//                     decoration: BoxDecoration(
//                       border: Border.all(color: grey5454),
//                       borderRadius: BorderRadius.circular(30),
//                       color: whiteFFFF,
//                     ),
//                     child: Center(
//                         child: Icon(
//                       Icons.replay,
//                       color: black0000,
//                       size: 30,
//                     )),
//                   ),
//                 ],
//               ),
//             ),
//             Expanded(
//               child: Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Consumer<DatabaseFunctionProvider>(
//                     builder: (context1, value1, child) {
//                   return ListView.separated(
//                     itemCount: value1.locationsModelList.length,
//                     shrinkWrap: true,
//                     itemBuilder: (context, index) {
//                       var loc = value1.locationsModelList[index];
//                       return Container(
//                         padding: EdgeInsets.all(16),
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(15),
//                           color: whiteFFFF,
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.grey.withOpacity(0.1),
//                               spreadRadius: 2,
//                               blurRadius: 2,
//                               offset: const Offset(
//                                   0, 1), // changes position of shadow
//                             ),
//                           ],
//                         ),
//                         child: Column(
//                           children: [
//                             Row(
//                               children: [
//                                 Expanded(
//                                   child: Row(
//                                     children: [
//                                       Expanded(
//                                         child: Row(
//                                           children: [
//                                             Image.asset(
//                                                 'assets/adminImages/building.png',
//                                                 scale: 4),
//                                             sizedBoxWT10,
//                                             Text_Widget(
//                                               text: ' Location',
//                                               fontSize: 16,
//                                               fontweight: wt400,
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                       Expanded(
//                                         child: Text_Widget(
//                                           text: loc.locationName,
//                                           fontSize: 16,
//                                           fontweight: wt500,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 Expanded(
//                                   child: Row(
//                                     children: [
//                                       Expanded(
//                                         child: Row(
//                                           children: [
//                                             Expanded(
//                                               child: Row(
//                                                 children: [
//                                                   Image.asset(
//                                                     'assets/adminImages/region.png',
//                                                     scale: 4,
//                                                   ),
//                                                   sizedBoxWT10,
//                                                   Text_Widget(
//                                                     text: 'Region',
//                                                     fontSize: 16,
//                                                     fontweight: wt400,
//                                                   ),
//                                                 ],
//                                               ),
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                       Consumer<DatabaseFunctionProvider>(
//                                         builder: (context1,eValue,child,) {
//                                           return Expanded(
//                                             child: Row(
//                                               children: [
//                                                 Text_Widget(
//                                                   text: loc.regionName,
//                                                   fontSize: 16,
//                                                   fontweight: wt500,
//                                                 ),
//                                                 Spacer(),
//                                                 InkWell(
//                                                   onTap: () {
//
//                                                     eValue.editLocationForAdmin(loc.locationId);
//                                                     callNext(CreateLocationScreen(from: "EDIT", oldId: loc.locationId), context);
//
//                                                   },
//                                                   child: Container(
//                                                     padding: EdgeInsets.symmetric(
//                                                         horizontal: 5, vertical: 5),
//                                                     decoration: BoxDecoration(
//                                                       color: Colors
//                                                           .white, // Fill color white
//                                                       borderRadius:
//                                                           BorderRadius.circular(30),
//                                                       border: Border.all(
//                                                           color: Color(0xFF2C3F9D)),
//                                                     ),
//                                                     child: Row(
//                                                       children: [
//                                                         Image.asset(
//                                                           "assets/editIcons.png",
//                                                           scale: 5,
//                                                         ),
//                                                       ],
//                                                     ),
//                                                   ),
//                                                 ),
//                                                 SizedBox(
//                                                   width: 10,
//                                                 ),
//                                                 InkWell(
//                                                   onTap: () {
//                                                     showDeleteConfirmationDialog(context, loc.locationId, "deleteLocation");
//
//                                                   },
//                                                   child: Container(
//                                                     padding: EdgeInsets.symmetric(
//                                                         horizontal: 5, vertical: 5),
//                                                     decoration: BoxDecoration(
//                                                       color: Colors.white,
//                                                       borderRadius:
//                                                           BorderRadius.circular(20),
//                                                       border: Border.all(
//                                                           color: red04700),
//                                                     ),
//                                                     child: Row(
//                                                       children: [
//                                                         Icon(
//                                                           Icons
//                                                               .delete_outline_outlined,
//                                                           color: Colors.red,
//                                                           size: 20,
//                                                         ),
//                                                       ],
//                                                     ),
//                                                   ),
//                                                 ),
//                                               ],
//                                             ),
//                                           );
//                                         }
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             sizedBoxHT10,
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.start,
//                               children: [
//                                 Expanded(
//                                   child: Row(
//                                     children: [
//                                       Expanded(
//                                         child: Row(
//                                           children: [
//                                             Image.asset(
//                                                 'assets/adminImages/building.png',
//                                                 scale: 4),
//                                             sizedBoxWT10,
//                                             Text_Widget(
//                                               text: ' Route',
//                                               fontSize: 16,
//                                               fontweight: wt400,
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                       Expanded(
//                                         child: Text_Widget(
//                                           text: loc.routeNo,
//                                           fontSize: 16,
//                                           fontweight: wt500,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 Expanded(child: Container())
//                               ],
//                             ),
//                           ],
//                         ),
//                       );
//                     },
//                     separatorBuilder: (context, index) => sizedBoxHT10,
//                   );
//                 }),
//               ),
//             ),
//           ],
//         ),
//       ));
//     });
//   }
// }
//
// // Add buildings
// class CreateLocationScreen extends StatelessWidget {
//   String  from,oldId;
//   CreateLocationScreen({super.key,required this.from,required this.oldId});
//
//   @override
//   Widget build(BuildContext context) {
//     return Consumer<AdminProvider>(builder: (context2, addBuilding, child) {
//       return Scaffold(
//         backgroundColor: whiteFFFF,
//         body: Center(
//           child: Container(
//             width: 450,
//             height: 420,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(15),
//               color: whiteFFFF,
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.1), // Shadow color
//                   spreadRadius: 2, // Spread radius
//                   blurRadius: 5, // Blur radius
//                   offset: Offset(0, 1), // Changes the position of the shadow
//                 ),
//               ],
//             ),
//             padding: EdgeInsets.all(16),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Appbar_Widget(
//                   title: 'Add Location',
//                   fontSize: 22,
//                   fontWeight: wt600,
//                 ),
//                 sizedBoxHT5,
//                 Row(
//                   children: [
//                     Expanded(
//                       child: Column(
//                         children: [
//                           Align(
//                             alignment: Alignment.centerLeft,
//                             child: Row(
//                               children: [
//                                 Text_Widget(
//                                   text: '   Region',
//                                   fontSize: 12,
//                                   fontweight: wt400,
//                                 ),
//                                 Text(
//                                   ' *',
//                                   style: TextStyle(color: Colors.red),
//                                 )
//                               ],
//                             ),
//                           ),
//                           sizedBoxHT5,
//                           Container(
//                               padding: EdgeInsets.symmetric(horizontal: 10),
//                               decoration: BoxDecoration(
//                                   color: greyEBEB,
//                                   borderRadius: BorderRadius.circular(10)),
//                               height: 50,
//                               width: 420,
//                               child: Consumer<DatabaseFunctionProvider>(
//                                 builder: (context, categoryProvider, child) {
//                                   return DropdownButtonHideUnderline(
//                                     child: DropdownButton<String>(
//                                       value: categoryProvider
//                                               .selectedLocRegion.isNotEmpty
//                                           ? categoryProvider.selectedLocRegion
//                                           : null,
//                                       hint: Text("Select Region"),
//                                       items: categoryProvider.regionModelList
//                                           .map((region) {
//                                         return DropdownMenuItem<String>(
//                                           value: region.regionName,
//                                           child: Text(region.regionName,
//                                               style: TextStyle(
//                                                   fontSize: 16,
//                                                   color: Colors.black)),
//                                         );
//                                       }).toList(),
//                                       onChanged: (value) {
//                                         categoryProvider
//                                             .updateLocRegion(value!);
//                                       },
//                                       icon: Icon(
//                                           Icons.keyboard_arrow_down_outlined,
//                                           color: Colors.black),
//                                     ),
//                                   );
//                                 },
//                               )),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//                 sizedBoxHT10,
//                 Row(
//                   children: [
//                     Expanded(
//                       child: Column(
//                         children: [
//                           Align(
//                             alignment: Alignment.centerLeft,
//                             child: Row(
//                               children: [
//                                 Text_Widget(
//                                   text: '   Route',
//                                   fontSize: 12,
//                                   fontweight: wt400,
//                                 ),
//                                 Text(
//                                   ' *',
//                                   style: TextStyle(color: Colors.red),
//                                 )
//                               ],
//                             ),
//                           ),
//                           sizedBoxHT5,
//                           Container(
//                               padding: EdgeInsets.symmetric(horizontal: 10),
//                               decoration: BoxDecoration(
//                                   color: greyEBEB,
//                                   borderRadius: BorderRadius.circular(10)),
//                               height: 50,
//                               width: 420,
//                               child: Consumer<DatabaseFunctionProvider>(
//                                 builder: (context, categoryProvider, child) {
//                                   return DropdownButtonHideUnderline(
//                                     child: DropdownButton<String>(
//                                       value: categoryProvider
//                                               .selectedLocRoute.isNotEmpty
//                                           ? categoryProvider.selectedLocRoute
//                                           : null,
//                                       hint: Text("Select Route"),
//                                       items: categoryProvider.routeDetailsList
//                                           .map((route) {
//                                         return DropdownMenuItem<String>(
//                                           value: route.routeNo,
//                                           child: Text(route.routeNo,
//                                               style: TextStyle(
//                                                   fontSize: 16,
//                                                   color: Colors.black)),
//                                         );
//                                       }).toList(),
//                                       onChanged: (value) {
//                                         categoryProvider.updateLocRoute(value!);
//                                       },
//                                       icon: Icon(
//                                           Icons.keyboard_arrow_down_outlined,
//                                           color: Colors.black),
//                                     ),
//                                   );
//                                 },
//                               )),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//                 sizedBoxHT10,
//                 Consumer<DatabaseFunctionProvider>(
//                     builder: (context, lValue, child) {
//                   return Row(
//                     children: [
//                       Expanded(
//                         child: Column(
//                           children: [
//                             Align(
//                               alignment: Alignment.centerLeft,
//                               child: Row(
//                                 children: [
//                                   Text_Widget(
//                                     text: '   Location',
//                                     fontSize: 12,
//                                     fontweight: wt400,
//                                   ),
//                                   Text(
//                                     ' *',
//                                     style: TextStyle(color: Colors.red),
//                                   )
//                                 ],
//                               ),
//                             ),
//                             sizedBoxHT5,
//                             Container(
//                               child: TextField(
//                                 controller: lValue.locationNameController,
//                                 decoration: InputDecoration(
//                                   filled: true,
//                                   fillColor: greyEBEB,
//                                   border: OutlineInputBorder(
//                                       borderSide: BorderSide.none,
//                                       borderRadius: BorderRadius.circular(8)),
//                                   hintText: 'Location Name',
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   );
//                 }),
//                 sizedBoxHT20,
//                 Consumer<DatabaseFunctionProvider>(
//                     builder: (context, aValue, child) {
//                   return Row(
//                     children: [
//                       Expanded(
//                         child: PrimaryButton_Widget(
//                           text: 'Save',
//                           onPressed: () {
//                             if (aValue.locationNameController.text.trim().isEmpty) {
//                               ScaffoldMessenger.of(context).showSnackBar(
//                                 SnackBar(
//                                   content: Text("Fields are required to be filled!"),
//                                   backgroundColor: Colors.red,
//                                 ),
//                               );
//                               return;
//                             }
//                             if(from=="NEW"){
//                               aValue.addLocationsForAdmin(context, from, "");
//                             }
//                             else{
//                               aValue.addLocationsForAdmin(context,from,oldId);
//                             }
//
//                             aValue.clearLocationsForAdmin();
//                           },
//
//                         ),
//                       )
//                     ],
//                   );
//                 })
//               ],
//             ),
//           ),
//         ),
//       );
//     });
//   }
// }
