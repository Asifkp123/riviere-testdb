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
    // WidgetsBinding.instance.addPostFrameCallback((_) async {
    //   final adminProvider = Provider.of<AdminProvider>(context, listen: false);
    //
    //   if (adminProvider.addStaffDetailsList.isEmpty) {
    //     adminProvider.setSelectedStaffRole("All");
    //     adminProvider.setSelectedRegion("All");
    //     await adminProvider.fetchStaffDetails(); // no filters = total base count
    //   }
    // });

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
          crossAxisAlignment: CrossAxisAlignment.start,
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
                    text: "Staffs",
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
                                    // leading: CircleAvatar(
                                    //   radius: 15,
                                    //   backgroundImage: (optionsList[index].staffImage != null &&
                                    //       optionsList[index].staffImage.isNotEmpty)
                                    //       ? NetworkImage("https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${optionsList[index].staffImage}",scale: 4)
                                    //       : const AssetImage('assets/icons/user.png')
                                    //   as ImageProvider,
                                    // ),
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
            // Consumer<AdminProvider>(
            //   builder: (context, adminValue, child) {
            //     return Container(
            //       padding: const EdgeInsets.symmetric(horizontal: 10),
            //       decoration: const BoxDecoration(color: whiteFFFF),
            //       child: SingleChildScrollView(
            //         scrollDirection: Axis.horizontal,
            //         child: Row(
            //           children: [
            //             // _buildRoleTab(
            //             //   title: "All",
            //             //   isSelected: adminValue.selectedEmployee == "All",
            //             //   count: adminValue.selectedEmployee == "All"
            //             //       ? adminValue.addStaffDetailsList.length
            //             //       : 0, // Only show count when selected
            //             //   onTap: () async {
            //             //     adminValue.setSelectedEmployee("All");
            //             //
            //             //     final selectedRegionName = adminValue.selectedRegion;
            //             //     final regionId = selectedRegionName.isEmpty
            //             //         ? null
            //             //         : adminValue.getRegionIdByNames(selectedRegionName);
            //             //
            //             //     await adminValue.fetchStaffDetails(
            //             //       staffRole: null,
            //             //       regionId: regionId,
            //             //     );
            //             //   },
            //             // ),
            //             _buildRoleTab(
            //               title: "All",
            //               isSelected: adminValue.selectedEmployee == "All",
            //               count: adminValue.totalStaffDocCount, // ✅ here
            //               onTap: () async {
            //                 adminValue.setSelectedEmployee("All");
            //
            //                 final selectedRegionName = adminValue.selectedRegion;
            //                 final regionId = selectedRegionName.isEmpty
            //                     ? null
            //                     : adminValue.getRegionIdByNames(selectedRegionName);
            //
            //                 await adminValue.fetchStaffDetails(
            //                   staffRole: null,
            //                   regionId: regionId,
            //                 );
            //               },
            //             ),
            //
            //
            //             ...adminValue.jobRollModelList
            //                 .where((jobRole) => jobRole.jobRollTitle.toLowerCase() != "all")
            //                 .map((jobRole) {
            //               final isSelected = adminValue.selectedEmployee == jobRole.jobRollTitle;
            //
            //               final count = isSelected
            //                   ? adminValue.addStaffDetailsList
            //                   .where((e) => e.staffJobRole == jobRole.jobRollTitle)
            //                   .length
            //                   : 0;
            //
            //               return _buildRoleTab(
            //                 title: jobRole.jobRollTitle,
            //                 isSelected: isSelected,
            //                 count: count,
            //                 onTap: () async {
            //                   adminValue.setSelectedEmployee(jobRole.jobRollTitle);
            //
            //                   final selectedRegionName = adminValue.selectedRegion;
            //                   final regionId = selectedRegionName.isEmpty
            //                       ? null
            //                       : adminValue.getRegionIdByNames(selectedRegionName);
            //
            //                   await adminValue.fetchStaffDetails(
            //                     staffRole: jobRole.jobRollTitle,
            //                     regionId: regionId,
            //                   );
            //                 },
            //               );
            //             }).toList(),
            //           ],
            //         ),
            //       ),
            //     );
            //   },
            // ),
            // SizedBox(height: 16),
            // Consumer<AdminProvider>(
            //   builder: (context, adminValue, child) {
            //     return Container(
            //       padding: const EdgeInsets.symmetric(horizontal: 10),
            //       decoration: const BoxDecoration(color: whiteFFFF),
            //       child: SingleChildScrollView(
            //         scrollDirection: Axis.horizontal,
            //         child:Row(
            //           mainAxisAlignment: MainAxisAlignment.start,
            //           crossAxisAlignment: CrossAxisAlignment.start,
            //           children: [
            //             _buildRegionTab(
            //               context: context,
            //               regionName: 'All',
            //               count: adminValue.totalStaffDocCount,
            //               isSelected: adminValue.showAllStaff,
            //               staffDetails: adminValue,
            //             ),
            //
            //             // Dynamic regions from Firebase
            //             ...adminValue.regionModelList.map((region) {
            //               return _buildRegionTab(
            //                 context: context,
            //                 regionName: region.regionName,
            //                 count: adminValue.addStaffDetailsList
            //                     .where((staff) => staff.staffRegion == region.regionName)
            //                     .length,
            //                 isSelected: adminValue.selectedRegion == region.regionName,
            //                 staffDetails: adminValue,
            //               );
            //             }).toList(),
            //           ],
            //         )
            //       ),
            //     );
            //   },
            // ),
            // SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Region',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  buildRegionFilters(),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Designation',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  buildStaffRoleFilters(),
                ],
              ),
            ),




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
                          adminValue.getFilteredStaffList(adminValue.filteredStaffList, true, index);
                        } else if (item.toString().contains('Vacation') || item.name == 'Vacation') {
                          print('vacationclicked0');
                          adminValue.getFilteredStaffList(adminValue.filteredStaffList, false, index);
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
                InkWell(
                  onTap: (){

                    final isFiltered = staffValue.selectedRegionIds.isNotEmpty ||
                        staffValue.selectedStaffRole != 'All';

                   staffValue.fetchAndExportAllFilteredStaff(staffValue.selectedRegionIds,staffValue.selectedStaffRole);

                  },
                  child: Container(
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

                  if (adminPro.isStaffLoading) {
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
                                                        text: staff.staffRegion,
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
                                                      sizedBoxWT3,
                                                      Text_Widget(
                                                        text:
                                                        "v ${staff.vacationCustomer}",
                                                        fontSize: 10,
                                                        fontweight: FontWeight.w400,
                                                        color: grey5454,
                                                      ), sizedBoxWT3,
                                                      Text_Widget(
                                                        text:
                                                        "EID ${staff.vacationFrom}",
                                                        fontSize: 10,
                                                        fontweight: FontWeight.w400,
                                                        color: grey5454,
                                                      ),
                                                      sizedBoxWT3,
                                                      Text_Widget(
                                                        text:
                                                        "EID ${staff.vacationTo}",
                                                        fontSize: 10,
                                                        fontweight: FontWeight.w400,
                                                        color: grey5454,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                sizedBoxHT20,
                                                InkWell(
                                                  onTap: () async {
                                                    final provider = Provider.of<AdminProvider>(context, listen: false);
                                                    await provider.fetchStaffVacationDetails(staff.staffId);

                                                    final isOnVacation = provider.vacationStatus == 'On Vacation';
                                                    showVacationDialog(context,staff.staffId,isOnVacation);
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
                                                        text: staff.vacationCustomer=="On Vacation"?"On vacation":"Mark Vacation",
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
                                            // sizedBoxWT10,
                                            // Image.asset(
                                            //   'assets/mapButton.png',
                                            //   scale: 2.1,
                                            // ),
                                            // sizedBoxWT15,
                                            // Image.asset(
                                            //   'assets/whatsAppButton.png',
                                            //   scale: 2.3,
                                            // ),
                                            // sizedBoxWT15,
                                            // Image.asset(
                                            //   'assets/callButton.png',
                                            //   scale: 2.1,
                                            // ),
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
            if (adminValue.getTotalStaffPages() > 1)
              Container(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ElevatedButton(
                      onPressed: adminValue.canGoToPreviousStaffPage()
                          ? () => adminValue.goToPreviousStaffPage()
                          : null,
                      child: const Text('Previous'),
                    ),
                    Text(
                      'Page ${adminValue.staffCurrentPageIndex + 1} of ${adminValue.getTotalStaffPages()}',
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    ElevatedButton(
                      onPressed: adminValue.canGoToNextStaffPage()
                          ? () => adminValue.goToNextStaffPage()
                          : null,
                      child: const Text('Next'),
                    ),
                  ],
                ),
              ),
      // adminValue.isLoadingRoutes?SizedBox():staffPaginationRow(context, adminValue,),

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
Widget _buildRoleTab({
  required String title,
  required bool isSelected,
  required int count,
  required VoidCallback onTap,
}) {
  return Padding(
    padding: const EdgeInsets.only(right: 8),
    child: GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: isSelected ? blue3F9D : Colors.grey,
            width: 1,
          ),
          color: isSelected ? blue3F9D : Colors.white,
        ),
        child: Row(
          children: [
            Text(
              title,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black,
              ),
            ),
            if (isSelected && count > 0) // ✅ Only show count when selected and > 0
              Container(
                margin: const EdgeInsets.only(left: 10),
                padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 8),
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Text(
                  count.toString(),
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
          ],
        ),
      ),
    ),
  );
}

// Widget staffPaginationRow(
//     BuildContext context,
//     AdminProvider adminProvider,
//     ) {
//   final totalPages = adminProvider.getTotalStaffPages();
//   final currentPage = adminProvider.staffCurrentPageIndex;
//
//   // Resolve current regionId and staffRole
//   final selectedRegionId = adminProvider.selectedRegion.isNotEmpty
//       ? adminProvider.getRegionIdByName(adminProvider.selectedRegion)
//       : null;
//
//   final selectedRole = adminProvider.selectedStaffRole == "All"
//       ? null
//       : adminProvider.selectedStaffRole;
//
//   return Row(
//     mainAxisAlignment: MainAxisAlignment.center,
//     children: [
//       // First Page
//       _buildPageButton(
//         icon: Icons.first_page,
//         onPressed: currentPage > 0
//             ? () => adminProvider.fetchStaffPageAt(
//           0,
//           regionId: selectedRegionId,
//           staffRole: selectedRole,
//         )
//             : null,
//         isSelected: false,
//       ),
//
//       // Previous Page
//       _buildPageButton(
//         icon: Icons.arrow_back,
//         onPressed: adminProvider.canGoToPreviousStaffPage()
//             ? () => adminProvider.goToPreviousStaffPage(
//           regionId: selectedRegionId,
//           staffRole: selectedRole,
//         )
//             : null,
//         isSelected: false,
//       ),
//
//       // Page Number Buttons
//       for (int i = 0; i < totalPages; i++)
//         _buildPageButton(
//           text: "${i + 1}",
//           isSelected: i == currentPage,
//           onPressed: () => adminProvider.fetchStaffPageAt(
//             i,
//             regionId: selectedRegionId,
//             staffRole: selectedRole,
//           ),
//         ),
//
//       // Next Page
//       _buildPageButton(
//         icon: Icons.arrow_forward,
//         onPressed: adminProvider.canGoToNextStaffPage()
//             ? () => adminProvider.goToNextStaffPage(
//           regionId: selectedRegionId,
//           staffRole: selectedRole,
//         )
//             : null,
//         isSelected: false,
//       ),
//
//       // Last Page
//       _buildPageButton(
//         icon: Icons.last_page,
//         onPressed: currentPage < totalPages - 1
//             ? () => adminProvider.fetchStaffPageAt(
//           totalPages - 1,
//           regionId: selectedRegionId,
//           staffRole: selectedRole,
//         )
//             : null,
//         isSelected: false,
//       ),
//     ],
//   );
// }
Widget _buildPageButton({
  String? text,
  IconData? icon,
  bool isSelected = false,
  VoidCallback? onPressed,
}) {
  print('Building page button: text=$text, isSelected=$isSelected');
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
Widget _buildRegionTab({
  required BuildContext context,
  required String regionName,
  required int count,
  required bool isSelected,
  required AdminProvider staffDetails,
}) {
  final dashProvider = Provider.of<DashboardScreenProviderForAdmin>(context, listen: false);
  final selectedJobRole = dashProvider.selectedEmployee;

  return Padding(
    padding: const EdgeInsets.only(right: 8),
    child: GestureDetector(
      onTap: () async {
        // Set region and fetch paginated data based on region + role
        staffDetails.setSelectedRegion(regionName == "All" ? "" : regionName);
        await staffDetails.fetchStaffDetails(
          regionId: regionName == "All" ? null : staffDetails.getRegionIdByName(regionName),
          staffRole: selectedJobRole == "All" ? null : selectedJobRole,
        );
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: isSelected ? blue3F9D : Colors.grey,
            width: 1,
          ),
          color: isSelected ? blue3F9D : Colors.white,
        ),
        child: Center(
          child: Row(
            children: [
              Text(
                regionName,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.black,
                ),
              ),
              if (isSelected)
                Container(
                  margin: EdgeInsets.only(left: 10),
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 3, horizontal: 8),
                  child: Center(
                    child: Text(
                      count.toString(),
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    ),
  );
}

Widget buildStaffRoleFilters() {
  return Consumer<AdminProvider>(
    builder: (context, provider, child) {
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            // "All" tab for staff roles - show count based on current region filter
            _buildFilterChip(
              label: provider.selectedStaffRole == 'All'
                  ? 'All (${provider.getCurrentFilteredStaffCount()})' // Use filtered count, not total
                  : 'All',
              isSelected: provider.selectedStaffRole == 'All',
              onTap: () => provider.onFilterChanged(newStaffRole: 'All'),
            ),
            const SizedBox(width: 8),
            // Individual staff role tabs
            ...provider.availableStaffRoles
                .where((role) => role != 'All')
                .map((role) => Padding(
              padding: const EdgeInsets.only(right: 8),
              child: _buildFilterChip(
                label: provider.selectedStaffRole == role
                    ? '$role (${provider.getStaffRoleCount(role)})'
                    : role,
                isSelected: provider.selectedStaffRole == role,
                onTap: () => provider.onFilterChanged(newStaffRole: role),
              ),
            )).toList(),
          ],
        ),
      );
    },
  );
}
Widget buildStaffRoleFiltersold() {
  return Consumer<AdminProvider>(
    builder: (context, provider, child) {
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            // "All" tab for staff roles
            _buildFilterChip(
              label: 'All (${provider.staffDocCount})', // Always show total count regardless of filter
              isSelected: provider.selectedStaffRole == 'All',
              onTap: () => provider.onFilterChanged(newStaffRole: 'All'),
            ),
            const SizedBox(width: 8),
            // Individual staff role tabs (excluding 'All' if it exists in the list)
            ...provider.availableStaffRoles
                .where((role) => role != 'All') // Filter out 'All' to prevent duplication
                .map((role) => Padding(
              padding: const EdgeInsets.only(right: 8),
              child: _buildFilterChip(
                label: '$role (${provider.getStaffRoleCount(role)})',
                isSelected: provider.selectedStaffRole == role,
                onTap: () => provider.onFilterChanged(newStaffRole: role),
              ),
            )).toList(),
          ],
        ),
      );
    },
  );
}
Widget _buildFilterChip({
  required String label,
  required bool isSelected,
  required VoidCallback onTap,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isSelected ? Colors.blue : Colors.grey[200],
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isSelected ? Colors.blue : Colors.grey[400]!,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.black87,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          fontSize: 12,
        ),
      ),
    ),
  );
}
Widget buildRegionFilters() {
  return Consumer<AdminProvider>(
    builder: (context, provider, child) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: const BoxDecoration(color: whiteFFFF),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // "All" tab for regions - show count only when selected
              _buildFilterChip(
                label: provider.selectedRegionIds.isEmpty
                    ? 'All (${provider.staffDocCount})'
                    : 'All',
                isSelected: provider.selectedRegionIds.isEmpty,
                onTap: () => provider.onFilterChanged(newRegionId: ''),
              ),
              const SizedBox(width: 8),
              // Individual region tabs - show count only when selected
              ...provider.regionModelList.map((region) => Padding(
                padding: const EdgeInsets.only(right: 8),
                child: _buildFilterChip(
                  label: provider.selectedRegionIds == region.regionId
                      // ? '${region.regionName} (${provider.filteredStaffList.where((staff) => staff.staffRegion == region.regionName).length})'
                      ? '${region.regionName} (${provider.getRegionCount(region.regionId)})'
                      : region.regionName,
                  isSelected: provider.selectedRegionIds == region.regionId,
                  onTap: () => provider.onFilterChanged(newRegionId: region.regionId),
                ),
              )).toList(),
            ],
          ),
        ),
      );
    },
  );
}
String _getRegionName(String regionId) {
  // You might want to maintain a map of region IDs to names
  // or fetch this information from your database
  return regionId; // Replace with actual region name logic
}






