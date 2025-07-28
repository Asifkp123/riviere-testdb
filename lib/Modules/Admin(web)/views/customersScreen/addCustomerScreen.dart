import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Admin(web)/models/adminModels.dart';
import 'package:riviere/Modules/Admin(web)/utils/customer_validator.dart';
import 'package:riviere/Modules/Admin(web)/widgets/custom_dropdown_for_add_customer.dart';
import 'package:riviere/Modules/Admin(web)/widgets/keyboardAutoCompleteTextField.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/storeOperator/showAddStoreOperatorDialog.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/enableSwitch_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AddCustomerScreen extends StatefulWidget {
  final String adminName;
  final String adminPhone;
  final CustomerDetails? existingCustomer;
  final bool isEditing;

  const AddCustomerScreen({
    super.key,
    required this.adminName,
    required this.adminPhone,
    this.existingCustomer,
    this.isEditing = false,
  });

  @override
  State<AddCustomerScreen> createState() => _AddCustomerScreenState();
}

class _AddCustomerScreenState extends State<AddCustomerScreen> {
  @override
  void initState() {
    super.initState();
    if (widget.isEditing && widget.existingCustomer != null) {
      final databaseProvider = Provider.of<AdminProvider>(context, listen: false);
      final filterProvider = Provider.of<AdminWebProvider>(context, listen: false);
      final mainProvider = Provider.of<MainProvider>(context, listen: false);

      WidgetsBinding.instance.addPostFrameCallback((_) {
        print("feeeeeeeeeeeeeee");
        print(
            "DEBUG: Initializing edit mode, region: ${widget.existingCustomer!.region}, route: ${widget.existingCustomer!.routeNumber}");
        // Update provider state
        filterProvider.setSelectedFilter(widget.existingCustomer!.region ?? '');
        databaseProvider
            .updateRegionForAddRoute(widget.existingCustomer!.region ?? '');
        databaseProvider
            .updateRouteForAddCustomer(widget.existingCustomer!.routeNumber ?? '');
        // databaseProvider
        //     .updateLocation(widget.existingCustomer!.location ?? '');
        // databaseProvider
        //     .updateCustomerType(widget.existingCustomer!.customerType ?? '');
        databaseProvider
            .updateLocation(widget.existingCustomer!.location ?? '');
        databaseProvider
            .updateCustomerType(widget.existingCustomer!.customerType ?? '');
        databaseProvider
            .updateSupplier(widget.existingCustomer!.currentSupplier ?? '');
        databaseProvider
            .updateBuilding(widget.existingCustomer!.buildingName ?? '');

        // Initialize text controllers
        databaseProvider.customerNameControllerForAddCustomer.text =
            widget.existingCustomer!.customerName ?? '';
        databaseProvider.mobileNumberControllerForAddCustomer.text =
        widget.existingCustomer!.mobileNumbers.isNotEmpty
            ? widget.existingCustomer!.mobileNumbers[0]
            : widget.existingCustomer!.mobilenumber;

        databaseProvider.whatsappNumberControllerForAddCustomer.text =
        widget.existingCustomer!.whatsappNumber.isNotEmpty?
            widget.existingCustomer!.whatsappNumber[0] : '';
        databaseProvider.emailControllerForAddCustomer.text =
            widget.existingCustomer!.email ?? '';
        databaseProvider.streetNameControllerForAddCustomer.text =
            widget.existingCustomer!.streetName ?? '';
        databaseProvider.mainRoadControllerForAddCustomer.text =
            widget.existingCustomer!.mainRoad ?? '';
        databaseProvider.landMarkControllerForAddCustomer.text =
            widget.existingCustomer!.landMark ?? '';
        databaseProvider.buildingNameController.text =
            widget.existingCustomer!.buildingName ?? '';
        databaseProvider.buildingNumberControllerForAddCustomer.text =
            widget.existingCustomer!.buildingNumber ?? '';
        databaseProvider.floorControllerForAddCustomer.text =
            widget.existingCustomer!.floor ?? '';
        databaseProvider.roomNumberControllerForAddCustomer.text =
            widget.existingCustomer!.roomNumber ?? '';
        databaseProvider.weeklyConsumptionControllerForAddCustomer.text =
            widget.existingCustomer!.weeklyConsumption?.toString() ?? '';
        databaseProvider.currentWeeklyConsumptionControllerForAddCustomer.text =
            widget.existingCustomer!.currentWeeklyConsumption?.toString() ?? '';
        databaseProvider.numberOfDispenserControllerForAddCustomer.text =
            widget.existingCustomer!.numberOfDispensers?.toString() ?? '';
        databaseProvider.remarkControllerForAddCustomer.text =
            widget.existingCustomer!.remark ?? '';
        databaseProvider.buildingLocationControllerForAddCustomer.text =
            widget.existingCustomer!.buildingLocation ?? '';
        databaseProvider.bottlePrizeControllerForAddCustomer.text =
            widget.existingCustomer!.bottlePrice?.toString() ?? '';
        databaseProvider.currentSupplierController.text =
            widget.existingCustomer!.currentSupplier ?? ''
                '';

        ;
        databaseProvider.locatrionControllerForAddCustomer.text =
            widget.existingCustomer!.location ?? '';

        // Update checkbox states
        mainProvider.isBachelor = widget.existingCustomer!.isBachelor;
        mainProvider.isExistingCustomer =
            widget.existingCustomer!.isExistingCustomer;
        mainProvider.isSameAsMobile = widget.existingCustomer!.mobilenumber ==
            widget.existingCustomer!.whatsappNumber;
      });
    }
  }

