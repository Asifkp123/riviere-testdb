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
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../models/adminModels.dart';
import 'AddStaffScreen.dart';
import 'StaffDetailsScreen.dart';

class StaffListPage extends StatelessWidget {
  StaffListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForAdmin>(context);
    final adminValue = Provider.of<AdminProvider>(context);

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
        child: SingleChildScrollView(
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

              // JobRole Tab Bar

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

                              // Firebase Job Roles List

                              // ...value1.jobRollModelList.map((jobRole) {
                              //   return Padding(
                              //     padding: const EdgeInsets.only(right: 8),
                              //     child: GestureDetector(
                              //       onTap: () {
                              //         value2.clearRegionSelection();
                              //         provider.setSelectedEmployee(
                              //             jobRole.jobRollTitle);
                              //       },
                              //       child: Container(
                              //         padding: EdgeInsets.symmetric(
                              //             horizontal: 15, vertical: 8),
                              //         decoration: BoxDecoration(
                              //           borderRadius: BorderRadius.circular(30),
                              //           border: Border.all(
                              //               color: provider.selectedEmployee ==
                              //                       jobRole.jobRollTitle
                              //                   ? blue3F9D
                              //                   : Colors.grey,
                              //               width: 1),
                              //           color: provider.selectedEmployee ==
                              //                   jobRole.jobRollTitle
                              //               ? blue3F9D
                              //               : Colors.white,
                              //         ),
                              //         child: Center(
                              //           child: Text(
                              //             jobRole.jobRollTitle,
                              //             style: TextStyle(
                              //               color: provider.selectedEmployee ==
                              //                       jobRole.jobRollTitle
                              //                   ? Colors.white
                              //                   : Colors.black,
                              //             ),
                              //           ),
                              //         ),
                              //       ),
                              //     ),
                              //   );
                              // }).toList(),
                              ...value1.jobRollModelList
                                  .where((jobRole) => jobRole.jobRollTitle.toLowerCase() != "all")
                                  .map((jobRole) {
                                return Padding(
                                  padding: const EdgeInsets.only(right: 8),
                                  child: GestureDetector(
                                    onTap: () {
                                      value2.clearRegionSelection();
                                      provider.setSelectedEmployee(jobRole.jobRollTitle);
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
              Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  height: 80,
                  padding: const EdgeInsets.all(16),
                  child: Consumer<AdminProvider>(
                    builder: (context, value, child) {
                      final selectedRegion = value.selectedRegions;
                      var width = MediaQuery.of(context).size.width;

                      return Row(
                        children: [
                          /// ✅ Manually added "All" button
                          Padding(
                            padding: EdgeInsets.only(right: width / 80),
                            child: InkWell(
                              onTap: () async {
                                value.setSelectedLocRegions("All", context);
                                await value.fetchAdminRoutes();
                              },
                              child: Container(
                                height: 41,
                                padding: EdgeInsets.symmetric(horizontal: width / 80),
                                decoration: BoxDecoration(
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
                                  border: Border.all(
                                    color: selectedRegion == "All" ? blue3F9D : grey9B9B,
                                    width: 1,
                                  ),
                                  color: selectedRegion == "All" ? blue3F9D : whiteFFFF,
                                ),
                                child: Center(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Text(
                                        "All",
                                        style: GoogleFonts.poppins(
                                          textStyle: TextStyle(
                                            fontSize: 15,
                                            color: selectedRegion == "All" ? whiteFFFF : grey5454,
                                            fontWeight: wt400,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Visibility(visible: selectedRegion == "All",
                                        child: Container(
                                          width: width / 41.23,
                                          height: 22,
                                          padding: const EdgeInsets.symmetric(horizontal: 2),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(18),
                                            color: const Color(0x26FFFFFF),
                                          ),
                                          child: Center(
                                            child: Text(
                                              '${value.staffDocCount}',
                                              style: GoogleFonts.poppins(
                                                textStyle: TextStyle(
                                                  color: whiteFFFF,
                                                  fontSize: 15,
                                                  fontWeight: wt400,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),

                          /// ✅ List of dynamic region buttons
                          ListView.builder(
                            shrinkWrap: true,
                            scrollDirection: Axis.horizontal,
                            itemCount: value.allRegionsList.length,
                            itemBuilder: (context, index) {
                              final item = value.allRegionsList[index];
                              final bool isSelected = selectedRegion == item.regionName;

                              return Padding(
                                padding: EdgeInsets.only(right: width / 80),
                                child: InkWell(
                                  onTap: () async {
                                    value.clearRoutePagination();
                                    value.setSelectedLocRegions(item.regionName, context);
                                    await value.fetchStaffDetails( regionId: item.regionID);
                                  },
                                  child: Container(
                                    height: 41,
                                    padding: EdgeInsets.symmetric(horizontal: width / 80),
                                    decoration: BoxDecoration(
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
                                      border: Border.all(
                                        color: isSelected ? blue3F9D : grey9B9B,
                                        width: 1,
                                      ),
                                      color: isSelected ? blue3F9D : whiteFFFF,
                                    ),
                                    child: Center(
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        children: [
                                          Text(
                                            item.regionName,
                                            style: GoogleFonts.poppins(
                                              textStyle: TextStyle(
                                                fontSize: 15,
                                                color: isSelected ? whiteFFFF : grey5454,
                                                fontWeight: wt400,
                                              ),
                                            ),
                                          ),
                                          if (isSelected) ...[
                                            const SizedBox(width: 8),
                                            Container(
                                              width: width / 41.23,
                                              height: 22,
                                              padding: const EdgeInsets.symmetric(horizontal: 2),
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(18),
                                                color: const Color(0x26FFFFFF),
                                              ),
                                              child: Center(
                                                child: Text(
                                                  '${item.routesCount}',
                                                  style: GoogleFonts.poppins(
                                                    textStyle: TextStyle(
                                                      color: whiteFFFF,
                                                      fontSize: 15,
                                                      fontWeight: wt400,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ]
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),

              SizedBox(height: 16),
              getContentForEmployee(context)
            ],
          ),
        ),
      );
    });
  }

  // job role selection.............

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
