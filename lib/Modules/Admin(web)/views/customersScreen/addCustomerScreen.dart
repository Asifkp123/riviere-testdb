import 'package:flutter/material.dart';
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
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/New%20Customer/CustomAutoComplete_GM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/storeOperator/showAddStoreOperatorDialog.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
import 'package:riviere/Modules/Salesman/widgets/AddEnquiry%20Lists.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/enableSwitch_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Modules/Admin(web)/controllers/databaseFuctionsController.dart';

class AddCustomerScreen extends StatelessWidget {
  final CustomerDetails? existingCustomer; // Add this parameter
  final bool isEditing; // Add this parameter

  AddCustomerScreen({
    super.key,
    this.existingCustomer,
    this.isEditing = false,
  }) {
    // Initialize controllers with existing data if editing
    if (isEditing && existingCustomer != null) {
      _customerNameController.text = existingCustomer!.customerName;
      _mobileNumberController.text = existingCustomer!.mobileNumber;
      _whatsappNumberController.text = existingCustomer!.whatsappNumber;
      _emailController.text = existingCustomer!.email;
      _streetNameController.text = existingCustomer!.streetName;
      _mainRoadController.text = existingCustomer!.mainRoad;
      _landMarkController.text = existingCustomer!.landMark;
      _buildingNumberController.text = existingCustomer!.buildingNumber;
      _floorController.text = existingCustomer!.floor;
      _roomNumberController.text = existingCustomer!.roomNumber;
      _weeklyConsumptionController.text =
          existingCustomer!.weeklyConsumption.toString();
      _currentWeeklyConsumptionController.text =
          existingCustomer!.currentWeeklyConsumption.toString();
      _numberOfDispenserController.text =
          existingCustomer!.numberOfDispensers.toString();
      _remarkController.text = existingCustomer!.remark;
      _buildingLocationController.text = existingCustomer!.buildingLocation;
    }
  }