  Widget buildTextField(TextEditingController controller, String label,
      String hint, FocusNode focusNode, FocusNode? nextFocus) {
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
        const SizedBox(height: 1),
        Container(
          width: double.infinity,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
          ),
          child: SizedBox(
            height: 30,
            child: TextField(
              controller: controller,
              focusNode: focusNode,
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.only(left: 0),
                hintText: hint,
                border: const OutlineInputBorder(borderSide: BorderSide.none),
              ),
              onSubmitted: (_) {
                if (nextFocus != null) {
                  nextFocus.requestFocus();
                }
              },
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final filterProvider = Provider.of<AdminWebProvider>(context);
    final databaseProvider = Provider.of<AdminProvider>(context);
    final mainProvider = Provider.of<MainProvider>(context, listen: false);

    // Create a focus node for the entire form
    final FocusNode formFocusNode = FocusNode();

    return KeyboardListener(
      autofocus: true,
      focusNode: formFocusNode,
      onKeyEvent: (KeyEvent event) {
        if (event is KeyDownEvent) {
          if (event.logicalKey == LogicalKeyboardKey.altLeft ||
              event.logicalKey == LogicalKeyboardKey.altRight) {
            databaseProvider.isAltPressed = true;
          } else if (event.logicalKey == LogicalKeyboardKey.controlLeft ||
              event.logicalKey == LogicalKeyboardKey.controlRight) {
            databaseProvider.isCtrlPressed = true;
          }

          // Define keyboard shortcuts
          if (databaseProvider.isAltPressed) {
            switch (event.logicalKey) {
              case LogicalKeyboardKey.keyS:
                _submitForm(context); // Alt + S to submit
                break;
              case LogicalKeyboardKey.keyC:
                databaseProvider.clearControllers(context); // Alt + C to clear
                break;
              case LogicalKeyboardKey.keyX:
                Navigator.pop(context); // Alt + X to exit
                break;
              case LogicalKeyboardKey.keyR:
                databaseProvider.customerNameFocus
                    .requestFocus(); // Alt + R to focus customer name
                break;
            }
          } else if (databaseProvider.isCtrlPressed) {
            switch (event.logicalKey) {
              case LogicalKeyboardKey.keyS:
                _submitForm(context); // Ctrl + S to submit
                break;
            }
          }
        } else if (event is KeyUpEvent) {
          if (event.logicalKey == LogicalKeyboardKey.altLeft ||
              event.logicalKey == LogicalKeyboardKey.altRight) {
            databaseProvider.isAltPressed = false;
          } else if (event.logicalKey == LogicalKeyboardKey.controlLeft ||
              event.logicalKey == LogicalKeyboardKey.controlRight) {
            databaseProvider.isCtrlPressed = false;
          }
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF4F4F4), // Replace whiteF4F4
        body: SingleChildScrollView(
          child: Center(
            child: Container(
              padding: const EdgeInsets.only(top: 16, right: 10, left: 10),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.topCenter,
                    child: Text(
                      widget.isEditing ? "Edit Customer" : "Add Customer",
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        width: 1300,
                        child: Container(
                          height: 45,
                          child: Consumer<AdminWebProvider>(
                            builder: (context, filterProvider, child) {
                              print(
                                  "DEBUG: Consumer rebuilding, selectedFilter: ${filterProvider.selectedFilter}");
                              return ListView.builder(
                                key: ValueKey(filterProvider.selectedFilter),
                                scrollDirection: Axis.horizontal,
                                itemCount: databaseProvider.regionList.length,
                                itemBuilder: (context, index) {
                                  final region = databaseProvider.regionList[index];
                                  final isSelected = filterProvider
                                      .selectedFilter
                                      .trim() ==
                                      region.regionName.trim();
                                  print(
                                      "Rendering region: ${region.regionName}, isSelected: $isSelected");
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 4),
                                    child: InkWell(
                                      onTap: () {
                                        print("Tapped region: ${region.regionName}");
                                        WidgetsBinding.instance
                                            .addPostFrameCallback((_) {
                                          filterProvider
                                              .setSelectedFilter(region.regionName);
                                          if (widget.isEditing) {
                                            databaseProvider
                                                .updateRegionForAddRoute(
                                                region.regionName);
                                          } else {
                                            databaseProvider
                                                .updateRegionForAddRoute(
                                                region.regionName);
                                          }
                                          print(
                                              "DEBUG: isSelected after tap: ${filterProvider.selectedFilter == region.regionName}");
                                        });
                                      },
                                      child: Container(
                                        width: 250,
                                        padding: const EdgeInsets.only(
                                            top: 8, bottom: 8, left: 16, right: 16),
                                        decoration: BoxDecoration(
                                          color: isSelected
                                              ? const Color(0xFF3F9DE0)
                                              : Colors.white,
                                          boxShadow: [
                                            BoxShadow(
                                              color:
                                              Colors.black.withOpacity(0.2),
                                              blurRadius: 6,
                                              spreadRadius: -0.25,
                                              offset: const Offset(0, 4),
                                            ),
                                          ],
                                          borderRadius: BorderRadius.circular(16),
                                        ),
                                        child: Center(
                                          child: Text(
                                            region.regionName,
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                              color: isSelected
                                                  ? Colors.white
                                                  : Colors.black,
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                          ),
                        ),
                      ),
                      Consumer<AdminProvider>(
                        builder: (context, databaseProvider, child) {
                          return CustomDropdownForAddCustomer(
                            width: 200,
                            title: '',
                            showTitle: false,
                            hintText: 'Customer Type',
                            focusNode: databaseProvider.customerTypeFocusNode,
                            nextFocusNode: databaseProvider.routeFocusNode,
                            options: databaseProvider.customerTypeNames,
                            initialValue: widget.isEditing
                                ? widget.existingCustomer!.customerType
                                : null,
                            onSelected: (String? selected) {
                              if (selected != null) {
                                databaseProvider.updateCustomerType(selected);
                              }
                            },
                          );
                        },
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Consumer<AdminProvider>(
                          builder: (context, databaseProvider, child) {
                            print(databaseProvider.selectedRegionForAddRoute +
                                "dddddddd regiond");
                            final routes = databaseProvider.getRouteNumbersForRegion(
                                databaseProvider.selectedRegionForAddRoute ??
                                    '');
                            return KeyboardAutocompleteTextField(
                              key: ValueKey(databaseProvider.selectedRouteForAddCustomer), // 🔁 Forces rebuild
                              width: MediaQuery.of(context).size.width / 3,
                              options: routes,
                              title: 'Route',
                              hintText: databaseProvider.selectedRouteForAddCustomer.isEmpty
                                  ? 'Select Route'
                                  : databaseProvider.selectedRouteForAddCustomer,
                              dropdownHeight: 250,
                              focusNode: databaseProvider.routeFocusNode,
                              nextFocusNode: databaseProvider.locationFocusNode,
                              autofocus: true,
                              onOptionSelected: (String selection) {
                                databaseProvider.updateRouteForAddCustomer(selection);
                              },
                            );

                          },
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: buildTextField(
                          databaseProvider.buildingLocationControllerForAddCustomer,
                          'Building Location',
                          '',
                          databaseProvider.buildingLocationFocus,
                          databaseProvider.streetNameFocus,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Consumer<AdminProvider>(
                          builder: (context, databaseProvider, child) {
                            final suppliers = databaseProvider.getSupplierNames();
                            return KeyboardAutocompleteTextField(
                              title: 'Current Suppliers',
                              width: MediaQuery.of(context).size.width / 3,
                              options: suppliers,
                              hintText: "Select Supplier",
                              dropdownHeight: 250,
                              focusNode: databaseProvider.currentSupplierFocusNode,
                              nextFocusNode:
                              databaseProvider.currentWeeklyConsumptionFocus,
                              autofocus: true,
                              initialValue: widget.isEditing
                                  ? widget.existingCustomer!.currentSupplier
                                  : null,
                              onOptionSelected: (String selection) {
                                databaseProvider.updateSupplier(selection);
                                databaseProvider.currentSupplierController.text =
                                    selection;
                              },
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Consumer<MainProvider>(
                        builder: (context, value, child) {
                          return Row(
                            children: [
                              Transform.scale(
                                scale: 0.9,
                                child: Checkbox(
                                  value: value.isBachelor,
                                  onChanged: (bool? value1) {
                                    value.toggleBachelor(value1!);
                                  },
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(4.0),
                                  ),
                                  activeColor: const Color(0xFF3F9DE0),
                                  checkColor: Colors.white,
                                  side: const BorderSide(color: Color(0xFF9F9F9F)),
                                ),
                              ),
                              Text(
                                'Bachelor',
                                style: GoogleFonts.poppins(
                                  textStyle: const TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                      Consumer<MainProvider>(
                        builder: (context, value, child) {
                          return Row(
                            children: [
                              Transform.scale(
                                scale: 0.9,
                                child: Checkbox(
                                  value: value.isExistingCustomer,
                                  onChanged: (bool? value1) {
                                    value.existingCustomer(value1!);
                                  },
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(4.0),
                                  ),
                                  activeColor: const Color(0xFF3F9DE0),
                                  checkColor: Colors.white,
                                  side: const BorderSide(color: Color(0xFF9F9F9F)),
                                ),
                              ),
                              Text(
                                'Existing Customer',
                                style: GoogleFonts.poppins(
                                  textStyle: const TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Consumer<AdminProvider>(
                    builder: (context, adminProvider, child) {
                      return Row(
                        children: [
                          Expanded(
                            child: Consumer<AdminProvider>(
                              builder: (context, adminProvider, child) {
                                final locations = databaseProvider
                                    .getLocationNamesForSelectedRouteAndRegion();
                                return KeyboardAutocompleteTextField(
                                  title: 'Location',
                                  width: MediaQuery.of(context).size.width / 3,
                                  options: locations,
                                  hintText: 'Select Location',
                                  dropdownHeight: 250,
                                  focusNode: databaseProvider.locationFocusNode,
                                  nextFocusNode: databaseProvider.customerNameFocus,
                                  autofocus: true,
                                  initialValue: widget.isEditing
                                      ? widget.existingCustomer!.location
                                      : null,
                                  onOptionSelected: (String selection) {
                                    databaseProvider.updateLocation(selection);
                                    databaseProvider
                                        .locatrionControllerForAddCustomer
                                        .text = selection;
                                  },
                                );
                              },
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: buildTextField(
                              adminProvider.streetNameControllerForAddCustomer,
                              'Street Name',
                              '',
                              databaseProvider.streetNameFocus,
                              databaseProvider.mainRoadFocus,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: buildTextField(
                              adminProvider
                                  .currentWeeklyConsumptionControllerForAddCustomer,
                              'Current Weekly Consumption',
                              '',
                              databaseProvider.currentWeeklyConsumptionFocus,
                              databaseProvider.weeklyConsumptionFocus,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 14),
                  Consumer<AdminProvider>(
                    builder: (context, adminProvider, child) {
                      return Row(
                        children: [
                          Expanded(
                            child: buildTextField(
                              adminProvider.customerNameControllerForAddCustomer,
                              'Customer Name',
                              '',
                              databaseProvider.customerNameFocus,
                              databaseProvider.mobileNumberFocus,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: buildTextField(
                              adminProvider.mainRoadControllerForAddCustomer,
                              'Main Road',
                              '',
                              databaseProvider.mainRoadFocus,
                              databaseProvider.landMarkFocus,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Row(
                              children: [
                                Expanded(
                                  child: buildTextField(
                                    adminProvider
                                        .weeklyConsumptionControllerForAddCustomer,
                                    'Weekly Consumption',
                                    '',
                                    databaseProvider.weeklyConsumptionFocus,
                                    databaseProvider.bottlePrizeFocus,
                                  ),
                                ),
                                Expanded(
                                  child: buildTextField(
                                    adminProvider
                                        .bottlePrizeControllerForAddCustomer,
                                    'Bottle prize',
                                    '',
                                    databaseProvider.bottlePrizeFocus,
                                    databaseProvider.numberOfDispenserFocus,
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
                  Consumer<AdminProvider>(
                    builder: (context, adminProvider, child) {
                      return Row(
                        children: [
                          Expanded(
                            child: buildTextField(
                              adminProvider.mobileNumberControllerForAddCustomer,
                              'Mobile Number',
                              '',
                              databaseProvider.mobileNumberFocus,
                              databaseProvider.whatsappNumberFocus,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: buildTextField(
                              adminProvider.landMarkControllerForAddCustomer,
                              'Land Mark',
                              '',
                              databaseProvider.landMarkFocus,
                              databaseProvider.buildingNameFocus,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: buildTextField(
                              adminProvider
                                  .numberOfDispenserControllerForAddCustomer,
                              'Number Of Dispenser',
                              '',
                              databaseProvider.numberOfDispenserFocus,
                              databaseProvider.remarkFocus,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 14),
                  Consumer<MainProvider>(
                    builder: (context, value, child) {
                      return Row(
                        children: [
                          Transform.scale(
                            scale: 0.9,
                            child: Checkbox(
                              value: value.isSameAsMobile,
                              onChanged: (bool? value1) {
                                value.toggleSameAsMobile(value1!);
                              },
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4.0),
                              ),
                              activeColor: const Color(0xFF3F9DE0),
                              checkColor: Colors.white,
                              side: const BorderSide(color: Color(0xFF9F9F9F)),
                            ),
                          ),
                          Text(
                            'WhatsApp number same as above',
                            style: GoogleFonts.poppins(
                              textStyle: const TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.w500,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 14),
                  Consumer<AdminProvider>(
                    builder: (context, adminProvider, child) {
                      return Consumer<MainProvider>(
                        builder: (context, value, child) {
                          return Row(
                            children: [
                              Expanded(
                                child: buildTextField(
                                  value.isSameAsMobile
                                      ? adminProvider
                                      .mobileNumberControllerForAddCustomer
                                      : adminProvider
                                      .whatsappNumberControllerForAddCustomer,
                                         'WhatsApp Number',
                                  '',
                                  databaseProvider.whatsappNumberFocus,
                                  databaseProvider.emailFocus,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Consumer<AdminProvider>(
                                  builder: (context, adminProvider, child) {
                                    final buildings = databaseProvider
                                        .getBuildingNamesForSelectedLocationRouteAndRegion( );
                                    print(
                                        'Selected Regionssss: ${databaseProvider.selectedRegionForAddRoute}');
                                    print(
                                        'Selected Routessss: ${databaseProvider.selectedRouteForAddCustomer}');
                                    print(
                                        'Selected Locationssss: ${databaseProvider.selectedLocation}');
                                    print('Available Buildingsss: $buildings');
                                    return KeyboardAutocompleteTextField(
                                      width: MediaQuery.of(context).size.width / 3,
                                      options: buildings,
                                      title: "Building Name",
                                      hintText: "Select Building",
                                      dropdownHeight: 250,
                                      focusNode: databaseProvider.buildingNameFocus,
                                      nextFocusNode:
                                      databaseProvider.buildingNumberFocus,
                                      autofocus: true,
                                      initialValue: widget.isEditing
                                          ? widget.existingCustomer!.buildingName
                                          : null,
                                      onOptionSelected: (String selection) {
                                        databaseProvider.updateBuilding(selection);
                                        databaseProvider
                                            .buildingNameController.text =
                                            selection;
                                      },
                                    );
                                  },
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Container(
                                  padding: const EdgeInsets.only(left: 16.0),
                                  height: 47,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(14),
                                    color: Colors.white,
                                  ),
                                  child: Row(
                                    children: [
                                      const Row(
                                        children: [
                                          Icon(
                                            Icons.do_not_disturb_on,
                                            color: Colors.red,
                                            size: 20,
                                          ),
                                          SizedBox(width: 5),
                                          Text(
                                            'Do Not Disturb',
                                            style: TextStyle(fontSize: 12),
                                          ),
                                        ],
                                      ),
                                      const Spacer(),
                                      EnableSwitch_Widget(),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      );
                    },
                  ),
                  const SizedBox(height: 14),
                  Consumer<AdminProvider>(
                    builder: (context, adminProvider, child) {
                      return Row(
                        children: [
                          Expanded(
                            child: buildTextField(
                              adminProvider.emailControllerForAddCustomer,
                              'Email',
                              '',
                              databaseProvider.emailFocus,
                              databaseProvider.buildingLocationFocus,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Row(
                              children: [
                                Expanded(
                                  child: buildTextField(
                                    adminProvider
                                        .buildingNumberControllerForAddCustomer,
                                    'Building Number',
                                    '',
                                    databaseProvider.buildingNumberFocus,
                                    databaseProvider.floorFocus,
                                  ),
                                ),
                                Expanded(
                                  child: buildTextField(
                                    adminProvider.floorControllerForAddCustomer,
                                    'Floor',
                                    '',
                                    databaseProvider.floorFocus,
                                    databaseProvider.roomNumberFocus,
                                  ),
                                ),
                                Expanded(
                                  child: buildTextField(
                                    adminProvider
                                        .roomNumberControllerForAddCustomer,
                                    'Room Number',
                                    '',
                                    databaseProvider.roomNumberFocus,
                                    databaseProvider.currentSupplierFocusNode,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: buildTextField(
                              adminProvider.remarkControllerForAddCustomer,
                              'Remark',
                              '',
                              databaseProvider.remarkFocus,
                              databaseProvider.enterButtonFocusNode,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 14),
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
                      Expanded(
                        child: PrimaryButton_Widget(
                          focusNode: databaseProvider.enterButtonFocusNode,
                          text: widget.isEditing ? 'Update' : 'Submit',
                          showLoader: databaseProvider.isAddingCustomer,
                          onPressed: () {
                            print(databaseProvider.selectedRegionForAddCustomer+"dzzzzzzzzzz");
                            _submitForm(context);
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _submitForm(BuildContext context) async {
    try {
      final mainProvider = Provider.of<MainProvider>(context, listen: false);
      final databaseProvider = Provider.of<AdminProvider>(context, listen: false);
      if (databaseProvider.isAddingCustomer) return; // guard double taps
      databaseProvider.setAddingCustomer(true);
      if (mainProvider.isSameAsMobile) {
        databaseProvider.whatsappNumberControllerForAddCustomer.text =
            databaseProvider.mobileNumberControllerForAddCustomer.text;
        print("dffdddf: ${databaseProvider.whatsappNumberControllerForAddCustomer.text}");
      } else {
        print("dddddd: ${databaseProvider.whatsappNumberControllerForAddCustomer.text}");
      }
      // Validate form
      final validationResult = CustomerValidator.validateCustomerForm(
        customerType: databaseProvider.selectedCustomerType,
        region: databaseProvider.selectedRegionForAddRoute,
        route: databaseProvider.selectedRouteForAddCustomer,
        location: databaseProvider.selectedLocation,
        customerName:
        databaseProvider.customerNameControllerForAddCustomer.text,
        mobileNumber:
        databaseProvider.mobileNumberControllerForAddCustomer.text,
        whatsappNumber:
        databaseProvider.whatsappNumberControllerForAddCustomer.text,
        email: databaseProvider.emailControllerForAddCustomer.text,
        buildingName: databaseProvider.buildingNameController.text,
        buildingNumber:
        databaseProvider.buildingNumberControllerForAddCustomer.text,
        weeklyConsumption:
        databaseProvider.weeklyConsumptionControllerForAddCustomer.text,
        currentSupplier: databaseProvider.currentSupplierController.text,
      );

      if (!validationResult.isValid) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.red,
            content: Text(validationResult.message ?? 'Invalid form data'),
          ),
        );
        return;
      }

      if (widget.isEditing) {
        await databaseProvider.updateCustomer(
          customerId: widget.existingCustomer!.customerId,
          customerName:
          databaseProvider.customerNameControllerForAddCustomer.text,
          mobileNumber:
          databaseProvider.mobileNumberControllerForAddCustomer.text,
          whatsappNumber:
          databaseProvider.whatsappNumberControllerForAddCustomer.text,
          email: databaseProvider.emailControllerForAddCustomer.text,
          streetName: databaseProvider.streetNameControllerForAddCustomer.text,
          mainRoad: databaseProvider.mainRoadControllerForAddCustomer.text,
          landmark: databaseProvider.landMarkControllerForAddCustomer.text,
          buildingName: databaseProvider.buildingNameController.text,
          buildingNumber:
          databaseProvider.buildingNumberControllerForAddCustomer.text,
          floor: databaseProvider.floorControllerForAddCustomer.text,
          roomNumber: databaseProvider.roomNumberControllerForAddCustomer.text,
          weeklyConsumption: int.parse(
              databaseProvider.weeklyConsumptionControllerForAddCustomer.text),
          numberOfDispensers: int.parse(
              databaseProvider.numberOfDispenserControllerForAddCustomer.text),
          currentSupplier: databaseProvider.currentSupplierController.text,
          remark: databaseProvider.remarkControllerForAddCustomer.text,
          isBachelor: mainProvider.isBachelor,
          isExistingCustomer: mainProvider.isExistingCustomer,
          doNotDisturb: false,
          buildingLocation:
          databaseProvider.buildingLocationControllerForAddCustomer.text,
        );
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Customer updated successfully'),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        await databaseProvider.addCustomer(context: context,
          customerName:
          databaseProvider.customerNameControllerForAddCustomer.text,
          mobileNumber:
          databaseProvider.mobileNumberControllerForAddCustomer.text,
          whatsappNumber:
          databaseProvider.whatsappNumberControllerForAddCustomer.text,
          email: databaseProvider.emailControllerForAddCustomer.text,
          streetName: databaseProvider.streetNameControllerForAddCustomer.text,
          mainRoad: databaseProvider.mainRoadControllerForAddCustomer.text,
          landmark: databaseProvider.landMarkControllerForAddCustomer.text,
          buildingName: databaseProvider.buildingNameController.text,
          buildingNumber:
          databaseProvider.buildingNumberControllerForAddCustomer.text,
          floor: databaseProvider.floorControllerForAddCustomer.text,
          roomNumber: databaseProvider.roomNumberControllerForAddCustomer.text,
          requiredBottles: int.parse(
              databaseProvider.weeklyConsumptionControllerForAddCustomer.text),
          numberOfDispensers: int.parse(
              databaseProvider.numberOfDispenserControllerForAddCustomer.text),
          currentSupplier: databaseProvider.currentSupplierController.text,
          remark: databaseProvider.remarkControllerForAddCustomer.text,
          isBachelor: mainProvider.isBachelor,
          isExistingCustomer: mainProvider.isExistingCustomer,
          doNotDisturb: false,
          buildingLocation:
          databaseProvider.buildingLocationControllerForAddCustomer.text,
          deliveryDay: '',
          currentPrize: 0.0,
          currentWeeklyConsumption: double.parse(databaseProvider
              .currentWeeklyConsumptionControllerForAddCustomer.text),
          enquiryId: '',
          addedByName: widget.adminName,
          addedByPhone: widget.adminPhone,
        );
        // ScaffoldMessenger.of(context).showSnackBar(
        //   const SnackBar(
        //     content: Text('Customer added successfully'),
        //     backgroundColor: Colors.green,
        //   ),
        // );
      }

      // // Clear controllers and navigate back
      // databaseProvider.clearControllers(context);
      // Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: $e'),
          backgroundColor: Colors.red,
        ),
      );
      print('${e}sssddssddsdsdssdwerror');

      }

  }


}

class CustomAutocompleteNew extends StatelessWidget {
  final String title;
  final String hintText;
  final double? hintTextSize;
  final Color? hintTextColor;
  final FontWeight? hintTextWeight;
  final List<String> options;
  final void Function(String) onSelected;
  final TextStyle? titleStyle;
  final TextStyle? optionStyle;
  final double borderRadius;
  final double? width;
  final double? height;
  final Color? borderColor;
  final bool showTitle;
  final bool showShadow;
  final Color? backgroundColor;
  final TextEditingController? controller;
  final bool allowCustomInput;
  final FocusNode? focusNode; // Add new focus node properties
  final FocusNode? nextFocusNode; // Add new focus node properties

  const CustomAutocompleteNew({
    super.key,
    required this.title,
    required this.hintText,
    required this.options,
    required this.onSelected,
    this.titleStyle,
    this.optionStyle,
    this.borderRadius = 8.0,
    this.height,
    this.borderColor,
    this.showTitle = true,
    this.width,
    this.showShadow = false,
    this.backgroundColor,
    this.hintTextSize,
    this.hintTextColor,
    this.hintTextWeight,
    this.controller,
    this.allowCustomInput = false,
    this.focusNode, // Add this line
    this.nextFocusNode, // Add this line
  });

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showTitle)
          Text(
            "  $title",
            style: titleStyle ??
                GoogleFonts.poppins(
                  textStyle: TextStyle(
                    color: grey5454,
                    fontSize: font13,
                    fontWeight: wt400,
                  ),
                ),
          ),
        Container(
          height: height,
          decoration: BoxDecoration(
            color: backgroundColor ?? whiteFFFF,
            borderRadius: BorderRadius.circular(borderRadius),
            border: Border.all(color: borderColor ?? greyEBEB),
            boxShadow: showShadow
                ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      offset: const Offset(0, 4),
                      blurRadius: 8,
                      spreadRadius: -1,
                    ),
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      offset: const Offset(0, 4),
                      blurRadius: 10,
                      spreadRadius: -1,
                    ),
                  ]
                : [],
          ),
          child: Autocomplete<String>(
            optionsBuilder: (TextEditingValue textEditingValue) {
              return options
                  .where((String option) => option
                      .toLowerCase()
                      .contains(textEditingValue.text.toLowerCase()))
                  .toList();
            },
            displayStringForOption: (String option) => option,
            fieldViewBuilder: (
              BuildContext context,
              TextEditingController controller,
              FocusNode fieldFocusNode,
              VoidCallback onFieldSubmitted,
            ) {
              // Use provided focus node if available
              final effectiveFocusNode = focusNode ?? fieldFocusNode;

              return TextField(
                textAlign: TextAlign.left,
                focusNode: fieldFocusNode,
                controller: controller,
                onSubmitted: (_) {
                  if (nextFocusNode != null) {
                    nextFocusNode?.requestFocus();
                  }
                },
                decoration: InputDecoration(
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  border: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                    borderSide:
                        BorderSide(width: 0.5, color: Colors.transparent),
                  ),
                  focusedBorder: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                    borderSide:
                        BorderSide(width: 0.5, color: Colors.transparent),
                  ),
                  enabledBorder: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                    borderSide:
                        BorderSide(width: 0.5, color: Colors.transparent),
                  ),
                  hintText: hintText,
                  hintStyle: TextStyle(
                    color: hintTextColor ?? Color(0xFF545454),
                    fontSize: 14,
                    fontFamily: 'Poppins',
                    fontWeight: hintTextWeight ?? FontWeight.w400,
                  ),
                  suffixIcon: GestureDetector(
                    onTap: () {
                      fieldFocusNode.requestFocus();
                    },
                    child: const Icon(Icons.keyboard_arrow_down,
                        color: Color(0xFF545454)),
                  ),
                ),
                style: const TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  color: Color(0xFF545454),
                ),
              );
            },
            onSelected: (String selection) {
              onSelected(selection);
              if (nextFocusNode != null) {
                nextFocusNode?.requestFocus();
              }
            },
            optionsViewBuilder: (
              BuildContext context,
              AutocompleteOnSelected<String> onSelected,
              Iterable<String> options,
            ) {
              return Align(
                alignment: Alignment.topLeft,
                child: Material(
                  child: Container(
                    margin: const EdgeInsets.only(top: 8),
                    height: 200,
                    width: (width / 3) - 16,
                    color: Colors.white,
                    child: ListView.builder(
                      padding: const EdgeInsets.all(10.0),
                      itemCount: options.length,
                      itemBuilder: (BuildContext context, int index) {
                        final String option = options.elementAt(index);
                        return GestureDetector(
                          onTap: () {
                            onSelected(option);
                          },
                          child: Container(
                            color: Colors.white,
                            height: 50,
                            width: MediaQuery.of(context).size.width - 30,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(option,
                                    style: optionStyle ??
                                        TextStyle(
                                          fontWeight: wt500,
                                          color: const Color(0xFF545454),
                                        )),
                                const SizedBox(height: 10),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // Update buildTextField to handle focus management
}
