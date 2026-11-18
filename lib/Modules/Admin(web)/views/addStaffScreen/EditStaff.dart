import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/views/addStaffScreen/widgets/TextField.dart';
import 'package:riviere/Modules/Admin(web)/views/addStaffScreen/widgets/admin_permissions_dialog.dart';
import 'package:riviere/Modules/Admin(web)/views/addStaffScreen/widgets/head_cashier_region_selection.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../controllers/admin_controllers.dart';
import '../homeScreen/home_screen.dart';

class StaffEditPage extends StatefulWidget {
  final String staffId;
  final String staffImage;
  final String staffRegion;
  final String staffJobRole;
  final String staffRoute;
  const StaffEditPage({
    super.key,
    required this.staffId,
    required this.staffImage,
    required this.staffRegion,
    required this.staffJobRole,
    required this.staffRoute,
  });

  @override
  State<StaffEditPage> createState() => _StaffEditPageState();
}

class _StaffEditPageState extends State<StaffEditPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final adminProvider =
          Provider.of<AdminProvider>(context, listen: false);
      adminProvider.loadStaffForEditing(widget.staffId);

      // Initialize region only if empty
      if (adminProvider.selectedRegion.isEmpty && widget.staffRegion.isNotEmpty) {
        adminProvider.setStaffRegion(widget.staffRegion);
        adminProvider.updateRegionForAddCustomer(widget.staffRegion);
      }

      final isMultiRegionRole = [
        "head cashier",
        "branch manager",
        "fleet manager",
      ].contains(widget.staffJobRole.toLowerCase());
      if (isMultiRegionRole && widget.staffRegion.isNotEmpty) {
        final regions = widget.staffRegion
            .split(',')
            .map((e) => e.trim())
            .where((e) => e.isNotEmpty)
            .toList();
        if (adminProvider.selectedHeadCashierRegions.isEmpty && regions.isNotEmpty) {
          adminProvider.setHeadCashierRegions(regions);
        }
      }

      // Initialize routes ONLY on first load
      if (adminProvider.selectedRoutes.isEmpty && widget.staffRoute.isNotEmpty) {
        adminProvider.updateRoutes(widget.staffRoute.split(","));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: AppBar(
        backgroundColor: whiteF4F4,
        title: Text_Widget(
          text: "Edit Staff Details",
          fontSize: 22,
          fontweight: wt500,
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Center(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 900),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Consumer<AdminProvider>(
                      builder: (context, staffValue, child) {
                        final isCustomerCare = [
                          "customer care",
                          "customer care manager",
                        ].contains(staffValue.selectedJobRole.toLowerCase()) ||
                        [
                          "customer care",
                          "customer care manager",
                        ].contains(widget.staffJobRole.toLowerCase());

                    return Column(
                      children: [
                        Container(
                          height: 120,
                          width: 120,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            color: Colors.white,
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              // 🔹 Show existing image from Firestore first if available
                              if (staffValue.staffImageUrl != null &&
                                  staffValue.staffImageUrl!.isNotEmpty)
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(30),
                                  child: Image.network(
                                    staffValue.staffImageUrl!.replaceAll('https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/', ''),
                                    width: 120,
                                    height: 120,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Container(
                                        color: Colors.grey[200],
                                        child: const Icon(
                                          Icons.broken_image_outlined,
                                          color: Colors.grey,
                                          size: 32,
                                        ),
                                      );
                                    },
                                  ),
                                )
                              // 🔹 Else if user selected a new image (local file)
                              else if (staffValue.selectedStaffImage != null)
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(30),
                                  child: Image.memory(
                                    staffValue.selectedStaffImage!,
                                    width: 120,
                                    height: 120,
                                    fit: BoxFit.cover,
                                  ),
                                )
                              // 🔹 Else show default icon
                              else
                                const Icon(
                                  size: 55,
                                  Icons.person,
                                  color: greyEAED,
                                ),

                              if (staffValue.isCompressingImage)
                                Container(
                                  width: 120,
                                  height: 120,
                                  decoration: BoxDecoration(
                                    color: Colors.black.withOpacity(0.4),
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                  child: const Center(
                                    child: CircularProgressIndicator(color: Colors.red),
                                  ),
                                ),
                            ],
                          ),

                        ),
                        const SizedBox(height: 15),
                        InkWell(
                          onTap: () async {
                            await staffValue.pickStaffImage(context);
                          },
                          child: Container(
                            width: 130,
                            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                            decoration: BoxDecoration(
                              border: Border.all(color: greyDADA, width: .5),
                              borderRadius: BorderRadius.circular(8),
                              color: Colors.white,
                            ),
                            child: Center(
                              child: Text_Widget(
                                text: 'Upload Photo',
                                fontSize: 14,
                                fontweight: wt500,
                                color: blue3F9D,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(left: 8.0),
                                    child: RichText(
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text: 'Job Role ',
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.grey[600],
                                            ),
                                          ),
                                          TextSpan(
                                            text: '*',
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.red,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 1),
                                  Container(
                                    height: 59,
                                    width: 500,
                                    margin: EdgeInsets.symmetric(horizontal: 4),
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 3, vertical: 8),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    child: Consumer<AdminProvider>(
                                        builder: (context1, value, child) {
                                      return Consumer<AdminProvider>(
                                        builder:
                                            (context, categoryProvider, child) {
                                          return DropdownButtonHideUnderline(
                                            child: DropdownButton<String>(
                                              dropdownColor: Colors.white,
                                              value: value.jobRollModelList.map((e) => e.jobRollTitle).contains(categoryProvider.selectedJobRole) ? categoryProvider.selectedJobRole : null,
                                              hint: const Text("Select JobRole",
                                                  style: TextStyle(
                                                      color: Colors.black)),
                                              items: value.jobRollModelList
                                                  .map((region) {
                                                return DropdownMenuItem<String>(
                                                  value: region.jobRollTitle,
                                                  child: Text(
                                                      region.jobRollTitle,
                                                      style: TextStyle(
                                                          fontSize: 16,
                                                          color: Colors.black)),
                                                );
                                              }).toList(),
                                              onChanged: (value) {
                                                categoryProvider
                                                    .updateJobRole(value!);
                                              },
                                              icon: Icon(
                                                  Icons
                                                      .keyboard_arrow_down_outlined,
                                                  color: Colors.black),
                                            ),
                                          );
                                        },
                                      );
                                    }),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 16),
                            Consumer<AdminProvider>(
                              builder: (context, v, child) {
                                if (v.selectedJobRole.toLowerCase() == "customer care") {
                                  return Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(left: 8.0),
                                          child: RichText(
                                            text: TextSpan(
                                              children: [
                                                TextSpan(
                                                  text: 'Customer Care Type ',
                                                  style: TextStyle(
                                                      fontSize: 12,
                                                      color: Colors.grey[600]),
                                                ),
                                                const TextSpan(
                                                  text: '*',
                                                  style: TextStyle(
                                                      fontSize: 12,
                                                      color: Colors.red),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 1),
                                        Container(
                                          height: 59,
                                          width: double.infinity,
                                          margin: const EdgeInsets.symmetric(
                                              horizontal: 4),
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 8, vertical: 8),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(14),
                                          ),
                                          child: DropdownButtonHideUnderline(
                                            child: DropdownButton<String>(
                                              dropdownColor: Colors.white,
                                              value: v.selectedCustomerCareType.isNotEmpty
                                                  ? v.selectedCustomerCareType
                                                  : null,
                                              hint: const Text("Select Customer Care Type",
                                                  style: TextStyle(color: Colors.black)),
                                              items: const [
                                                DropdownMenuItem(
                                                  value: 'wati',
                                                  child: Text('Wati', style: TextStyle(fontSize: 16, color: Colors.black)),
                                                ),
                                                DropdownMenuItem(
                                                  value: 'telephone',
                                                  child: Text('Telephone', style: TextStyle(fontSize: 16, color: Colors.black)),
                                                ),
                                                DropdownMenuItem(
                                                  value: 'both',
                                                  child: Text('Both', style: TextStyle(fontSize: 16, color: Colors.black)),
                                                ),
                                              ],
                                              onChanged: (val) {
                                                if (val != null) {
                                                  v.updateCustomerCareType(val);
                                                }
                                              },
                                              icon: const Icon(
                                                  Icons.keyboard_arrow_down_outlined,
                                                  color: Colors.black),
                                              isExpanded: true,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                }
                                // else if (v.selectedJobRole.toLowerCase() == "admin")
                                // {
                                //   return Expanded(
                                //     child: Column(
                                //       crossAxisAlignment: CrossAxisAlignment.start,
                                //       children: [
                                //         Padding(
                                //           padding: const EdgeInsets.only(left: 8.0),
                                //           child: Text(
                                //             'Admin Permissions',
                                //             style: TextStyle(
                                //               fontSize: 12,
                                //               color: Colors.grey[600],
                                //             ),
                                //           ),
                                //         ),
                                //         const SizedBox(height: 4),
                                //         OutlinedButton.icon(
                                //           onPressed: () {
                                //             if (v.adminPermissions.isEmpty) {
                                //               v.initAdminPermissions();
                                //             }
                                //             showDialog(
                                //               context: context,
                                //               barrierDismissible: false,
                                //               builder: (dialogCtx) => AdminPermissionsDialog(
                                //                 onSave: () {},
                                //               ),
                                //             );
                                //           },
                                //           icon: const Icon(Icons.admin_panel_settings, size: 18, color: blue3F9D),
                                //           label: Text(
                                //             'Manage Permissions',
                                //             style: GoogleFonts.poppins(
                                //               fontSize: 13,
                                //               fontWeight: wt600,
                                //               color: blue3F9D,
                                //             ),
                                //           ),
                                //           style: OutlinedButton.styleFrom(
                                //             side: const BorderSide(color: blue3F9D),
                                //             fixedSize: const Size.fromHeight(45),
                                //             shape: RoundedRectangleBorder(
                                //               borderRadius: BorderRadius.circular(10),
                                //             ),
                                //           ),
                                //         ),
                                //       ],
                                //     ),
                                //   );
                                // }
                                else if (["customer care manager", "finance manager", "general manager"]
                                    .contains(v.selectedJobRole.toLowerCase())) {
                                  return const Expanded(child: SizedBox());
                                } else {
                                  return Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(left: 8.0),
                                          child: RichText(
                                            text: const TextSpan(
                                              children: [
                                                TextSpan(
                                                  text: 'Region ',
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    color: Colors.grey,
                                                  ),
                                                ),
                                                TextSpan(
                                                  text: '*',
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    color: Colors.red,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 1),
                                        Container(
                                          height: 59,
                                          width: 500,
                                          margin: const EdgeInsets.symmetric(horizontal: 4),
                                          padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 8),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(14),
                                          ),
                                          child: Consumer<AdminProvider>(
                                            builder: (context, categoryProvider, child) {
                                              final isMultiRegionRole = [
                                                "head cashier",
                                                "branch manager",
                                                "fleet manager",
                                              ].contains(categoryProvider.selectedJobRole.toLowerCase());
                                              if (isMultiRegionRole) {
                                                return HeadCashierRegionMultiSelect(
                                                  enabled: categoryProvider.regionEditable,
                                                );
                                              }

                                              // Ensure region names are unique
                                              final regionNames = categoryProvider.regionModelList
                                                  .map((region) => region.regionName)
                                                  .toSet()
                                                  .toList();

                                              // Validate selected region
                                              final currentValue = regionNames.contains(categoryProvider.selectedRegion)
                                                  ? categoryProvider.selectedRegion
                                                  : null;

                                              return DropdownButtonHideUnderline(
                                                child: DropdownButton<String>(
                                                  dropdownColor: Colors.white,
                                                  value: currentValue,
                                                  hint: const Text(
                                                    "Select Region",
                                                    style: TextStyle(color: Colors.black),
                                                  ),
                                                  items: regionNames.map((regionName) {
                                                    return DropdownMenuItem<String>(
                                                      value: regionName,
                                                      child: Text(
                                                        regionName,
                                                        style: const TextStyle(fontSize: 16, color: Colors.black),
                                                      ),
                                                    );
                                                  }).toList(),
                                                  onChanged: categoryProvider.regionEditable
                                                      ? (value) {
                                                    categoryProvider.updateRegion(value!, context);
                                                  }
                                                      : null,
                                                  icon: const Icon(
                                                    Icons.keyboard_arrow_down_outlined,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                              );
                                            },
                                          ),

                                        ),
                                      ],
                                    ),
                                  );
                                }
                              },
                            ),
                          ],
                        ),
                        SizedBox(height: 14),
                        Row(
                          children: [
                            Expanded(
                              child: buildTextFieldAddStaff(
                                'Employee ID',
                                'Enter employee id',
                                staffValue.staffEmployeeIdController,
                              ),
                            ),
                            SizedBox(width: 16),
                            Expanded(
                              child: Consumer<AdminProvider>(
                                builder: (context, adminProvider, child) {

                                  // Show route selection only for valid job roles
                                  if ([
                                    "driver",
                                    "salesman",
                                    "sales executive"
                                  ].contains(adminProvider.selectedJobRole.toLowerCase())) {

                                    /// FILTER + REMOVE DUPLICATES
                                    final filteredRoutes = adminProvider.routeDetailsList
                                        .where(
                                          (route) =>
                                      route.region == adminProvider.selectedRegion,
                                    )
                                        .map((route) => route.routeNo.toString())
                                        .toSet() // REMOVE DUPLICATES
                                        .toList();

                                    /// OPTIONAL SORTING
                                    filteredRoutes.sort();

                                    final isSingleRoute =
                                        adminProvider.selectedJobRole.toLowerCase() == 'driver' ||
                                            adminProvider.selectedJobRole.toLowerCase() == 'salesman';

                                    return Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(left: 8.0),
                                          child: Text(
                                            'Route',
                                            style: TextStyle(
                                                fontSize: 12,
                                                color: Colors.grey[600]),
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Container(
                                          height: 59,
                                          width: double.infinity,
                                          margin: const EdgeInsets.symmetric(
                                              horizontal: 4),
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 3, horizontal: 3),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius:
                                            BorderRadius.circular(14),
                                            border: Border.all(
                                              color: Colors.grey[300]!,
                                            ),
                                          ),
                                          child: adminProvider.selectedRegion.isEmpty
                                              ? Container(
                                            alignment: Alignment.centerLeft,
                                            padding:
                                            const EdgeInsets.symmetric(
                                                horizontal: 10),
                                            child: Text(
                                                "Please select a region",
                                                style: TextStyle(
                                                    color: Colors.grey[600],
                                                    fontSize: 14)),
                                          )
                                              : () {
                                            if (filteredRoutes.isEmpty) {
                                              return Padding(
                                                padding:
                                                const EdgeInsets.all(
                                                    8.0),
                                                child: Text(
                                                    "No routes available for ${adminProvider.selectedRegion}",
                                                    style: TextStyle(
                                                        color: Colors
                                                            .grey[600],
                                                        fontSize: 14)),
                                              );
                                            }

                                            return Padding(
                                              padding: const EdgeInsets
                                                  .symmetric(vertical: 3),
                                              child: !isSingleRoute
                                                  ? InkWell(
                                                onTap: () async {
                                                  String searchQuery = '';
                                                  List<String> tempSelected =
                                                  List<String>.from(
                                                      adminProvider.selectedRoutes);
                                                  await showDialog(
                                                    context: context,
                                                    builder: (ctx) {
                                                      return StatefulBuilder(
                                                        builder:
                                                            (ctx, setStateDialog) {
                                                          final List<String>
                                                          displayedRoutes =
                                                          filteredRoutes
                                                              .where((r) =>
                                                              r
                                                                  .toLowerCase()
                                                                  .contains(
                                                                  searchQuery
                                                                      .toLowerCase()))
                                                              .toList();
                                                          return AlertDialog(
                                                            backgroundColor: Colors.white,
                                                            title: const Text(
                                                                'Select Routes'),
                                                            content: SizedBox(
                                                              width: MediaQuery.of(
                                                                  context)
                                                                  .size
                                                                  .width *
                                                                  0.6,
                                                              height: MediaQuery.of(
                                                                  context)
                                                                  .size
                                                                  .height *
                                                                  0.55,
                                                              child: Column(
                                                                children: [
                                                                  // Search bar
                                                                  TextField(
                                                                    autofocus:
                                                                    true,
                                                                    decoration:
                                                                    const InputDecoration(
                                                                      hintText:
                                                                      'Search route...',
                                                                      prefixIcon:
                                                                      Icon(Icons
                                                                          .search),
                                                                      border:
                                                                      OutlineInputBorder(),
                                                                      focusedBorder: OutlineInputBorder(
                                                                        borderSide: BorderSide(color: Colors.grey),
                                                                      ),
                                                                      contentPadding:
                                                                      EdgeInsets
                                                                          .symmetric(
                                                                          horizontal:
                                                                          12,
                                                                          vertical:
                                                                          8),
                                                                    ),
                                                                    onChanged:
                                                                        (val) {
                                                                      setStateDialog(
                                                                              () {
                                                                            searchQuery =
                                                                                val;
                                                                          });
                                                                    },
                                                                  ),
                                                                  const SizedBox(
                                                                      height: 8),
                                                                  // Select All / Clear All buttons
                                                                  Row(
                                                                    mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceBetween,
                                                                    children: [
                                                                      TextButton(
                                                                        onPressed:
                                                                            () {
                                                                          setStateDialog(
                                                                                  () {
                                                                                for (final r
                                                                                in filteredRoutes) {
                                                                                  if (!tempSelected
                                                                                      .contains(
                                                                                      r)) {
                                                                                    tempSelected
                                                                                        .add(
                                                                                        r);
                                                                                  }
                                                                                }
                                                                              });
                                                                        },
                                                                        child:
                                                                        const Text(
                                                                            'Select All'),
                                                                      ),
                                                                      TextButton(
                                                                        onPressed:
                                                                            () {
                                                                          setStateDialog(
                                                                                  () {
                                                                                tempSelected
                                                                                    .clear();
                                                                              });
                                                                        },
                                                                        child:
                                                                        const Text(
                                                                            'Clear All'),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                  const Divider(
                                                                      height: 1),
                                                                  // Route list
                                                                  Expanded(
                                                                    child: displayedRoutes
                                                                        .isEmpty
                                                                        ? const Center(
                                                                      child:
                                                                      Text(
                                                                        'No routes found',
                                                                        style: TextStyle(
                                                                            color:
                                                                            Colors.grey),
                                                                      ),
                                                                    )
                                                                        : ListView
                                                                        .builder(
                                                                      itemCount:
                                                                      displayedRoutes
                                                                          .length,
                                                                      itemBuilder:
                                                                          (_,
                                                                          index) {
                                                                        final route =
                                                                        displayedRoutes[
                                                                        index];
                                                                        return CheckboxListTile(
                                                                          value: tempSelected
                                                                              .contains(
                                                                              route),
                                                                          title:
                                                                          Text(
                                                                              route),
                                                                          onChanged:
                                                                              (checked) {
                                                                            setStateDialog(
                                                                                    () {
                                                                                  if (checked ==
                                                                                      true) {
                                                                                    if (!tempSelected
                                                                                        .contains(
                                                                                        route)) {
                                                                                      tempSelected
                                                                                          .add(
                                                                                          route);
                                                                                    }
                                                                                  } else {
                                                                                    tempSelected
                                                                                        .remove(
                                                                                        route);
                                                                                  }
                                                                                });
                                                                          },
                                                                        );
                                                                      },
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                            actions: [
                                                              TextButton(
                                                                onPressed: () {
                                                                  setStateDialog(() => tempSelected.clear());
                                                                  adminProvider.updateRoutes([]);
                                                                  Navigator.pop(ctx);
                                                                },
                                                                child: const Text('Clear', style: TextStyle(color: Colors.red)),
                                                              ),
                                                              TextButton(
                                                                onPressed: () =>
                                                                    Navigator.pop(
                                                                        ctx),
                                                                child: const Text(
                                                                    'Cancel'),
                                                              ),
                                                              ElevatedButton(
                                                                onPressed: () {
                                                                  adminProvider
                                                                      .updateRoutes(
                                                                      List<
                                                                          String>.from(
                                                                          tempSelected));
                                                                  Navigator.pop(
                                                                      ctx);
                                                                },
                                                                child: const Text(
                                                                    'Confirm'),
                                                              ),
                                                            ],
                                                          );
                                                        },
                                                      );
                                                    },
                                                  );
                                                },
                                                child: Container(
                                                  padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 10),
                                                  alignment:
                                                  Alignment.centerLeft,
                                                  child: Row(
                                                    mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                    children: [
                                                      Expanded(
                                                        child: Text(
                                                          adminProvider.selectedRoutes
                                                              .isNotEmpty
                                                              ? adminProvider
                                                              .selectedRoutes
                                                              .join(', ')
                                                              : 'Select Routes',
                                                          style: const TextStyle(
                                                            color: Colors.black,
                                                            fontSize: 14,
                                                          ),
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                      ),
                                                      if (adminProvider.selectedRoutes.isNotEmpty)
                                                        InkWell(
                                                          onTap: () {
                                                            adminProvider.updateRoutes([]);
                                                          },
                                                          child: const Padding(
                                                            padding: EdgeInsets.symmetric(horizontal: 4),
                                                            child: Icon(
                                                              Icons.close,
                                                              size: 18,
                                                              color: Colors.grey,
                                                            ),
                                                          ),
                                                        ),
                                                      const Icon(
                                                        Icons
                                                            .keyboard_arrow_down_outlined,
                                                        color: Colors.black,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              )
                                                  : InkWell(
                                                onTap: () async {
                                                  String searchQuery = '';
                                                  String? selected =
                                                  adminProvider.selectedRoutes.isNotEmpty
                                                      ? adminProvider.selectedRoutes.first
                                                      : null;
                                                  await showDialog(
                                                    context: context,
                                                    builder: (ctx) {
                                                      return StatefulBuilder(
                                                        builder: (ctx, setStateDialog) {
                                                          final List<String> displayedRoutes =
                                                          filteredRoutes
                                                              .where((r) =>
                                                              r.toLowerCase().contains(
                                                                  searchQuery.toLowerCase()))
                                                              .toList();
                                                          return AlertDialog(
                                                            backgroundColor: Colors.white,
                                                            title: const Text('Select Route'),
                                                            content: SizedBox(
                                                              width: MediaQuery.of(context).size.width * 0.5,
                                                              height: MediaQuery.of(context).size.height * 0.5,
                                                              child: Column(
                                                                children: [
                                                                  TextField(
                                                                    autofocus: true,
                                                                    decoration: const InputDecoration(
                                                                      hintText: 'Search route...',
                                                                      prefixIcon: Icon(Icons.search),
                                                                      border: OutlineInputBorder(),
                                                                      focusedBorder: OutlineInputBorder(
                                                                        borderSide: BorderSide(color: Colors.grey),
                                                                      ),
                                                                      contentPadding: EdgeInsets.symmetric(
                                                                          horizontal: 12, vertical: 8),
                                                                    ),
                                                                    onChanged: (val) {
                                                                      setStateDialog(() {
                                                                        searchQuery = val;
                                                                      });
                                                                    },
                                                                  ),
                                                                  const SizedBox(height: 8),
                                                                  Expanded(
                                                                    child: displayedRoutes.isEmpty
                                                                        ? const Center(
                                                                      child: Text(
                                                                        'No routes found',
                                                                        style: TextStyle(color: Colors.grey),
                                                                      ),
                                                                    )
                                                                        : ListView.builder(
                                                                      itemCount: displayedRoutes.length,
                                                                      itemBuilder: (_, index) {
                                                                        final route = displayedRoutes[index];
                                                                        return RadioListTile<String>(
                                                                          value: route,
                                                                          groupValue: selected,
                                                                          title: Text(route),
                                                                          onChanged: (val) {
                                                                            setStateDialog(() {
                                                                              selected = val;
                                                                            });
                                                                          },
                                                                        );
                                                                      },
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                            actions: [
                                                              TextButton(
                                                                onPressed: () {
                                                                  setStateDialog(() => selected = null);
                                                                  adminProvider.updateRoutes([]);
                                                                  Navigator.pop(ctx);
                                                                },
                                                                child: const Text('Clear', style: TextStyle(color: Colors.red)),
                                                              ),
                                                              TextButton(
                                                                onPressed: () =>
                                                                    Navigator.pop(ctx),
                                                                child: const Text('Cancel'),
                                                              ),
                                                              ElevatedButton(
                                                                onPressed: () {
                                                                  if (selected != null) {
                                                                    adminProvider.updateRoutes([selected!]);
                                                                  } else {
                                                                    adminProvider.updateRoutes([]);
                                                                  }
                                                                  Navigator.pop(ctx);
                                                                },
                                                                child: const Text('OK'),
                                                              ),
                                                            ],
                                                          );
                                                        },
                                                      );
                                                    },
                                                  );
                                                },
                                                child: Container(
                                                  padding: const EdgeInsets.symmetric(
                                                      horizontal: 10),
                                                  alignment: Alignment.centerLeft,
                                                  child: Row(
                                                    mainAxisAlignment:
                                                    MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      Expanded(
                                                        child: Text(
                                                          adminProvider.selectedRoutes.isNotEmpty
                                                              ? adminProvider.selectedRoutes.first
                                                              : 'Select Route',
                                                          style: const TextStyle(
                                                            color: Colors.black,
                                                            fontSize: 14,
                                                          ),
                                                          overflow: TextOverflow.ellipsis,
                                                        ),
                                                      ),
                                                      if (adminProvider.selectedRoutes.isNotEmpty)
                                                        InkWell(
                                                          onTap: () {
                                                            adminProvider.updateRoutes([]);
                                                          },
                                                          child: const Padding(
                                                            padding: EdgeInsets.symmetric(horizontal: 4),
                                                            child: Icon(
                                                              Icons.close,
                                                              size: 18,
                                                              color: Colors.grey,
                                                            ),
                                                          ),
                                                        ),
                                                      const Icon(
                                                        Icons.keyboard_arrow_down_outlined,
                                                        color: Colors.black,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            );
                                          }(),
                                        ),
                                      ],
                                    );
                                  }

                                  return const SizedBox.shrink();
                                },
                              ),
                            )
                          ],
                        ),
                        SizedBox(height: 14),
                        Row(
                          children: [
                            Expanded(
                              child: buildTextFieldAddStaffValidator(
                                'First Name',
                                'Enter first name',
                                staffValue.staffFirstNameController,
                                isInteger: false,
                              ),
                            ),
                            SizedBox(width: 16),
                            Expanded(
                              child: buildTextFieldAddStaffNoValidation(
                                'Last Name',
                                'Enter last name',
                                staffValue.staffLastNameController,
                                isInteger: false,
                                isRequired: false,
                              ),
                            ),
                          ],
                        ),
                        if (isCustomerCare) ...[
                          const SizedBox(height: 14),
                          Row(
                            children: [
                              Expanded(
                                child: buildTextFieldAddStaffValidator(
                                  'User Name',
                                  'Enter user name',
                                  staffValue.staffUserNameController,
                                  isInteger: false,
                                  allowAlphaNumeric: true,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: buildTextFieldAddStaffValidator(
                                  'Staff Password',
                                  'Enter Password',
                                  staffValue.staffPasswordController,
                                  isInteger: false,
                                  allowAlphaNumeric: true,
                                ),
                              ),
                            ],
                          ),
                        ],
                        SizedBox(height: 14),
                        Row(
                          children: [
                            Expanded(
                              child: buildTextFieldAddStaff(
                                isRequired: false,
                                'Emirates ID',
                                'Enter emirates id',
                                staffValue.staffEmiratesIdController,
                              ),
                            ),
                            SizedBox(width: 16),
                             Expanded(
                               child: SizedBox(),
                             ),
                          ],
                        ),
                        SizedBox(height: 14),
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(left: 8.0),
                                    child: RichText(
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text: "Phone Number",
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.grey[600],
                                            ),
                                          ),
                                          if(!isCustomerCare)
                                          TextSpan(
                                            text: '*',
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.red,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Container(
                                    margin: EdgeInsets.symmetric(horizontal: 4),
                                    padding: EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    child: TextFormField(
                                      inputFormatters: [
                                        FilteringTextInputFormatter.digitsOnly,
                                        LengthLimitingTextInputFormatter(15)
                                      ],
                                      controller: staffValue.staffPhoneNumberController,
                                      keyboardType:  TextInputType.number, // Integer mode uses number keyboard
                                      decoration: InputDecoration(
                                        contentPadding: EdgeInsets.only(left: 0),
                                        hintText: "Enter phone number",
                                        border: OutlineInputBorder(borderSide: BorderSide.none),
                                      ),
                                      autovalidateMode: AutovalidateMode.onUserInteraction, // Validate while typing
                                      validator: (value) {
                                        if (!isCustomerCare && (value == null || value.isEmpty)) {
                                          return 'Please enter mobile number';
                                        }
                                        if (value!.length < 7) {
                                          return 'Mobile number must be at least 7 digits';
                                        }
                                        if (value.length > 15) {
                                          return 'Mobile number cannot exceed 15 digits';
                                        }
                                        if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
                                          return 'Please enter a valid number';
                                        }
                                        return null;
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // Expanded(
                            //   child: buildTextFieldAddStaff(
                            //     'Phone Number',
                            //     'Enter phone number',
                            //     staffValue.staffPhoneNumberController,
                            //   ),
                            // ),
                            const SizedBox(width: 35),

                            // Radio Button with Label
                            Expanded(
                              child: Consumer<AdminProvider>(
                                builder: (context, staffProvider, child) {
                                  return Row(
                                    children: [
                                      Text(
                                        staffProvider.isDeactivated
                                            ? "Deactivated staff"
                                            : "Deactivate staff",
                                        style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.red),
                                      ),
                                      sizedBoxWT30,
                                      GestureDetector(
                                        onTap: () {
                                          showDeactivationDialog(
                                              context, staffProvider, widget.staffId);
                                        },
                                        child: Container(
                                          margin:
                                              const EdgeInsets.only(left: 8),
                                          width: 24,
                                          height: 24,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: staffProvider.isDeactivated
                                                ? Colors.red
                                                : Colors.white,
                                            border: Border.all(
                                              color: Colors.red,
                                              width: 2,
                                            ),
                                          ),
                                          child: staffProvider.isDeactivated
                                              ? const Icon(
                                                  Icons.check,
                                                  size: 16,
                                                  color: Colors.white,
                                                )
                                              : null,
                                        ),
                                      ),
                                    ],
                                  );
                                },
                              ),
                            )
                          ],
                        ),
                        SizedBox(height: 14),
                        Consumer<AdminProvider>(
                          builder: (context, value, child) {
                            return Row(
                              children: [
                                Transform.scale(
                                  scale: 0.9,
                                  child: Checkbox(
                                    value: value.isSameAsMobileTwo,
                                    onChanged: (bool? value1) {
                                      value.toggleSameAsMobileTwo(value1!);
                                      if (value1) {
                                        staffValue
                                                .staffWhatsappController.text =
                                            staffValue
                                                .staffPhoneNumberController
                                                .text;
                                      } else {
                                        staffValue.staffWhatsappController
                                            .clear();
                                      }
                                    },
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(4.0),
                                    ),
                                    activeColor: blue3F9D,
                                    checkColor: Colors.white,
                                    side: BorderSide(color: grey9F9F),
                                  ),
                                ),
                                Text('WhatsApp number same as above',
                                    style: GoogleFonts.poppins(
                                      textStyle: TextStyle(
                                        color: black0000,
                                        fontWeight: wt500,
                                        fontSize: font12,
                                      ),
                                    )),
                              ],
                            );
                          },
                        ),
                        SizedBox(height: 14),
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(left: 8.0),
                                    child: RichText(
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text: "Whatsapp Number",
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.grey[600],
                                            ),
                                          ),
                                          if(!isCustomerCare)
                                          TextSpan(
                                            text: '*',
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.red,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Container(
                                    margin: EdgeInsets.symmetric(horizontal: 4),
                                    padding: EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    child: TextFormField(
                                      inputFormatters: [
                                        FilteringTextInputFormatter.digitsOnly,
                                        LengthLimitingTextInputFormatter(15)
                                      ],
                                      controller: staffValue.staffWhatsappController,
                                      keyboardType:  TextInputType.number, // Integer mode uses number keyboard
                                      decoration: InputDecoration(
                                        contentPadding: EdgeInsets.only(left: 0),
                                        hintText: "Enter whatsapp number",
                                        border: OutlineInputBorder(borderSide: BorderSide.none),
                                      ),
                                      autovalidateMode: AutovalidateMode.onUserInteraction, // Validate while typing
                                      validator: (value) {
                                        if (!isCustomerCare && (value == null || value.isEmpty)) {
                                          return 'Please enter mobile number';
                                        }
                                        if (value!.length < 7) {
                                          return 'Mobile number must be at least 7 digits';
                                        }
                                        if (value.length > 15) {
                                          return 'Mobile number cannot exceed 15 digits';
                                        }
                                        if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
                                          return 'Please enter a valid number';
                                        }
                                        return null;
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // Expanded(
                            //   child: buildTextFieldAddStaff(
                            //     'Whatsapp Number',
                            //     'Enter whatsapp number',
                            //     staffValue.staffWhatsappController,
                            //   ),
                            // ),
                            SizedBox(width: 16),
                            Consumer<AdminProvider>(
                                builder: (context, staffValue, child) {
                                  if (!staffValue.showSectionDropdown) return const Expanded(child: SizedBox());
                                  return Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(left: 8.0),
                                          child: RichText(
                                            text: TextSpan(
                                              children: [
                                                TextSpan(
                                                  text: 'Route Section ',
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    color: Colors.grey[600],
                                                  ),
                                                ),
                                                const TextSpan(
                                                  text: '*',
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    color: Colors.red,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 1),
                                        Container(
                                          height: 59,
                                          width: double.infinity,
                                          margin: const EdgeInsets.symmetric(horizontal: 4),
                                          padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 8),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(14),
                                          ),
                                          child: DropdownButtonHideUnderline(
                                            child: DropdownButton<String>(
                                              dropdownColor: Colors.white,
                                              value: staffValue.selectedSection.isNotEmpty
                                                  ? staffValue.selectedSection
                                                  : null,
                                              hint: const Text("Select Section",
                                                  style: TextStyle(color: Colors.black)),
                                              items: staffValue.sectionOptions.map((section) {
                                                return DropdownMenuItem<String>(
                                                  value: section,
                                                  child: Text(section,
                                                      style: const TextStyle(
                                                          fontSize: 16, color: Colors.black)),
                                                );
                                              }).toList(),
                                              onChanged: (value) {
                                                staffValue.updateSection(value!);
                                              },
                                              icon: const Icon(
                                                  Icons.keyboard_arrow_down_outlined,
                                                  color: Colors.black),
                                              isExpanded: true,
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
                        SizedBox(height: 24),
                        Row(
                          children: [
                            Expanded(
                              child: SecondaryButton_Widget(
                                text: 'Cancel',
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                              ),
                            ),
                            SizedBox(width: 16),
                            Expanded(
                              child: ElevatedButton(
                                autofocus: true,
                                onPressed: staffValue.isStaffLoading
                                    ? null
                                    : () async {
                                  final isRouteRequired = [
                                    "driver",
                                    "salesman",
                                    "sales executive"
                                  ].contains(staffValue.selectedJobRole.toLowerCase());

                                  final isRegionNotRequired = [
                                    "admin",
                                    "customer care",
                                    "customer care manager",
                                    "finance manager",
                                    "general manager",
                                  ].contains(staffValue.selectedJobRole.toLowerCase());

                                  final isAnyFieldEmpty =
                                      staffValue.staffEmployeeIdController.text.isEmpty ||
                                          // staffValue.staffEmiratesIdController.text.isEmpty ||
                                          staffValue.selectedJobRole == "Select JobRole" ||
                                          staffValue.staffFirstNameController.text.isEmpty ||
                                          (isCustomerCare && staffValue.staffUserNameController.text.isEmpty) ||
                                          (isCustomerCare && staffValue.staffPasswordController.text.isEmpty) ||
                                          (!isCustomerCare&& staffValue.staffPhoneNumberController.text.isEmpty) ||
                                          (!isCustomerCare&&staffValue.staffWhatsappController.text.isEmpty) ||
                                          (!isRegionNotRequired &&
                                              (["head cashier", "branch manager", "fleet manager"]
                                                      .contains(staffValue.selectedJobRole.toLowerCase())
                                                  ? staffValue.selectedHeadCashierRegions.isEmpty
                                                  : staffValue.selectedRegion.isEmpty)) ||
                                          staffValue.selectedEmployeeType.isEmpty ||
                                          (staffValue.selectedJobRole.toLowerCase() == "customer care" &&
                                              staffValue.selectedCustomerCareType.isEmpty);

                                  if (isAnyFieldEmpty) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text('Please fill all required fields!'),
                                        backgroundColor: Colors.red,
                                      ),
                                    );
                                    return;
                                  }

                                  try {
                                      final selectedRole = staffValue.selectedJobRole.toLowerCase();
                                      if (selectedRole == "admin" || selectedRole == "head cashier") {
                                        staffValue.isStaffLoading = false;
                                        staffValue.notifyListeners();
                                        if (staffValue.adminPermissions.isEmpty) {
                                          if (selectedRole == "head cashier") {
                                            staffValue.initHeadCashierPermissions();
                                          } else {
                                            staffValue.initAdminPermissions();
                                          }
                                        }
                                        if (!context.mounted) return;
                                        showDialog(
                                          context: context,
                                          barrierDismissible: false,
                                          builder: (dialogCtx) => selectedRole == "head cashier"
                                              ? HeadCashierPermissionsDialog(
                                                  onSave: () async {
                                                    try {
                                                      staffValue.isStaffLoading = true;
                                                      staffValue.notifyListeners();

                                                      await staffValue.editStaffDetails(context, widget.staffId);

                                                      if (context.mounted) {
                                                        Navigator.of(context).pop();
                                                        Navigator.of(context).pop();
                                                      }
                                                    } catch (e) {
                                                      if (context.mounted) {
                                                        ScaffoldMessenger.of(context).showSnackBar(
                                                          SnackBar(
                                                            content: Text('Error updating staff details: $e'),
                                                            backgroundColor: Colors.red,
                                                          ),
                                                        );
                                                      }
                                                    } finally {
                                                      staffValue.isStaffLoading = false;
                                                      staffValue.notifyListeners();
                                                    }
                                                  },
                                                )
                                              : AdminPermissionsDialog(
                                                  onSave: () async {
                                                    try {
                                                      staffValue.isStaffLoading = true;
                                                      staffValue.notifyListeners();

                                                      await staffValue.editStaffDetails(context, widget.staffId);

                                                      if (context.mounted) {
                                                        Navigator.of(context).pop();
                                                        Navigator.of(context).pop();
                                                      }
                                                    } catch (e) {
                                                      if (context.mounted) {
                                                        ScaffoldMessenger.of(context).showSnackBar(
                                                          SnackBar(
                                                            content: Text('Error updating staff details: $e'),
                                                            backgroundColor: Colors.red,
                                                          ),
                                                        );
                                                      }
                                                    } finally {
                                                      staffValue.isStaffLoading = false;
                                                      staffValue.notifyListeners();
                                                    }
                                                  },
                                                ),
                                        );
                                      } else {
                                      staffValue.isStaffLoading = true;
                                      staffValue.notifyListeners();

                                      if (isCustomerCare) {
                                        final userNameCheck =
                                            await staffValue.checkUserNameExists(
                                          staffValue.staffUserNameController.text
                                              .trim(),
                                          excludeStaffId: widget.staffId,
                                        );
                                        if (userNameCheck != null) {
                                          staffValue.isStaffLoading = false;
                                          staffValue.notifyListeners();
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                              content: Text(userNameCheck),
                                              backgroundColor: Colors.red,
                                            ),
                                          );
                                          return;
                                        }
                                      }

                                      await staffValue.editStaffDetails(context, widget.staffId);

                                      if (context.mounted) {
                                        // Navigate back to StaffListScreen after successful update
                                        Navigator.of(context).pop();
                                        Navigator.of(context).pop();
                                      }
                                    }
                                  } catch (e) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('Error updating staff details: $e'),
                                        backgroundColor: Colors.red,
                                      ),
                                    );
                                  } finally {
                                    if (staffValue.selectedJobRole.toLowerCase() != "admin") {
                                      staffValue.isStaffLoading = false;
                                      staffValue.notifyListeners();
                                    }
                                  }
                                },
                                style: ElevatedButton.styleFrom(
                                  elevation: 0,
                                  backgroundColor: blue3F9D,
                                  fixedSize: const Size(177, 41),
                                  side: const BorderSide(color: Colors.transparent),
                                ),
                                child: staffValue.isStaffLoading
                                    ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2.5,
                                  ),
                                )
                                    : Text(
                                  "Update",
                                  style: GoogleFonts.poppins(
                                    textStyle: TextStyle(
                                      color: whiteFFFF,
                                      fontWeight: wt600,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ),
                            ),

                          ],
                        ),
                      ],
                    );
                  }),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

void showDeactivationDialog(
    BuildContext context, AdminProvider staffProvider, String staffId) {
  bool isCurrentlyDeactivated = staffProvider.isDeactivated;

  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: whiteFFFF,
      title: Text(
        isCurrentlyDeactivated ? "Activate staff" : "Confirm Deactivation",
        style: GoogleFonts.poppins(fontWeight: wt400),
      ),
      content: Text(
        isCurrentlyDeactivated
            ? "Do you want to activate this staff?"
            : "Are you sure you want to deactivate this staff?",
        style: GoogleFonts.poppins(color: Colors.black),
      ),
      actions: [
        SecondaryButton_Widget(
          text: "Cancel",
          onPressed: () {
            back(context);
          },
        ),

        PrimaryButton_Widget(
          text: "Ok",
          onPressed: () async {
            staffProvider.setTemporaryDeactivation(!isCurrentlyDeactivated);

            await staffProvider.updateDeactivationStatus(staffId);

            staffProvider.notifyListeners();

            Navigator.pop(context);
          },
        ),

        // TextButton(
        //   onPressed: () async {
        //     staffProvider.setTempDeactivation(!isCurrentlyDeactivated);
        //
        //     await staffProvider.updateDeactivationStatus(staffId);
        //
        //     staffProvider.notifyListeners();
        //
        //     Navigator.pop(context);
        //   },
        //   child: const Text("OK"),
        // ),
      ],
    ),
  );
}
