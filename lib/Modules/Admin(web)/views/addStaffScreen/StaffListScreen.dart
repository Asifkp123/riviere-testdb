import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
// import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/addStaffScreen/tabScreens.dart';
import 'package:riviere/Modules/Admin(web)/views/addStaffScreen/widgets/tabbars.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../models/adminModels.dart';
import '../../widgets/filter_buttons_for_admin.dart';
import 'AddStaffScreen.dart';
import 'StaffDetailsScreen.dart';

class StaffListPage extends StatelessWidget {
  StaffListPage({super.key});
  final List<FilterItem> statusItems = [
    FilterItem(name: 'Active', count: 0),
    FilterItem(name: 'Vacation', count: 0),

  ];

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForAdmin>(context);
    final adminValue = Provider.of<AdminProvider>(context);
    final width = MediaQuery.of(context).size.width;

    return Consumer<AdminProvider>(builder: (
      context1,
      staffValue,
      child,
    ) {
      return Container(
        height: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: whiteFFFF,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 1,
              blurRadius: 2,
              offset: Offset(0, 3), // changes position of shadow
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.max,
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
                    text: "Add Staffs",
                    fontSize: 22,
                    fontweight: wt500,
                  ),
                  Spacer(),

                  // AutoComplete Function...........

                  Autocomplete<StaffDetailsClass>(
                    optionsBuilder: (TextEditingValue textEditingValue) {
                      if (textEditingValue.text.isEmpty) {
                        return const Iterable<StaffDetailsClass>.empty();
                      }
                      return staffValue.addStaffDetailsList
                          .where((StaffDetailsClass option) {
                        return option.staffName
                            .toLowerCase()
                            .contains(textEditingValue.text.toLowerCase());
                      });
                    },
                    displayStringForOption: (StaffDetailsClass option) =>
                        option.staffName,
                    fieldViewBuilder: (context, fieldController, focusNode,
                        onFieldSubmitted) {
                      return Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Container(
                          width: 180,
                          decoration: BoxDecoration(
                            borderRadius:
                                const BorderRadius.all(Radius.circular(30.0)),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.5),
                                spreadRadius: 1,
                                blurRadius: 2,
                                offset: const Offset(0, 1),
                              ),
                            ],
                          ),
                          child: TextField(
                            controller: fieldController,
                            focusNode: focusNode,
                            decoration: InputDecoration(
                              fillColor: whiteFFFF,
                              filled: true,
                              hintText: 'Search Here',
                              prefixIcon: const Padding(
                                padding: EdgeInsets.only(left: 10.0),
                                child: Icon(Icons.search),
                              ),
                              border: OutlineInputBorder(
                                borderSide: BorderSide(color: grey5454),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(30.0)),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: grey5454),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(30.0)),
                              ),
                              disabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: grey5454),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(30.0)),
                              ),
                              focusedBorder: const OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(30.0)),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                    onSelected: (StaffDetailsClass item) {
                      staffValue.searchController.text = item.staffName;

                      staffValue.updateRoutes(item.staffRoute);
                      staffValue.setSelectedJobRole(item.staffJobRole);
                      staffValue.setSelectedRegion(item.staffRegion);

                      staffValue.staffEmployeeIdController.text =
                          item.staffEmployeeId;
                      staffValue.staffRoteController.text =
                          item.staffRoute.join(", ");
                      staffValue.staffNameController.text = item.staffName;
                      staffValue.staffPhoneNumberController.text =
                          item.staffPhoneNumber;
                      staffValue.staffWhatsappController.text =
                          item.staffWhatsappNumber;
                      staffValue.staffEmiratesIdController.text =
                          item.staffEmiratesId;

                      // Navigate to details page with all fields
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => StaffDetailsPage(
                            staffId: item.staffId,
                            staffImage: item.staffImage,
                            staffJobRole: item.staffJobRole,
                            staffRegion: item.staffRegion,
                            staffRoute: item.staffRoute.join(", "),

                          ),
                        ),
                      );
                    },
                    optionsViewBuilder: (context, onSelected, options) {
                      return Align(
                        alignment: Alignment.topLeft,
                        child: Material(
                          child: Container(
                            alignment: Alignment.topLeft,
                            padding: EdgeInsets.zero,
                            width: 300,
                            height: 140,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(18),
                              color: Colors.white,
                            ),
                            child: ListView.builder(
                              padding: EdgeInsets.only(bottom: 5),
                              itemCount: options.length,
                              itemBuilder: (context, index) {
                                List<StaffDetailsClass> optionsList =
                                    options.toList();
                                return SizedBox(
                                  height: 30,
                                  child: ListTile(
                                    leading: CircleAvatar(
                                      radius: 15,
                                      backgroundImage: (optionsList[index].staffImage != null &&
                                          optionsList[index].staffImage.isNotEmpty)
                                          ? NetworkImage("https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${optionsList[index].staffImage}",scale: 4)
                                          : const AssetImage('assets/icons/user.png')
                                      as ImageProvider,
                                    ),
                                    title: Text(
                                      optionsList[index].staffName,
                                      style: const TextStyle(
                                          color: Colors.black),
                                    ),
                                    onTap: () {
                                      onSelected(optionsList[index]);
                                    },
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      );
                    },
                  ),

                  sizedBoxWT15,
                  PrimaryButton_Widget(
                    width: 240,
                    text: 'Add Staff',
                    fontSize: 19,
                    fontweight: wt500,
                    onPressed: () {
                      callNext(AddStaffPage(), context);
                      staffValue.handleAddNewStaff(context);
                    },
                    height: 50,
                  )
                ],
              ),
            ),
            Consumer<AdminProvider>(
              builder: (context2, value2, child) {
                return Consumer<AdminProvider>(
                  builder: (context1, value1, child) {
                    return Container(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                      ),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            // "All" Button (Default Selected First Time)
                            Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: GestureDetector(
                                onTap: () {
                                  // value2. clearRegionSelection();
                                  provider.setSelectedEmployee("All");
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 15, vertical: 8),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(30),
                                    border: Border.all(
                                        color: provider.selectedEmployee ==
                                                    null ||
                                                provider.selectedEmployee ==
                                                    "All"
                                            ? blue3F9D
                                            : Colors.grey,
                                        width: 1),
                                    color: provider.selectedEmployee ==
                                                null ||
                                            provider.selectedEmployee == "All"
                                        ? blue3F9D
                                        : Colors.white,
                                  ),
                                  child: Center(
                                    child: Row(
                                      children: [
                                        Text(
                                          "All",
                                          style: TextStyle(
                                            color: provider.selectedEmployee ==
                                                        null ||
                                                    provider.selectedEmployee ==
                                                        "All"
                                                ? Colors.white
                                                : Colors.black,
                                          ),
                                        ),
                                        Container(
                                          margin: EdgeInsets.only(left: 10),
                                          decoration: BoxDecoration(
                                              color: Colors.white24,
                                              borderRadius:
                                                  BorderRadius.circular(15)),
                                          padding: EdgeInsets.symmetric(
                                              vertical: 3, horizontal: 8),
                                          child: Center(
                                            child: Text(
                                              value2
                                                  .totalStaffDocCount
                                                  .toString(), // Staff count
                                              style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 12),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            ...value1.jobRollModelList
                                .where((jobRole) => jobRole.jobRollTitle.toLowerCase() != "all")
                                .map((jobRole) {
                              return Padding(
                                padding: const EdgeInsets.only(right: 8),
                                child: GestureDetector(
                                  onTap: () async {
                                    value2.setSelectedEmployee(jobRole.jobRollTitle);
                                    final selectedRegionName = value2.selectedRegion;
                                    final regionId = selectedRegionName.isEmpty
                                        ? null
                                        : value2.getRegionIdByNames(selectedRegionName);

                                    await value2.fetchStaffDetails(
                                      staffRole: jobRole.jobRollTitle,
                                      regionId: regionId,
                                    );

                                  },
                                  child: Container(
                                    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(30),
                                      border: Border.all(
                                        color: provider.selectedEmployee == jobRole.jobRollTitle
                                            ? blue3F9D
                                            : Colors.grey,
                                        width: 1,
                                      ),
                                      color: provider.selectedEmployee == jobRole.jobRollTitle
                                          ? blue3F9D
                                          : Colors.white,
                                    ),
                                    child: Center(
                                      child: Text(
                                        jobRole.jobRollTitle,
                                        style: TextStyle(
                                          color: provider.selectedEmployee == jobRole.jobRollTitle
                                              ? Colors.white
                                              : Colors.black,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),


                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
            SizedBox(height: 16),
            RegionTabAllEmployees(),

            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: FilterButtonsForWithUnderline(
                    unSelectedTextColor: Colors.black,
                    borderColor: Colors.transparent,
                    borderRadius: 8,
                    items: statusItems,
                    onItemSelected: (item) {
                      // Debug print statusItems and item
                      print('statusItems: ${statusItems.map((i) => i.toString()).toList()}');
                      print('Selected item: $item, item.runtimeType: ${item.runtimeType}');

                      // Get the index of the selected item
                      int index = statusItems.indexOf(item);

                      // Debug print with timestamp
                      print('onItemSelected called: item=$item, index=$index, '
                          'timestamp=${DateTime.now()}, currentSelectedIndex=${adminValue.selectedIndex}');

                      // Only proceed if the selected index has changed
                      if (adminValue.selectedIndex != index) {
                        // Update the selected index in the controller
                        adminValue.setSelectedIndex(index);

                        // Handle filter selection
                        if (item.toString().contains('Active') || item.name == 'Active') {
                          print('active clicked');
                          adminValue.getFilteredStaffList(adminValue.addStaffDetailsList, true, index);
                        } else if (item.toString().contains('Vacation') || item.name == 'Vacation') {
                          print('vacationclicked0');
                          adminValue.getFilteredStaffList(adminValue.addStaffDetailsList, false, index);
                        } else {
                          print('Unexpected item name: $item');
                        }
                      } else {
                        print('Skipping redundant call for index=$index');
                      }
                    },
                    isStatusFilter: true,
                  ),
                ),

                // Download button
                Container(
                  width: width / 9.14,
                  padding: EdgeInsets.symmetric(
                    horizontal: width / 106.6,
                    vertical: width / 128,
                  ),
                  decoration: BoxDecoration(
                    color: blue3F9D,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0xFF333333),
                        offset: Offset(0, 4),
                        blurRadius: 10,
                        spreadRadius: -2,
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        "assets/images/excel icon.png",
                        width: width / 53.33,
                        height: width / 53.33,
                      ),
                      SizedBox(width: width / 300),
                      Text_Widget(
                        text: "Download",
                        fontSize: width / 80,
                        fontweight: wt500,
                        color: whiteFFFF,
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: 16),
            Expanded(
              child: Consumer<AdminProvider>(
                builder: (context, adminPro, _) {
                  final paginatedRoutes = adminPro.filteredStaffList;
                  // final staffList = adminPro.filteredStaffList;
                  final totalPages = adminPro.getTotalPages();

                  if (adminPro.isLoadingRoutes) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (paginatedRoutes.isEmpty) {
                    return const Center(child: Text("No staff found"));
                  }

                  return  GridView.builder(
                      itemCount: paginatedRoutes.length,
                      shrinkWrap: true,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 1,
                          mainAxisExtent: 180,
                          mainAxisSpacing: 16,
                          crossAxisSpacing: 16),
                      itemBuilder: (context, index) {
                        var staff = paginatedRoutes[index];
                        Color backgroundColor = adminPro.hoveredIndex == index
                            ? Colors.grey[200]!
                            : Colors.white;

                        return MouseRegion(
                          onEnter: (_) {
                            adminPro.setHoveredIndex(index);
                          },
                          onExit: (_) {
                            adminPro.resetHoveredIndex();
                          },
                          child: InkWell(
                            onTap: () {
                              Future.microtask(() {
                                adminPro.updateRoutes(staff.staffRoute);
                                adminPro.setSelectedJobRole(staff.staffJobRole);
                                adminPro.setSelectedRegion(staff.staffRegion);
                                adminPro.setDetailsPageRegion(staff.staffRegion);
                                adminPro.staffEmployeeIdController.text =
                                    staff.staffEmployeeId;
                                adminPro.staffRoteController.text =
                                    staff.staffRoute.join(", ");
                                adminPro.staffNameController.text =
                                    staff.staffName;
                                adminPro.staffPhoneNumberController.text =
                                    staff.staffPhoneNumber;
                                adminPro.staffWhatsappController.text =
                                    staff.staffWhatsappNumber;
                                adminPro.staffEmiratesIdController.text =
                                    staff.staffEmiratesId;
                              });

                              Future.delayed(Duration(milliseconds: 100), () {
                                callNext(
                                    StaffDetailsPage(
                                      staffId: staff.staffId,
                                      staffJobRole: staff.staffJobRole,
                                      staffRegion: adminPro.detailsPageRegion,
                                      staffRoute: staff.staffRoute.join(", "),
                                      staffImage: staff.staffImage,
                                    ),
                                    context);
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8),
                              //margin: EdgeInsets.only(bottom: 10),
                              decoration: BoxDecoration(
                                color: backgroundColor,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        margin: const EdgeInsets.only(top: 5),
                                        height: 100,
                                        width: 100,
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(17),
                                          child: staff.settingsimage != null
                                              ? Image(
                                            image: staff.settingsimage!,
                                            fit: BoxFit.contain,
                                            errorBuilder: (context, error, stackTrace) {
                                              return Image.asset(
                                                "assets/person.png",
                                                fit: BoxFit.cover,
                                              );
                                            },
                                          )
                                              : (staff.staffImage.isNotEmpty
                                              ? Image.network(
                                            staff.staffImage,
                                            fit: BoxFit.contain,
                                            loadingBuilder: (context, child, loadingProgress) {
                                              if (loadingProgress == null) return child;
                                              return Center(
                                                child: CircularProgressIndicator(
                                                  value: loadingProgress.expectedTotalBytes != null
                                                      ? loadingProgress.cumulativeBytesLoaded /
                                                      loadingProgress.expectedTotalBytes!
                                                      : null,
                                                ),
                                              );
                                            },
                                            errorBuilder: (context, error, stackTrace) {
                                              return Image.asset(
                                                "assets/person.png",
                                                fit: BoxFit.cover,
                                              );
                                            },
                                          )
                                              : Image.asset(
                                            "assets/person.png",
                                            fit: BoxFit.cover,
                                          )),
                                        ),
                                      ),
                                      sizedBoxWT5,
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text_Widget(
                                                  text: staff.staffName,
                                                  fontSize: 14,
                                                  fontweight: FontWeight.w500,
                                                  color: black1111,
                                                ),
                                                Text_Widget(
                                                  text: staff.staffJobRole,
                                                  fontSize: 14,
                                                  fontweight: wt400,
                                                )
                                              ],
                                            ),
                                            Row(
                                              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                    children: [
                                                      RichText(
                                                        text: TextSpan(
                                                          children: [
                                                            TextSpan(
                                                              text: "EMP ID ",
                                                              style:
                                                              GoogleFonts.poppins(
                                                                fontSize: 10,
                                                                color: grey5454,
                                                                fontWeight:
                                                                FontWeight.w400,
                                                              ),
                                                            ),
                                                            TextSpan(
                                                              text: staff
                                                                  .staffEmployeeId,
                                                              style:
                                                              GoogleFonts.poppins(
                                                                fontSize: 12,
                                                                color: blue008E,
                                                                fontWeight:
                                                                FontWeight.w600,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      sizedBoxWT3,
                                                      Text_Widget(
                                                        text: staff.staffPhoneNumber,
                                                        fontSize: 10,
                                                        fontweight: FontWeight.w400,
                                                        color: grey5454,
                                                      ),
                                                      sizedBoxWT3,
                                                      Text_Widget(
                                                        text:
                                                        "EID ${staff.staffEmiratesId}",
                                                        fontSize: 10,
                                                        fontweight: FontWeight.w400,
                                                        color: grey5454,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                sizedBoxHT20,
                                                InkWell(
                                                  onTap: (){
                                                    showVacationDialog(context,staff.staffId);
                                                  },
                                                  child: Container(
                                                    height: 36,
                                                    padding: const EdgeInsets.symmetric(horizontal: 16),
                                                    decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.circular(26),
                                                      color: blue8ED0,
                                                    ),
                                                    child: Center(
                                                      child: Text_Widget(
                                                        text: "Mark Vacation",
                                                        fontSize: 12,
                                                        fontweight: FontWeight.w500,
                                                        color: Colors.white,
                                                      ),
                                                    ),
                                                  ),
                                                ),

                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  sizedBoxHT10,
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.only(
                                            top: 1, left: 6, right: 6, bottom: 1),
                                        decoration: const BoxDecoration(
                                          borderRadius: BorderRadius.only(
                                            topRight: Radius.circular(26),
                                            bottomRight: Radius.circular(26),
                                          ),
                                          color: blueDBF3,
                                        ),
                                        child: Row(
                                          children: [
                                            const Text_Widget(
                                              text: "In charge Route",
                                              fontSize: 10,
                                              fontweight: FontWeight.w400,
                                              color: blue2C3F,
                                            ),
                                            sizedBoxWT5,
                                            SizedBox(
                                              height: 30,
                                              child: Consumer<AdminProvider>(builder:
                                                  (context2, adminProvider, child) {
                                                return Consumer<AdminProvider>(
                                                    builder: (context1, routeProvider,
                                                        child) {
                                                      List<RouteDetails> filteredRoutes =
                                                      routeProvider.routeDetailsList
                                                          .where((route) => staff
                                                          .staffRouteId
                                                          .contains(
                                                          route.routeId))
                                                          .toList();
                                                      return ListView.builder(
                                                        scrollDirection: Axis.horizontal,
                                                        itemCount: filteredRoutes.length,
                                                        shrinkWrap: true,
                                                        itemBuilder: (context, index) {
                                                          final route =
                                                          filteredRoutes[index];
                                                          return Padding(
                                                            padding:
                                                            const EdgeInsets.only(
                                                                left: 5),
                                                            child: Container(
                                                              padding: const EdgeInsets
                                                                  .symmetric(
                                                                  horizontal: 10,
                                                                  vertical: 4),
                                                              decoration: BoxDecoration(
                                                                color: whiteFFFF,
                                                                borderRadius:
                                                                BorderRadius.circular(
                                                                    18),
                                                              ),
                                                              child: Center(
                                                                child: Text_Widget(
                                                                  text: route.routeNo,
                                                                  fontSize: 12,
                                                                  fontweight:
                                                                  FontWeight.w400,
                                                                  color: Colors.black,
                                                                ),
                                                              ),
                                                            ),
                                                          );
                                                        },
                                                      );
                                                    });
                                              }),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Expanded(
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.end,
                                          children: [
                                            if (staff.isDeactivated)
                                              Container(
                                                padding: EdgeInsets.symmetric(
                                                    horizontal: 10, vertical: 5),
                                                decoration: BoxDecoration(
                                                  color: Colors.red, // Red Background
                                                  borderRadius:
                                                  BorderRadius.circular(20),
                                                ),
                                                child: Text(
                                                  'Deactivated Customer',
                                                  style: TextStyle(
                                                    color: Colors.white, // White Text
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ),
                                            sizedBoxWT10,
                                            Image.asset(
                                              'assets/mapButton.png',
                                              scale: 2.1,
                                            ),
                                            sizedBoxWT15,
                                            Image.asset(
                                              'assets/whatsAppButton.png',
                                              scale: 2.3,
                                            ),
                                            sizedBoxWT15,
                                            Image.asset(
                                              'assets/callButton.png',
                                              scale: 2.1,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            ),
                          ),
                        );
                      });
                },
              ),
            ),
            staffPaginationRow(context, adminValue,''),

            // getContentForEmployee(context)
          ],
        ),
      );
    });
  }



  Widget getContentForEmployee(
    BuildContext context,
  ) {
    final provider = Provider.of<DashboardScreenProviderForAdmin>(context);
    switch (provider.selectedEmployee) {
      case 'All':
        return TabScreen();
      case 'Salesman':
        return TabScreen();

      case 'Driver':
        return TabScreen();

      case 'Store Operator':
        return TabScreen();

      case 'Casher':
        return TabScreen();

      case 'Head Cashier':
        return TabScreen();

      case 'Finance Manager':
        return TabScreen();

      case 'Sales Manager':
        return TabScreen();

      case 'CC Manager':
        return TabScreen();

      case 'Store Manager':
        return TabScreen();

      case 'CC Agent':
        return TabScreen();

      case 'Branch Manager':
        return TabScreen();

      case 'Sales Executive':
        return TabScreen();

      case 'General Manager':
        return TabScreen();

      default:
        return SizedBox();
    }
  }
}

class NotificationCard extends StatelessWidget {
  const NotificationCard(
      {super.key,
      required this.description,
      required this.notificationTitle,
      required this.datetime});
  final String description;
  final String notificationTitle;
  final String datetime;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1), // Shadow color
          spreadRadius: 2, // Spread radius
          blurRadius: 5, // Blur radius
          offset: Offset(0, 1), // Changes the position of the shadow
        ),
      ], color: Colors.white, borderRadius: BorderRadius.circular(8)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text_Widget(
            text: notificationTitle,
            fontSize: 14,
            fontweight: wt700,
          ),
          Text_Widget(
            text: description,
            fontSize: 14,
            fontweight: wt500,
          ),
          Text_Widget(
            text: datetime,
            fontSize: 12,
            fontweight: wt400,
          ),
        ],
      ),
    );
  }
}

Widget buildTextField(
    String label, String hint, TextEditingController controller) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.only(left: 8.0),
        child: Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
      ),
      SizedBox(
        height: 1,
      ),
      Container(
        margin: EdgeInsets.symmetric(horizontal: 4),
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: TextField(
          controller: controller, // Added controller
          decoration: InputDecoration(
            contentPadding: EdgeInsets.only(left: 0),
            hintText: hint,
            border: OutlineInputBorder(borderSide: BorderSide.none),
          ),
          onChanged: (text) {
            print('Input: $text');
          },
        ),
      ),
    ],
  );
}
