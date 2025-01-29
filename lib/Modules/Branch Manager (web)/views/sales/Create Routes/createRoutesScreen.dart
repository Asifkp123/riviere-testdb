import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenControllerForBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/salesController.dart';
import 'package:riviere/Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';

class CreateRoutesScreen extends StatelessWidget {
  const CreateRoutesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenControllerForBM>(context);
    var height = MediaQuery.of(context).size.height;
    List<List<String>> buildingName = [
      ["The Grand Horizon Towers"],
      ["Skyline Vista Apartments"],
      ["Emerald Bay Residences"],
      ["Silver Creek Condominiums"],
      ["Maplewood Estates"],
      ["Sunset Ridge Villas"]
    ];
    List<List<String>> buildingCount = [
      ["80"],
      ["42"],
      ["25"],
      ["38"],
      ["48"],
      ["60"]
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Container(
                height: 80,
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: whiteFFFF,
                  border: Border.all(color: whiteEBEB),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 2,
                      offset: const Offset(0, 4), // Changes position of shadow
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    InkWell(
                        onTap: () {
                          provider.backToPreviousScreen();
                        },
                        child: Image.asset(
                          "assets/icons/navigate.png",
                        )),
                    Text_Widget(
                      text: "Create Routes",
                      fontSize: 21,
                      fontweight: FontWeight.w500,
                    )
                  ],
                ),
              ),
              sizedBoxHT20,
              Container(
                  height: height,
                  padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: whiteFFFF,
                    border: Border.all(color: whiteEBEB),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        spreadRadius: 1,
                        blurRadius: 2,
                        offset:
                            const Offset(0, 4), // Changes position of shadow
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Flexible(
                            flex: 1,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(left: 15),
                                  child: Text_Widget(
                                    text: "Select Route",
                                    fontSize: 12,
                                    color: grey9B9B,
                                  ),
                                ),
                                sizedBoxHT5,
                                Container(
                                  height: 50,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    color: whiteFFFF,
                                    border: Border.all(color: whiteEBEB),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey.withOpacity(0.1),
                                        spreadRadius: 1,
                                        blurRadius: 2,
                                        offset: const Offset(0, 4),
                                        // Changes position of shadow
                                      ),
                                    ],
                                  ),
                                  child: DropDownButton_Widget(
                                    items: ['104', '106', "108", "109"],
                                    label: '104',
                                  ),
                                ),
                              ],
                            ),
                          ),
                          sizedBoxWT10,
                          Flexible(
                            flex: 1,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(left: 15),
                                  child: Text_Widget(
                                    text: "Select Day",
                                    fontSize: 12,
                                    color: grey9B9B,
                                  ),
                                ),
                                sizedBoxHT5,
                                Container(
                                  height: 50,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    color: whiteFFFF,
                                    border: Border.all(color: whiteEBEB),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey.withOpacity(0.1),
                                        spreadRadius: 1,
                                        blurRadius: 2,
                                        offset: const Offset(0, 4),
                                        // Changes position of shadow
                                      ),
                                    ],
                                  ),
                                  child: DropDownButton_Widget(
                                    items: [
                                      'Sunday',
                                      'Monday',
                                      "Tuesday",
                                      "Wenesday",
                                      "Thursday",
                                      "Friday",
                                      "Satrday"
                                    ],
                                    label: 'Monday',
                                  ),
                                ),
                              ],
                            ),
                          ),
                          sizedBoxWT10,
                          Consumer<SalesController>(
                            builder: (context, salesPro, child) {
                              return Flexible(
                                child: SingleChildScrollView(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(left: 15),
                                        child: Text_Widget(
                                          text: "Select Buildings",
                                          fontSize: 12,
                                          color: grey9B9B,
                                        ),
                                      ),
                                      const SizedBox(height: 5),
                                      GestureDetector(
                                        onTap: () {
                                          salesPro.toggleDropdown();
                                        },
                                        child: Container(
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            color: whiteFFFF,
                                            border:
                                                Border.all(color: whiteEBEB),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.grey
                                                    .withOpacity(0.1),
                                                spreadRadius: 1,
                                                blurRadius: 2,
                                                offset: const Offset(0, 4),
                                              ),
                                            ],
                                          ),
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 15),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  Expanded(
                                                    child: Text(
                                                      salesPro.selectedBuildings
                                                              .isNotEmpty
                                                          ? salesPro
                                                              .selectedBuildings
                                                              .join(", ")
                                                          : "Select a building",
                                                      style: const TextStyle(
                                                          color:
                                                              Colors.black54),
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    ),
                                                  ),
                                                  Icon(
                                                    salesPro.isDropdownVisible
                                                        ? Icons.arrow_drop_up
                                                        : Icons.arrow_drop_down,
                                                  ),
                                                ],
                                              ),
                                              if (salesPro.isDropdownVisible)
                                                SizedBox(
                                                  height:
                                                      200, // Limit dropdown height
                                                  child: ListView.separated(
                                                    shrinkWrap: true,
                                                    itemCount: salesPro
                                                        .buildingName.length,
                                                    separatorBuilder:
                                                        (context, index) {
                                                      return Divider(
                                                        color: Colors.grey
                                                            .withOpacity(0.3),
                                                        thickness: 1,
                                                        indent: 15,
                                                        endIndent: 15,
                                                      );
                                                    },
                                                    itemBuilder:
                                                        (context, index) {
                                                      final building =
                                                          salesPro.buildingName[
                                                              index][0];
                                                      final isSelected =
                                                          salesPro
                                                              .selectedBuildings
                                                              .contains(
                                                                  building);

                                                      return GestureDetector(
                                                        onTap: () {
                                                          if (isSelected) {
                                                            salesPro
                                                                .removeBuilding(
                                                                    building);
                                                          } else {
                                                            salesPro
                                                                .addBuilding(
                                                                    building);
                                                          }
                                                        },
                                                        child: Container(
                                                          color: isSelected
                                                              ? Colors.green
                                                                  .withOpacity(
                                                                      0.2)
                                                              : Colors
                                                                  .transparent,
                                                          padding:
                                                              const EdgeInsets
                                                                  .symmetric(
                                                                  vertical: 8,
                                                                  horizontal:
                                                                      15),
                                                          child: Row(
                                                            children: [
                                                              Image.asset(
                                                                "assets/icons/buildingblackicon.png",
                                                                height: 20,
                                                              ),
                                                              const SizedBox(
                                                                  width: 10),
                                                              Text_Widget(
                                                                text: building,
                                                                fontSize: 14,
                                                                fontweight:
                                                                    FontWeight
                                                                        .w600,
                                                              ),
                                                              const Spacer(),
                                                              Text_Widget(
                                                                text:
                                                                    "${salesPro.buildingCount[index][0]}",
                                                                fontSize: 14,
                                                                fontweight:
                                                                    FontWeight
                                                                        .w600,
                                                              ),
                                                              const SizedBox(
                                                                  width: 10),
                                                              Checkbox(
                                                                shape:
                                                                    RoundedRectangleBorder(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              50),
                                                                ),
                                                                checkColor:
                                                                    whiteFFFF,
                                                                activeColor:
                                                                    Colors
                                                                        .green,
                                                                value:
                                                                    isSelected,
                                                                onChanged:
                                                                    (bool?
                                                                        value) {
                                                                  if (value ==
                                                                      true) {
                                                                    salesPro.addBuilding(
                                                                        building);
                                                                  } else {
                                                                    salesPro.removeBuilding(
                                                                        building);
                                                                  }
                                                                },
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      if (salesPro.isDropdownVisible)
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 15, vertical: 10),
                                          child: Row(
                                            children: [
                                              Expanded(
                                                child: OutlinedButton(
                                                  onPressed: () {
                                                    salesPro.clearBuildings();
                                                  },
                                                  style:
                                                      OutlinedButton.styleFrom(
                                                    side: const BorderSide(
                                                        color: black2129),
                                                    shape:
                                                        RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              20),
                                                    ),
                                                  ),
                                                  child: Text_Widget(
                                                    text: "Clear",
                                                    fontSize: 14,
                                                    fontweight: FontWeight.w600,
                                                    color: black0000,
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(width: 20),
                                              Expanded(
                                                child: TextButton(
                                                  onPressed: () {
                                                    // Logic to continue with selected buildings
                                                  },
                                                  style: TextButton.styleFrom(
                                                    backgroundColor: blueF3FF,
                                                    shape:
                                                        RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              20),
                                                    ),
                                                  ),
                                                  child: Text_Widget(
                                                    text: "Continue",
                                                    color: blue3F9D,
                                                    fontSize: 14,
                                                    fontweight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          )

                          ///curently runing code
                          // Consumer<SalesController>(
                          //   builder: (context, salesPro, child) {
                          //     return Flexible(
                          //       flex: 1,
                          //       child: Column(
                          //         crossAxisAlignment: CrossAxisAlignment.start,
                          //         children: [
                          //           Padding(
                          //             padding: const EdgeInsets.only(left: 15),
                          //             child: Text_Widget(
                          //               text: "Select Buildings",
                          //               fontSize: 12,
                          //               color: grey9B9B,
                          //             ),
                          //           ),
                          //           sizedBoxHT5,
                          //           GestureDetector(
                          //             onTap: () {
                          //               salesPro.toggleDropdown();
                          //             },
                          //             child: Container(
                          //
                          //               decoration: BoxDecoration(
                          //                 borderRadius: BorderRadius.circular(12),
                          //                 color: whiteFFFF,
                          //                 border: Border.all(color: whiteEBEB),
                          //                 boxShadow: [
                          //                   BoxShadow(
                          //                     color: Colors.grey.withOpacity(0.1),
                          //                     spreadRadius: 1,
                          //                     blurRadius: 2,
                          //                     offset: const Offset(0, 4),
                          //                   ),
                          //                 ],
                          //               ),
                          //               padding: const EdgeInsets.symmetric(horizontal: 15),
                          //               child: Column(
                          //                 children: [
                          //                   // Selected buildings text
                          //                   Row(
                          //                     children: [
                          //                       Text(
                          //                         salesPro.selectedBuildings.isNotEmpty
                          //                             ? salesPro.selectedBuildings.join(", ")
                          //                             : "Select a building",
                          //                         style: TextStyle(color: Colors.black54),
                          //                       ),
                          //                       Spacer(),
                          //                       Icon(
                          //                         salesPro.isDropdownVisible
                          //                             ? Icons.arrow_drop_up
                          //                             : Icons.arrow_drop_down,
                          //                       ),
                          //                     ],
                          //                   ),
                          //                   // Dropdown list when visible
                          //                   if (salesPro.isDropdownVisible)
                          //                     Container(
                          //                       height: 200, // Adjust height as needed
                          //                       child: ListView.builder(
                          //                         itemCount: salesPro.buildingName.length,
                          //                         itemBuilder: (context, index) {
                          //                           final building = salesPro.buildingName[index][0];
                          //                           // final building = salesPro.buildingName[index][0];
                          //                           final isSelected = salesPro.selectedBuildings.contains(building);
                          //
                          //                           return GestureDetector(
                          //                             onTap: () {
                          //                               if (isSelected) {
                          //                                 salesPro.removeBuilding(building);
                          //                               } else {
                          //                                 salesPro.addBuilding(building);
                          //                               }
                          //                             },
                          //                             child: Container(
                          //                               color: isSelected ? Colors.green.withOpacity(0.2) : Colors.transparent,
                          //                               padding: EdgeInsets.symmetric(vertical: 8, horizontal: 15),
                          //                               child: Row(
                          //                                 children: [
                          //                                   Image.asset(
                          //                                     "assets/icons/buildingblackicon.png",
                          //                                     height: 20,
                          //                                   ),
                          //                                   SizedBox(width: 10),
                          //                                   Text_Widget( text: building,fontSize: 14,fontweight: FontWeight.w600,),
                          //                                   Spacer(),
                          //                                   Image.asset(
                          //                                     "assets/icons/buildingblackicon.png",
                          //                                     height: 20,
                          //                                   ),
                          //                                   SizedBox(width: 10),
                          //                                   Text_Widget( text:"${buildingCount[index][0]}",fontSize: 14,fontweight: FontWeight.w600,),
                          //                                   SizedBox(width: 10),
                          //                                   Checkbox(
                          //                                     shape: RoundedRectangleBorder(
                          //                                       borderRadius: BorderRadius.circular(50), // Makes the shape circular
                          //                                     ),
                          //                                     checkColor: whiteFFFF,
                          //                                     activeColor: Colors.green,
                          //
                          //                                     value: isSelected,
                          //                                     onChanged: (bool? value) {
                          //                                       if (value == true) {
                          //                                         salesPro.addBuilding(building);
                          //                                       } else {
                          //                                         salesPro.removeBuilding(building);
                          //                                       }
                          //                                     },
                          //                                   ),
                          //                                 ],
                          //                               ),
                          //                             ),
                          //                           );
                          //                         },
                          //                       ),
                          //                     ),
                          //                   // Buttons (Clear and Continue)
                          //                   if (salesPro.isDropdownVisible)
                          //                     Padding(
                          //                       padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                          //                       child:
                          //                       Row(
                          //                         // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          //                         children: [
                          //                           Expanded(
                          //                             child: OutlinedButton(
                          //                               onPressed: () {
                          //                                 // Logic to clear selected buildings
                          //                                 salesPro.clearBuildings();
                          //                               },
                          //                               style: OutlinedButton.styleFrom(
                          //                                 side: BorderSide(color: black2129), // Border color
                          //                                 shape: RoundedRectangleBorder(
                          //                                   borderRadius: BorderRadius.circular(20), // Border radius
                          //                                 ),
                          //                               ),
                          //                               child: Text_Widget(text: "Clear", fontSize: 14,fontweight: FontWeight.w600,color: black0000,),
                          //                             ),
                          //                           ),
                          //                           SizedBox(width: 20),
                          //                           Expanded(
                          //                             child: TextButton(
                          //                               onPressed: () {
                          //                                 // Logic to continue with selected buildings
                          //                               },
                          //                               style: TextButton.styleFrom(
                          //                                 backgroundColor: blueF3FF, // Background color
                          //                                 shape: RoundedRectangleBorder(
                          //                                   borderRadius: BorderRadius.circular(20), // Border radius (optional for consistency)
                          //                                 ),
                          //                               ),
                          //                               child: Text_Widget(text:"Continue",color: blue3F9D, fontSize: 14,fontweight: FontWeight.w600,), // Text color
                          //                               ),
                          //                             ),
                          //
                          //                         ],
                          //                       ),
                          //
                          //                     ),
                          //                 ],
                          //               ),
                          //             ),
                          //           ),
                          //         ],
                          //       ),
                          //     );
                          //   },
                          // ),
                          ///

                          // Consumer<SalesController>(
                          //   builder: (context, salesPro, child) {
                          //     return Flexible(
                          //       flex: 1,
                          //       child: Column(
                          //         crossAxisAlignment: CrossAxisAlignment.start,
                          //         children: [
                          //           Padding(
                          //             padding: const EdgeInsets.only(left: 15),
                          //             child: Text_Widget(
                          //               text: "Select Buildings",
                          //               fontSize: 12,
                          //               color: grey9B9B,
                          //             ),
                          //           ),
                          //           sizedBoxHT5,
                          //           GestureDetector(
                          //             onTap: () {
                          //               salesPro.toggleDropdown();
                          //             },
                          //             child: Container(
                          //               height: 50,
                          //               decoration: BoxDecoration(
                          //                 borderRadius: BorderRadius.circular(12),
                          //                 color: whiteFFFF,
                          //                 border: Border.all(color: whiteEBEB),
                          //                 boxShadow: [
                          //                   BoxShadow(
                          //                     color: Colors.grey.withOpacity(0.1),
                          //                     spreadRadius: 1,
                          //                     blurRadius: 2,
                          //                     offset: const Offset(0, 4),
                          //                   ),
                          //                 ],
                          //               ),
                          //               padding: const EdgeInsets.symmetric(horizontal: 15),
                          //               child: Row(
                          //                 children: [
                          //                   Text(
                          //                     salesPro.selectedBuildings.isNotEmpty
                          //                         ? salesPro.selectedBuildings.join(", ")
                          //                         : "Select a building",
                          //                     style: TextStyle(color: Colors.black54),
                          //                   ),
                          //                   Spacer(),
                          //                   Icon(
                          //                     salesPro.isDropdownVisible
                          //                         ? Icons.arrow_drop_up
                          //                         : Icons.arrow_drop_down,
                          //                   ),
                          //                 ],
                          //               ),
                          //             ),
                          //           ),
                          //           if (salesPro.isDropdownVisible)
                          //             Container(
                          //               height: 200,
                          //               decoration: BoxDecoration(
                          //                 borderRadius: BorderRadius.circular(12),
                          //                 color: whiteFFFF,
                          //                 border: Border.all(color: whiteEBEB),
                          //                 boxShadow: [
                          //                   BoxShadow(
                          //                     color: Colors.grey.withOpacity(0.1),
                          //                     spreadRadius: 1,
                          //                     blurRadius: 2,
                          //                     offset: const Offset(0, 4),
                          //                   ),
                          //                 ],
                          //               ),
                          //               child: ListView.builder(
                          //                 itemCount: salesPro.buildingName.length,
                          //                 itemBuilder: (context, index) {
                          //                   final building = salesPro.buildingName[index][0];
                          //                   final isSelected = salesPro.selectedBuildings.contains(building);
                          //
                          //                   return GestureDetector(
                          //                     onTap: () {
                          //                       if (isSelected) {
                          //                         salesPro.removeBuilding(building);
                          //                       } else {
                          //                         salesPro.addBuilding(building);
                          //                       }
                          //                     },
                          //                     child: Container(
                          //                       color: isSelected ? Colors.green.withOpacity(0.2) : Colors.transparent,
                          //                       padding: EdgeInsets.symmetric(vertical: 8, horizontal: 15),
                          //                       child: Row(
                          //                         children: [
                          //                           Image.asset(
                          //                             "assets/icons/buildingblackicon.png",
                          //                             height: 20,
                          //                           ),
                          //                           SizedBox(width: 10),
                          //                           Text(building),
                          //                           Spacer(),
                          //                           Text("${buildingCount[index][0]}"),
                          //                         ],
                          //                       ),
                          //                     ),
                          //                   );
                          //                 },
                          //               ),
                          //             ),
                          //         ],
                          //       ),
                          //     );
                          //   },
                          // )

                          // Consumer<SalesController>(
                          //   builder: (context, salesPro, child) {
                          //     return Flexible(
                          //       flex: 1,
                          //       child: Column(
                          //         crossAxisAlignment: CrossAxisAlignment.start,
                          //         children: [
                          //           Padding(
                          //             padding: const EdgeInsets.only(left: 15),
                          //             child: Text_Widget(
                          //               text: "Select Buildings",
                          //               fontSize: 12,
                          //               color: grey9B9B,
                          //             ),
                          //           ),
                          //           sizedBoxHT5,
                          //           Container(
                          //             height: 200, // Adjust height for better visibility
                          //             decoration: BoxDecoration(
                          //               borderRadius: BorderRadius.circular(12),
                          //               color: whiteFFFF,
                          //               border: Border.all(color: whiteEBEB),
                          //               boxShadow: [
                          //                 BoxShadow(
                          //                   color: Colors.grey.withOpacity(0.1),
                          //                   spreadRadius: 1,
                          //                   blurRadius: 2,
                          //                   offset: const Offset(0, 4),
                          //                 ),
                          //               ],
                          //             ),
                          //             child: ListView.builder(
                          //               itemCount: buildingName.length,
                          //               itemBuilder: (context, index) {
                          //                 final building = buildingName[index][0];
                          //                 final isSelected = salesPro.selectedBuildings.contains(building);
                          //
                          //                 return GestureDetector(
                          //                   onTap: () {
                          //                     if (isSelected) {
                          //                       salesPro.removeBuilding(building);
                          //                     } else {
                          //                       salesPro.addBuilding(building);
                          //                     }
                          //                   },
                          //                   child: Container(
                          //                     color: isSelected ? Colors.green.withOpacity(0.2) : Colors.transparent,
                          //                     padding: EdgeInsets.symmetric(vertical: 8, horizontal: 15),
                          //                     child: Row(
                          //                       children: [
                          //                         Image.asset(
                          //                           "assets/icons/buildingblackicon.png",
                          //                           height: 20, // Icon size
                          //                         ),
                          //                         SizedBox(width: 10), // Space between icon and building name
                          //                         Text(building),
                          //                         Spacer(),
                          //                         Image.asset(
                          //                           "assets/icons/buildingblackicon.png",
                          //                           height: 20, // Icon size
                          //                         ),
                          //                         SizedBox(width: 10), // Space between name and count
                          //                         Text("${buildingCount[index][0]}"), // Building count
                          //                         SizedBox(width: 10),
                          //                         Container(
                          //                           height: 20,
                          //                           width: 20,
                          //                           decoration: BoxDecoration(
                          //                             shape: BoxShape.circle,
                          //                             border: Border.all(),
                          //                           ),
                          //                           child: Checkbox(
                          //                             value: isSelected,
                          //                             onChanged: (bool? value) {
                          //                               if (value == true) {
                          //                                 salesPro.addBuilding(building);
                          //                               } else {
                          //                                 salesPro.removeBuilding(building);
                          //                               }
                          //                             },
                          //                           ),
                          //                         ),
                          //                       ],
                          //                     ),
                          //                   ),
                          //                 );
                          //               },
                          //             ),
                          //           ),
                          //         ],
                          //       ),
                          //     );
                          //   },
                          // ),

                          // Consumer<SalesController>(
                          //   builder: (context,salesPro,child) {
                          //     return Flexible(
                          //        flex: 1,
                          //        child: Column(
                          //          crossAxisAlignment: CrossAxisAlignment.start,
                          //          children: [
                          //            Padding(
                          //              padding: const EdgeInsets.only(left: 15),
                          //              child: Text_Widget(
                          //                text: "Select Buildings",
                          //                fontSize: 12,
                          //                color: grey9B9B,
                          //              ),
                          //            ),
                          //            sizedBoxHT5,
                          //            Container(
                          //              height: 50,
                          //              decoration: BoxDecoration(
                          //                borderRadius: BorderRadius.circular(12),
                          //                color: whiteFFFF,
                          //                border: Border.all(color: whiteEBEB),
                          //                boxShadow: [
                          //                  BoxShadow(
                          //                    color: Colors.grey.withOpacity(0.1),
                          //                    spreadRadius: 1,
                          //                    blurRadius: 2,
                          //                    offset: const Offset(0, 4),
                          //                  ),
                          //                ],
                          //              ),
                          //              child: ListView.builder(itemBuilder: (context, index) {
                          //                return Container(
                          //                  child:
                          //                  DropdownButtonFormField<String>(
                          //                    isExpanded: true,
                          //                    decoration: InputDecoration(
                          //                      contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                          //                      border: InputBorder.none,
                          //                    ),
                          //                    hint: Text('Select a building'),
                          //                    onChanged: (String? newValue) {
                          //                      // Handle the selection
                          //                    },
                          //                    items: List.generate(buildingName.length, (index) {
                          //                      return DropdownMenuItem<String>(
                          //                        value: buildingName[index][0],
                          //                        child: Row(
                          //                          children: [
                          //                            Image.asset(
                          //                              "assets/icons/buildingblackicon.png",
                          //                              height: 20, // Icon size
                          //                            ),
                          //                            SizedBox(width: 10), // Space between icon and building name
                          //                            Text(buildingName[index][0]),
                          //                            Spacer(),
                          //                            Image.asset(
                          //                              "assets/icons/buildingblackicon.png",
                          //                              height: 20, // Icon size
                          //                            ),
                          //                            SizedBox(width: 10), // Space between name and count
                          //                            Text("${buildingCount[index][0]}"), // Building count
                          //                            SizedBox(width: 10),
                          //                            Container(
                          //                              height: 20,
                          //                              width: 20,
                          //                              decoration: BoxDecoration(
                          //                                shape: BoxShape.circle,
                          //                                border: Border.all()
                          //                              ),
                          //                              child: Checkbox(
                          //                                  value: salesPro.selectedBuildings.contains(buildingName),
                          //                                  onChanged: (bool? value) {
                          //                                        if(value==true){
                          //                                          salesPro.addBuilding(buildingName[index][0]);
                          //                                        }
                          //                                        else{
                          //                                          salesPro.removeBuilding(buildingName[index][0]);
                          //                                        }
                          //                                  },
                          //                              ),
                          //
                          //                            ),
                          //
                          //                          ],
                          //                        ),
                          //                      );
                          //                    }),
                          //
                          //                  ),
                          //
                          //                );
                          //              },)
                          //
                          //              // DropdownButtonFormField<String>(
                          //              //   isExpanded: true,
                          //              //   decoration: InputDecoration(
                          //              //     contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                          //              //     border: InputBorder.none,
                          //              //   ),
                          //              //   hint: Text('Select a building'),
                          //              //   onChanged: (String? newValue) {
                          //              //     // Handle the selection
                          //              //   },
                          //              //   items: List.generate(buildingName.length, (index) {
                          //              //     return DropdownMenuItem<String>(
                          //              //       value: buildingName[index][0],
                          //              //       child: Row(
                          //              //         children: [
                          //              //           Image.asset(
                          //              //             "assets/icons/buildingblackicon.png",
                          //              //             height: 20, // Icon size
                          //              //           ),
                          //              //           SizedBox(width: 10), // Space between icon and building name
                          //              //           Text(buildingName[index][0]),
                          //              //           Spacer(),
                          //              //           Image.asset(
                          //              //             "assets/icons/buildingblackicon.png",
                          //              //             height: 20, // Icon size
                          //              //           ),
                          //              //           SizedBox(width: 10), // Space between name and count
                          //              //           Text("${buildingCount[index][0]}"), // Building count
                          //              //           SizedBox(width: 10),
                          //              //           Container(
                          //              //             height: 20,
                          //              //             width: 20,
                          //              //             decoration: BoxDecoration(
                          //              //               shape: BoxShape.circle,
                          //              //               border: Border.all()
                          //              //             ),
                          //              //             child: Checkbox(
                          //              //                 value: salesPro.selectedBuildings.contains(buildingName),
                          //              //                 onChanged: (bool? value) {
                          //              //                       if(value==true){
                          //              //                         salesPro.addBuilding(buildingName[index][0]);
                          //              //                       }
                          //              //                       else{
                          //              //                         salesPro.removeBuilding(buildingName[index][0]);
                          //              //                       }
                          //              //                 },
                          //              //             ),
                          //              //
                          //              //           ),
                          //              //
                          //              //         ],
                          //              //       ),
                          //              //     );
                          //              //   }),
                          //              //
                          //              // ),
                          //
                          //            ),
                          //
                          //          ],
                          //        ),
                          //      );
                          //   }
                          // ),
                        ],
                      ),
                      sizedBoxHT20,
                      //add route
                      SizedBox(
                        height: 50,
                        width: 180,
                        child: TextButton.icon(
                            style:
                                TextButton.styleFrom(backgroundColor: blueF3FF),
                            onPressed: () {},
                            icon: Icon(
                              Icons.add,
                              color: violet3F9D,
                            ),
                            label: Text_Widget(
                              text: "Add route",
                              fontSize: 14,
                              color: violet3F9D,
                            )),
                      ),

                      //Select Sales Executive
                      Flexible(
                        flex: 1,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 15),
                              child: Text_Widget(
                                text: "Select Sales Executive",
                                fontSize: 12,
                                color: grey9B9B,
                              ),
                            ),
                            sizedBoxHT5,
                            Container(
                              height: 50,
                              // padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),

                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: whiteFFFF,
                                border: Border.all(color: whiteEBEB),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.1),
                                    spreadRadius: 1,
                                    blurRadius: 2,
                                    offset: const Offset(0, 4),
                                    // Changes position of shadow
                                  ),
                                ],
                              ),
                              child: DropDownButton_Widget(
                                items: ["Ahsan Abdula", "Mustafa", "Muhammed"],
                                label: 'Ahsan Abdula',
                              ),
                            ),
                          ],
                        ),
                      ),
                      //Select Salesman 1
                      Flexible(
                        flex: 1,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 15),
                              child: Text_Widget(
                                text: "Select Salesman 1",
                                fontSize: 12,
                                color: grey9B9B,
                              ),
                            ),
                            sizedBoxHT5,
                            Container(
                              height: 50,
                              // padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),

                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: whiteFFFF,
                                border: Border.all(color: whiteEBEB),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.1),
                                    spreadRadius: 1,
                                    blurRadius: 2,
                                    offset: const Offset(0, 4),
                                    // Changes position of shadow
                                  ),
                                ],
                              ),
                              child: DropDownButton_Widget(
                                items: [
                                  'Rahman Ali',
                                  "Ahsan Abdula",
                                  "Mustafa",
                                  "Muhammed"
                                ],
                                label: 'Rahman Ali',
                              ),
                            ),
                          ],
                        ),
                      ),
                      //Select Salesman 2
                      Flexible(
                        flex: 1,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 15),
                              child: Text_Widget(
                                text: "Select Salesman 2",
                                fontSize: 12,
                                color: grey9B9B,
                              ),
                            ),
                            sizedBoxHT5,
                            Container(
                              height: 50,
                              // padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),

                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: whiteFFFF,
                                border: Border.all(color: whiteEBEB),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.1),
                                    spreadRadius: 1,
                                    blurRadius: 2,
                                    offset: const Offset(0, 4),
                                    // Changes position of shadow
                                  ),
                                ],
                              ),
                              child: DropDownButton_Widget(
                                items: ["Rashid", "Mustafa", "Muhammed"],
                                label: 'Rashid',
                              ),
                            ),
                          ],
                        ),
                      ),
                      //Driver
                      Flexible(
                        flex: 1,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 15),
                              child: Text_Widget(
                                text: "Driver",
                                fontSize: 12,
                                color: grey9B9B,
                              ),
                            ),
                            sizedBoxHT5,
                            Container(
                              height: 50,
                              // padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),

                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: whiteFFFF,
                                border: Border.all(color: whiteEBEB),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.1),
                                    spreadRadius: 1,
                                    blurRadius: 2,
                                    offset: const Offset(0, 4),
                                    // Changes position of shadow
                                  ),
                                ],
                              ),
                              child: DropDownButton_Widget(
                                items: ["Rasheed", "Mustafa", "Muhammed"],
                                label: 'Rasheed',
                              ),
                            ),
                          ],
                        ),
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment
                            .center, // Center-align the buttons
                        children: [
                          SizedBox(
                            height: 45,
                            width: 250, // Set fixed width
                            child: TextButton(
                              style: TextButton.styleFrom(
                                backgroundColor: whiteFFFF,
                                side: BorderSide(
                                    color: violet3F9D,
                                    width: 1), // Add border color and width
                              ),
                              onPressed: () => Navigator.of(context).pop(),
                              child: const Text_Widget(
                                text: "Cancel",
                                fontSize: 14,
                                color: violet3F9D,
                              ),
                            ),
                          ),
                          sizedBoxWT20, // Add spacing between buttons
                          SizedBox(
                            height: 45,
                            width: 250, // Set fixed width
                            child: TextButton(
                              style: TextButton.styleFrom(
                                backgroundColor: violet3F9D,
                              ),
                              onPressed: () => Navigator.of(context).pop(),
                              child: const Text_Widget(
                                text: "Submit",
                                fontSize: 14,
                                color: whiteFFFF,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  )),
            ],
          ),
        ),
      ),
    );
  }
}
