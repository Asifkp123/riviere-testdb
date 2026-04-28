import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
import '../widgets/alertBox/confirmDeleteBox.dart';
import '../widgets/custom_dropdown_widget.dart';


// Add buildings
class AddComposition extends StatelessWidget {

  String from, regionId, regionName, routeName;
  AddComposition(
      {required this.from,
        required this.regionId,
        required this.regionName,
        required this.routeName,
        super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(builder: (context2, adminPro, child) {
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
                  title: 'Add Composition',
                  fontSize: 22,
                  fontWeight: wt600,
                ),
                sizedBoxHT5,
                // Row(
                //   children: [
                //     // from == "routescreen"
                //     //     ? const SizedBox()
                //     //     : Expanded(
                //     //   child: Column(
                //     //     children: [
                //     //       Align(
                //     //         alignment: Alignment.centerLeft,
                //     //         child: Row(
                //     //           children: [
                //     //             Text_Widget(
                //     //               text: '   Region',
                //     //               fontSize: 12,
                //     //               fontweight: wt400,
                //     //             ),
                //     //             const Text(
                //     //               ' *',
                //     //               style: TextStyle(color: Colors.red),
                //     //             )
                //     //           ],
                //     //         ),
                //     //       ),
                //     //       sizedBoxHT5,
                //     //       Container(
                //     //           padding: const EdgeInsets.symmetric(
                //     //               horizontal: 10),
                //     //           decoration: BoxDecoration(
                //     //               color: greyEBEB,
                //     //               borderRadius:
                //     //               BorderRadius.circular(10)),
                //     //           height: 50,
                //     //           width: 400,
                //     //           child: Consumer<AdminProvider>(
                //     //             builder:
                //     //                 (context, categoryProvider, child) {
                //     //               return DropdownButtonHideUnderline(
                //     //                 child: DropdownButton<String>(
                //     //                   value: categoryProvider
                //     //                       .selectedBuildingRegion
                //     //                       .isNotEmpty
                //     //                       ? categoryProvider
                //     //                       .selectedBuildingRegion
                //     //                       : null,
                //     //                   hint: const Text("Select Region"),
                //     //                   items: categoryProvider
                //     //                       .regionModelList
                //     //                       .map((region) {
                //     //                     return DropdownMenuItem<String>(
                //     //                       value: region.regionName,
                //     //                       child: Text(region.regionName,
                //     //                           style: const TextStyle(
                //     //                               fontSize: 16,
                //     //                               color: Colors.black)),
                //     //                     );
                //     //                   }).toList(),
                //     //                   onChanged: (value) {
                //     //                     categoryProvider
                //     //                         .updateBuildingRegion(
                //     //                       value!,
                //     //                     );
                //     //                   },
                //     //                   icon: const Icon(
                //     //                       Icons
                //     //                           .keyboard_arrow_down_outlined,
                //     //                       color: Colors.black),
                //     //                 ),
                //     //               );
                //     //             },
                //     //           )),
                //     //     ],
                //     //   ),
                //     // ),
                //     sizedBoxWT15,
                //     Expanded(
                //       child: Column(
                //         children: [
                //           Align(
                //             alignment: Alignment.centerLeft,
                //             child: Row(
                //               children: [
                //                 Text_Widget(
                //                   text: '   Building Number',
                //                   fontSize: 12,
                //                   fontweight: wt400,
                //                 ),
                //                 const Text(
                //                   ' *',
                //                   style: TextStyle(color: Colors.red),
                //                 )
                //               ],
                //             ),
                //           ),
                //           sizedBoxHT5,
                //           Container(
                //             child: TextField(
                //               controller: addBuilding.buildingNumberController,
                //               decoration: InputDecoration(
                //                 filled: true,
                //                 fillColor: greyEBEB,
                //                 border: OutlineInputBorder(
                //                     borderSide: BorderSide.none,
                //                     borderRadius: BorderRadius.circular(8)),
                //                 hintText: 'Enter Building Number',
                //               ),
                //             ),
                //           ),
                //         ],
                //       ),
                //     ),
                //   ],
                // ),
                // sizedBoxHT10,
                // from == "routescreen"
                //     ? Row(
                //   children: [
                //     Expanded(
                //       child: Column(
                //         children: [
                //           Align(
                //             alignment: Alignment.centerLeft,
                //             child: Row(
                //               children: [
                //                 Text_Widget(
                //                   text: '   Latitude',
                //                   fontSize: 12,
                //                   fontweight: wt400,
                //                 ),
                //                 // Text(
                //                 //   ' *',
                //                 //   style: TextStyle(color: Colors.red),
                //                 // )
                //               ],
                //             ),
                //           ),
                //           sizedBoxHT5,
                //           Container(
                //             child: TextField(
                //               keyboardType: TextInputType.number,
                //               controller:
                //               addBuilding.buildingLatitudeController,
                //               decoration: InputDecoration(
                //                 filled: true,
                //                 fillColor: greyEBEB,
                //                 border: OutlineInputBorder(
                //                     borderSide: BorderSide.none,
                //                     borderRadius:
                //                     BorderRadius.circular(8)),
                //                 hintText: 'Enter Latitude',
                //               ),
                //             ),
                //           ),
                //         ],
                //       ),
                //     ),
                //     sizedBoxWT15,
                //     Expanded(
                //       child: Column(
                //         children: [
                //           Align(
                //             alignment: Alignment.centerLeft,
                //             child: Row(
                //               children: [
                //                 Text_Widget(
                //
                //                   text: '   Longitude',
                //                   fontSize: 12,
                //                   fontweight: wt400,
                //                 ),
                //                 // Text(
                //                 //   ' *',
                //                 //   style: TextStyle(color: Colors.red),
                //                 // )
                //               ],
                //             ),
                //           ),
                //           sizedBoxHT5,
                //           Container(
                //             child: TextField(
                //               keyboardType: TextInputType.number,
                //               controller:
                //               addBuilding.buildingLongitudeController,
                //               decoration: InputDecoration(
                //                 filled: true,
                //                 fillColor: greyEBEB,
                //                 border: OutlineInputBorder(
                //                     borderSide: BorderSide.none,
                //                     borderRadius:
                //                     BorderRadius.circular(8)),
                //                 hintText: 'Enter Longitude',
                //               ),
                //             ),
                //           ),
                //         ],
                //       ),
                //     ),
                //   ],
                // )
                //     : Row(
                //   children: [
                //     Expanded(
                //       child: Column(
                //         children: [
                //           Align(
                //             alignment: Alignment.centerLeft,
                //             child: Row(
                //               children: [
                //                 Text_Widget(
                //                   text: '   Route',
                //                   fontSize: 12,
                //                   fontweight: wt400,
                //                 ),
                //                 const Text(
                //                   ' *',
                //                   style: TextStyle(color: Colors.red),
                //                 )
                //               ],
                //             ),
                //           ),
                //           sizedBoxHT5,
                //           Container(
                //             padding: const EdgeInsets.symmetric(
                //                 horizontal: 10),
                //             decoration: BoxDecoration(
                //               color: greyEBEB,
                //               borderRadius: BorderRadius.circular(10),
                //             ),
                //             height: 50,
                //             width: 400,
                //             child: Consumer<AdminProvider>(
                //               builder:
                //                   (context, categoryProvider, child) {
                //                 // Get filtered routes for the selected region
                //                 List<String> filteredRoutes =
                //                 categoryProvider
                //                     .selectedBuildingRegion
                //                     .isNotEmpty
                //                     ? categoryProvider
                //                     .getRoutesByRegion(
                //                     context,
                //                     categoryProvider
                //                         .selectedBuildingRegion)
                //                     : [];
                //
                //                 return DropdownButtonHideUnderline(
                //                   child: DropdownButton<String>(
                //                     value: categoryProvider
                //                         .selectedBuildingRoute
                //                         .isNotEmpty &&
                //                         filteredRoutes.contains(
                //                             categoryProvider
                //                                 .selectedBuildingRoute)
                //                         ? categoryProvider
                //                         .selectedBuildingRoute
                //                         : null,
                //                     hint: const Text("Select Route"),
                //                     items: filteredRoutes.isEmpty
                //                         ? [
                //                       const DropdownMenuItem<
                //                           String>(
                //                         value: null,
                //                         enabled: false,
                //                         // Disable interaction with this item
                //                         child: Text(
                //                           "No Route Found",
                //                           style: TextStyle(
                //                               fontSize: 16,
                //                               color:
                //                               Colors.black54),
                //                         ),
                //                       ),
                //                     ]
                //                         : filteredRoutes.map((route) {
                //                       return DropdownMenuItem<
                //                           String>(
                //                         value: route,
                //                         child: Text(
                //                           route,
                //                           style: const TextStyle(
                //                               fontSize: 16,
                //                               color: Colors.black),
                //                         ),
                //                       );
                //                     }).toList(),
                //                     onChanged: (value) {
                //                       if (!filteredRoutes.isEmpty &&
                //                           value != null) {
                //                         print("Selected route: $value");
                //                         categoryProvider
                //                             .updateBuildingRoute(value);
                //                       }
                //                       // Do nothing if filteredRoutes is empty or value is null
                //                     },
                //                     icon: const Icon(
                //                       Icons.keyboard_arrow_down_outlined,
                //                       color: Colors.black,
                //                     ),
                //                   ),
                //                 );
                //               },
                //             ),
                //           ),
                //         ],
                //       ),
                //     ),
                //     sizedBoxWT15,
                //     Expanded(
                //       child: Column(
                //         children: [
                //           Align(
                //             alignment: Alignment.centerLeft,
                //             child: Row(
                //               children: [
                //                 Text_Widget(
                //                   text: '   Latitude',
                //                   fontSize: 12,
                //                   fontweight: wt400,
                //                 ),
                //                 // Text(
                //                 //   ' *',
                //                 //   style: TextStyle(color: Colors.red),
                //                 // )
                //               ],
                //             ),
                //           ),
                //           sizedBoxHT5,
                //           Container(
                //             child: TextField(
                //               keyboardType: TextInputType.number,
                //               controller:
                //               addBuilding.buildingLatitudeController,
                //               decoration: InputDecoration(
                //                 filled: true,
                //                 fillColor: greyEBEB,
                //                 border: OutlineInputBorder(
                //                     borderSide: BorderSide.none,
                //                     borderRadius:
                //                     BorderRadius.circular(8)),
                //                 hintText: 'Enter Latitude',
                //               ),
                //             ),
                //           ),
                //         ],
                //       ),
                //     ),
                //   ],
                // ),
                // sizedBoxHT10,
                // from == "routescreen"
                //     ? const SizedBox()
                //     :
                // Row(
                //   children: [
                //     Expanded(
                //       child: Column(
                //         children: [
                //           Align(
                //             alignment: Alignment.centerLeft,
                //             child: Row(
                //               children: [
                //                 Text_Widget(
                //                   text: '   Location',
                //                   fontSize: 12,
                //                   fontweight: wt400,
                //                 ),
                //                 const Text(
                //                   ' *',
                //                   style: TextStyle(color: Colors.red),
                //                 )
                //               ],
                //             ),
                //           ),
                //           sizedBoxHT5,
                //           // Location Dropdown
                //           Container(
                //             padding: const EdgeInsets.symmetric(
                //                 horizontal: 10),
                //             decoration: BoxDecoration(
                //               color: greyEBEB,
                //               borderRadius: BorderRadius.circular(10),
                //             ),
                //             height: 50,
                //             width: 400,
                //             child: Consumer<AdminProvider>(
                //               builder:
                //                   (context, categoryProvider, child) {
                //                 // Get filtered locations for the selected route
                //                 // List<String> filteredLocations =
                //                 //     categoryProvider
                //                 //             .selectedBuildingRoute.isNotEmpty
                //                 //         ? categoryProvider.getLocationByRoute(
                //                 //             context,
                //                 //             categoryProvider
                //                 //                 .selectedBuildingRoute)
                //                 //         : [];
                //
                //                 List<String> filteredLocations =
                //                 categoryProvider.selectedBuildingRoute
                //                     .isNotEmpty
                //                     ? categoryProvider
                //                     .getLocationByRoute(
                //                     context,
                //                     categoryProvider
                //                         .selectedBuildingRoute)
                //                     .toSet()
                //                     .toList()
                //                     : [];
                //
                //                 // Reset the selected location if the route changes and the current location isn't in the new list
                //                 if (categoryProvider.selectedBuildingRoute.isNotEmpty &&
                //                     categoryProvider
                //                         .selectedBuildingLocation
                //                         .isNotEmpty &&
                //                     !filteredLocations.contains(
                //                         categoryProvider
                //                             .selectedBuildingLocation)) {
                //                   Future.microtask(() => categoryProvider
                //                       .updateBuildingLocation(''));
                //                 }
                //
                //                 return DropdownButtonHideUnderline(
                //                   child: DropdownButton<String>(
                //                     value: categoryProvider
                //                         .selectedBuildingLocation
                //                         .isNotEmpty &&
                //                         filteredLocations.contains(
                //                             categoryProvider
                //                                 .selectedBuildingLocation)
                //                         ? categoryProvider
                //                         .selectedBuildingLocation
                //                         : null,
                //                     hint: const Text("Select Location"),
                //                     // "Select Location" in Malayalam
                //                     items: filteredLocations.isEmpty
                //                         ? [
                //                       const DropdownMenuItem<
                //                           String>(
                //                         value: null,
                //                         enabled: false,
                //                         // Disable interaction with this item
                //                         child: Text(
                //                           "No Location Found",
                //                           style: TextStyle(
                //                               fontSize: 16,
                //                               color:
                //                               Colors.black54),
                //                         ),
                //                       ),
                //                     ]
                //                         : filteredLocations
                //                         .map((location) {
                //                       return DropdownMenuItem<
                //                           String>(
                //                         value: location,
                //                         child: Text(
                //                           location,
                //                           style: const TextStyle(
                //                               fontSize: 16,
                //                               color: Colors.black),
                //                         ),
                //                       );
                //                     }).toList(),
                //                     onChanged: (value) {
                //                       if (!filteredLocations.isEmpty &&
                //                           value != null) {
                //                         print(
                //                             "Selected location: $value");
                //                         categoryProvider
                //                             .updateBuildingLocation(
                //                             value);
                //                       }
                //                       // Do nothing if filteredLocations is empty or value is null
                //                     },
                //                     icon: const Icon(
                //                       Icons.keyboard_arrow_down_outlined,
                //                       color: Colors.black,
                //                     ),
                //                   ),
                //                 );
                //               },
                //             ),
                //           ),
                //         ],
                //       ),
                //     ),
                //     sizedBoxWT15,
                //     Expanded(
                //       child: Column(
                //         children: [
                //           Align(
                //             alignment: Alignment.centerLeft,
                //             child: Row(
                //               children: [
                //                 Text_Widget(
                //
                //                   text: '   Longitude',
                //                   fontSize: 12,
                //                   fontweight: wt400,
                //                 ),
                //                 // Text(
                //                 //   ' *',
                //                 //   style: TextStyle(color: Colors.red),
                //                 // )
                //               ],
                //             ),
                //           ),
                //           sizedBoxHT5,
                //           Container(
                //             child: TextField(
                //               keyboardType: TextInputType.number,
                //               controller:
                //               addBuilding.buildingLongitudeController,
                //               decoration: InputDecoration(
                //                 filled: true,
                //                 fillColor: greyEBEB,
                //                 border: OutlineInputBorder(
                //                     borderSide: BorderSide.none,
                //                     borderRadius:
                //                     BorderRadius.circular(8)),
                //                 hintText: 'Enter Longitude',
                //               ),
                //             ),
                //           ),
                //         ],
                //       ),
                //     ),
                //   ],
                // ),
                // sizedBoxHT10,
                // Row(
                //   children: [
                //     Expanded(
                //       child: Column(
                //         children: [
                //           Align(
                //             alignment: Alignment.centerLeft,
                //             child: Row(
                //               children: [
                //                 Text_Widget(
                //                   text: '   Building Name',
                //                   fontSize: 12,
                //                   fontweight: wt400,
                //                 ),
                //                 const Text(
                //                   ' *',
                //                   style: TextStyle(color: Colors.red),
                //                 )
                //               ],
                //             ),
                //           ),
                //           sizedBoxHT5,
                //           Container(
                //             child: TextField(
                //               controller: addBuilding.buildingNameController,
                //               decoration: InputDecoration(
                //                 filled: true,
                //                 fillColor: greyEBEB,
                //                 border: OutlineInputBorder(
                //                     borderSide: BorderSide.none,
                //                     borderRadius: BorderRadius.circular(8)),
                //                 hintText: 'Enter Building Name',
                //               ),
                //             ),
                //           ),
                //         ],
                //       ),
                //     ),
                //     sizedBoxWT15,
                //     Expanded(
                //       child: Column(
                //         children: [
                //           Align(
                //             alignment: Alignment.centerLeft,
                //             child: Row(
                //               children: [
                //                 Text_Widget(
                //                   text: '   Street Name',
                //                   fontSize: 12,
                //                   fontweight: wt400,
                //                 ),
                //                 const Text(
                //                   ' *',
                //                   style: TextStyle(color: Colors.red),
                //                 )
                //               ],
                //             ),
                //           ),
                //           sizedBoxHT5,
                //           Container(
                //             child: TextField(
                //               controller:
                //               addBuilding.buildingStreetNameController,
                //               decoration: InputDecoration(
                //                 filled: true,
                //                 fillColor: greyEBEB,
                //                 border: OutlineInputBorder(
                //                     borderSide: BorderSide.none,
                //                     borderRadius: BorderRadius.circular(8)),
                //                 hintText: 'Enter Street Name',
                //               ),
                //             ),
                //           ),
                //         ],
                //       ),
                //     ),
                //   ],
                // ),
                //
                // //section dropdown
                // // from == "routescreen"
                // //     ? const SizedBox()
                // //     :
                // Consumer<AdminProvider>(
                //   builder: (context, staffValue, child) {
                //     return Column(
                //       crossAxisAlignment: CrossAxisAlignment.start,
                //       children: [
                //         const SizedBox(height: 14),
                //         Padding(
                //           padding: const EdgeInsets.only(left: 8.0),
                //           child: RichText(
                //             text: TextSpan(
                //               children: [
                //                 TextSpan(
                //                   text: 'Route Section',
                //                   style: TextStyle(
                //                     fontSize: 12,
                //                     color: Colors.grey[600],
                //                   ),
                //                 ),
                //                 // const TextSpan(
                //                 //   text: '*',
                //                 //   style: TextStyle(
                //                 //     fontSize: 12,
                //                 //     color: Colors.red,
                //                 //   ),
                //                 // ),
                //               ],
                //             ),
                //           ),
                //         ),
                //         const SizedBox(height: 1),
                //         Container(
                //           height: 59,
                //           width: double.infinity,
                //           margin:
                //           const EdgeInsets.symmetric(horizontal: 4),
                //           padding: const EdgeInsets.symmetric(
                //               horizontal: 3, vertical: 8),
                //           decoration: BoxDecoration(
                //             color: greyEBEB,
                //             borderRadius: BorderRadius.circular(14),
                //           ),
                //           child: DropdownButtonHideUnderline(
                //             child: DropdownButton<String>(
                //               value: staffValue.selectedSection.isNotEmpty
                //                   ? staffValue.selectedSection
                //                   : null,
                //               hint: const Text(
                //                 "Select Section",
                //                 style: TextStyle(color: Colors.black),
                //               ),
                //               items: staffValue.sectionOptions
                //                   .map((section) {
                //                 return DropdownMenuItem<String>(
                //                   value: section,
                //                   child: Text(
                //                     section,
                //                     style: const TextStyle(
                //                         fontSize: 16,
                //                         color: Colors.black),
                //                   ),
                //                 );
                //               }).toList(),
                //               onChanged: (value) {
                //                 staffValue.updateSection(value!);
                //               },
                //               icon: const Icon(
                //                 Icons.keyboard_arrow_down_outlined,
                //                 color: Colors.black,
                //               ),
                //               isExpanded: true,
                //             ),
                //           ),
                //         ),
                //       ],
                //     );
                //   },
                // ),
                Column(
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Row(
                        children: [
                          Text_Widget(
                            text: '   Composition',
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
                        controller: adminPro.compositionNameEnglishController,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: greyEBEB,
                          border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(8)),
                          hintText: 'Enter Composition',
                        ),
                      ),
                    ),
                  ],
                ),
                sizedBoxHT10,
                Column(
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Row(
                        children: [
                          Text_Widget(
                            text: '   (Approx.) in mg/L',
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
                        controller: adminPro.compositionValueController,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                            RegExp(r'[0-9.\-<>~]'),
                          ),
                        ],
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: greyEBEB,
                          border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(8)),
                          hintText: 'Enter value (Approx.) in mg/L',
                        ),
                      ),
                    ),
                  ],
                ),
                sizedBoxHT10,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [

                        const Text(
                          ' *',
                          style: TextStyle(color: Colors.red),
                        ),
                        Text_Widget(
                          text: '   التركيب',
                          fontSize: 12,
                          fontweight: wt400,
                        ),
                      ],
                    ),
                    sizedBoxHT5,
                    Container(
                      child: Directionality(
                        textDirection: TextDirection.rtl,
                        child: TextField(
                          controller: adminPro.compositionNameArabicController,
                          textAlign: TextAlign.right,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: greyEBEB,
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            hintText: 'أدخل القيمة (تقريباً) بوحدة mg/L',
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                sizedBoxHT20,
                 Row(
                  children: [
                    Expanded(
                      child: PrimaryButton_Widget(
                        text: 'Add',
                        onPressed: () {
                          if (adminPro.addCompositionLoader) {
                            return;
                          }
                          if (adminPro
                              .compositionNameArabicController.text.isEmpty ||
                              adminPro.compositionNameEnglishController.text
                                  .isEmpty ||
                              adminPro
                                  .compositionValueController.text.isEmpty ) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Please fill all fields'),
                                backgroundColor: Colors.red,
                              ),
                            );
                          } else {
                            adminPro.addComposition();
                          }
                        },
                        child: adminPro.addBuildingLoader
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
