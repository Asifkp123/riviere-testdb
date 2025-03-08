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
import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/storeOperator/showAddStoreOperatorDialog.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/enableSwitch_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class AddCustomerScreen extends StatefulWidget {
  final CustomerDetails? existingCustomer; // Add this parameter
  final bool isEditing; // Add this parameter

  AddCustomerScreen({
    super.key,
    this.existingCustomer,
    this.isEditing = false,
  });

  @override
  _AddCustomerScreenState createState() => _AddCustomerScreenState();
}

class _AddCustomerScreenState extends State<AddCustomerScreen> {
  // Add FocusNodes
  late FocusNode customerNameFocus;
  late FocusNode mobileNumberFocus;
  late FocusNode whatsappNumberFocus;
  late FocusNode emailFocus;
  late FocusNode streetNameFocus;
  late FocusNode mainRoadFocus;
  late FocusNode landMarkFocus;
  late FocusNode buildingNameFocus;
  late FocusNode buildingNumberFocus;
  late FocusNode floorFocus;
  late FocusNode roomNumberFocus;
  late FocusNode weeklyConsumptionFocus;
  late FocusNode currentWeeklyConsumptionFocus;
  late FocusNode numberOfDispenserFocus;
  late FocusNode remarkFocus;
  late FocusNode buildingLocationFocus;
  late FocusNode bottlePrizeFocus;
  late FocusNode routeFocusNode; // Add this line
  late FocusNode locationFocusNode;
  late FocusNode currentSupplierFocusNode;
  late FocusNode enterButtonFocusNode;

  // Add keyboard shortcut combinations
  bool _isAltPressed = false;
  bool _isCtrlPressed = false;

  @override
  void initState() {
    super.initState();
    // Initialize FocusNodes
    customerNameFocus = FocusNode();
    mobileNumberFocus = FocusNode();
    whatsappNumberFocus = FocusNode();
    emailFocus = FocusNode();
    streetNameFocus = FocusNode();
    mainRoadFocus = FocusNode();
    landMarkFocus = FocusNode();
    buildingNameFocus = FocusNode();
    buildingNumberFocus = FocusNode();
    floorFocus = FocusNode();
    roomNumberFocus = FocusNode();
    weeklyConsumptionFocus = FocusNode();
    currentWeeklyConsumptionFocus = FocusNode();
    numberOfDispenserFocus = FocusNode();
    remarkFocus = FocusNode();
    buildingLocationFocus = FocusNode();
    bottlePrizeFocus = FocusNode();
    routeFocusNode = FocusNode();
    locationFocusNode = FocusNode();
    currentSupplierFocusNode = FocusNode();
    enterButtonFocusNode = FocusNode(); // Add this line
  }

  @override
  void dispose() {
    // Dispose FocusNodes
    customerNameFocus.dispose();
    mobileNumberFocus.dispose();
    whatsappNumberFocus.dispose();
    emailFocus.dispose();
    streetNameFocus.dispose();
    mainRoadFocus.dispose();
    landMarkFocus.dispose();
    buildingNameFocus.dispose();
    buildingNumberFocus.dispose();
    floorFocus.dispose();
    roomNumberFocus.dispose();
    weeklyConsumptionFocus.dispose();
    currentWeeklyConsumptionFocus.dispose();
    numberOfDispenserFocus.dispose();
    remarkFocus.dispose();
    buildingLocationFocus.dispose();
    bottlePrizeFocus.dispose();
    routeFocusNode.dispose();
    locationFocusNode.dispose();
    currentSupplierFocusNode.dispose();
    enterButtonFocusNode.dispose(); // Add this line
    super.dispose();
  }

