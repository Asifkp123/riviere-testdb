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

class Editnotificationscreen extends StatelessWidget {
  final String notificationId;
  final List<String> notificationRegionName;
  final List<String> notificationRoutesName;
  final List<String> notificationJobRole;
  final String notificationTitle;
  final String notificationDescription;
  final String notificationDatetime;

  Editnotificationscreen({
    super.key,
    required this.notificationId,
    required this.notificationRegionName,
    required this.notificationRoutesName,
    required this.notificationJobRole,
    required this.notificationTitle,
    required this.notificationDescription,
    required this.notificationDatetime,
  });
  @override
  Widget build(BuildContext context) {
    final adminProvider = Provider.of<AdminProvider>(context, listen: false);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      adminProvider.ensureMasterListsLoaded();
      adminProvider.setSelectedNotificationRoutes(notificationRoutesName);
      adminProvider.setSelectedNotificationRegions(notificationRegionName);
      adminProvider.setAllJobRoles(notificationJobRole);
    });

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
                    title: 'Edit Notification',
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
                              _buildJobRoleDropdown(), // Job Role
                              sizedBoxHT20,
                              _buildJobRegionDropdown(), // Job Region
                              sizedBoxHT20,
                              _buildJobRoutesDropdown(), // Job Route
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
                      text: 'Update',
                      onPressed: () {
                        adminValue.notifyListeners();
                        if (adminValue.selectedJobRoleNotification.isEmpty ||
                            adminValue.selectedNotificationRoutes.isEmpty ||
                            adminValue.selectedNotificationRegions.isEmpty ||
                            adminValue.notificationTitleController.text
                                .trim()
                                .isEmpty ||
                            adminValue.notificationDescriptionController.text
                                .trim()
                                .isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("Please fill all fields"),
                              backgroundColor: Colors.red,
                            ),
                          );
                        } else {
                          adminValue.editNotifications(context, notificationId);
                          // adminValue.clearNotificationFields();
                          back(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content:
                                  Center(child: Text("Notification Updated successfully!")),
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
  static Widget _buildJobRoleDropdown() {
    return Consumer<AdminProvider>(
      builder: (context, adminProvider, child) {
        final allJobRoles =
        adminProvider.jobRollModelList.map((e) => e.jobRollTitle).toList();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                'Notification to',
                style: TextStyle(fontSize: 13, color: Colors.grey[600]),
              ),
            ),
            sizedBoxHT5,

            // EXACT SAME UI AS ROUTE DROPDOWN
            GestureDetector(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    // Local copy for selection
                    List<String> tempSelected =
                    List.from(adminProvider.selectedJobRoleNotification);

                    bool isSelectAll =
                        tempSelected.length == allJobRoles.length;

                    return StatefulBuilder(
                      builder: (context, setState) {
                        return AlertDialog(
                          title: Text("Select Job Roles"),
                          content: Container(
                            width: MediaQuery.of(context).size.width * 0.25,
                            height: MediaQuery.of(context).size.height * 0.4,
                            child: Column(
                              children: [
                                // ---------------- SELECT ALL ----------------
                                CheckboxListTile(
                                  controlAffinity:
                                  ListTileControlAffinity.leading,
                                  title: Text("Select All"),
                                  value: isSelectAll,
                                  onChanged: (val) {
                                    setState(() {
                                      if (val == true) {
                                        tempSelected = List.from(allJobRoles);
                                      } else {
                                        tempSelected.clear();
                                      }
                                      isSelectAll =
                                          tempSelected.length == allJobRoles.length;
                                    });
                                  },
                                ),

                                Divider(),

                                // ---------------- JOB ROLE CHECKBOXES ----------------
                                Expanded(
                                  child: ListView(
                                    children: allJobRoles.map((role) {
                                      return CheckboxListTile(
                                        controlAffinity:
                                        ListTileControlAffinity.leading,
                                        title: Text(role),
                                        value: tempSelected.contains(role),
                                        onChanged: (val) {
                                          setState(() {
                                            if (val == true) {
                                              tempSelected.add(role);
                                            } else {
                                              tempSelected.remove(role);
                                            }
                                            isSelectAll = tempSelected.length ==
                                                allJobRoles.length;
                                          });
                                        },
                                      );
                                    }).toList(),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          actions: [
                            TextButton(
                              child: Text("Cancel"),
                              onPressed: () => Navigator.pop(context),
                            ),
                            TextButton(
                              child: Text("OK"),
                              onPressed: () {
                                adminProvider.setAllJobRoles(tempSelected);
                                Navigator.pop(context);
                              },
                            ),
                          ],
                        );
                      },
                    );
                  },
                );
              },

              // ---------- BUTTON UI (SAME AS ROUTE DROPDOWN) ----------
              child: Container(
                height: 50,
                margin: EdgeInsets.symmetric(horizontal: 4),
                padding: EdgeInsets.symmetric(horizontal: 5, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        adminProvider.selectedJobRoleNotification.isEmpty
                            ? "Select Job Roles"
                            : adminProvider.selectedJobRoleNotification.join(", "),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Icon(Icons.keyboard_arrow_down),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }




  // Region..........
  static Widget _buildJobRegionDropdown() {
    return Consumer<AdminProvider>(
      builder: (context, regionProvider, child) {
        final allRegions =
        regionProvider.regionModelList.map((e) => e.regionName).toList();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                'Select Regions',
                style: TextStyle(fontSize: 13, color: Colors.grey[600]),
              ),
            ),
            sizedBoxHT5,

            GestureDetector(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    // Create Temporary Local List for Selection
                    List<String> tempSelected =
                    List.from(regionProvider.selectedNotificationRegions);

                    bool isSelectAll =
                        tempSelected.length == allRegions.length;

                    return StatefulBuilder(
                      builder: (context, setState) {
                        return AlertDialog(
                          title: Text("Select Regions"),
                          content: Container(
                            width: MediaQuery.of(context).size.width * 0.25,
                            height: MediaQuery.of(context).size.height * 0.4,
                            child: Column(
                              children: [
                                // ---------------- SELECT ALL ----------------
                                CheckboxListTile(
                                  controlAffinity: ListTileControlAffinity.leading,
                                  title: Text("Select All"),
                                  value: isSelectAll,
                                  onChanged: (val) {
                                    setState(() {
                                      if (val == true) {
                                        tempSelected = List.from(allRegions);
                                      } else {
                                        tempSelected.clear();
                                      }
                                      isSelectAll = tempSelected.length == allRegions.length;
                                    });
                                  },
                                ),

                                Divider(),

                                // ---------------- REGION CHECKBOXES ----------------
                                Expanded(
                                  child: ListView(
                                    children: allRegions.map((region) {
                                      return CheckboxListTile(
                                        controlAffinity:
                                        ListTileControlAffinity.leading, // checkbox first
                                        title: Text(region),
                                        value: tempSelected.contains(region),
                                        onChanged: (val) {
                                          setState(() {
                                            if (val == true) {
                                              tempSelected.add(region);
                                            } else {
                                              tempSelected.remove(region);
                                            }

                                            // Auto update Select All tick
                                            isSelectAll =
                                                tempSelected.length == allRegions.length;
                                          });
                                        },
                                      );
                                    }).toList(),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          actions: [
                            TextButton(
                              child: Text("Cancel"),
                              onPressed: () => Navigator.pop(context),
                            ),
                            TextButton(
                              child: Text("OK"),
                              onPressed: () {
                                regionProvider.updateNotificationRegions(tempSelected);
                                Navigator.pop(context);
                              },
                            ),
                          ],
                        );
                      },
                    );
                  },
                );
              },

              // ---------- BUTTON UI ----------
              child: Container(
                height: 50,
                margin: EdgeInsets.symmetric(horizontal: 4),
                padding: EdgeInsets.symmetric(horizontal: 5, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        regionProvider.selectedNotificationRegions.isEmpty
                            ? "Select Regions"
                            : regionProvider.selectedNotificationRegions.join(", "),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Icon(Icons.keyboard_arrow_down),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }


  // Routes..........
  static Widget _buildJobRoutesDropdown() {
    return Consumer<AdminProvider>(
      builder: (context, adminProvider, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                'Routes',
                style: TextStyle(fontSize: 13, color: Colors.grey[600]),
              ),
            ),
            sizedBoxHT5,

            Container(
              height: 50,
              margin: EdgeInsets.symmetric(horizontal: 4),
              padding: EdgeInsets.symmetric(horizontal: 5, vertical: 3),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Builder(
                builder: (context) {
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

                  List<String> filteredRoutes = adminProvider.routeDetailsList
                      .where((route) => adminProvider.selectedNotificationRegions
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

                  return GestureDetector(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          List<String> tempSelected =
                          List.from(adminProvider.selectedNotificationRoutes);

                          bool isSelectAll =
                              tempSelected.length == filteredRoutes.length;

                          return StatefulBuilder(
                            builder: (context, setState) {
                              return AlertDialog(
                                title: Text("Select Routes"),
                                content: Container(
                                  width: MediaQuery.of(context).size.width * 0.25,
                                  height:
                                  MediaQuery.of(context).size.height * 0.4,
                                  child: Column(
                                    children: [
                                      // ---------- SELECT ALL ----------
                                      CheckboxListTile(
                                        controlAffinity:
                                        ListTileControlAffinity.leading,
                                        title: Text("Select All"),
                                        value: isSelectAll,
                                        onChanged: (val) {
                                          setState(() {
                                            if (val == true) {
                                              tempSelected =
                                                  List.from(filteredRoutes);
                                            } else {
                                              tempSelected.clear();
                                            }
                                            isSelectAll = tempSelected.length ==
                                                filteredRoutes.length;
                                          });
                                        },
                                      ),

                                      Divider(),

                                      // ---------- INDIVIDUAL ROUTES ----------
                                      Expanded(
                                        child: ListView(
                                          children: filteredRoutes.map((route) {
                                            return CheckboxListTile(
                                              controlAffinity:
                                              ListTileControlAffinity.leading,
                                              title: Text(route),
                                              value:
                                              tempSelected.contains(route),
                                              onChanged: (val) {
                                                setState(() {
                                                  if (val == true) {
                                                    tempSelected.add(route);
                                                  } else {
                                                    tempSelected.remove(route);
                                                  }

                                                  // auto update select all
                                                  isSelectAll =
                                                      tempSelected.length ==
                                                          filteredRoutes.length;
                                                });
                                              },
                                            );
                                          }).toList(),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                actions: [
                                  TextButton(
                                    child: Text("Cancel"),
                                    onPressed: () => Navigator.pop(context),
                                  ),
                                  TextButton(
                                    child: Text("OK"),
                                    onPressed: () {
                                      adminProvider.updateNotificationRoutes(
                                          tempSelected);
                                      Navigator.pop(context);
                                    },
                                  ),
                                ],
                              );
                            },
                          );
                        },
                      );
                    },

                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            adminProvider.selectedNotificationRoutes.isNotEmpty
                                ? adminProvider.selectedNotificationRoutes
                                .join(", ")
                                : "Select Routes",
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(color: Colors.black),
                          ),
                        ),
                        Icon(Icons.keyboard_arrow_down_sharp,
                            color: Colors.black),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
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
