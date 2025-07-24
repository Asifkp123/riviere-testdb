import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/models/adminModels.dart';
import 'package:riviere/Modules/Admin(web)/views/manageNotificationScreen/createNotificationScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/manageNotificationScreen/regionTab.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../widgets/alertBox/confirmDeleteBox.dart';
import 'editNotificationScreen.dart';

class ManageNotificationsScreen extends StatelessWidget {
  ManageNotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForAdmin>(context);
    return Consumer<AdminProvider>(builder: (context, dataBase, child) {
      return Consumer<AdminProvider>(builder: (context1, admin, child) {
        return Container(
          height: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
                        offset:
                            const Offset(0, 4), // changes position of shadow
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Text_Widget(
                        text: "Manage Notifications",
                        fontSize: 22,
                        fontweight: wt500,
                      ),
                      Spacer(),

                      // AutoComplete.......

                      Autocomplete<NotificationClass>(
                        optionsBuilder: (TextEditingValue textEditingValue) {
                          if (textEditingValue.text.isEmpty) {
                            return const Iterable<NotificationClass>.empty();
                          }

                          return admin.notificationList
                              .where((NotificationClass option) {
                            return option.notificationTitle
                                .toLowerCase()
                                .contains(textEditingValue.text.toLowerCase());
                          });
                        },
                        displayStringForOption: (NotificationClass option) =>
                            option.notificationTitle,
                        fieldViewBuilder: (context, fieldController, focusNode,
                            onFieldSubmitted) {
                          return Container(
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
                          );
                        },
                        onSelected: (NotificationClass item) {
                          print('Item selected: ${item.notificationTitle}');
                          // Update controllers with selected item data
                          admin.notificationTitleController.text =
                              item.notificationTitle;
                          admin.notificationDescriptionController.text =
                              item.notificationDescription;

                          // Direct navigation without using callNext
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => Editnotificationscreen(
                                notificationId: item.notificationId,
                                notificationRegionName:
                                    item.notificationRegionName,
                                notificationRoutesName:
                                    item.notificationRouteName,
                                notificationJobRole: item.notificationJobRole,
                                notificationTitle: item.notificationTitle,
                                notificationDescription:
                                    item.notificationDescription,
                                notificationDatetime:
                                    item.notificationAddedTime,
                              ),
                            ),
                          );
                        },
                        optionsViewBuilder: (context, onSelected, options) {
                          return Align(
                            alignment: Alignment.topLeft,
                            child: Material(
                              elevation: 4.0,
                              child: ConstrainedBox(
                                constraints:
                                    const BoxConstraints(maxHeight: 200),
                                child: Container(
                                  width: 300,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    color: Colors.white,
                                  ),
                                  child: ListView.builder(
                                    padding: EdgeInsets.zero,
                                    shrinkWrap: true,
                                    itemCount: options.length,
                                    itemBuilder:
                                        (BuildContext context, int index) {
                                      final List<NotificationClass>
                                          optionsList = options.toList();
                                      return InkWell(
                                        onTap: () {
                                          print(
                                              'Item clicked: ${optionsList[index].notificationTitle}');

                                          // Set controllers and navigation in a single place
                                          admin.notificationTitleController
                                                  .text =
                                              optionsList[index]
                                                  .notificationTitle;
                                          admin
                                              .notificationDescriptionController
                                              .text = optionsList[
                                                  index]
                                              .notificationDescription;

                                          Navigator.of(context).push(
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  Editnotificationscreen(
                                                notificationId:
                                                    optionsList[index]
                                                        .notificationId,
                                                notificationRegionName:
                                                    optionsList[index]
                                                        .notificationRegionName,
                                                notificationRoutesName:
                                                    optionsList[index]
                                                        .notificationRouteName,
                                                notificationJobRole:
                                                    optionsList[index]
                                                        .notificationJobRole,
                                                notificationTitle:
                                                    optionsList[index]
                                                        .notificationTitle,
                                                notificationDescription:
                                                    optionsList[index]
                                                        .notificationDescription,
                                                notificationDatetime:
                                                    optionsList[index]
                                                        .notificationAddedTime,
                                              ),
                                            ),
                                          );
                                        },
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 8.0, horizontal: 16.0),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Text(
                                                optionsList[index]
                                                    .notificationTitle,
                                                style: const TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 14,
                                                ),
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                              const SizedBox(height: 4),
                                              Text(
                                                optionsList[index]
                                                    .notificationDescription,
                                                style: const TextStyle(
                                                  fontSize: 12,
                                                  color: Colors.grey,
                                                ),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),

                      sizedBoxWT15,
                      PrimaryButton_Widget(
                        width: 240,
                        text: 'Create Notification',
                        fontSize: 19,
                        fontweight: wt500,
                        onPressed: () {
                          admin.clearNotificationFields();
                          callNext(CreateNotificationScreen(), context);
                        },
                        height: 50,
                      )
                    ],
                  ),
                ),

                // jobRole Tab.............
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
                                      provider.setSelectedEmployee("All");
                                      value2.clearRegionSelectionNotification();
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
                                        color:
                                            provider.selectedEmployee == null ||
                                                    provider.selectedEmployee ==
                                                        "All"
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
                                                      BorderRadius.circular(
                                                          15)),
                                              padding: EdgeInsets.symmetric(
                                                  vertical: 3, horizontal: 8),
                                              child: Center(
                                                child: Text(
                                                  value2.notificationList.length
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

                                ...value1.jobRollModelList.map((jobRole) {
                                  // Get count for this job role
                                  int roleCount = value2
                                      .getCountForJobroleNotificationFilter(
                                          value2.selectedNotificationRegion
                                                  .isEmpty
                                              ? 'All'
                                              : value2
                                                  .selectedNotificationRegion,
                                          jobRole.jobRollTitle);

                                  return Padding(
                                    padding: const EdgeInsets.only(right: 8),
                                    child: GestureDetector(
                                      onTap: () {
                                        value2
                                            .clearRegionSelectionNotification();
                                        provider.setSelectedEmployee(
                                            jobRole.jobRollTitle);
                                      },
                                      child: Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 15, vertical: 8),
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(30),
                                          border: Border.all(
                                              color:
                                                  provider.selectedEmployee ==
                                                          jobRole.jobRollTitle
                                                      ? blue3F9D
                                                      : Colors.grey,
                                              width: 1),
                                          color: provider.selectedEmployee ==
                                                  jobRole.jobRollTitle
                                              ? blue3F9D
                                              : Colors.white,
                                        ),
                                        child: Center(
                                          child: Row(
                                            children: [
                                              Text(
                                                jobRole.jobRollTitle,
                                                style: TextStyle(
                                                  color: provider
                                                              .selectedEmployee ==
                                                          jobRole.jobRollTitle
                                                      ? Colors.white
                                                      : Colors.black,
                                                ),
                                              ),
                                              // Show count when selected
                                              if (provider.selectedEmployee ==
                                                  jobRole.jobRollTitle)
                                                Container(
                                                  margin:
                                                      EdgeInsets.only(left: 10),
                                                  decoration: BoxDecoration(
                                                      color: Colors.white24,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              15)),
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: 3,
                                                      horizontal: 8),
                                                  child: Center(
                                                    child: Text(
                                                      roleCount.toString(),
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
                sizedBoxHT10,
                // the region tab.............
                Padding(
                  padding: const EdgeInsets.only(left: 4),
                  child: getContentForEmployee(context),
                ),

                SizedBox(height: 16),

                admin.filteredStaffListForNotification.isNotEmpty
                    ? MasonryGridView.count(
                        shrinkWrap: true,
                        crossAxisCount: 2,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                        itemCount:
                            admin.filteredStaffListForNotification.length,
                        itemBuilder: (context, index) {
                          print(  admin.filteredStaffListForNotification.length.toString()+"ddsdssdds");
                          var data =
                              admin.filteredStaffListForNotification[index];
                          return Container(
                            padding: EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  spreadRadius: 2,
                                  blurRadius: 5,
                                  offset: Offset(0, 1),
                                ),
                              ],
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment
                                  .spaceBetween, // Align items properly
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                        text: data.notificationTitle,
                                        fontSize: 14,
                                        fontweight: wt700,
                                      ),
                                      Text_Widget(
                                        text: data.notificationDescription,
                                        fontSize: 14,
                                        fontweight: wt500,
                                      ),
                                      Text_Widget(
                                        text: data.notificationAddedTime,
                                        fontSize: 12,
                                        fontweight: wt400,
                                      ),
                                    ],
                                  ),
                                ),
                                Column(
                                  children: [
                                    Row(
                                      children: [
                                        InkWell(
                                          onTap: () {
                                            admin.notificationTitleController
                                                .text = data.notificationTitle;
                                            admin.notificationDescriptionController
                                                    .text =
                                                data.notificationDescription;
                                            admin.setNotificationPageRegion(data
                                                .notificationRegionName
                                                .join(","));
                                            admin.setNotificationPageRoutes(data
                                                .notificationRouteName
                                                .join(","));

                                            callNext(
                                              Editnotificationscreen(
                                                notificationId:
                                                    data.notificationId,
                                                notificationRegionName: admin
                                                    .notificationRegion
                                                    .split(","),
                                                notificationRoutesName: admin
                                                    .notificationRoutes
                                                    .split(","),
                                                notificationJobRole:
                                                    data.notificationJobRole,
                                                notificationTitle:
                                                    data.notificationTitle,
                                                notificationDescription: data
                                                    .notificationDescription,
                                                notificationDatetime:
                                                    data.notificationAddedTime,
                                              ),
                                              context,
                                            );
                                          },
                                          child: Container(
                                            padding: EdgeInsets.all(6),
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  BorderRadius.circular(30),
                                              border: Border.all(
                                                  color: Color(0xFF2C3F9D)),
                                            ),
                                            child: Image.asset(
                                              "assets/editIcons.png",
                                              scale: 6,
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 10),
                                        InkWell(
                                          onTap: () {
                                            showDeleteConfirmationDialoggg(
                                              context,
                                              sub:
                                                  "Are you sure you want to delete the notification?",
                                              cancelText: "Cancel",
                                              okText: "Delete",
                                              onOkPressed: () {
                                                admin.notificationList
                                                    .removeWhere((item) =>
                                                        item.notificationId ==
                                                        data.notificationId);
                                                admin.deletedNotifications(
                                                    data.notificationId,
                                                    context);
                                                back(context);
                                              },
                                            );
                                          },
                                          child: Container(
                                            padding: EdgeInsets.all(6),
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              border:
                                                  Border.all(color: red04700),
                                            ),
                                            child: Icon(
                                              Icons.delete_outline_outlined,
                                              color: Colors.red,
                                              size: 15,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                )
                              ],
                            ),
                          );
                        },
                      )
                    : Text(
                        "No notifications",
                        style: TextStyle(color: Colors.black, fontSize: 23),
                      )
              ],
            ),
          ),
        );
      });
    });
  }
}

Widget getTabs(BuildContext context, String category) {
  switch (category) {
    case 'All':
      return RegionTabAllEmployeesForNotifcation();
    case 'Salesman':
      return RegionTabAllEmployeesForNotifcation();
    case 'Driver':
      return RegionTabAllEmployeesForNotifcation();

    case 'Store Operator':
      return RegionTabAllEmployeesForNotifcation();

    case 'Cashier':
      return RegionTabAllEmployeesForNotifcation();

    case 'Head Cashier':
      return RegionTabAllEmployeesForNotifcation();

    case 'Finance Manager':
      return RegionTabAllEmployeesForNotifcation();

    case 'Sales Manager':
      return RegionTabAllEmployeesForNotifcation();

    case 'Customer Care Manager':
      return RegionTabAllEmployeesForNotifcation();

    case 'Store Manager':
      return RegionTabAllEmployeesForNotifcation();

    case 'Customer Care Agent':
      return RegionTabAllEmployeesForNotifcation();

    case 'Branch Manager':
      return RegionTabAllEmployeesForNotifcation();

    case 'Sales Executive':
      return RegionTabAllEmployeesForNotifcation();

    case 'General Manager':
      return RegionTabAllEmployeesForNotifcation();
    case 'Service Technician':
      return RegionTabAllEmployeesForNotifcation();
    default:
      return const Center(child: Text("No notification Available"));
  }
}

Widget getContentForSelectedCategory(BuildContext context, String category) {
  switch (category) {
    case "All":
      return RegionTabAllEmployeesForNotifcation();
    case "Abu Dhabi":
      return RegionTabAllEmployeesForNotifcation();
    case "Dubai":
      return RegionTabAllEmployeesForNotifcation();
    case "Sharjah":
      return RegionTabAllEmployeesForNotifcation();
    case "Ajman":
      return RegionTabAllEmployeesForNotifcation();
    case "Al Ain":
      return RegionTabAllEmployeesForNotifcation();
    default:
      return const Center(child: Text("No notification Available"));
  }
}

Widget getContentForEmployee(
  BuildContext context,
) {
  final provider = Provider.of<DashboardScreenProviderForAdmin>(context);
  switch (provider.selectedEmployee) {
    case 'All':
      return getContentForSelectedCategory(context, provider.selectedAllRegion);

    case 'Sales Executive':
      return getContentForSelectedCategory(
          context, provider.selectedSalesExecutive);

    case 'Salesman':
      return getContentForSelectedCategory(context, provider.selectedSalesman);

    case 'Driver':
      return getContentForSelectedCategory(context, provider.selectedDriver);

    case 'Store Operator':
      return getContentForSelectedCategory(
          context, provider.selectedStoreOperator);

    case 'Customer Care Agent':
      return getContentForSelectedCategory(context, provider.selectedCCAgent);

    case 'Cashier':
      return getContentForSelectedCategory(context, provider.selectedCashier);

    case 'Head Cashier':
      return getContentForSelectedCategory(
          context, provider.selectedHeadCashier);

    case 'Finance Manager':
      return getContentForSelectedCategory(
          context, provider.selectedFinanceManager);

    case 'Service Technician':
      return getContentForSelectedCategory(
          context, provider.selectedServiceTechnician);

    case 'Sales Manager':
      return getContentForSelectedCategory(
          context, provider.selectedSalesManager);

    case 'Customer Care Manager':
      return getContentForSelectedCategory(context, provider.selectedCCManager);

    case 'Store Manager':
      return getContentForSelectedCategory(
          context, provider.selectedStoreManager);

    case 'Branch Manager':
      return getContentForSelectedCategory(
          context, provider.selectedBranchManager);
    case 'General Manager':
      return getContentForSelectedCategory(
          context, provider.selectedBranchManager);

    default:
      return const SizedBox();
  }
}