  // Update buildTextField to handle focus management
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
        SizedBox(
          height: 1,
        ),
        Container(
          width: double.infinity,
          margin: EdgeInsets.symmetric(horizontal: 4),
          padding: EdgeInsets.all(8),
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
                contentPadding: EdgeInsets.only(left: 0),
                hintText: hint,
                border: OutlineInputBorder(borderSide: BorderSide.none),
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

    // Initialize provider values if editing
    if (widget.isEditing && widget.existingCustomer != null) {
      databaseProvider
          .updateRegionForAddCustomer(widget.existingCustomer!.region);
      databaseProvider.updateRoute(widget.existingCustomer!.routeNumber);
      databaseProvider.updateLocation(widget.existingCustomer!.location);
      databaseProvider
          .updateCustomerType(widget.existingCustomer!.customerType);
      databaseProvider.buildingNameController.text =
          widget.existingCustomer!.buildingName;
      databaseProvider.currentSupplierController.text =
          widget.existingCustomer!.currentSupplier;
      mainProvider.isBachelor = widget.existingCustomer!.isBachelor;
      mainProvider.isExistingCustomer =
          widget.existingCustomer!.isExistingCustomer;
    }

    // Create a focus node for the entire form
    final FocusNode formFocusNode = FocusNode();

    return KeyboardListener(
      autofocus: true,
      focusNode: formFocusNode,
      onKeyEvent: (KeyEvent event) {
        if (event is KeyDownEvent) {
          if (event.logicalKey == LogicalKeyboardKey.altLeft ||
              event.logicalKey == LogicalKeyboardKey.altRight) {
            _isAltPressed = true;
          } else if (event.logicalKey == LogicalKeyboardKey.controlLeft ||
              event.logicalKey == LogicalKeyboardKey.controlRight) {
            _isCtrlPressed = true;
          }

          // Define keyboard shortcuts
          if (_isAltPressed) {
            switch (event.logicalKey) {
              case LogicalKeyboardKey.keyS:
                _submitForm(context); // Alt + S to submit
                break;
              case LogicalKeyboardKey.keyC:
                _clearControllers(); // Alt + C to clear
                break;
              case LogicalKeyboardKey.keyX:
                Navigator.pop(context); // Alt + X to exit
                break;
              case LogicalKeyboardKey.keyR:
                customerNameFocus
                    .requestFocus(); // Alt + R to focus customer name
                break;
              // Add more shortcuts as needed
            }
          } else if (_isCtrlPressed) {
            switch (event.logicalKey) {
              case LogicalKeyboardKey.keyS:
                _submitForm(context); // Ctrl + S to submit
                break;
              // Add more Ctrl combinations
            }
          }
        } else if (event is KeyUpEvent) {
          if (event.logicalKey == LogicalKeyboardKey.altLeft ||
              event.logicalKey == LogicalKeyboardKey.altRight) {
            _isAltPressed = false;
          } else if (event.logicalKey == LogicalKeyboardKey.controlLeft ||
              event.logicalKey == LogicalKeyboardKey.controlRight) {
            _isCtrlPressed = false;
          }
        }
      },
      child: Scaffold(
        backgroundColor: whiteF4F4,
        body: Center(
          child: Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Align(
                    alignment: Alignment.topCenter,
                    child: Text_Widget(
                      text: widget.isEditing ? "Edit Customer" : "Add Customer",
                      fontSize: 22,
                      fontweight: wt500,
                    )),
                sizedBoxHT10,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      width: 1300,
                      child: Container(
                        height: 45,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: databaseProvider.regionList.length,
                          itemBuilder: (context, index) {
                            final region = databaseProvider.regionList[index];
                            final isSelected = filterProvider.selectedFilter ==
                                region.regionName;

                            return Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 4),
                              child: InkWell(
                                onTap: () {
                                  filterProvider
                                      .setSelectedFilter(region.regionName);
                                  databaseProvider.updateRegionForAddCustomer(
                                      region.regionName);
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
                                        color: Colors.black.withOpacity(0.2),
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
                          options: databaseProvider
                              .customerTypeNames, // Changed this line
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
                          // Get route numbers for selected region
                          final routes = databaseProvider
                              .getRouteNumbersForRegion(databaseProvider
                                  .selectedRegionForAddCustomer);

                          return CustomAutocompleteNew(
                            title: "Select Route",
                            hintText: "Select Routes",
                            options: routes,
                            focusNode: routeFocusNode, // Add focus node
                            nextFocusNode:
                                locationFocusNode, // Add next focus node
                            onSelected: (String selection) {
                              databaseProvider
                                  .updateRouteForAddCustomer(selection);
                            },
                            borderRadius: 14,
                          );
                        },
                      ),
                    ),
                    SizedBox(
                      width: 16,
                    ),
                    Expanded(
                      child: buildTextField(
                          databaseProvider
                              .buildingLocationControllerForAddCustomer,
                          'Building Location',
                          '',
                          buildingLocationFocus,
                          streetNameFocus),
                    ),
                    SizedBox(
                      width: 16,
                    ),
                    Expanded(
                      child: Consumer<AdminProvider>(
                        builder: (context, databaseProvider, child) {
                          final suppliers = databaseProvider.getSupplierNames();

                          return CustomAutocompleteNew(
                            controller:
                                databaseProvider.currentSupplierController,
                            title: "Current Suppliers",
                            hintText: "Select Supplier",
                            options: suppliers,
                            focusNode:
                                currentSupplierFocusNode, // Add focus node
                            nextFocusNode: currentWeeklyConsumptionFocus,
                            onSelected: (String selection) {
                              databaseProvider.updateSupplier(selection);
                              databaseProvider.currentSupplierController.text =
                                  selection;
                            },
                            borderRadius: 14,
                          );
                        },
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 14,
                ),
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
                                  borderRadius: BorderRadius.circular(
                                      4.0), // Optional, for rounded edges
                                ),
                                activeColor: blue3F9D, // Color when selected
                                checkColor:
                                    Colors.white, // Color of the checkmark
                                side: BorderSide(
                                    color:
                                        grey9F9F), // Border color when unselected
                              ),
                            ),
                            Text('Bachelor',
                                style: GoogleFonts.poppins(
                                    textStyle: TextStyle(
                                  color: black0000,
                                  fontWeight: wt500,
                                  fontSize: font12,
                                ))),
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
                                  borderRadius: BorderRadius.circular(
                                      4.0), // Optional, for rounded edges
                                ),
                                activeColor: blue3F9D, // Color when selected
                                checkColor:
                                    Colors.white, // Color of the checkmark
                                side: BorderSide(
                                    color:
                                        grey9F9F), // Border color when unselected
                              ),
                            ),
                            Text('Existing Customer',
                                style: GoogleFonts.poppins(
                                    textStyle: TextStyle(
                                  color: black0000,
                                  fontWeight: wt500,
                                  fontSize: font12,
                                ))),
                          ],
                        );
                      },
                    ),
                  ],
                ),
                SizedBox(
                  height: 14,
                ),
                Consumer<AdminProvider>(
                    builder: (context, adminProvider, child) {
                  return Row(
                    children: [
                      Expanded(
                        child: Consumer<AdminProvider>(
                          builder: (context, databaseProvider, child) {
                            final locations = databaseProvider
                                .getLocationNamesForSelectedRouteAndRegion();
                            print(
                                'Available locations: ${locations.length}'); // Debug log

                            return CustomAutocompleteNew(
                              title: "Location",
                              hintText: "Select or Type New Location",
                              options: locations,
                              focusNode: locationFocusNode, // Add focus node
                              nextFocusNode: customerNameFocus,
                              onSelected: (String selection) {
                                databaseProvider.updateLocation(selection);
                                databaseProvider
                                    .locatrionControllerForAddCustomer
                                    .text = selection;
                              },
                              borderRadius: 14,
                            );
                          },
                        ),
                      ),
                      SizedBox(
                        width: 16,
                      ),
                      Expanded(
                        child: buildTextField(
                            adminProvider.streetNameControllerForAddCustomer,
                            'Street Name',
                            '',
                            streetNameFocus,
                            mainRoadFocus),
                      ),
                      SizedBox(
                        width: 16,
                      ),
                      Expanded(
                        child: buildTextField(
                            adminProvider
                                .currentWeeklyConsumptionControllerForAddCustomer,
                            'Current Weekly Consumption',
                            '',
                            currentWeeklyConsumptionFocus,
                            weeklyConsumptionFocus),
                      ),
                    ],
                  );
                }),
                SizedBox(
                  height: 14,
                ),
                Consumer<AdminProvider>(
                    builder: (context, adminProvider, child) {
                  return Row(
                    children: [
                      Expanded(
                        child: buildTextField(
                            adminProvider.customerNameControllerForAddCustomer,
                            'Customer Name',
                            '',
                            customerNameFocus,
                            mobileNumberFocus),
                      ),
                      SizedBox(
                        width: 16,
                      ),
                      Expanded(
                        child: buildTextField(
                            adminProvider.mainRoadControllerForAddCustomer,
                            'Main Road',
                            '',
                            mainRoadFocus,
                            landMarkFocus),
                      ),
                      SizedBox(
                        width: 16,
                      ),
                      Expanded(
                        child: Row(
                          children: [
                            Expanded(
                              child: buildTextField(
                                  adminProvider
                                      .weeklyConsumptionControllerForAddCustomer,
                                  'Weekly Consumption',
                                  '',
                                  weeklyConsumptionFocus,
                                  bottlePrizeFocus),
                            ),
                            Expanded(
                              child: buildTextField(
                                  adminProvider
                                      .bottlePrizeControllerForAddCustomer,
                                  'Bottle prize',
                                  '',
                                  bottlePrizeFocus,
                                  numberOfDispenserFocus),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                }),
                SizedBox(
                  height: 14,
                ),
                Consumer<AdminProvider>(
                    builder: (context, adminProvider, child) {
                  return Row(
                    children: [
                      Expanded(
                        child: buildTextField(
                            adminProvider.mobileNumberControllerForAddCustomer,
                            'Mobile Number',
                            '',
                            mobileNumberFocus,
                            whatsappNumberFocus),
                      ),
                      SizedBox(
                        width: 16,
                      ),
                      Expanded(
                        child: buildTextField(
                            adminProvider.landMarkControllerForAddCustomer,
                            'Land Mark',
                            '',
                            landMarkFocus,
                            buildingNameFocus),
                      ),
                      SizedBox(
                        width: 16,
                      ),
                      Expanded(
                        child: buildTextField(
                            adminProvider
                                .numberOfDispenserControllerForAddCustomer,
                            'Number Of Dispenser',
                            '',
                            numberOfDispenserFocus,
                            remarkFocus),
                      ),
                    ],
                  );
                }),
                SizedBox(
                  height: 14,
                ),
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
                              borderRadius: BorderRadius.circular(
                                  4.0), // Optional, for rounded edges
                            ),
                            activeColor: blue3F9D, // Color when selected
                            checkColor: Colors.white, // Color of the checkmark
                            side: BorderSide(
                                color:
                                    grey9F9F), // Border color when unselected
                          ),
                        ),
                        Text('WhatsApp number same as above',
                            style: GoogleFonts.poppins(
                                textStyle: TextStyle(
                              color: black0000,
                              fontWeight: wt500,
                              fontSize: font12,
                            ))),
                      ],
                    );
                  },
                ),
                SizedBox(
                  height: 14,
                ),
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
                              whatsappNumberFocus,
                              emailFocus),
                        ),
                        SizedBox(
                          width: 16,
                        ),
                        Expanded(
                          child: Consumer<AdminProvider>(
                            builder: (context, databaseProvider, child) {
                              final buildings = databaseProvider
                                  .getBuildingNamesForSelectedLocationRouteAndRegion();
                              print(
                                  'Selected Region: ${databaseProvider.selectedRegionForAddCustomer}');
                              print(
                                  'Selected Route: ${databaseProvider.selectedRouteForAddCustomer}');
                              print(
                                  'Selected Location: ${databaseProvider.selectedLocation}');
                              print('Available Building: ${buildings}');
                              return CustomAutocompleteNew(
                                controller:
                                    databaseProvider.buildingNameController,
                                title: "Building Name",
                                hintText: "Select Building",
                                options: buildings,
                                focusNode: buildingNameFocus, // Add focus node
                                nextFocusNode: buildingNumberFocus,
                                onSelected: (String selection) {
                                  databaseProvider.updateBuilding(selection);
                                  databaseProvider.buildingNameController.text =
                                      selection;
                                },
                                borderRadius: 14,
                              );
                            },
                          ),
                        ),
                        SizedBox(
                          width: 16,
                        ),
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.only(
                              left: 16.0,
                            ),
                            height: 47,
                            // width: width / 1,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: whiteFFFF,
                            ),
                            child: Row(
                              //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      Icons.do_not_disturb_on,
                                      color: Colors.red,
                                      size: 20,
                                    ),
                                    const SizedBox(width: 5),
                                    Text_Widget(
                                        text: 'Do Not Disturb',
                                        fontSize: font12)
                                  ],
                                ),
                                const Spacer(),
                                EnableSwitch_Widget(),
                              ],
                            ),
                          ),
                        )
                      ],
                    );
                  });
                }),
                SizedBox(
                  height: 14,
                ),
                Consumer<AdminProvider>(
                    builder: (context, adminProvider, child) {
                  return Row(
                    children: [
                      Expanded(
                        child: buildTextField(
                            adminProvider.emailControllerForAddCustomer,
                            'Email',
                            '',
                            emailFocus,
                            buildingLocationFocus),
                      ),
                      SizedBox(
                        width: 16,
                      ),
                      Expanded(
                        child: Row(
                          children: [
                            Expanded(
                              child: buildTextField(
                                  adminProvider
                                      .buildingNumberControllerForAddCustomer,
                                  'Building Number',
                                  '',
                                  buildingNumberFocus,
                                  floorFocus),
                            ),
                            Expanded(
                              child: buildTextField(
                                  adminProvider.floorControllerForAddCustomer,
                                  'Floor',
                                  '',
                                  floorFocus,
                                  roomNumberFocus),
                            ),
                            Expanded(
                              child: buildTextField(
                                  adminProvider
                                      .roomNumberControllerForAddCustomer,
                                  'Room Number',
                                  '',
                                  roomNumberFocus,
                                  currentSupplierFocusNode),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        width: 16,
                      ),
                      Expanded(
                        child: buildTextField(
                            adminProvider.remarkControllerForAddCustomer,
                            'Remark',
                            '',
                            remarkFocus,
                            enterButtonFocusNode),
                      ),
                    ],
                  );
                }),
                SizedBox(
                  height: 14,
                ),
                Row(
                  children: [
                    Expanded(
                      child: SecondaryButton_Widget(
                        text: 'Cancel',
                        onPressed: () {
                          back(context);
                        },
                      ),
                    ),
                    SizedBox(
                      width: 16,
                    ),
                    Expanded(
                      child: PrimaryButton_Widget(
                        focusNode: enterButtonFocusNode,
                        text: widget.isEditing ? 'Update' : 'Submit',
                        onPressed: () {
                          _submitForm(context);
                        },
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 14,
                ),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _clearControllers,
                        child: Text('Clear'),
                        style: ElevatedButton.styleFrom(
                          foregroundColor: Colors.white,
                          backgroundColor: Colors.red,
                          padding: EdgeInsets.symmetric(vertical: 16),
                          textStyle: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Add helper method to show keyboard shortcuts in UI
  void _showKeyboardShortcuts() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Keyboard Shortcuts'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Alt + S: Submit form'),
            Text('Alt + C: Clear form'),
            Text('Alt + X: Exit form'),
            Text('Alt + R: Focus customer name'),
            Text('Ctrl + S: Submit form'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close'),
          ),
        ],
      ),
    );
  }

  void _submitForm(BuildContext context) async {
    try {
      final mainProvider = Provider.of<MainProvider>(context, listen: false);
      final databaseProvider =
          Provider.of<AdminProvider>(context, listen: false);

      // Validate form
      final validationResult = CustomerValidator.validateCustomerForm(
        customerType: databaseProvider.selectedCustomerType,
        region: databaseProvider.selectedRegionForAddCustomer,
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
            content: Text(validationResult.message),
            backgroundColor: Colors.red,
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
          doNotDisturb: false, // Add the actual value
          buildingLocation:
              databaseProvider.buildingLocationControllerForAddCustomer.text,
        );
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Customer updated successfully')),
        );
      } else {
        await databaseProvider.addCustomer(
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
          doNotDisturb: false, // Add the actual value
          buildingLocation:
              databaseProvider.buildingLocationControllerForAddCustomer.text,
          deliveryDay: '', // Add the actual value
          currentPrize: double.parse(
              databaseProvider.bottlePrizeControllerForAddCustomer.text),
          currentWeeklyConsumption: double.parse(databaseProvider
              .currentWeeklyConsumptionControllerForAddCustomer.text),
          enquiryId: '', // Add the actual value
          addedByName: '', // Add the actual value
          addedByPhone: '', // Add the actual value
        );
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Customer added successfully')),
        );
      }

      // Clear controllers and navigate back
      _clearControllers();
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _clearControllers() {
    final adminProvider = Provider.of<AdminProvider>(context, listen: false);
    final mainProvider = Provider.of<MainProvider>(context, listen: false);

    // Clear text controllers
    adminProvider.customerNameControllerForAddCustomer.clear();
    adminProvider.mobileNumberControllerForAddCustomer.clear();
    adminProvider.whatsappNumberControllerForAddCustomer.clear();
    adminProvider.emailControllerForAddCustomer.clear();
    adminProvider.streetNameControllerForAddCustomer.clear();
    adminProvider.mainRoadControllerForAddCustomer.clear();
    adminProvider.landMarkControllerForAddCustomer.clear();
    adminProvider.buildingNameController.clear();
    adminProvider.buildingNumberControllerForAddCustomer.clear();
    adminProvider.floorControllerForAddCustomer.clear();
    adminProvider.roomNumberControllerForAddCustomer.clear();
    adminProvider.weeklyConsumptionControllerForAddCustomer.clear();
    adminProvider.currentWeeklyConsumptionControllerForAddCustomer.clear();
    adminProvider.numberOfDispenserControllerForAddCustomer.clear();
    adminProvider.remarkControllerForAddCustomer.clear();
    adminProvider.buildingLocationControllerForAddCustomer.clear();
    adminProvider.bottlePrizeControllerForAddCustomer.clear();
    adminProvider.currentSupplierController.clear();

    // Reset checkbox states
    mainProvider.isBachelor = false;
    mainProvider.isExistingCustomer = false;
    mainProvider.isSameAsMobile = false;

    // Reset selected values
    adminProvider.customerNameController.clear;
    adminProvider.locatrionControllerForAddCustomer.clear;

    // Notify listeners to rebuild UI
    adminProvider.notifyListeners();
    mainProvider.notifyListeners();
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
}

/// A reusable autocomplete text field widget with keyboard navigation
class KeyboardAutocompleteTextField extends StatefulWidget {
  /// List of options to show in the autocomplete dropdown
  final List<String> options;

  /// Placeholder text to show when the field is empty
  final String hintText;

  /// Icon to show at the start of the text field
  final IconData? prefixIcon;

  /// Maximum height of the dropdown
  final double dropdownHeight;

  /// Callback when an option is selected
  final Function(String)? onOptionSelected;

  /// Initial text value
  final String? initialValue;

  /// Custom item builder for dropdown items
  final Widget Function(BuildContext, String, bool)? itemBuilder;

  const KeyboardAutocompleteTextField({
    Key? key,
    required this.options,
    this.hintText = 'Type to search...',
    this.prefixIcon,
    this.dropdownHeight = 300,
    this.onOptionSelected,
    this.initialValue,
    this.itemBuilder,
  }) : super(key: key);

  @override
  State<KeyboardAutocompleteTextField> createState() =>
      _KeyboardAutocompleteTextFieldState();
}

class _KeyboardAutocompleteTextFieldState
    extends State<KeyboardAutocompleteTextField> {
  late TextEditingController _textEditingController;
  final FocusNode _focusNode = FocusNode();
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;

  List<String> _filteredOptions = [];
  int _selectedIndex = -1;

  @override
  void initState() {
    super.initState();
    _textEditingController = TextEditingController(text: widget.initialValue);
    _textEditingController.addListener(_onTextChanged);
    _focusNode.addListener(() {
      if (_focusNode.hasFocus) {
        _updateOverlay();
      } else {
        _removeOverlay();
      }
    });
  }

  void _onTextChanged() {
    final text = _textEditingController.text.toLowerCase();

    if (text.isEmpty) {
      _filteredOptions = [];
      _removeOverlay();
    } else {
      _filteredOptions = widget.options
          .where((option) => option.toLowerCase().contains(text))
          .toList();
      _selectedIndex = -1;

      if (_filteredOptions.isNotEmpty) {
        _updateOverlay();
      } else {
        _removeOverlay();
      }
    }
  }

  void _selectOption(int index) {
    if (index >= 0 && index < _filteredOptions.length) {
      final selectedOption = _filteredOptions[index];
      _textEditingController.text = selectedOption;
      _textEditingController.selection = TextSelection.fromPosition(
        TextPosition(offset: _textEditingController.text.length),
      );
      _removeOverlay();
      _selectedIndex = -1;

      // Notify parent about selection
      if (widget.onOptionSelected != null) {
        widget.onOptionSelected!(selectedOption);
      }
    }
  }

  void _createOverlay() {
    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        width: MediaQuery.of(context).size.width - 32,
        child: CompositedTransformFollower(
          link: _layerLink,
          showWhenUnlinked: false,
          offset: const Offset(0, 60),
          child: Material(
            elevation: 4,
            borderRadius: BorderRadius.circular(12),
            child: Container(
              height: widget.dropdownHeight,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: ListView.builder(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                itemCount: _filteredOptions.length,
                itemBuilder: (context, index) {
                  final isSelected = index == _selectedIndex;
                  final option = _filteredOptions[index];

                  if (widget.itemBuilder != null) {
                    return InkWell(
                      onTap: () => _selectOption(index),
                      child: widget.itemBuilder!(context, option, isSelected),
                    );
                  }

                  return InkWell(
                    onTap: () => _selectOption(index),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16.0,
                        vertical: 12.0,
                      ),
                      color: isSelected ? Colors.blue.withOpacity(0.1) : null,
                      child: Row(
                        children: [
                          Icon(
                            widget.prefixIcon ?? Icons.search,
                            color: isSelected ? Colors.blue : Colors.grey,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              option,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: isSelected
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                                color: isSelected ? Colors.blue : Colors.black,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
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
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);
  }

  void _updateOverlay() {
    if (_overlayEntry == null) {
      _createOverlay();
    } else {
      _overlayEntry?.markNeedsBuild();
    }
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  @override
  void dispose() {
    _removeOverlay();
    _textEditingController.removeListener(_onTextChanged);
    _textEditingController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _layerLink,
      child: RawKeyboardListener(
        focusNode: FocusNode(),
        onKey: (RawKeyEvent event) {
          if (event is RawKeyDownEvent && _overlayEntry != null) {
            if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
              setState(() {
                _selectedIndex = (_selectedIndex + 1) % _filteredOptions.length;
                _updateOverlay();
              });
            } else if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
              setState(() {
                _selectedIndex = _selectedIndex <= 0
                    ? _filteredOptions.length - 1
                    : _selectedIndex - 1;
                _updateOverlay();
              });
            } else if (event.logicalKey == LogicalKeyboardKey.enter ||
                event.logicalKey == LogicalKeyboardKey.numpadEnter) {
              if (_selectedIndex >= 0) {
                _selectOption(_selectedIndex);
              } else if (_filteredOptions.isNotEmpty) {
                _selectOption(0);
              }
            }
          }
        },
        child: TextField(
          controller: _textEditingController,
          focusNode: _focusNode,
          decoration: InputDecoration(
            hintText: widget.hintText,
            prefixIcon:
                widget.prefixIcon != null ? Icon(widget.prefixIcon) : null,
            suffixIcon: _textEditingController.text.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _textEditingController.clear();
                      _removeOverlay();
                    },
                  )
                : null,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            filled: true,
            fillColor: Colors.grey[100],
            contentPadding: const EdgeInsets.symmetric(
              vertical: 16.0,
              horizontal: 16.0,
            ),
          ),
          onSubmitted: (value) {
            if (_selectedIndex >= 0) {
              _selectOption(_selectedIndex);
            } else if (_filteredOptions.isNotEmpty) {
              _selectOption(0);
            }
          },
        ),
      ),
    );
  }
}

class AutocompleteDemo extends StatefulWidget {
  const AutocompleteDemo({Key? key}) : super(key: key);

  @override
  State<AutocompleteDemo> createState() => _AutocompleteDemoState();
}

class _AutocompleteDemoState extends State<AutocompleteDemo> {
  String? _selectedOption;

  // Sample list of options for autocomplete
  final List<String> _options = [
    'Apple',
    'Banana',
    'Cherry',
    'Blueberry',
    'Coconut',
    'Dragon fruit',
    'Elderberry',
    'Fig',
    'Grape',
    'Honeydew',
    'Kiwi',
    'Lemon',
    'Mango',
    'Orange',
    'Papaya',
    'Peach',
    'Pineapple',
    'Strawberry',
    'Watermelon',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Autocomplete Widget Demo'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Using the reusable autocomplete widget
            Row(
              children: [
                Expanded(
                  child: KeyboardAutocompleteTextField(
                    options: _options,
                    hintText: 'Search for a fruit...',
                    prefixIcon: Icons.food_bank_outlined,
                    dropdownHeight: 250,
                    onOptionSelected: (option) {
                      setState(() {
                        _selectedOption = option;
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Selected: $option'),
                          duration: const Duration(seconds: 1),
                        ),
                      );
                    },
                  ),
                ),
                Expanded(
                  child: KeyboardAutocompleteTextField(
                    options: _options,
                    hintText: 'Search for a fruit...',
                    prefixIcon: Icons.food_bank_outlined,
                    dropdownHeight: 250,
                    onOptionSelected: (option) {
                      setState(() {
                        _selectedOption = option;
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Selected: $option'),
                          duration: const Duration(seconds: 1),
                        ),
                      );
                    },
                  ),
                ),
                Expanded(
                  child: KeyboardAutocompleteTextField(
                    options: _options,
                    hintText: 'Search for a fruit...',
                    prefixIcon: Icons.food_bank_outlined,
                    dropdownHeight: 250,
                    onOptionSelected: (option) {
                      setState(() {
                        _selectedOption = option;
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Selected: $option'),
                          duration: const Duration(seconds: 1),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),

            // Background containers
            Container(
              margin: const EdgeInsets.only(top: 32),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Keyboard Navigation Instructions:',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text('• Type to see suggestions in overlay'),
                  const Text('• Use ↑ Up Arrow to navigate upward'),
                  const Text('• Use ↓ Down Arrow to navigate downward'),
                  const Text('• Press Enter to select the highlighted option'),
                  if (_selectedOption != null) ...[
                    const SizedBox(height: 16),
                    Text(
                      'Currently selected: $_selectedOption',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