  // Text editing controllers
  final TextEditingController _streetNameController = TextEditingController();
  final TextEditingController _currentWeeklyConsumptionController =
      TextEditingController();
  final TextEditingController _customerNameController = TextEditingController();
  final TextEditingController _mainRoadController = TextEditingController();
  final TextEditingController _weeklyConsumptionController =
      TextEditingController();
  final TextEditingController _bottlePrizeController = TextEditingController();
  final TextEditingController _mobileNumberController = TextEditingController();
  final TextEditingController _landMarkController = TextEditingController();
  final TextEditingController _numberOfDispenserController =
      TextEditingController();
  final TextEditingController _whatsappNumberController =
      TextEditingController();

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _buildingNumberController =
      TextEditingController();
  final TextEditingController _floorController = TextEditingController();
  final TextEditingController _roomNumberController = TextEditingController();
  final TextEditingController _remarkController = TextEditingController();
  final TextEditingController _locatrionController = TextEditingController();
  final TextEditingController _buildingLocationController =
      TextEditingController();
  void _handleLocationSelection(BuildContext context,
      DatabaseFunctionProvider databaseProvider, String selection) {
    if (selection.isEmpty) return;

    bool locationExists = databaseProvider.filteredLocations.any(
        (loc) => loc.locationName.toLowerCase() == selection.toLowerCase());

    if (!locationExists) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('Add New Location'),
          content: Text(
              'Location "$selection" not found. Do you want to add it to the selected route?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () async {
                Navigator.pop(context);
                try {
                  await databaseProvider.addNewLocation(selection);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Location added successfully')),
                  );
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(e.toString())),
                  );
                }
              },
              child: Text('Add'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final filterProvider = Provider.of<AdminWebProvider>(context);
    final databaseProvider = Provider.of<DatabaseFunctionProvider>(context);
    final mainProvider = Provider.of<MainProvider>(context, listen: false);

    // Initialize provider values if editing
    if (isEditing && existingCustomer != null) {
      databaseProvider.updateRegion(existingCustomer!.region);
      databaseProvider.updateRoute(existingCustomer!.routeNumber);
      databaseProvider.updateLocation(existingCustomer!.location);
      databaseProvider.updateCustomerType(existingCustomer!.customerType);
      databaseProvider.buildingNameController.text =
          existingCustomer!.buildingName;
      databaseProvider.currentSupplierController.text =
          existingCustomer!.currentSupplier;
      mainProvider.isBachelor = existingCustomer!.isBachelor;
      mainProvider.isExistingCustomer = existingCustomer!.isExistingCustomer;
    }

    return Scaffold(
      backgroundColor: whiteF4F4,
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Align(
                  alignment: Alignment.topCenter,
                  child: Text_Widget(
                    text: isEditing ? "Edit Customer" : "Add Customer",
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
                        itemCount: databaseProvider.regionModelList.length,
                        itemBuilder: (context, index) {
                          final region =
                              databaseProvider.regionModelList[index];
                          final isSelected = filterProvider.selectedFilter ==
                              region.regionName;

                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: InkWell(
                              onTap: () {
                                filterProvider
                                    .setSelectedFilter(region.regionName);
                                databaseProvider
                                    .updateRegion(region.regionName);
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
                  Consumer<DatabaseFunctionProvider>(
                    builder: (context, databaseProvider, child) {
                      return CustomDropdown(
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
                    child: Consumer<DatabaseFunctionProvider>(
                      builder: (context, databaseProvider, child) {
                        // Get route numbers for selected region
                        final routes =
                            databaseProvider.getRouteNumbersForRegion(
                                databaseProvider.selectedRegion);

                        return CustomAutocompleteNew(
                          title: "Select Route",
                          hintText: "Select Routes",
                          options: routes,
                          onSelected: (String selection) {
                            databaseProvider.updateRoute(selection);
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
                    child: Consumer<DatabaseFunctionProvider>(
                      builder: (context, databaseProvider, child) {
                        final locations = databaseProvider
                            .getLocationNamesForSelectedRouteAndRegion();
                        print(
                            'Available locations: ${locations.length}'); // Debug log

                        return CustomAutocompleteNew(
                          title: "Location",
                          hintText: "Select or Type New Location",
                          options: locations,
                          onSelected: (String selection) {
                            databaseProvider.updateLocation(selection);
                            _locatrionController.text = selection;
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
                    child: Consumer<DatabaseFunctionProvider>(
                      builder: (context, databaseProvider, child) {
                        final suppliers = databaseProvider.getSupplierNames();

                        return CustomAutocompleteNew(
                          controller:
                              databaseProvider.currentSupplierController,
                          title: "Current Suppliers",
                          hintText: "Select Supplier",
                          options: suppliers,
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
              Row(
                children: [
                  Expanded(
                    child: buildTextField(_buildingLocationController,
                        'Building Location', '', null, null, null),
                  ),
                  SizedBox(
                    width: 16,
                  ),
                  Expanded(
                    child: buildTextField(_streetNameController, 'Street Name',
                        '', null, null, null),
                  ),
                  SizedBox(
                    width: 16,
                  ),
                  Expanded(
                    child: buildTextField(_currentWeeklyConsumptionController,
                        'Current Weekly Consumption', '', null, null, null),
                  ),
                ],
              ),
              SizedBox(
                height: 14,
              ),
              Row(
                children: [
                  Expanded(
                    child: buildTextField(_customerNameController,
                        'Customer Name', '', null, null, null),
                  ),
                  SizedBox(
                    width: 16,
                  ),
                  Expanded(
                    child: buildTextField(
                        _mainRoadController, 'Main Road', '', null, null, null),
                  ),
                  SizedBox(
                    width: 16,
                  ),
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          child: buildTextField(_weeklyConsumptionController,
                              'Weekly Consumption', '', null, null, null),
                        ),
                        Expanded(
                          child: buildTextField(_bottlePrizeController,
                              'Bottle prize', '', null, null, null),
                        ),
                      ],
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
                    child: buildTextField(_mobileNumberController,
                        'Mobile Number', '', null, null, null),
                  ),
                  SizedBox(
                    width: 16,
                  ),
                  Expanded(
                    child: buildTextField(
                        _landMarkController, 'Land Mark', '', null, null, null),
                  ),
                  SizedBox(
                    width: 16,
                  ),
                  Expanded(
                    child: buildTextField(_numberOfDispenserController,
                        'Number Of Dispenser', '', null, null, null),
                  ),
                ],
              ),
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
                              color: grey9F9F), // Border color when unselected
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
              Consumer<MainProvider>(builder: (context, value, child) {
                return Row(
                  children: [
                    Expanded(
                      child: buildTextField(
                          value.isSameAsMobile
                              ? _mobileNumberController
                              : _whatsappNumberController,
                          'WhatsApp Number',
                          '',
                          null,
                          null,
                          null),
                    ),
                    SizedBox(
                      width: 16,
                    ),
                    Expanded(
                      child: Consumer<DatabaseFunctionProvider>(
                        builder: (context, databaseProvider, child) {
                          final buildings = databaseProvider
                              .getBuildingNamesForSelectedLocationRouteAndRegion();
                              print(
                              'Selected Region: ${databaseProvider.selectedRegion}');print(
                              'Selected Route: ${databaseProvider.selectedRoute}');
                          print(
                              'Selected Location: ${databaseProvider.selectedLocation}');
                          print('Available Building: ${buildings}');
                          return CustomAutocompleteNew(
                            controller: databaseProvider.buildingNameController,
                            title: "Building Name",
                            hintText: "Select Building",
                            options: buildings,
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
                                    text: 'Do Not Disturb', fontSize: font12)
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
              }),
              SizedBox(
                height: 14,
              ),
              Row(
                children: [
                  Expanded(
                    child: buildTextField(
                        _emailController, 'Email', '', null, null, null),
                  ),
                  SizedBox(
                    width: 16,
                  ),
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          child: buildTextField(_buildingNumberController,
                              'Building Number', '', null, null, null),
                        ),
                        Expanded(
                          child: buildTextField(
                              _floorController, 'Floor', '', null, null, null),
                        ),
                        Expanded(
                          child: buildTextField(_roomNumberController,
                              'Room Number', '', null, null, null),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 16,
                  ),
                  Expanded(
                    child: buildTextField(
                        _remarkController, 'Remark', '', null, null, null),
                  ),
                ],
              ),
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
                      text: isEditing ? 'Update' : 'Submit',
                      onPressed: () async {
                        try {
                          final mainProvider =
                              Provider.of<MainProvider>(context, listen: false);
                          final databaseProvider =
                              Provider.of<DatabaseFunctionProvider>(context,
                                  listen: false);

                          // Validate form
                          final validationResult =
                              CustomerValidator.validateCustomerForm(
                            customerType: databaseProvider.selectedCustomerType,
                            region: databaseProvider.selectedRegion,
                            route: databaseProvider.selectedRoute,
                            location: databaseProvider.selectedLocation,
                            customerName: _customerNameController.text,
                            mobileNumber: _mobileNumberController.text,
                            whatsappNumber: _whatsappNumberController.text,
                            email: _emailController.text,
                            buildingName:
                                databaseProvider.buildingNameController.text,
                            buildingNumber: _buildingNumberController.text,
                            weeklyConsumption:
                                _weeklyConsumptionController.text,
                            currentSupplier:
                                databaseProvider.currentSupplierController.text,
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

                          if (isEditing) {
                            await databaseProvider.updateCustomer(
                              customerId: existingCustomer!.customerId,
                              customerName: _customerNameController.text,
                              mobileNumber: _mobileNumberController.text,
                              whatsappNumber: _whatsappNumberController.text,
                              email: _emailController.text,
                              streetName: _streetNameController.text,
                              mainRoad: _mainRoadController.text,
                              landmark: _landMarkController.text,
                              buildingName:
                                  databaseProvider.buildingNameController.text,
                              buildingNumber: _buildingNumberController.text,
                              floor: _floorController.text,
                              roomNumber: _roomNumberController.text,
                              weeklyConsumption:
                                  int.parse(_weeklyConsumptionController.text),
                              numberOfDispensers:
                                  int.parse(_numberOfDispenserController.text),
                              currentSupplier: databaseProvider
                                  .currentSupplierController.text,
                              remark: _remarkController.text,
                              isBachelor: mainProvider.isBachelor,
                              isExistingCustomer:
                                  mainProvider.isExistingCustomer,
                              doNotDisturb: false, // Add the actual value
                              buildingLocation:
                                  _buildingLocationController.text,
                            );
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content:
                                      Text('Customer updated successfully')),
                            );
                          } else {
                            await databaseProvider.addCustomer(
                              customerName: _customerNameController.text,
                              mobileNumber: _mobileNumberController.text,
                              whatsappNumber: _whatsappNumberController.text,
                              email: _emailController.text,
                              streetName: _streetNameController.text,
                              mainRoad: _mainRoadController.text,
                              landmark: _landMarkController.text,
                              buildingName:
                                  databaseProvider.buildingNameController.text,
                              buildingNumber: _buildingNumberController.text,
                              floor: _floorController.text,
                              roomNumber: _roomNumberController.text,
                              requiredBottles:
                                  int.parse(_weeklyConsumptionController.text),
                              numberOfDispensers:
                                  int.parse(_numberOfDispenserController.text),
                              currentSupplier: databaseProvider
                                  .currentSupplierController.text,
                              remark: _remarkController.text,
                              isBachelor: mainProvider.isBachelor,
                              isExistingCustomer:
                                  mainProvider.isExistingCustomer,
                              doNotDisturb: false, // Add the actual value
                              buildingLocation:
                                  _buildingLocationController.text,
                              deliveryDay: '', // Add the actual value
                              currentPrize:
                                  double.parse(_bottlePrizeController.text),
                              currentWeeklyConsumption: double.parse(
                                  _currentWeeklyConsumptionController.text),
                              enquiryId: '', // Add the actual value
                              addedByName: '', // Add the actual value
                              addedByPhone: '', // Add the actual value
                            );
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text('Customer added successfully')),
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
                      },
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  void _clearControllers() {
    _customerNameController.clear();
    _mobileNumberController.clear();
    // ... clear other controllers ...
  }
}

Widget buildTextField(TextEditingController controller, String label,
    String hint, double? width, double? height, int? maxline) {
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
        width: width ?? double.infinity,
        margin: EdgeInsets.symmetric(horizontal: 4),
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: SizedBox(
          height: height ?? 30,
          child: TextField(
            controller: controller,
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
        ),
      ),
    ],
  );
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

  CustomAutocompleteNew({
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
              return TextField(
                textAlign: TextAlign.left,
                focusNode: fieldFocusNode,
                controller: controller,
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
            onSelected: onSelected,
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
