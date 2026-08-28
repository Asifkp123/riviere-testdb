import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Constants/report_section_widgets.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
// import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/addStaffScreen/tabScreens.dart';
import 'package:riviere/Modules/Admin(web)/views/addStaffScreen/widgets/tabbars.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../models/adminModels.dart';
import '../../widgets/custom_dropdown_widget.dart';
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
    final adminValue = Provider.of<AdminProvider>(context, listen: false);
    final width = MediaQuery.of(context).size.width;

    return Consumer<AdminProvider>(builder: (
      context1,
      staffValue,
      child,
    ) {
      return Container(
        height: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: whiteFFFF,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 1,
              blurRadius: 2,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.max,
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
                    text: "Staffs",
                    fontSize: 22,
                    fontweight: wt500,
                  ),
                  Spacer(),
                  CustomSearchField(
                    controller: adminValue.searchStaffController,
                    hintText: 'Search Name, ID, Phone',
                  ),
                  sizedBoxWT10,
                  SearchButton(
                    onTap: () {
                      adminValue.fetchInitialStaffReport(
                        queryText: adminValue.searchStaffController.text,
                        regionQuery: adminValue.selectedRegionId,
                        staffRoleQuery: adminValue.selectedStaffRole,
                        routeNumber: adminValue.selectedRouteNoForReport,
                        statusQuery: adminValue.selectedStatuss,
                      );
                    },
                  ),
                  sizedBoxWT10,
                  RefreshButton(
                    onTap: () {
                      adminValue.staffClearAlgolia();
                    },
                  ),
                  // AutoComplete Function...........

                  // Autocomplete<StaffDetailsClass>(
                  //   optionsBuilder: (TextEditingValue textEditingValue) {
                  //     if (textEditingValue.text.isEmpty) {
                  //       return const Iterable<StaffDetailsClass>.empty();
                  //     }
                  //     return staffValue.addStaffDetailsList
                  //         .where((StaffDetailsClass option) {
                  //       return option.staffName
                  //           .toLowerCase()
                  //           .contains(textEditingValue.text.toLowerCase());
                  //     });
                  //   },
                  //   displayStringForOption: (StaffDetailsClass option) =>
                  //       option.staffName,
                  //   fieldViewBuilder: (context, fieldController, focusNode,
                  //       onFieldSubmitted) {
                  //     return Padding(
                  //       padding: const EdgeInsets.only(left: 10),
                  //       child: Container(
                  //         width: 180,
                  //         decoration: BoxDecoration(
                  //           borderRadius:
                  //               const BorderRadius.all(Radius.circular(30.0)),
                  //           boxShadow: [
                  //             BoxShadow(
                  //               color: Colors.grey.withOpacity(0.5),
                  //               spreadRadius: 1,
                  //               blurRadius: 2,
                  //               offset: const Offset(0, 1),
                  //             ),
                  //           ],
                  //         ),
                  //         child: TextField(
                  //           controller: fieldController,
                  //           focusNode: focusNode,
                  //           decoration: InputDecoration(
                  //             fillColor: whiteFFFF,
                  //             filled: true,
                  //             hintText: 'Search Here',
                  //             prefixIcon: const Padding(
                  //               padding: EdgeInsets.only(left: 10.0),
                  //               child: Icon(Icons.search),
                  //             ),
                  //             border: OutlineInputBorder(
                  //               borderSide: BorderSide(color: grey5454),
                  //               borderRadius:
                  //                   BorderRadius.all(Radius.circular(30.0)),
                  //             ),
                  //             enabledBorder: OutlineInputBorder(
                  //               borderSide: BorderSide(color: grey5454),
                  //               borderRadius:
                  //                   BorderRadius.all(Radius.circular(30.0)),
                  //             ),
                  //             disabledBorder: OutlineInputBorder(
                  //               borderSide: BorderSide(color: grey5454),
                  //               borderRadius:
                  //                   BorderRadius.all(Radius.circular(30.0)),
                  //             ),
                  //             focusedBorder: const OutlineInputBorder(
                  //               borderRadius:
                  //                   BorderRadius.all(Radius.circular(30.0)),
                  //             ),
                  //           ),
                  //         ),
                  //       ),
                  //     );
                  //   },
                  //   onSelected: (StaffDetailsClass item) {
                  //     staffValue.searchController.text = item.staffName;
                  //
                  //     staffValue.updateRoutes(item.staffRoute);
                  //     staffValue.setSelectedJobRole(item.staffJobRole);
                  //     staffValue.setSelectedRegion(item.staffRegion);
                  //
                  //     staffValue.staffEmployeeIdController.text =
                  //         item.staffEmployeeId;
                  //     staffValue.staffRoteController.text =
                  //         item.staffRoute.join(", ");
                  //     staffValue.staffNameController.text = item.staffName;
                  //     staffValue.staffPhoneNumberController.text =
                  //         item.staffPhoneNumber;
                  //     staffValue.staffWhatsappController.text =
                  //         item.staffWhatsappNumber;
                  //     staffValue.staffEmiratesIdController.text =
                  //         item.staffEmiratesId;
                  //
                  //     // Navigate to details page with all fields
                  //     Navigator.push(
                  //       context,
                  //       MaterialPageRoute(
                  //         builder: (context) => StaffDetailsPage(
                  //           staffId: item.staffId,
                  //           staffImage: item.staffImage,
                  //           staffJobRole: item.staffJobRole,
                  //           staffRegion: item.staffRegion,
                  //           staffRoute: item.staffRoute.join(", "),
                  //
                  //         ),
                  //       ),
                  //     );
                  //   },
                  //   optionsViewBuilder: (context, onSelected, options) {
                  //     return Align(
                  //       alignment: Alignment.topLeft,
                  //       child: Material(
                  //         child: Container(
                  //           alignment: Alignment.topLeft,
                  //           padding: EdgeInsets.zero,
                  //           width: 300,
                  //           height: 140,
                  //           decoration: BoxDecoration(
                  //             borderRadius: BorderRadius.circular(18),
                  //             color: Colors.white,
                  //           ),
                  //           child: ListView.builder(
                  //             padding: EdgeInsets.only(bottom: 5),
                  //             itemCount: options.length,
                  //             itemBuilder: (context, index) {
                  //               List<StaffDetailsClass> optionsList =
                  //                   options.toList();
                  //               return SizedBox(
                  //                 height: 30,
                  //                 child: ListTile(
                  //                   // leading: CircleAvatar(
                  //                   //   radius: 15,
                  //                   //   backgroundImage: (optionsList[index].staffImage != null &&
                  //                   //       optionsList[index].staffImage.isNotEmpty)
                  //                   //       ? NetworkImage("https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${optionsList[index].staffImage}",scale: 4)
                  //                   //       : const AssetImage('assets/icons/user.png')
                  //                   //   as ImageProvider,
                  //                   // ),
                  //                   title: Text(
                  //                     optionsList[index].staffName,
                  //                     style: const TextStyle(
                  //                         color: Colors.black),
                  //                   ),
                  //                   onTap: () {
                  //                     onSelected(optionsList[index]);
                  //                   },
                  //                 ),
                  //               );
                  //             },
                  //           ),
                  //         ),
                  //       ),
                  //     );
                  //   },
                  // ),

                  sizedBoxWT15,
                  if (staffValue.canAdd('staffs'))
                    PrimaryButton_Widget(
                      width: 240,
                      text: 'Add Staff',
                      fontSize: 19,
                      fontweight: wt500,
                      onPressed: () {
                        staffValue.isStaffLoading = false;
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
                  Row(
                    children: [
                      // Expanded(child: buildRegionFilters()),
                      SizedBox(
                        width: 150,
                        height: 30,
                        child: CustomDropdownWidget(
                          title: '',
                          height: 30,
                          showTitle: false,
                          borderColor: grey9B9B,
                          borderRadius: 30,
                          width: 250,
                          label: 'Select Region',
                          textColor: grey5454,
                          fontSize: 12,
                          fontWeight: wt400,
                          selectedValue: staffValue.selectedRegionName,
                          onChanged: (val) async {
                            staffValue.setSelectedRegion(val!);
                            staffValue.fetchInitialStaffReport(
                              regionQuery: val == 'All' ? 'All' : val,
                              queryText: staffValue.searchStaffController.text,
                              staffRoleQuery: staffValue.selectedStaffRole,
                              routeNumber: staffValue.selectedRouteNoForReport,
                              statusQuery: staffValue.selectedStatuss,
                            );
                          },
                          items: staffValue.regionListForRepost,
                          showShadow: true,
                        ),
                      ),
                      sizedBoxWT20,
                      Consumer<AdminProvider>(
                          builder: (context32, adminPro, child) {
                        return CustomDropdownButton(
                          height: 30,
                          initialValue: adminPro.selectedRouteNoForReport,
                          width: 110,
                          key: ValueKey(adminPro.selectedRegionName),
                          // onChanged: (v) {
                          //   final route = v ?? 'Route';
                          //   adminPro.setSelectedRouteForCustomerReport(route);
                          //   adminPro.fetchInitialStaffReport(
                          //     routeNumber: route,
                          //     queryText: adminPro.searchStaffController.text,
                          //     regionQuery: adminPro.selectedRegionId,
                          //     staffRoleQuery: adminPro.selectedStaffRole,
                          //     statusQuery: adminPro.selectedStatuss,
                          //   );
                          // },
                          hintText: "Route",
                          options: adminPro.getRoutesByRegion(
                              context, adminPro.selectedRegionName),
                          onSelected: (String? selection) {
                            if (selection != null) {
                              adminPro.setSelectedRouteForCustomerReport(selection);
                              adminPro.fetchInitialStaffReport(
                                routeNumber: selection,
                                queryText: adminPro.searchStaffController.text,
                                regionQuery: adminPro.selectedRegionId,
                                staffRoleQuery: adminPro.selectedStaffRole,
                                statusQuery: adminPro.selectedStatuss,
                              );
                            }
                          },
                        );
                      }),
                    ],
                  ),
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
                  buildStaffDesignationDropdown(),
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
                    // onItemSelected: (item) {
                    //   // Debug print statusItems and item
                    //   print('statusItems: ${statusItems.map((i) => i.toString()).toList()}');
                    //   print('Selected item: $item, item.runtimeType: ${item.runtimeType}');
                    //
                    //   // Get the index of the selected item
                    //   int index = statusItems.indexOf(item);
                    //
                    //   // Debug print with timestamp
                    //   print('onItemSelected called: item=$item, index=$index, '
                    //       'timestamp=${DateTime.now()}, currentSelectedIndex=${adminValue.selectedIndex}');
                    //
                    //   // Only proceed if the selected index has changed
                    //   if (adminValue.selectedIndex != index) {
                    //     // Update the selected index in the controller
                    //     adminValue.setSelectedIndex(index);
                    //
                    //     // Handle filter selection
                    //     if (item.toString().contains('Active') || item.name == 'Active') {
                    //       print('active clicked');
                    //       adminValue.getFilteredStaffList(adminValue.filteredStaffList, true, index);
                    //     } else if (item.toString().contains('Vacation') || item.name == 'Vacation') {
                    //       print('vacationclicked0');
                    //       adminValue.getFilteredStaffList(adminValue.filteredStaffList, false, index);
                    //     } else {
                    //       print('Unexpected item name: $item');
                    //     }
                    //   } else {
                    //     print('Skipping redundant call for index=$index');
                    //   }
                    // },
                    onItemSelected: (item) {
                      int index = statusItems.indexOf(item);

                      if (adminValue.selectedIndex != index) {
                        adminValue.setSelectedStaffIndex(index);
                        adminValue.fetchInitialStaffReport(
                          statusQuery: item.name,
                          queryText: adminValue.searchStaffController.text,
                          regionQuery: adminValue.selectedRegionId,
                          staffRoleQuery: adminValue.selectedStaffRole,
                          routeNumber: adminValue.selectedRouteNoForReport,
                        );
                      } else {
                        print('Skipping redundant call for index=$index');
                      }
                    },
                    isStatusFilter: true,
                  ),
                ),

                ///dont remove
                // // Download button
                // InkWell(
                //   onTap: (){
                //
                //
                //
                //    staffValue.downloadFilteredStaffReportAsExcel(staffValue.filteredStaffList);
                //
                //
                //   },
                //   child: Container(
                //     width: width / 9.14,
                //     padding: EdgeInsets.symmetric(
                //       horizontal: width / 106.6,
                //       vertical: width / 128,
                //     ),
                //     decoration: BoxDecoration(
                //       color: blue3F9D,
                //       borderRadius: BorderRadius.circular(30),
                //       boxShadow: const [
                //         BoxShadow(
                //           color: Color(0xFF333333),
                //           offset: Offset(0, 4),
                //           blurRadius: 10,
                //           spreadRadius: -2,
                //         ),
                //       ],
                //     ),
                //     child: Row(
                //       mainAxisAlignment: MainAxisAlignment.center,
                //       children: [
                //         Image.asset(
                //           "assets/web/images/excel icon.png",
                //           width: width / 53.33,
                //           height: width / 53.33,
                //         ),
                //         SizedBox(width: width / 300),
                //         Text_Widget(
                //           text: "Download",
                //           fontSize: width / 80,
                //           fontweight: wt500,
                //           color: whiteFFFF,
                //         ),
                //       ],
                //     ),
                //   ),
                // ),
              ],
            ),

            SizedBox(height: 16),
            Expanded(
              child: Consumer<AdminProvider>(
                builder: (context, adminPro, _) {
                  final paginatedRoutes = adminPro.filteredStaffList;

                  if (adminPro.isStaffLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (paginatedRoutes.isEmpty) {
                    return const Center(child: Text("No staff found"));
                  }

                  return ListView.separated(
                      itemCount: paginatedRoutes.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 16),
                      itemBuilder: (context, index) {
                        var staff = paginatedRoutes[index];
                        bool isHovered = false;

                        return StatefulBuilder(
                          builder: (context, setState) {
                            Color backgroundColor =
                                isHovered ? Colors.grey[200]! : Colors.white;

                            return SizedBox(
                                height: 180,
                                child: MouseRegion(
                                  onEnter: (_) {
                                    setState(() {
                                      isHovered = true;
                                    });
                                  },
                                  onExit: (_) {
                                    setState(() {
                                      isHovered = false;
                                    });
                                  },
                                  child: InkWell(
                                    onTap: () {
                                      Future.microtask(() {
                                        adminPro.updateRoutes(staff.staffRoute);
                                        adminPro.setSelectedJobRole(
                                            staff.staffJobRole);
                                        adminPro.setSelectedRegion(
                                            staff.staffRegion);
                                        adminPro.setDetailsPageRegion(
                                            staff.staffRegion);
                                        adminPro.staffEmployeeIdController
                                            .text = staff.staffEmployeeId;
                                        adminPro.staffRoteController.text =
                                            staff.staffRoute.join(", ");
                                        adminPro.staffNameController.text =
                                            staff.staffName;
                                        adminPro.staffFirstNameController.text =
                                            staff.firstName.isNotEmpty ? staff.firstName : staff.staffName;
                                        adminPro.staffLastNameController.text =
                                            staff.lastName;
                                        adminPro.staffPhoneNumberController
                                            .text = staff.staffPhoneNumber;
                                        adminPro.staffWhatsappController.text =
                                            staff.staffWhatsappNumber;
                                        adminPro.staffEmiratesIdController
                                            .text = staff.staffEmiratesId;
                                        adminPro.staffUserNameController.text =
                                            staff.userName;
                                        adminPro.staffPasswordController.text =
                                            staff.password;
                                      });

                                      Future.delayed(
                                          Duration(milliseconds: 100), () {
                                        callNext(
                                            StaffDetailsPage(
                                              staffId: staff.staffId,
                                              staffJobRole: staff.staffJobRole,
                                              staffRegion:
                                                  adminPro.detailsPageRegion,
                                              staffRoute:
                                                  staff.staffRoute.join(", "),
                                              staffImage: staff.staffImage,
                                              staffSection: staff.section,
                                            ),
                                            context);
                                      });
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 8),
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
                                                margin: const EdgeInsets.only(
                                                    top: 5),
                                                height: 100,
                                                width: 100,
                                                child: ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(17),
                                                  child: staff.settingsimage !=
                                                          null
                                                      ? Image(
                                                          image: staff
                                                              .settingsimage!,
                                                          fit: BoxFit.contain,
                                                          errorBuilder:
                                                              (context, error,
                                                                  stackTrace) {
                                                            return Image.asset(
                                                              "assets/person.png",
                                                              fit: BoxFit.cover,
                                                            );
                                                          },
                                                        )
                                                      : (staff.staffImage
                                                              .isNotEmpty
                                                          ? Image.network(
                                                              staff.staffImage,
                                                              fit: BoxFit
                                                                  .contain,

                                                              loadingBuilder:
                                                                  (context,
                                                                      child,
                                                                      loadingProgress) {
                                                                if (loadingProgress ==
                                                                    null)
                                                                  return child;
                                                                return Center(
                                                                  child:
                                                                      CircularProgressIndicator(
                                                                    value: loadingProgress.expectedTotalBytes !=
                                                                            null
                                                                        ? loadingProgress.cumulativeBytesLoaded /
                                                                            loadingProgress.expectedTotalBytes!
                                                                        : null,
                                                                  ),
                                                                );
                                                              },
                                                              errorBuilder:
                                                                  (context,
                                                                      error,
                                                                      stackTrace) {
                                                                return Image
                                                                    .asset(
                                                                  "assets/person.png",
                                                                  fit: BoxFit
                                                                      .cover,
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
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Text_Widget(
                                                          text: staff.userName.trim().isNotEmpty
                                                              ? staff.userName.trim()
                                                              : staff.staffName,
                                                          fontSize: 14,
                                                          fontweight:
                                                              FontWeight.w500,
                                                          color: black1111,
                                                        ),
                                                        Text_Widget(
                                                          text: staff
                                                              .staffJobRole,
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
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              RichText(
                                                                text: TextSpan(
                                                                  children: [
                                                                    TextSpan(
                                                                      text:
                                                                          "EMP ID ",
                                                                      style: GoogleFonts
                                                                          .poppins(
                                                                        fontSize:
                                                                            10,
                                                                        color:
                                                                            grey5454,
                                                                        fontWeight:
                                                                            FontWeight.w400,
                                                                      ),
                                                                    ),
                                                                    TextSpan(
                                                                      text: staff
                                                                          .staffEmployeeId,
                                                                      style: GoogleFonts
                                                                          .poppins(
                                                                        fontSize:
                                                                            12,
                                                                        color:
                                                                            blue008E,
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                              sizedBoxWT3,
                                                              Text_Widget(
                                                                text: staff
                                                                    .staffPhoneNumber,
                                                                fontSize: 10,
                                                                fontweight:
                                                                    FontWeight
                                                                        .w400,
                                                                color: grey5454,
                                                              ),
                                                              sizedBoxWT3,
                                                              Text_Widget(
                                                                text: staff
                                                                    .staffRegion,
                                                                fontSize: 10,
                                                                fontweight:
                                                                    FontWeight
                                                                        .w400,
                                                                color: grey5454,
                                                              ),
                                                              sizedBoxWT3,
                                                              Text_Widget(
                                                                text:
                                                                    "EID ${staff.staffEmiratesId}",
                                                                fontSize: 10,
                                                                fontweight:
                                                                    FontWeight
                                                                        .w400,
                                                                color: grey5454,
                                                              ),
                                                              sizedBoxWT3,
                                                              sizedBoxWT3,
                                                              staff.vacationCustomer ==
                                                                          "On Vacation" &&
                                                                      staff.activeCustomer ==
                                                                          "No"
                                                                  ? Text_Widget(
                                                                      text:
                                                                          "Vacation starts from  ${staff.vacationFrom}",
                                                                      fontSize:
                                                                          10,
                                                                      fontweight:
                                                                          FontWeight
                                                                              .w400,
                                                                      color:
                                                                          grey5454,
                                                                    )
                                                                  : SizedBox(),
                                                              sizedBoxWT3,
                                                              staff.vacationCustomer ==
                                                                          "On Vacation" &&
                                                                      staff.activeCustomer ==
                                                                          "No"
                                                                  ? Text_Widget(
                                                                      text:
                                                                          "Vacation end on ${staff.vacationTo}",
                                                                      fontSize:
                                                                          10,
                                                                      fontweight:
                                                                          FontWeight
                                                                              .w400,
                                                                      color:
                                                                          grey5454,
                                                                    )
                                                                  : SizedBox(),
                                                            ],
                                                          ),
                                                        ),
                                                        sizedBoxHT20,
                                                        if (staffValue.hasAdminPermission('staffs', 'mark_vacation'))
                                                          InkWell(
                                                            onTap: () async {
                                                              final provider =
                                                                  Provider.of<
                                                                          AdminProvider>(
                                                                      context,
                                                                      listen:
                                                                          false);
                                                              await provider
                                                                  .fetchStaffVacationDetails(
                                                                      staff
                                                                          .staffId);

                                                              final isOnVacation =
                                                                  provider.vacationStatus ==
                                                                      'On Vacation';
                                                              showVacationDialog(
                                                                  context,
                                                                  staff.staffId,
                                                                  isOnVacation);
                                                            },
                                                            child: Container(
                                                              height: 36,
                                                              padding:
                                                                  const EdgeInsets
                                                                      .symmetric(
                                                                      horizontal:
                                                                          16),
                                                              decoration:
                                                                  BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            26),
                                                                color: blue8ED0,
                                                              ),
                                                              child: Center(
                                                                child:
                                                                    Text_Widget(
                                                                  text: staff.vacationCustomer ==
                                                                          "On Vacation"
                                                                      ? "On vacation"
                                                                      : "Mark Vacation",
                                                                  fontSize: 12,
                                                                  fontweight:
                                                                      FontWeight
                                                                          .w500,
                                                                  color: Colors
                                                                      .white,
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
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Container(
                                                padding: const EdgeInsets.only(
                                                    top: 1,
                                                    left: 6,
                                                    right: 6,
                                                    bottom: 1),
                                                decoration: const BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.only(
                                                    topRight:
                                                        Radius.circular(26),
                                                    bottomRight:
                                                        Radius.circular(26),
                                                  ),
                                                  color: blueDBF3,
                                                ),
                                                child: Row(
                                                  children: [
                                                    const Text_Widget(
                                                      text: "In charge Route",
                                                      fontSize: 10,
                                                      fontweight:
                                                          FontWeight.w400,
                                                      color: blue2C3F,
                                                    ),
                                                    sizedBoxWT5,
                                                    SizedBox(
                                                      height: 30,
                                                      child: Consumer<
                                                              AdminProvider>(
                                                          builder: (context2,
                                                              adminProvider,
                                                              child) {
                                                        return Consumer<
                                                                AdminProvider>(
                                                            builder: (context1,
                                                                routeProvider,
                                                                child) {
                                                          List<RouteDetails>
                                                              filteredRoutes =
                                                              routeProvider
                                                                  .routeDetailsList
                                                                  .where((route) => staff
                                                                      .staffRouteId
                                                                      .contains(
                                                                          route
                                                                              .routeId))
                                                                  .toList();
                                                          return SingleChildScrollView(
                                                            scrollDirection:
                                                                Axis.horizontal,
                                                            child: Row(
                                                              children:
                                                                  filteredRoutes
                                                                      .map(
                                                                          (route) {
                                                                return Padding(
                                                                  padding:
                                                                      const EdgeInsets
                                                                          .only(
                                                                          left:
                                                                              5),
                                                                  child:
                                                                      Container(
                                                                    padding: const EdgeInsets
                                                                        .symmetric(
                                                                        horizontal:
                                                                            10,
                                                                        vertical:
                                                                            4),
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      color:
                                                                          whiteFFFF,
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              18),
                                                                    ),
                                                                    child:
                                                                        Center(
                                                                      child:
                                                                          Text_Widget(
                                                                        text: route
                                                                            .routeNo,
                                                                        fontSize:
                                                                            12,
                                                                        fontweight:
                                                                            FontWeight.w400,
                                                                        color: Colors
                                                                            .black,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                );
                                                              }).toList(),
                                                            ),
                                                          );
                                                        });
                                                      }),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Expanded(
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.end,
                                                  children: [
                                                    if (staff.isDeactivated)
                                                      Container(
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                                horizontal: 10,
                                                                vertical: 5),
                                                        decoration:
                                                            BoxDecoration(
                                                          color: Colors
                                                              .red, // Red Background
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(20),
                                                        ),
                                                        child: Text(
                                                          'Deactivated Customer',
                                                          style: TextStyle(
                                                            color: Colors
                                                                .white, // White Text
                                                            fontWeight:
                                                                FontWeight.bold,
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
                                ));
                          },
                        );
                      });
                },
              ),
            ),
            Consumer<AdminProvider>(
              builder: (context, va, _) {
                if (va.staffDocCount <= 0) {
                  return SizedBox();
                }
                int totalPages = (va.staffDocCount / va.staffPageSize).ceil();
                if (totalPages < 1) totalPages = 1;
                int startPage =
                    (va.staffCurrentPageIndex - 4).clamp(1, totalPages);
                int endPage = (startPage + 9).clamp(startPage, totalPages);

                return Container(
                  width: width,
                  height: 60,
                  padding: EdgeInsets.only(left: width / 185),
                  decoration: BoxDecoration(
                    color: clFFFFFF,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        offset: const Offset(0, -4),
                        blurRadius: 10,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(width: width / 10),
                      Row(
                        children: [
                          SizedBox(
                            height: width / 50,
                            width: width / 50,
                            child: ElevatedButton(
                              onPressed: va.isStaffLoading ||
                                      va.staffCurrentPageIndex <= 0
                                  ? null
                                  : () => va.fetchStaffAtPage(
                                      va.staffCurrentPageIndex - 1),
                              style: ElevatedButton.styleFrom(
                                  padding: EdgeInsets.zero),
                              child: Icon(
                                Icons.arrow_back_ios_new_rounded,
                                color: cl000000,
                                size: width / 142.51,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          if (va.isStaffLoading)
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 20),
                              child: SizedBox(
                                width: 25,
                                height: 25,
                                child: CircularProgressIndicator(),
                              ),
                            )
                          else
                            Row(
                              children: [
                                for (int i = startPage; i <= endPage; i++)
                                  InkWell(
                                    onTap: () => va.fetchStaffAtPage(i - 1),
                                    child: Container(
                                      margin: EdgeInsets.symmetric(
                                          horizontal: width / 350),
                                      padding: EdgeInsets.all(width / 220),
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          strokeAlign: 0.5,
                                          color:
                                              va.staffCurrentPageIndex + 1 == i
                                                  ? grey5454
                                                  : Colors.transparent,
                                          width: 0.5,
                                        ),
                                        borderRadius:
                                            BorderRadius.circular(5.0),
                                      ),
                                      child: Text(
                                        '$i',
                                        style: TextStyle(
                                          color:
                                              va.staffCurrentPageIndex + 1 == i
                                                  ? cl000000
                                                  : grey5454,
                                          fontSize: width / 125,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          const SizedBox(width: 10),
                          SizedBox(
                            height: width / 50,
                            width: width / 50,
                            child: ElevatedButton(
                              onPressed: va.isStaffLoading ||
                                      (va.staffCurrentPageIndex + 1) >=
                                          totalPages
                                  ? null
                                  : () => va.fetchStaffAtPage(
                                      va.staffCurrentPageIndex + 1),
                              style: ElevatedButton.styleFrom(
                                  padding: EdgeInsets.zero),
                              child: Icon(
                                Icons.arrow_forward_ios_rounded,
                                color: cl000000,
                                size: width / 142.51,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(width: width / 10),
                    ],
                  ),
                );
              },
            )
            // adminValue.isLoadingRoutes?SizedBox():staffPaginationRow(context, adminValue,),

            // getContentForEmployee(context)
          ],
        ),
      );
    });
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

Widget buildStaffDesignationDropdown() {
  return Consumer<AdminProvider>(
    builder: (context, provider, _) {
      final roleTitles = provider.jobRoles
          .where((r) => r.trim().isNotEmpty && r != 'All')
          .toList();
      final items = <String>['All', ...roleTitles];

      final selected = items.contains(provider.selectedStaffRole)
          ? provider.selectedStaffRole
          : 'All';

      return SizedBox(
        width: 320,
        height: 44,
        child: CustomDropdownWidget(
          key: ValueKey(
            'staff_designation_${items.length}_${provider.selectedStaffRole}',
          ),
          title: '',
          showTitle: false,
          label: 'Select designation',
          height: 44,
          borderColor: grey9B9B,
          borderRadius: 30,
          textColor: grey5454,
          fontSize: 12,
          fontWeight: wt400,
          selectedValue: selected,
          items: items,
          showShadow: true,
          onChanged: (String? val) {
            if (val == null || val.isEmpty) return;
            provider.fetchInitialStaffReport(
              staffRoleQuery: val,
              queryText: provider.searchStaffController.text,
              regionQuery: provider.selectedRegionId,
              routeNumber: provider.selectedRouteNoForReport,
              statusQuery: provider.selectedStatuss,
            );
          },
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
      final selectedRegion = provider.selectedRegionName;

      // Filter out the item that is exactly "Region"
      final regions = provider.regionListForRepost.isNotEmpty
          ? [
              'All',
              ...provider.regionListForRepost
                  .where((r) => r != 'All' && r != 'Region')
            ]
          : ['All']; // Ensure 'All' is always present

      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: const BoxDecoration(color: whiteFFFF),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: regions.map((regionName) {
              final isSelected = selectedRegion == regionName;

              // Display label
              final label = isSelected && regionName != 'All'
                  // ? '$regionName (${provider.getRegionCount(regionName)})'
                  ? '$regionName '
                  : regionName == 'All'
                      // ? 'All (${provider.getCurrentFilteredStaffCounts()})'
                      ? 'All'
                      : regionName;

              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: _buildFilterChip(
                  label: label,
                  isSelected: isSelected,
                  onTap: () {
                    provider.setSelectedRegion(regionName);
                    provider.onFilterChanged(
                      newRegionId: regionName == 'All' ? 'All' : regionName,
                    );
                  },
                ),
              );
            }).toList(),
          ),
        ),
      );
    },
  );
}
