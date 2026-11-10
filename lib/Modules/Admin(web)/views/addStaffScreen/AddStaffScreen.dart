import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/views/addStaffScreen/widgets/TextField.dart';
import 'package:riviere/Modules/Admin(web)/views/addStaffScreen/widgets/admin_permissions_dialog.dart';
import 'package:riviere/Modules/Admin(web)/views/addStaffScreen/widgets/head_cashier_region_selection.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../controllers/admin_controllers.dart';

class AddStaffPage extends StatelessWidget {
  AddStaffPage({super.key});
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: AppBar(
        backgroundColor: whiteF4F4,
        title: Text_Widget(
          text: "Add Staff",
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
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Consumer<AdminProvider>(
                      builder: (context1, staffValue, child) => Column(
                        children: [
                          // Container(
                          //   decoration: BoxDecoration(
                          //     borderRadius: BorderRadius.circular(30),
                          //     color: Colors.white,
                          //   ),
                          //   height: 120,
                          //   width: 120,
                          //   child: Center(
                          //     child: staffValue.selectedStaffImage == null
                          //         ? const Icon(
                          //             size: 55,
                          //             Icons.person,
                          //             color: greyEAED,
                          //           )
                          //         : ClipRRect(
                          //             borderRadius: BorderRadius.circular(30),
                          //             child: Image.memory(
                          //               staffValue.selectedStaffImage!,
                          //               width: 120,
                          //               height: 120,
                          //               fit: BoxFit.fill,
                          //             ),
                          //           ),
                          //   ),
                          // ),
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
                                staffValue.selectedStaffImage == null
                                    ? const Icon(
                                  size: 55,
                                  Icons.person,
                                  color: greyEAED,
                                )
                                    : ClipRRect(
                                  borderRadius: BorderRadius.circular(30),
                                  child: Image.memory(
                                    staffValue.selectedStaffImage!,
                                    width: 120,
                                    height: 120,
                                    fit: BoxFit.cover,
                                  ),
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
                                      child: CircularProgressIndicator(
                                          color: Colors.red),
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
                              padding: const EdgeInsets.symmetric(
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

                          const SizedBox(height: 16),
                          // Dynamic form fields: 2 per row, based on role
                          Builder(
                            builder: (context) {
                              final role =
                              staffValue.selectedJobRole.toLowerCase();
                              final isRegionRequired = ![
                                "admin",
                                "customer care",
                                "customer care manager",
                                "finance manager",
                                "general manager"
                              ].contains(role);
                              final isRouteRequired = [
                                "driver",
                                "salesman",
                                "sales executive"
                              ].contains(role);
                              final isPasswordRequired = [
                                "customer care",
                                "customer care manager",
                              ].contains(role.toLowerCase());
                              final isSectionRequired =
                                  staffValue.showSectionDropdown;

                              // --- Field Widgets ---

                              // 1. Job Role
                              final jobRoleField = Column(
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
                                                value: categoryProvider
                                                    .selectedJobRole
                                                    .isNotEmpty
                                                    ? categoryProvider
                                                    .selectedJobRole
                                                    : null,
                                                hint: const Text(
                                                    "Select JobRole",
                                                    style: TextStyle(
                                                        color: Colors.black)),
                                                items: value.jobRollModelList
                                                    .map((region) {
                                                  return DropdownMenuItem<
                                                      String>(
                                                    value: region.jobRollTitle,
                                                    child: Text(
                                                        region.jobRollTitle,
                                                        style: const TextStyle(
                                                            fontSize: 16,
                                                            color:
                                                            Colors.black)),
                                                  );
                                                }).toList(),
                                                onChanged: categoryProvider
                                                    .jobRoleEditable
                                                    ? (value) {
                                                  categoryProvider
                                                      .updateJobRole(
                                                      value!);
                                                }
                                                    : null,
                                                icon: const Icon(
                                                    Icons
                                                        .keyboard_arrow_down_outlined,
                                                    color: Colors.black),
                                              ),
                                            );
                                          },
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              );

                              // 2. Region
                              final regionField = Column(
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
                                                  color: Colors.grey)),
                                          TextSpan(
                                              text: '*',
                                              style: TextStyle(
                                                  fontSize: 12,
                                                  color: Colors.red)),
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
                                        vertical: 3, horizontal: 8),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    child: Consumer<AdminProvider>(
                                      builder:
                                          (context, categoryProvider, child) {
                                        final isMultiRegionRole = [
                                          "head cashier",
                                          "branch manager",
                                          "fleet manager",
                                        ].contains(categoryProvider
                                            .selectedJobRole
                                            .toLowerCase());
                                        if (isMultiRegionRole) {
                                          return HeadCashierRegionMultiSelect(
                                            enabled: categoryProvider.regionEditable,
                                          );
                                        }
                                        return DropdownButtonHideUnderline(
                                          child: DropdownButton<String>(
                                            dropdownColor: Colors.white,
                                            value: categoryProvider
                                                    .selectedRegion.isNotEmpty
                                                ? categoryProvider
                                                    .selectedRegion
                                                : null,
                                            hint: const Text("Select Region",
                                                style: TextStyle(
                                                    color: Colors.black)),
                                            items: categoryProvider
                                                .regionModelList
                                                .map((region) {
                                              return DropdownMenuItem<String>(
                                                value: region.regionName,
                                                child: Text(region.regionName,
                                                    style: const TextStyle(
                                                        fontSize: 16,
                                                        color: Colors.black)),
                                              );
                                            }).toList(),
                                            onChanged: categoryProvider
                                                    .regionEditable
                                                ? (value) {
                                                    categoryProvider
                                                        .updateRegion(
                                                            value!, context);
                                                  }
                                                : null,
                                            icon: const Icon(
                                                Icons
                                                    .keyboard_arrow_down_outlined,
                                                color: Colors.black),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              );

                              // 3. Employee ID
                              final employeeIdField =
                              buildTextFieldAddStaffNoValidation(
                                'Employee ID',
                                'Enter employee id',
                                staffValue.staffEmployeeIdController,
                              );

                              // 4. Route
                              final routeField = Consumer<AdminProvider>(
                                builder: (context, provider, child) {
                                  return Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding:
                                        const EdgeInsets.only(left: 8.0),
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
                                        ),
                                        child: provider.selectedRegion.isEmpty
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
                                          List<String> filteredRoutes =
                                          provider.routeDetailsList
                                              .where((route) =>
                                          route.region ==
                                              provider
                                                  .selectedRegion)
                                              .map((route) =>
                                          route.routeNo)
                                              .toList();

                                          if (filteredRoutes.isEmpty) {
                                            return Padding(
                                              padding:
                                              const EdgeInsets.all(
                                                  8.0),
                                              child: Text(
                                                  "No routes available for ${provider.selectedRegion}",
                                                  style: TextStyle(
                                                      color: Colors
                                                          .grey[600],
                                                      fontSize: 14)),
                                            );
                                          }

                                          return Padding(
                                            padding: const EdgeInsets
                                                .symmetric(vertical: 3),
                                            child: provider
                                                .selectedJobRole
                                                .toLowerCase() ==
                                                "sales executive"
                                                ? InkWell(
                                              onTap: () async {
                                                String searchQuery = '';
                                                List<String> tempSelected =
                                                List<String>.from(
                                                    provider.selectedRoutes);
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
                                                              onPressed: () =>
                                                                  Navigator.pop(
                                                                      ctx),
                                                              child: const Text(
                                                                  'Cancel'),
                                                            ),
                                                            ElevatedButton(
                                                              onPressed: () {
                                                                provider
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
                                                        provider.selectedRoutes
                                                            .isNotEmpty
                                                            ? provider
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
                                                provider.selectedRoutes.isNotEmpty
                                                    ? provider.selectedRoutes.first
                                                    : null;
                                                await showDialog(
                                                  context: context,
                                                  builder: (ctx) {
                                                    return StatefulBuilder(
                                                      builder: (ctx, setState) {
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
                                                                    setState(() {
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
                                                                          setState(() {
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
                                                              onPressed: () =>
                                                                  Navigator.pop(ctx),
                                                              child: const Text('Cancel',),
                                                            ),
                                                            ElevatedButton(
                                                              onPressed: () {
                                                                if (selected != null) {
                                                                  provider.updateRoutes([selected!]);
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
                                                        provider.selectedRoutes.isNotEmpty
                                                            ? provider.selectedRoutes.first
                                                            : 'Select Route',
                                                        style: TextStyle(
                                                          color: provider.selectedRoutes.isNotEmpty
                                                              ? Colors.black
                                                              : Colors.black,
                                                          fontSize: 14,
                                                        ),
                                                        overflow: TextOverflow.ellipsis,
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
                                },
                              );

                              // 5. First Name and Last Name
                              final firstNameField =
                              buildTextFieldAddStaffValidator(
                                'First Name',
                                'Enter first name',
                                staffValue.staffFirstNameController,
                                isInteger: false,
                              );

                              final lastNameField =
                              buildTextFieldAddStaffNoValidation(
                                'Last Name',
                                'Enter last name',
                                staffValue.staffLastNameController,
                                isInteger: false,
                                isRequired: false,
                              );

                              // 5.5 User Name (Customer Care)
                              final userNameField =
                              buildTextFieldAddStaffValidator(
                                'User Name',
                                'Enter user name',
                                staffValue.staffUserNameController,
                                isInteger: false,
                                allowAlphaNumeric: true,
                              );

                              // 6. Staff Password
                              final passwordField =
                              buildTextFieldAddStaffValidator(
                                'Staff Password',
                                'Enter Password',
                                staffValue.staffPasswordController,
                                isInteger: false,
                                allowAlphaNumeric: true,
                              );

                              // 7. Route Section
                              final routeSectionField = Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(left: 8.0),
                                    child: RichText(
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                              text: 'Route Section',
                                              style: TextStyle(
                                                  fontSize: 12,
                                                  color: Colors.grey[600])),
                                          const TextSpan(
                                              text: ' *',
                                              style: TextStyle(
                                                  fontSize: 12,
                                                  color: Colors.red)),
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
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    child: DropdownButtonHideUnderline(
                                      child: DropdownButton<String>(
                                        dropdownColor: Colors.white,
                                        value: staffValue
                                            .selectedSection.isNotEmpty
                                            ? staffValue.selectedSection
                                            : null,
                                        hint: const Text("Select Section",
                                            style:
                                            TextStyle(color: Colors.black)),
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
                              );
                              final isCustomerCare = [
                                "customer care",
                                "customer care manager",
                              ].contains(staffValue.selectedJobRole.toLowerCase());
                              // 8. Phone Number
                              final phoneField = Column(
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
                                                  color: Colors.grey[600])),
                                          if (!isCustomerCare)
                                          const TextSpan(
                                              text: ' *',
                                              style: TextStyle(
                                                  fontSize: 12,
                                                  color: Colors.red)),
                                        ],
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Container(
                                    margin: const EdgeInsets.symmetric(
                                        horizontal: 4),
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    child: TextFormField(
                                      inputFormatters: [
                                        FilteringTextInputFormatter.digitsOnly,
                                        LengthLimitingTextInputFormatter(15)
                                      ],
                                      controller:
                                      staffValue.staffPhoneNumberController,
                                      keyboardType: TextInputType.number,
                                      decoration: const InputDecoration(
                                        contentPadding:
                                        EdgeInsets.only(left: 0),
                                        hintText: "Enter phone number",
                                        border: OutlineInputBorder(
                                            borderSide: BorderSide.none),
                                      ),
                                      autovalidateMode:
                                      AutovalidateMode.onUserInteraction,
                                      validator: (value) {
                                        if (!isCustomerCare && (value == null || value.isEmpty)) {
                                          return 'Please enter mobile number';
                                        }
                                        if (value!.length < 7)
                                          return 'Mobile number must be at least 7 digits';
                                        if (value.length > 15)
                                          return 'Mobile number cannot exceed 15 digits';
                                        if (!RegExp(r'^[0-9]+$')
                                            .hasMatch(value))
                                          return 'Please enter a valid number';
                                        return null;
                                      },
                                    ),
                                  ),
                                ],
                              );

                              // 9. Emirates ID
                              final emiratesIdField =
                              buildTextFieldAddStaffNoValidation(
                                'Emirates ID',
                                'Enter emirates id',
                                staffValue.staffEmiratesIdController,
                                isRequired: false,
                              );

                              final customerCareTypeField = Column(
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
                                          value: staffValue.selectedCustomerCareType.isNotEmpty
                                              ? staffValue.selectedCustomerCareType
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
                                              staffValue.updateCustomerCareType(val);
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
                                );

                              // Build ordered list of fields based on role
                              final List<Widget> fields = [
                                jobRoleField,
                                if (staffValue.selectedJobRole.toLowerCase() == "customer care") customerCareTypeField,
                                if (isRegionRequired) regionField,
                                employeeIdField,
                                if (isRouteRequired) routeField,
                                firstNameField,
                                lastNameField,
                                if (isCustomerCare) userNameField,
                                if (isPasswordRequired) passwordField,
                                if (isSectionRequired) routeSectionField,
                                phoneField,
                                emiratesIdField,
                              ];

                              // Pair fields into rows of 2
                              final List<Widget> rows = [];
                              for (int i = 0; i < fields.length; i += 2) {
                                if (i > 0) rows.add(const SizedBox(height: 14));
                                rows.add(
                                  Row(
                                    children: [
                                      Expanded(child: fields[i]),
                                      const SizedBox(width: 16),
                                      Expanded(
                                        child: (i + 1 < fields.length)
                                            ? fields[i + 1]
                                            : const SizedBox(),
                                      ),
                                    ],
                                  ),
                                );
                              }

                              return Column(children: rows);
                            },
                          ),
                          // WhatsApp checkbox
                          const SizedBox(height: 14),
                          Consumer<AdminProvider>(
                            builder: (context, value, child) {
                              return Row(
                                children: [
                                  Expanded(
                                    child: Row(
                                      children: [
                                        Transform.scale(
                                          scale: 0.9,
                                          child: Checkbox(
                                            value: value.isSameAsMobileTwo,
                                            onChanged: (bool? value1) {
                                              value.toggleSameAsMobileTwo(value1!);
                                              if (value1) {
                                                staffValue.staffWhatsappController
                                                    .text =
                                                    staffValue
                                                        .staffPhoneNumberController
                                                        .text;
                                              } else {
                                                staffValue.staffWhatsappController
                                                    .clear();
                                              }
                                            },
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                              BorderRadius.circular(4.0),
                                            ),
                                            activeColor: blue3F9D,
                                            checkColor: Colors.white,
                                            side: const BorderSide(color: grey9F9F),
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
                                    ),
                                  ),
                                  const SizedBox(width: 35),
                                  Expanded(
                                    child: Row(
                                      children: [
                                        Text(
                                          value.isDeactivatedInAddStaff
                                              ? "Deactivated staff"
                                              : "Deactivate staff",
                                          style: const TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w500,
                                              color: Colors.red),
                                        ),
                                        const SizedBox(width: 30),
                                        GestureDetector(
                                          onTap: () {
                                            value.toggleAddStaffDeactivation(
                                                !value.isDeactivatedInAddStaff);
                                          },
                                          child: Container(
                                            margin:
                                                const EdgeInsets.only(left: 8),
                                            width: 24,
                                            height: 24,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: value.isDeactivatedInAddStaff
                                                  ? Colors.red
                                                  : Colors.white,
                                              border: Border.all(
                                                color: Colors.red,
                                                width: 2,
                                              ),
                                            ),
                                            child: value.isDeactivatedInAddStaff
                                                ? const Icon(
                                                    Icons.check,
                                                    size: 16,
                                                    color: Colors.white,
                                                  )
                                                : null,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                          const SizedBox(height: 14),
                          Builder(
                            builder: (context) {
                              final isCustomerCare = [
                                "customer care",
                                "customer care manager",
                              ].contains(staffValue.selectedJobRole.toLowerCase());
                              return Row(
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
                                                        color: Colors.grey[600])),
                                                if(!isCustomerCare)
                                                const TextSpan(
                                                    text: ' *',
                                                    style: TextStyle(
                                                        fontSize: 12,
                                                        color: Colors.red)),
                                              ],
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Container(
                                          margin: const EdgeInsets.symmetric(
                                              horizontal: 4),
                                          padding: const EdgeInsets.all(8),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(14),
                                          ),
                                          child: TextFormField(
                                            inputFormatters: [
                                              FilteringTextInputFormatter
                                                  .digitsOnly,
                                              LengthLimitingTextInputFormatter(15)
                                            ],
                                            controller:
                                            staffValue.staffWhatsappController,
                                            keyboardType: TextInputType.number,
                                            decoration: const InputDecoration(
                                              contentPadding:
                                              EdgeInsets.only(left: 0),
                                              hintText: "Enter whatsapp number",
                                              border: OutlineInputBorder(
                                                  borderSide: BorderSide.none),
                                            ),
                                            autovalidateMode:
                                            AutovalidateMode.onUserInteraction,
                                            validator: (value) {
                                              if (!isCustomerCare && (value == null || value.isEmpty)) {
                                                return 'Please enter mobile number';
                                              }
                                              if (value!.length < 7)
                                                return 'Mobile number must be at least 7 digits';
                                              if (value.length > 15)
                                                return 'Mobile number cannot exceed 15 digits';
                                              if (!RegExp(r'^[0-9]+$')
                                                  .hasMatch(value))
                                                return 'Please enter a valid number';
                                              return null;
                                            },
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  const Expanded(child: SizedBox()),
                                ],
                              );
                            }
                          ),
                          const SizedBox(height: 24),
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
                              const SizedBox(width: 16),
                              // Expanded(
                              //   child: ElevatedButton(
                              //     autofocus: true,
                              //     onPressed: staffValue.isStaffLoading
                              //         ? null
                              //         : () async {
                              //       final isRouteRequired = [
                              //         "driver",
                              //         "salesman",
                              //         "sales executive"
                              //       ].contains(staffValue.selectedJobRole.toLowerCase());
                              //       final isRegionNotRequired = [
                              //         "admin",
                              //         "customer care",
                              //         "customer care manager",
                              //         "finance manager",
                              //         "general manager",
                              //         "admin",
                              //       ].contains(staffValue.selectedJobRole.toLowerCase());
                              //
                              //
                              //       final isAnyFieldEmpty =
                              //           staffValue.staffEmployeeIdController.text.isEmpty ||
                              //               staffValue.staffEmiratesIdController.text.isEmpty ||
                              //               staffValue.selectedJobRole == "Select JobRole" ||
                              //               (isRouteRequired && staffValue.selectedRoutes.isEmpty) ||
                              //               staffValue.staffNameController.text.isEmpty ||
                              //               staffValue.staffPhoneNumberController.text.isEmpty ||
                              //               staffValue.staffWhatsappController.text.isEmpty ||
                              //               ( !isRegionNotRequired&& staffValue.selectedRegion.isEmpty) ||
                              //               staffValue.selectedEmployeeType.isEmpty;
                              //
                              //       if (isAnyFieldEmpty) {
                              //         ScaffoldMessenger.of(context).showSnackBar(
                              //           const SnackBar(
                              //             content: Text('Please fill all fields!'),
                              //             backgroundColor: Colors.red,
                              //           ),
                              //         );
                              //         return;
                              //       }
                              //
                              //       try {
                              //         // Show loading state
                              //         staffValue.isStaffLoading = true;
                              //         staffValue.notifyListeners();
                              //
                              //         // Check EMP_ID and PHONE_NUMBER existence in parallel
                              //         final results = await Future.wait([
                              //           staffValue.checkEmpIdExists(
                              //               staffValue.staffEmployeeIdController.text),
                              //           staffValue.checkPhoneExists(
                              //               staffValue.staffPhoneNumberController.text),
                              //         ]);
                              //
                              //         final empIdCheck = results[0];
                              //         final phoneCheck = results[1];
                              //
                              //         if (empIdCheck != null) {
                              //           ScaffoldMessenger.of(context).showSnackBar(
                              //             SnackBar(
                              //               content: Text(empIdCheck),
                              //               backgroundColor: Colors.red,
                              //             ),
                              //           );
                              //           return;
                              //         }
                              //
                              //         if (phoneCheck != null) {
                              //           ScaffoldMessenger.of(context).showSnackBar(
                              //             SnackBar(
                              //               content: Text(phoneCheck),
                              //               backgroundColor: Colors.red,
                              //             ),
                              //           );
                              //           return;
                              //         }
                              //         await staffValue.addStaffDetails(context, "Admin");
                              //         staffValue.clearStaffField();
                              //       } catch (e) {
                              //         ScaffoldMessenger.of(context).showSnackBar(
                              //           SnackBar(
                              //             content: Text('Error: $e'),
                              //             backgroundColor: Colors.red,
                              //           ),
                              //         );
                              //       } finally {
                              //         staffValue.isStaffLoading = false;
                              //         staffValue.notifyListeners();
                              //       }
                              //     },
                              //     style: ElevatedButton.styleFrom(
                              //       elevation: 0,
                              //       backgroundColor: blue3F9D,
                              //       fixedSize: const Size(177, 41),
                              //       side: const BorderSide(color: Colors.transparent),
                              //     ),
                              //     child: staffValue.isStaffLoading
                              //         ? const SizedBox(
                              //       width: 20,
                              //       height: 20,
                              //       child: CircularProgressIndicator(
                              //         color: Colors.white,
                              //         strokeWidth: 2.5,
                              //       ),
                              //     )
                              //         : Text(
                              //       "Add",
                              //       style: GoogleFonts.poppins(
                              //         textStyle: TextStyle(
                              //           color: whiteFFFF,
                              //           fontWeight: wt600,
                              //           fontSize: 14,
                              //         ),
                              //       ),
                              //     ),
                              //   ),
                              // ),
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
                                    ].contains(staffValue.selectedJobRole
                                        .toLowerCase());

                                    final isRegionNotRequired = [
                                      "admin",
                                      "customer care",
                                      "customer care manager",
                                      "finance manager",
                                      "general manager",
                                      "admin",
                                    ].contains(staffValue.selectedJobRole
                                        .toLowerCase());
                                    final isCustomerCare = [
                                      "customer care",
                                      "customer care manager",
                                    ].contains(staffValue.selectedJobRole.toLowerCase());
                                    // ✅ Removed photo mandatory check
                                    final isAnyFieldEmpty = staffValue
                                        .staffEmployeeIdController
                                        .text
                                        .isEmpty ||
                                        // staffValue
                                        //     .staffEmiratesIdController
                                        //     .text
                                        //     .isEmpty ||
                                        staffValue.selectedJobRole ==
                                            "Select JobRole" ||
                                         staffValue.staffFirstNameController
                                             .text.isEmpty ||
                                         (isCustomerCare &&
                                            staffValue.staffUserNameController.text.isEmpty) ||
                                         (isCustomerCare &&
                                            staffValue.staffPasswordController.text.isEmpty) ||
                                        (!isCustomerCare &&
                                            staffValue.staffPhoneNumberController.text.isEmpty) ||
                                        (!isCustomerCare &&
                                            staffValue.staffWhatsappController.text.isEmpty) ||
                                        (!isRegionNotRequired &&
                                            (["head cashier", "branch manager", "fleet manager"]
                                                    .contains(staffValue.selectedJobRole.toLowerCase())
                                                ? staffValue.selectedHeadCashierRegions.isEmpty
                                                : staffValue.selectedRegion.isEmpty)) ||
                                        staffValue
                                            .selectedEmployeeType.isEmpty ||
                                        (staffValue.selectedJobRole.toLowerCase() == "customer care" &&
                                            staffValue.selectedCustomerCareType.isEmpty);

                                    if (isAnyFieldEmpty) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                              'Please fill all fields!'),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                      return;
                                    }

                                    try {
                                      staffValue.isStaffLoading = true;
                                      staffValue.notifyListeners();

                                      // Parallel check for EMP_ID and PHONE_NUMBER
                                      final results = await Future.wait([
                                        staffValue.checkEmpIdExists(
                                            staffValue
                                                .staffEmployeeIdController
                                                .text),
                                        staffValue.checkPhoneExists(
                                            staffValue
                                                .staffPhoneNumberController
                                                .text),
                                      ]);

                                      final empIdCheck = results[0];
                                      final phoneCheck = results[1];

                                      if (empIdCheck != null) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text(empIdCheck),
                                            backgroundColor: Colors.red,
                                          ),
                                        );
                                        return;
                                      }

                                      if (isCustomerCare) {
                                        final userNameCheck =
                                            await staffValue.checkUserNameExists(
                                          staffValue.staffUserNameController.text
                                              .trim(),
                                        );
                                        if (userNameCheck != null) {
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
                                      //
                                      // if (phoneCheck != null) {
                                      //   ScaffoldMessenger.of(context)
                                      //       .showSnackBar(
                                      //     SnackBar(
                                      //       content: Text(phoneCheck),
                                      //       backgroundColor: Colors.red,
                                      //     ),
                                      //   );
                                      //   return;
                                      // }
                                      if (!isCustomerCare &&
                                          staffValue.staffPhoneNumberController.text.isNotEmpty) {
                                        if (phoneCheck != null) {
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            SnackBar(
                                              content: Text(phoneCheck),
                                              backgroundColor: Colors.red,
                                            ),
                                          );
                                          return;
                                        }
                                      }

                                      // ✅ Allow adding even if image is not selected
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
                                                      await staffValue.addStaffDetails(context, "Admin");
                                                      staffValue.clearStaffField();
                                                      staffValue.selectedStaffImage = null;
                                                      staffValue.notifyListeners();
                                                    } catch (e) {
                                                      if (context.mounted) {
                                                        ScaffoldMessenger.of(context).showSnackBar(
                                                          SnackBar(
                                                            content: Text('Error: $e'),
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
                                                      await staffValue.addStaffDetails(context, "Admin");
                                                      staffValue.clearStaffField();
                                                      staffValue.selectedStaffImage = null;
                                                      staffValue.notifyListeners();
                                                    } catch (e) {
                                                      if (context.mounted) {
                                                        ScaffoldMessenger.of(context).showSnackBar(
                                                          SnackBar(
                                                            content: Text('Error: $e'),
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
                                        await staffValue.addStaffDetails(
                                            context, "Admin");

                                        // ✅ Clear all fields (photo optional)
                                        staffValue.clearStaffField();
                                        staffValue.selectedStaffImage =
                                        null;
                                        staffValue.notifyListeners();
                                      }
                                    } catch (e) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text('Error: $e'),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                    } finally {
                                      staffValue.isStaffLoading = false;
                                      staffValue.notifyListeners();
                                    }
                                  },
                                  style: ElevatedButton.styleFrom(
                                    elevation: 0,
                                    backgroundColor: blue3F9D,
                                    fixedSize: const Size(177, 41),
                                    side: const BorderSide(
                                        color: Colors.transparent),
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
                                    "Add",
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

                              // Expanded(
                              //                     child: ElevatedButton(
                              //                       autofocus: true,
                              //                       onPressed: () async {
                              //                         bool isRouteRequired = [
                              //                         "driver",
                              //                         "salesman",
                              //                         "sales executive"
                              //                       ].contains(staffValue.selectedJobRole.toLowerCase());
                              //
                              //                         if (staffValue.staffEmployeeIdController.text.isEmpty ||
                              //                             staffValue.staffEmiratesIdController.text.isEmpty ||
                              //
                              //                             staffValue.selectedJobRole == "Select JobRole" ||
                              //                             (isRouteRequired && staffValue.selectedRoutes.isEmpty) ||
                              //                             staffValue.staffNameController.text.isEmpty ||
                              //                             staffValue.staffPhoneNumberController.text.isEmpty ||
                              //                             staffValue.staffWhatsappController.text.isEmpty ||
                              //                             staffValue.selectedRegion.isEmpty ||
                              //                             staffValue.selectedEmployeeType.isEmpty ) {
                              //                           ScaffoldMessenger.of(context).showSnackBar(
                              //                             const SnackBar(
                              //                               content: Text('Please fill all fields!'),
                              //                               backgroundColor: Colors.red,
                              //                             ),
                              //                           );
                              //                         }
                              //                         else {
                              //                           String? empIdCheck;
                              //                           String? phoneCheck;
                              //
                              //                           print("Checking EMP_ID and PHONE_NUMBER in database...");
                              //
                              //                           // Check EMP_ID
                              //                           empIdCheck = await staffValue.checkEmpIdExists(
                              //                             staffValue.staffEmployeeIdController.text,
                              //                           );
                              //
                              //                           // Check PHONE_NUMBER
                              //                           phoneCheck = await staffValue.checkPhoneExists(
                              //                             staffValue.staffPhoneNumberController.text,
                              //                           );
                              //
                              //                           if (empIdCheck != null) {
                              //                             ScaffoldMessenger.of(context).showSnackBar(
                              //                               SnackBar(
                              //                                 content: Text(empIdCheck), // "EMP ID already exists"
                              //                                 backgroundColor: Colors.red,
                              //                               ),
                              //                             );
                              //                             return; // Stop further execution
                              //                           }
                              //
                              //                           if (phoneCheck != null) {
                              //                             ScaffoldMessenger.of(context).showSnackBar(
                              //                               SnackBar(
                              //                                 content: Text(phoneCheck), // "Phone number already exists"
                              //                                 backgroundColor: Colors.red,
                              //                               ),
                              //                             );
                              //                             return; // Stop further execution
                              //                           }
                              //
                              //                           // If both checks passed
                              //                           await staffValue.addStaffDetails(context,"Admin");
                              //                           staffValue.clearStaffField();
                              //                           finish(context);
                              //                           ScaffoldMessenger.of(context).showSnackBar(
                              //                             const SnackBar(
                              //                               content: Text('Staff details added successfully!'),
                              //                               backgroundColor: Colors.green,
                              //                             ),
                              //                           );
                              //                         }
                              //
                              //
                              //                       },
                              //                       style: ElevatedButton.styleFrom(
                              //                           elevation: 0,
                              //                           backgroundColor: blue3F9D,
                              //                           fixedSize: const Size(177,  41),
                              //                           side: const BorderSide(color:  Colors.transparent)),
                              //                       child: staffValue.isStaffLoading?const CircularProgressIndicator(color: Colors.white,):Text("Add",
                              //                           style: GoogleFonts.poppins(
                              //                             textStyle: TextStyle(
                              //                                 color:  whiteFFFF,
                              //                                 fontWeight:  wt600,
                              //                                 fontSize:  14),
                              //                           )),
                              //                     ),
                              //                   ),
                              ///
                              // Expanded(
                              //   child: PrimaryButton_Widget(
                              //     text: 'Add',
                              //     onPressed: () async {
                              //       if (staffValue.staffEmployeeIdController.text.isEmpty ||
                              //           staffValue.staffEmiratesIdController
                              //               .text.isEmpty ||
                              //           staffValue.selectedJobRole ==
                              //               "Select JobRole" ||
                              //           staffValue.selectedRoutes.isEmpty ||
                              //           staffValue
                              //               .staffNameController.text.isEmpty ||
                              //           staffValue.staffPhoneNumberController
                              //               .text.isEmpty ||
                              //           staffValue.staffWhatsappController.text
                              //               .isEmpty ||
                              //           staffValue.selectedRegion.isEmpty ||
                              //           staffValue
                              //               .selectedEmployeeType.isEmpty ||
                              //           staffValue.selectedStaffImage == null) {
                              //         ScaffoldMessenger.of(context)
                              //             .showSnackBar(
                              //           SnackBar(
                              //             content:
                              //                 Text('Please fill all fields!'),
                              //             backgroundColor: Colors.red,
                              //           ),
                              //         );
                              //       } else {
                              //         await staffValue.addStaffDetails(context);
                              //         Navigator.pop(context);
                              //         staffValue.clearStaffField();
                              //         ScaffoldMessenger.of(context)
                              //             .showSnackBar(
                              //           SnackBar(
                              //             content: Text(
                              //                 'Staff details added successfully!'),
                              //             backgroundColor: Colors.green,
                              //           ),
                              //         );
                              //       }
                              //     },
                              //   ),
                              // ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
