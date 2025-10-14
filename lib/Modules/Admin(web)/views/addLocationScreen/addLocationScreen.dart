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
import 'package:riviere/Modules/Admin(web)/widgets/filter_buttons_for_admin.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../controllers/pagination_provider.dart';
import 'location_widgets.dart';


class AddLocationScreen extends StatelessWidget {
  String addedBy;
  AddLocationScreen({super.key,required this.addedBy});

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
                    color: Colors.grey.withValues(alpha: 0.1),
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
                    return PrimaryButton_Widget(
                      text: 'Add Location',
                      fontSize: 19,
                      fontweight: wt500,
                      onPressed: () {
                        value1.clearLocationsForAdmin();
                        callNext(CreateLocationScreen(from: 'NEW', oldId: '',addedBy: addedBy,), context);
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
                          return FilterButtonsForAdmin(
                            unSelectedColor: whiteFFFF,
                            borderColor: grey9B9B,
                            unSelectedTextColor: grey5454,
                            items:
                                [
                                  ///  "All" Button: Displays Total Count
                                  FilterItem(name:"All", count: value.locationsModelList.length),
                                  ///  Region Buttons: Shows Actual Count per Region
                                  ...  value.regionCounts.entries.map((entry) {
                                    return FilterItem(
                                        name: entry.key,
                                        count: entry.value);
                                  },).toList(),
                                ],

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
                            onItemSelected: (item) {
                              print('Selected Region: ${item.name}');
                              values.setSelectedLocRegions(item.name,context);
                              values.searchLocations();// Re-filter after updating selected regions
                            },
                          );
                        }
                      ),
                    ),
                  ),
                  sizedBoxWT5,
                  SizedBox(
                    width: 200,
                    child:
                    Consumer<AdminProvider>(
                      builder: (context1,rValue,child) {
                        return
                          SizedBox(
                            width: 200,
                            child: Consumer<AdminProvider>(
                              builder: (context1, rValue, child) {
                                final routes=rValue.getRouteNumbers(context1, rValue.selectedRegions).toSet().toList();
                                return
                                  CustomDropdown(
                                  title: "",
                                  hintText: "Select Routes",
                                  options: routes,
                                  onSelected: (String? selection) {
                                    if (selection != null) {
                                      print("Selected Route: $selection");
                                      rValue.setSelectedLocRoutes(selection);
                                    }
                                  },
                                  borderRadius: 30,
                                  borderColor: grey9B9B,
                                  showShadow: true,
                                  showTitle: false,
                                  value: rValue.selectedRoute.isEmpty ? null : rValue.selectedRoute, // Set to null if no route is selected

                                  );

                                },

                            ),

                          );

                      }
                    ),
                  ),



                  Spacer(),
                  //serach buttton
                  GestureDetector(
                    onTap: () {
                      print("Tapped on the search button ");
                      values.searchLocations();
                    },
                    child: Container(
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
                  ),
                  sizedBoxWT10,
                  // Reset Button
                  GestureDetector(
                    onTap: () {
                      print("Tapped on the reset button ");
                      values.resetSelection();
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

                      bool hasLocations = value1.selectedRoute.isEmpty ||
                          value1.locationsModelList.any((loc) =>
                          loc.routeNo == value1.selectedRoute &&
                              (value1.selectedRegions.contains(loc.regionName) ||
                                  value1.selectedRegions.contains("All")));

                      if (!hasLocations && value1.selectedRoute.isNotEmpty) {
                        // Show no locations message in a container that looks like a list item
                        return Container(
                          padding: EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            color: whiteFFFF,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withValues(alpha: 0.1),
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
                                        text: 'No locations found!',
                                        fontSize: 16,
                                        fontweight: wt500,
                                        textAlign:  TextAlign.center,
                                        color: grey5454,
                                      ),
                                      sizedBoxHT5,
                                      Text_Widget(
                                        text: 'No locations available for the selected route and region.',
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
                      final paginationProvider = Provider.of<PaginationProvider>(context);
                      final paginatedEnquiries = paginationProvider.getPaginatedLocation(value1.filteredLocationsModelList);
                  return ListView.separated(
                    itemCount: paginatedEnquiries.length,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      var loc = paginatedEnquiries[index];
                      return Container(
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: whiteFFFF,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withValues(alpha: 0.1),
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
                                              color: black1111,
                                            ),
                                          ],
                                        ),
                                      ),
                                      Expanded(
                                        child: Text_Widget(
                                          text: loc.locationName,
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
                                        builder: (context1,eValue,child,) {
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
                                                    eValue.isLoadingAddLocation=false;

                                                    eValue.editLocationForAdmin(loc.locationId);
                                                    callNext(CreateLocationScreen(from: "EDIT", oldId: loc.locationId,addedBy: addedBy,), context);

                                                  },
                                                  child:
                                                  Container(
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
                                                    showDeleteConfirmationDialog(context, loc.locationId, "deleteLocation",addedBy);

                                                  },
                                                  child:
                                                  Container(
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
                                              color: black1111,
                                            ),
                                          ],
                                        ),
                                      ),
                                      Expanded(
                                        child: Text_Widget(
                                          text: loc.routeNo,
                                          fontSize: 16,
                                          fontweight: wt500,
                                          color: black1111,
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

        Padding(
            padding: const EdgeInsets.only(top: 10),
            child:
        _buildPagination(context)),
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

      if (kDebugMode) {
        print('Pagination: Total Items: $totalItems, Total Pages: $totalPages, Current Page: $currentPage');
      }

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
                    print('Previous button pressed, currentPage: $currentPage');
                  }
                  paginationProvider.previousPage(totalItems: totalItems);
                }
                    : null,
              ),
              ...List.generate(
                totalPages > 5 ? 5 : totalPages,
                    (index) {
                  int startPage = currentPage > 3 ? currentPage - 2 : 1;
                  if (startPage + 4 > totalPages) startPage = (totalPages - 4).clamp(1, totalPages);
                  final pageNumber = startPage + index;
                  return _buildPageButton(
                    text: pageNumber.toString(),
                    isSelected: pageNumber == currentPage,
                    onPressed: () {
                      if (kDebugMode) {
                        print('Selecting page: $pageNumber');
                      }
                      paginationProvider.setPage(pageNumber, totalItems: totalItems);
                    },
                  );
                },
              ),
              _buildPageButton(
                icon: Icons.chevron_right,
                onPressed: currentPage < totalPages
                    ? () {
                  if (kDebugMode) {
                    print('Next button pressed, currentPage: $currentPage, totalPages: $totalPages');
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
  String  from,oldId,addedBy;
  CreateLocationScreen({super.key,required this.from,required this.oldId,required this.addedBy});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Consumer<AdminProvider>(
        builder: (context34,adminPro,child) {
          return Center(
            child: Container(
              width: 450,
              height: 420,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: whiteFFFF,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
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
                            buildLocationRegionDropdown(context,adminPro),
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
                                    text: '   Route'
                                      ,color: grey5454,fontSize: 12,fontweight: FontWeight.w400
                                  ),
                                  Text(
                                    ' *',
                                    style: TextStyle(color: Colors.red),
                                  )
                                ],
                              ),
                            ),
                            sizedBoxHT5,
                            buildLocationRouteDropdown(context,adminPro)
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
                                    Text_Widget(text: '   Location',color: grey5454,fontSize: 12,fontweight: FontWeight.w400),
                                    Text(' *', style: TextStyle(color: Colors.red),)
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
                                    fontSize: 14,
                                    color: Colors.grey,
                                    fontWeight: FontWeight.w500,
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
                        child:adminPro.isLoadingAddLocation
                            ? const Center(
                          child: SizedBox(
                            height: 24,width: 24,
                              child: CircularProgressIndicator(color: blue3F9D)),
                        )
                            :  PrimaryButton_Widget(
                          text: 'Save',
                          onPressed: () {
                            if (adminPro.selectedLocRegion.isEmpty || adminPro.selectedLocRoute.isEmpty || adminPro.locationNameController.text.trim().isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text_Widget(text: "All fields are required!",fontSize: 14,color: whiteFFFF,fontweight: FontWeight.w400,),
                                  backgroundColor: Colors.red,
                                ),
                              );
                              return;
                            }

                            if(from=="NEW"){
                              adminPro.addLocationsForAdmin(context, from, "",addedBy);
                            }
                            else{
                              adminPro.addLocationsForAdmin(context,from,oldId,addedBy);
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
        }
      ),
    );
  }
}








