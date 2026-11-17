import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:multi_select_flutter/dialog/multi_select_dialog_field.dart';
import 'package:multi_select_flutter/util/multi_select_item.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/views/addStaffScreen/widgets/TextField.dart';
import 'package:riviere/Modules/Admin(web)/views/addStaffScreen/widgets/admin_permissions_dialog.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../controllers/admin_controllers.dart';
import '../../widgets/alertBox/confirmDeleteBox.dart';
import '../homeScreen/home_screen.dart';
import 'EditStaff.dart';

class StaffDetailsPage extends StatelessWidget {
  final String staffId;
  final String staffImage;
  final String staffRegion;
  final String staffJobRole;
  final String staffRoute;
  final String staffSection;

  StaffDetailsPage({
    super.key,
    required this.staffId,
    required this.staffImage,
    required this.staffRegion,
    required this.staffJobRole,
    required this.staffRoute,
    required this.staffSection,
  });

  @override
  Widget build(BuildContext context) {
    final staffProvider = Provider.of<AdminProvider>(context, listen: false);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      staffProvider.fetchDeactivationStatus(staffId);
      staffProvider.initializeJobRole(staffJobRole);
      staffProvider.updateSection(staffSection);
      staffProvider.loadStaffForEditing(staffId);
    });
    Widget _buildStaffImage(String imageStr) {
      if (imageStr.isEmpty) {
        return Icon(
          size: 55,
          Icons.person,
          color: greyEAED,
        );
      }
      String finalUrl = imageStr;
      if (finalUrl.contains('cors-anywhere-master-wyynhb4exq-uc.a.run.app/')) {
        finalUrl = finalUrl.replaceAll('https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/', '');
      }
      if (finalUrl.startsWith('http')) {
        return Image.network(
          finalUrl,
          width: 120,
          height: 120,
          fit: BoxFit.cover,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return const Center(
              child: SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            );
          },
          errorBuilder: (context, error, stackTrace) => Icon(
            size: 55,
            Icons.person,
            color: greyEAED,
          ),
        );
      }
      try {
        return Image.memory(
          base64Decode(imageStr),
          width: 120,
          height: 120,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => Icon(
            size: 55,
            Icons.person,
            color: greyEAED,
          ),
        );
      } catch (_) {
        return Icon(
          size: 55,
          Icons.person,
          color: greyEAED,
        );
      }
    }

    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: AppBar(
        backgroundColor: whiteF4F4,
        title: Text_Widget(
          text: "Staff Details",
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
              constraints: BoxConstraints(maxWidth: 900),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Consumer<AdminProvider>(
                    builder: (context, staffValue, child) {
                      final displayImage = (staffValue.staffImageUrl != null &&
                              staffValue.staffImageUrl!.isNotEmpty)
                          ? staffValue.staffImageUrl!
                          : staffImage;
                      final isCustomerCare = [
                        "customer care",
                        "customer care manager",
                      ].contains(staffValue.selectedJobRole.toLowerCase()) ||
                      [
                        "customer care",
                        "customer care manager",
                      ].contains(staffJobRole.toLowerCase());
                      final isHeadCashier = staffJobRole.toLowerCase() == "head cashier" || staffValue.selectedJobRole.toLowerCase() == "head cashier";
                      final isMultiRegion = [
                        "head cashier",
                        "branch manager",
                        "fleet manager",
                      ].contains(staffJobRole.toLowerCase()) ||
                      [
                        "head cashier",
                        "branch manager",
                        "fleet manager",
                      ].contains(staffValue.selectedJobRole.toLowerCase());
                      final isAdmin = staffJobRole.toLowerCase() == "admin" || staffValue.selectedJobRole.toLowerCase() == "admin";
                      return Column(
                        children: [
                          //  image profile container
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              color: Colors.white,
                            ),
                            height: 120,
                            width: 120,
                            child: Center(
                              child: _buildStaffImage(displayImage),
                            ),
                          ),
                          SizedBox(height: 15),
                          InkWell(
                            onTap: () async {
                              // await staffValue.pickImage(context);
                            },
                            child: Container(
                              width: 130,
                              padding: EdgeInsets.symmetric(
                                  vertical: 8, horizontal: 10),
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
                                      margin:
                                          EdgeInsets.symmetric(horizontal: 4),
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 3, vertical: 8),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                      child: Consumer<AdminProvider>(
                                          builder: (context1, value, child) {
                                        return Consumer<AdminProvider>(
                                          builder: (context, categoryProvider,
                                              child) {
                                            return DropdownButtonHideUnderline(
                                              child: DropdownButton<String>(
                                                dropdownColor: Colors.white,
                                                value: value.jobRollModelList
                                                        .map((e) =>
                                                            e.jobRollTitle)
                                                        .contains(
                                                            categoryProvider
                                                                .selectedJobRole)
                                                    ? categoryProvider
                                                        .selectedJobRole
                                                    : null,
                                                hint: Text("Select JobRole",
                                                    style: TextStyle(
                                                        color: Colors.black)),
                                                items: value.jobRollModelList
                                                    .map((region) {
                                                  return DropdownMenuItem<
                                                      String>(
                                                    value: region.jobRollTitle,
                                                    child: Text(
                                                        region.jobRollTitle,
                                                        style: TextStyle(
                                                            fontSize: 16,
                                                            color:
                                                                Colors.black)),
                                                  );
                                                }).toList(),
                                                onChanged: null,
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
                              // Fixed Region Dropdown Section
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
                                              text: 'Region ',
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
                                      margin:
                                          EdgeInsets.symmetric(horizontal: 4),
                                      padding: EdgeInsets.symmetric(
                                          vertical: 3, horizontal: 8),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                      child: Consumer<AdminProvider>(
                                        builder:
                                            (context, categoryProvider, child) {
                                          if (isMultiRegion) {
                                            final displayRegions = staffValue.selectedHeadCashierRegions.isNotEmpty
                                                ? staffValue.selectedHeadCashierRegions.join(', ')
                                                : (staffRegion.isNotEmpty ? staffRegion : 'No Region Assigned');
                                            return Container(
                                              alignment: Alignment.centerLeft,
                                              padding: const EdgeInsets.symmetric(horizontal: 10),
                                              child: Text(
                                                displayRegions,
                                                style: const TextStyle(fontSize: 16, color: Colors.black),
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            );
                                          }

                                          // Find the selected region in the list
                                          String? validSelectedRegion;
                                          if (categoryProvider
                                                  .selectedRegionName !=
                                              null) {
                                            // Check if the selected region exists in the region list
                                            bool regionExists = categoryProvider
                                                .regionModelList
                                                .any((region) =>
                                                    region.regionName ==
                                                    categoryProvider
                                                        .selectedRegionName);
                                            if (regionExists) {
                                              validSelectedRegion =
                                                  categoryProvider
                                                      .selectedRegionName;
                                            }
                                          }

                                          return DropdownButtonHideUnderline(
                                            child: DropdownButton<String>(
                                              dropdownColor: Colors.white,
                                              value: validSelectedRegion,
                                              hint: Text("Select Region",
                                                  style: TextStyle(
                                                      color: Colors.black)),
                                              items: categoryProvider
                                                  .regionModelList
                                                  .map((region) {
                                                return DropdownMenuItem<String>(
                                                  value: region.regionName,
                                                  child: Text(region.regionName,
                                                      style: TextStyle(
                                                          fontSize: 16,
                                                          color: Colors.black)),
                                                );
                                              }).toList(),
                                              onChanged: (String? newValue) {
                                                if (newValue != null) {
                                                  categoryProvider
                                                      .setSelectedRegion(
                                                          newValue);
                                                }
                                              },
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 14),
                          Row(
                            children: [
                              Expanded(
                                child: buildTextFieldAddStaff(
                                  readOnly: true,
                                  'Employee ID',
                                  'Enter employee id',
                                  staffValue.staffEmployeeIdController,
                                ),
                              ),
                              SizedBox(width: 16),
                              Consumer<AdminProvider>(
                                  builder: (context1, value1, child) {
                                return Visibility(
                                  visible: value1.selectedRoutes.isNotEmpty,
                                  child: Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(left: 8.0),
                                          child: RichText(
                                            text: TextSpan(
                                              children: [
                                                TextSpan(
                                                  text: 'Route ',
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
                                          // height: 59,
                                          width: 500,
                                          margin: EdgeInsets.symmetric(
                                              horizontal: 4),
                                          padding: EdgeInsets.symmetric(
                                              vertical: 14, horizontal: 8),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius:
                                                BorderRadius.circular(14),
                                          ),
                                          child: Consumer<AdminProvider>(
                                            builder: (context, categoryProvider,
                                                child) {
                                              return DropdownButtonHideUnderline(
                                                  child: value1.isEditable
                                                      ? MultiSelectDialogField<
                                                          String>(
                                                          items: categoryProvider
                                                              .routeDetailsList
                                                              .map((route) =>
                                                                  MultiSelectItem<
                                                                          String>(
                                                                      route
                                                                          .routeNo,
                                                                      route
                                                                          .routeNo))
                                                              .toList(),
                                                          initialValue: value1
                                                              .selectedRoutes,
                                                          title: Text(
                                                              "Select Routes"),
                                                          buttonText: Text(
                                                            value1.selectedRoutes
                                                                    .isNotEmpty
                                                                ? value1
                                                                    .selectedRoutes
                                                                    .join(", ")
                                                                : "Select Routes",
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .black),
                                                          ),
                                                          onConfirm: (values) {
                                                            value1.updateRoutes(
                                                                values);
                                                          },
                                                        )
                                                      : Container(
                                                          padding: EdgeInsets
                                                              .symmetric(
                                                                  vertical: 8),
                                                          child: Text(
                                                            value1
                                                                .selectedRoutes
                                                                .join(", "),
                                                            style: TextStyle(
                                                                fontSize: 16,
                                                                color: Colors
                                                                    .black),
                                                          ),
                                                        ));
                                            },
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              }),
                            ],
                          ),
                          SizedBox(height: 14),
                          Row(
                            children: [
                              Expanded(
                                child: buildTextFieldAddStaff(
                                  readOnly: true,
                                  'First Name',
                                  'Enter first name',
                                  staffValue.staffFirstNameController,
                                ),
                              ),
                              SizedBox(width: 16),
                              Expanded(
                                child: buildTextFieldAddStaff(
                                  isRequired: false,
                                  readOnly: true,
                                  'Last Name',
                                  'Enter last name',
                                  staffValue.staffLastNameController,
                                ),
                              ),
                            ],
                          ),
                          if (isCustomerCare) ...[
                            const SizedBox(height: 14),
                            Row(
                              children: [
                                Expanded(
                                  child: buildTextFieldAddStaff(
                                    readOnly: true,
                                    'User Name',
                                    'Enter user name',
                                    staffValue.staffUserNameController,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: buildTextFieldAddStaff(
                                    readOnly: true,
                                    'Staff Password',
                                    'Enter Password',
                                    staffValue.staffPasswordController,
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
                                  readOnly: true,
                                  isRequired: false,
                                  'Emirates ID',
                                  'Enter emirates id',
                                  staffValue.staffEmiratesIdController,
                                ),
                              ),
                              SizedBox(width: 16),
                              Expanded(child: SizedBox()),
                            ],
                          ),
                          SizedBox(height: 14),
                          Row(
                            children: [
                              Expanded(
                                child: buildTextFieldAddStaff(
                                  isRequired: !isCustomerCare,
                                  readOnly: true,
                                  'Phone Number',
                                  'Enter phone number',
                                  staffValue.staffPhoneNumberController,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Consumer<AdminProvider>(
                                  builder: (context, staffValue, child) {
                                if (staffJobRole.toLowerCase() != "salesman")
                                  return const Expanded(child: SizedBox());
                                return Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(left: 8.0),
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
                                        margin: const EdgeInsets.symmetric(
                                            horizontal: 4),
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 3, vertical: 8),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius:
                                              BorderRadius.circular(14),
                                        ),
                                        child: DropdownButtonHideUnderline(
                                          child: DropdownButton<String>(
                                            dropdownColor: Colors.white,
                                            value: staffSection.isNotEmpty
                                                ? staffSection
                                                : null,
                                            hint: const Text("Select Section",
                                                style: TextStyle(
                                                    color: Colors.black)),
                                            items: staffValue.sectionOptions
                                                .map((section) {
                                              return DropdownMenuItem<String>(
                                                value: section,
                                                child: Text(section,
                                                    style: const TextStyle(
                                                        fontSize: 16,
                                                        color: Colors.black)),
                                              );
                                            }).toList(),
                                            onChanged: null,
                                            icon: const Icon(
                                                Icons
                                                    .keyboard_arrow_down_outlined,
                                                color: Colors.black),
                                            isExpanded: true,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }),
                              Row(
                                children: [
                                  if (staffValue.canEdit('staffs'))
                                    Column(
                                      children: [
                                        InkWell(
                                          onTap: () {
                                            final adminProvider =
                                                Provider.of<AdminProvider>(
                                                    context,
                                                    listen: false);
                                            final currentRoutes = adminProvider
                                                .selectedRoutes
                                                .join(",");
                                            final currentRegion = isMultiRegion && adminProvider.selectedHeadCashierRegions.isNotEmpty
                                                ? adminProvider.selectedHeadCashierRegions.join(", ")
                                                : staffRegion;
                                            callNext(
                                                StaffEditPage(
                                                  staffImage: staffImage,
                                                  staffRoute: currentRoutes,
                                                  staffRegion: currentRegion,
                                                  staffJobRole: staffJobRole,
                                                  staffId: staffId,
                                                ),
                                                context);
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 10, vertical: 10),
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  BorderRadius.circular(30),
                                              border: Border.all(
                                                  color:
                                                      const Color(0xFF2C3F9D)),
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
                                      ],
                                    ),
                                  if (staffValue.canEdit('staffs') &&
                                      staffValue.canDelete('staffs'))
                                    sizedBoxWT10,
                                  if (staffValue.canDelete('staffs'))
                                    InkWell(
                                      onTap: () {
                                        showDeleteConfirmationDialoggg(
                                          context,
                                          sub:
                                              "Are you sure you want to delete the staff?",
                                          cancelText: "Cancel",
                                          okText: "Delete",
                                          onOkPressed: () {
                                            staffValue.deletedStaffs(
                                                staffId, context);
                                          },
                                        );
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 10),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius:
                                              BorderRadius.circular(20),
                                          border: Border.all(color: red04700),
                                        ),
                                        child: Row(
                                          children: [
                                            const Icon(
                                              Icons.delete_outline_outlined,
                                              color: Colors.red,
                                              size: 20,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ],
                          ),

                          SizedBox(height: 14),
                          // Consumer<MainProvider>(
                          //   builder: (context, value, child) {
                          //     return Row(
                          //       children: [
                          //         Transform.scale(
                          //           scale: 0.9,
                          //           child: Checkbox(
                          //             value: value.isSameAsMobileTwo,
                          //             onChanged: (bool? value1) {
                          //               value.toggleSameAsMobileTwo(value1!);
                          //             },
                          //             shape: RoundedRectangleBorder(
                          //               borderRadius: BorderRadius.circular(4.0),
                          //             ),
                          //             activeColor: blue3F9D,
                          //             checkColor: Colors.white,
                          //             side: BorderSide(color: grey9F9F),
                          //           ),
                          //         ),
                          //         Text('WhatsApp number same as above',
                          //             style: GoogleFonts.poppins(
                          //               textStyle: TextStyle(
                          //                 color: black0000,
                          //                 fontWeight: wt500,
                          //                 fontSize: font12,
                          //               ),
                          //             )),
                          //       ],
                          //     );
                          //   },
                          // ),
                          SizedBox(height: 14),
                          Row(
                            children: [
                              Expanded(
                                child: buildTextFieldAddStaff(
                                  isRequired: !isCustomerCare,
                                  readOnly: true,
                                  'Whatsapp Number',
                                  'Enter whatsapp number',
                                  staffValue.staffWhatsappController,
                                ),
                              ),
                              SizedBox(width: 16),
                              Expanded(child: SizedBox()),
                            ],
                          ),
                          if (isAdmin || isHeadCashier) ...[
                            const SizedBox(height: 20),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(color: greyEAED),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Icon(isHeadCashier ? Icons.point_of_sale : Icons.admin_panel_settings,
                                          color: blue3F9D, size: 22),
                                      const SizedBox(width: 8),
                                      Text(
                                        isHeadCashier ? "Head Cashier Permissions" : "Admin Permissions",
                                        style: GoogleFonts.poppins(
                                          fontSize: 16,
                                          fontWeight: wt600,
                                          color: blue3F9D,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),
                                  const Divider(height: 1, color: greyEAED),
                                  const SizedBox(height: 12),
                                  Builder(
                                    builder: (context) {
                                      final perms = staffValue.adminPermissions;
                                      if (perms.isEmpty) {
                                        return Text(
                                          "No permissions specified",
                                          style: GoogleFonts.poppins(
                                              fontSize: 13, color: grey7070),
                                        );
                                      }

                                      final modulesList = isHeadCashier
                                          ? headCashierPermissionModules
                                          : adminPermissionModules;

                                      final modulesWithPerms = <Widget>[];
                                      perms.forEach((modKey, actionsMap) {
                                        final activeActions = actionsMap.entries
                                            .where((e) => e.value == true)
                                            .map((e) => getActionLabel(e.key))
                                            .toList();

                                        if (activeActions.isNotEmpty) {
                                          final modTitle = modulesList
                                              .firstWhere(
                                                (m) => m.key == modKey,
                                                orElse: () => PermissionModule(
                                                  key: modKey,
                                                  title: getActionLabel(modKey),
                                                  actions: [],
                                                ),
                                              )
                                              .title;

                                          modulesWithPerms.add(
                                            Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 6.0),
                                              child: Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  SizedBox(
                                                    width: 180,
                                                    child: Text(
                                                      modTitle,
                                                      style:
                                                          GoogleFonts.poppins(
                                                        fontSize: 13,
                                                        fontWeight: wt600,
                                                        color: black0000,
                                                      ),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: Wrap(
                                                      spacing: 6,
                                                      runSpacing: 4,
                                                      children: activeActions
                                                          .map((actName) {
                                                        return Container(
                                                          padding:
                                                              const EdgeInsets
                                                                  .symmetric(
                                                                  horizontal: 8,
                                                                  vertical: 3),
                                                          decoration:
                                                              BoxDecoration(
                                                            color: blue3F9D
                                                                .withOpacity(
                                                                    0.08),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        6),
                                                            border: Border.all(
                                                                color: blue3F9D
                                                                    .withOpacity(
                                                                        0.2)),
                                                          ),
                                                          child: Text(
                                                            actName,
                                                            style: GoogleFonts
                                                                .poppins(
                                                              fontSize: 11,
                                                              fontWeight: wt500,
                                                              color: blue3F9D,
                                                            ),
                                                          ),
                                                        );
                                                      }).toList(),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          );
                                        }
                                      });

                                      if (modulesWithPerms.isEmpty) {
                                        return Text(
                                          "No active permissions granted",
                                          style: GoogleFonts.poppins(
                                              fontSize: 13, color: grey7070),
                                        );
                                      }

                                      return Column(
                                        children: modulesWithPerms,
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ],
                          SizedBox(height: 24),
                          // Row(
                          //   children: [
                          //     Expanded(
                          //       child: SecondaryButton_Widget(
                          //         text: 'Cancel',
                          //         onPressed: () {
                          //           Navigator.pop(context);
                          //         },
                          //       ),
                          //     ),
                          //     SizedBox(width: 16),
                          //     Expanded(
                          //       child: PrimaryButton_Widget(
                          //         text: 'Edit',
                          //         onPressed: () {
                          //         callNext(StaffEditPage(), context);
                          //         },
                          //       ),
                          //     ),
                          //   ],
                          // ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
