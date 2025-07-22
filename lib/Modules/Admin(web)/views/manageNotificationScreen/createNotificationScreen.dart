import 'package:flutter/material.dart';
import 'package:multi_select_flutter/chip_display/multi_select_chip_display.dart';
import 'package:multi_select_flutter/dialog/multi_select_dialog_field.dart';
import 'package:multi_select_flutter/util/multi_select_item.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';

import '../../controllers/admin_controllers.dart';

class CreateNotificationScreen extends StatelessWidget {
  const CreateNotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(builder: (context1, adminValue, child) {
      return Scaffold(
        backgroundColor: whiteFFFF,
        body: Center(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: whiteFFFF,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  spreadRadius: 2,
                  blurRadius: 5,
                  offset: Offset(0, 1),
                ),
              ],
            ),
            width: 800,
            padding: EdgeInsets.all(16),
            child: IntrinsicHeight(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top Bar
                  Appbar_Widget(
                    title: 'Create Notification',
                    fontSize: 16,
                    fontWeight: wt600,
                  ),
                  sizedBoxHT10,

                  // Main Content Area
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 3),
                          child: Column(
                            // mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildJobRoleDropdown(),
                           if (adminValue.selectedJobRoleNotification !=
                              'Customer Care') ...[
                              sizedBoxHT20,
                             _buildJobRegionDropdown(), // Job Region
                              sizedBoxHT20,
                              _buildJobRoutesDropdown(), // Job Route
                            ],
            ],
                          ),
                        ),
                      ),
                      sizedBoxWT10,
                      // Right Side - Title & Description
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          // mainAxisSize: MainAxisSize.min,
                          children: [
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 12),
                              child: Text(
                                "Title",
                                style: TextStyle(
                                    fontSize: 13, color: Colors.grey[600]),
                              ),
                            ),
                            sizedBoxHT5,
                            buildTextField('Offer', null, 32, null,
                                adminValue.notificationTitleController),
                            sizedBoxHT20,
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 12),
                              child: Text(
                                "Description",
                                style: TextStyle(
                                    fontSize: 13, color: Colors.grey[600]),
                              ),
                            ),
                            sizedBoxHT5,
                            buildTextField('Demo description', null, 120, 3,
                                adminValue.notificationDescriptionController),
                            SizedBox(height: 16),
                          ],
                        ),
                      ),
                    ],
                  ),

                  sizedBoxHT20,
                  // Save Button at Bottom
                  SizedBox(
                    width: double.infinity,
                    child: PrimaryButton_Widget(
                      text: 'Add',
                      onPressed: () {
                        adminValue.notifyListeners();
                        bool isCustomerCare = adminValue.selectedJobRoleNotification == 'Customer Care';
                        if (adminValue.selectedJobRoleNotification.isEmpty ||
                            (!isCustomerCare &&
                                (adminValue.selectedNotificationRoutes.isEmpty ||
                                    adminValue.selectedNotificationRegions.isEmpty)) ||
                            adminValue.notificationTitleController.text.trim().isEmpty ||
                            adminValue.notificationDescriptionController.text.trim().isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("Please fill all fields"),
                              backgroundColor: Colors.red,
                            ),
                          );
                        } else {
                          adminValue.addNotification(context);
                          adminValue.clearNotificationFields();
                          back(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("Notification added successfully!"),
                              backgroundColor: Colors.green,
                            ),
                          );
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }

  // JobRole...........
  Widget _buildJobRoleDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: 'Notification to',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ),
        sizedBoxHT5,
        Container(
          height: 50,
          margin: EdgeInsets.symmetric(horizontal: 4),
          padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(10),
          ),
          child: Consumer<AdminProvider>(
            builder: (context1, value, child) {
              return Consumer<AdminProvider>(
                builder: (context, categoryProvider, child) {
                  return DropdownButtonHideUnderline(
                    child: SizedBox(
                      width: double.infinity,
                      child: DropdownButton<String>(
                        value: categoryProvider
                                .selectedJobRoleNotification.isNotEmpty
                            ? categoryProvider.selectedJobRoleNotification
                            : null,
                        hint: Text("Select JobRole",
                            style: TextStyle(color: Colors.black)),
                        items: value.jobRollModelList.map((region) {
                          return DropdownMenuItem<String>(
                            value: region.jobRollTitle,
                            child: Text(region.jobRollTitle,
                                style: TextStyle(
                                    fontSize: 16, color: Colors.black)),
                          );
                        }).toList(),
                        onChanged: categoryProvider.jobRoleEditable
                            ? (value) {
                                categoryProvider
                                    .updateJobRoleNotification(value!);
                              }
                            : null,
                        icon: Icon(Icons.keyboard_arrow_down_outlined,
                            color: Colors.black),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  // Region..........
  Widget _buildJobRegionDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: 'Select Regions',
                  style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                ),
              ],
            ),
          ),
        ),
        sizedBoxHT5,
        Consumer<AdminProvider>(
          builder: (context, regionProvider, child) {
            return Container(
              height: 50,
              margin: EdgeInsets.symmetric(horizontal: 4),
              padding: EdgeInsets.symmetric(horizontal: 5, vertical: 3),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(10),
              ),
              child: MultiSelectDialogField(
                items: regionProvider.regionModelList
                    .map((region) => MultiSelectItem<String>(
                        region.regionName, region.regionName))
                    .toList(),
                initialValue: regionProvider.selectedNotificationRegions,
                title: Text("Select Regions"),
                buttonText: Text(
                  regionProvider.selectedNotificationRegions.isNotEmpty
                      ? regionProvider.selectedNotificationRegions.join(", ")
                      : "Select Regions",
                  style: TextStyle(color: Colors.black),
                  overflow: TextOverflow.ellipsis,
                ),
                onConfirm: (values) {
                  regionProvider
                      .updateNotificationRegions(values.cast<String>());
                },
                chipDisplay: MultiSelectChipDisplay.none(),
                buttonIcon:
                    Icon(Icons.keyboard_arrow_down_sharp, color: Colors.black),
                decoration: BoxDecoration(),
                dialogWidth: MediaQuery.of(context).size.width * 0.3,
                dialogHeight: MediaQuery.of(context).size.height * 0.3,
              ),
            );
          },
        ),
      ],
    );
  }

  // Routes..........
  Widget _buildJobRoutesDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: 'Routes',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ),
        sizedBoxHT5,
        Container(
          height: 50,
          margin: EdgeInsets.symmetric(horizontal: 4),
          padding: EdgeInsets.symmetric(horizontal: 5, vertical: 0),
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(10),
          ),
          child: Consumer<AdminProvider>(
            builder: (context, databaseProvider, child) {
              return Consumer<AdminProvider>(
                builder: (context, adminProvider, child) {
                  // Check if any regions are selected
                  if (adminProvider.selectedNotificationRegions.isEmpty) {
                    return Container(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Please select a region",
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 14,
                        ),
                      ),
                    );
                  }

                  // Filter routes based on selected regions
                  List<String> filteredRoutes = databaseProvider
                      .routeDetailsList
                      .where((route) => adminProvider
                          .selectedNotificationRegions
                          .contains(route.region))
                      .map((route) => route.routeNo)
                      .toList();

                  if (filteredRoutes.isEmpty) {
                    return Container(
                      alignment: Alignment.centerLeft,
                      padding: EdgeInsets.all(8.0),
                      child: Text(
                        "No routes available for selected region(s)",
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 14,
                        ),
                      ),
                    );
                  }

                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 3),
                    child: MultiSelectDialogField(
                      items: filteredRoutes
                          .map((routeNo) =>
                              MultiSelectItem<String>(routeNo, routeNo))
                          .toList(),
                      initialValue: adminProvider.selectedNotificationRoutes,
                      title: Text("Select Routes"),
                      buttonText: Text(
                        adminProvider.selectedNotificationRoutes.isNotEmpty
                            ? adminProvider.selectedNotificationRoutes
                                .join(", ")
                            : "Select Routes",
                        style: TextStyle(color: Colors.black),
                        overflow: TextOverflow.ellipsis,
                      ),
                      onConfirm: (values) {
                        adminProvider
                            .updateNotificationRoutes(values.cast<String>());
                      },
                      chipDisplay: MultiSelectChipDisplay.none(),
                      decoration: BoxDecoration(),
                      buttonIcon: Icon(Icons.keyboard_arrow_down_sharp,
                          color: Colors.black),
                      dialogWidth: MediaQuery.of(context).size.width * 0.3,
                      dialogHeight: MediaQuery.of(context).size.height * 0.3,
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}

Widget buildTextField(
  String hint,
  double? width,
  double? height,
  int? maxline,
  TextEditingController controller,
) {
  return Container(
    width: width ?? double.infinity,
    margin: EdgeInsets.symmetric(horizontal: 4),
    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
    decoration: BoxDecoration(
      color: Colors.grey[200],
      borderRadius: BorderRadius.circular(8),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 1),
        SizedBox(
          height: height ?? 30,
          child: TextField(
            controller: controller, // Assign controller here
            maxLines: maxline ?? 1,
            decoration: InputDecoration(
              contentPadding: EdgeInsets.only(left: 0),
              hintText: hint,
              border: OutlineInputBorder(borderSide: BorderSide.none),
            ),
            onChanged: (text) {
              // Handle the text input
              print('Input: $text');
            },
          ),
        )
      ],
    ),
  );
}
