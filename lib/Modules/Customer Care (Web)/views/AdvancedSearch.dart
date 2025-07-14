import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/ContainerWithBackButton.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/Results_advancedsearch_Transparent.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Container/resultContainer.dart';
import 'package:provider/provider.dart'; // Add provider import

import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Constants/my_functions.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../../Salesman/controllers/customerDetailScreenController.dart';
import '../Controllers/CustomerCareWebMainProvider.dart';
import '../Controllers/activityLogsProvider.dart';
import '../Controllers/customer.dart';
import 'ExistingCustomer_Details.dart';

class AdvancedSearch extends StatefulWidget {
  const AdvancedSearch({super.key});

  @override
  State<AdvancedSearch> createState() => _AdvancedSearchState();
}

class _AdvancedSearchState extends State<AdvancedSearch> {
  bool isAltPressed = false;
  bool isCtrlPressed = false;
  // Customer form data class to manage all controllers and focus nodes
  final _customerFormData = CustomerFormData();
  final _customerMessageController = TextEditingController();
  final _customerMessageFocus = FocusNode();
  final formFocusNode = FocusNode();
  List<Customer> searchResults = []; // To store search results

  @override
  void dispose() {
    // Dispose all controllers and focus nodes to prevent memory leaks
    _customerFormData.dispose();
    _customerMessageController.dispose();
    _customerMessageFocus.dispose();
    super.dispose();
  }

  void _focusNextField() {
    if (_customerFormData.phoneNumberFocus.hasFocus) {
      _customerFormData.whatsappNumberFocus.requestFocus();
    } else if (_customerFormData.whatsappNumberFocus.hasFocus) {
      _customerFormData.buildingNameFocus.requestFocus();
    } else if (_customerFormData.buildingNameFocus.hasFocus) {
      _customerFormData.floorNumberFocus.requestFocus();
    } else if (_customerFormData.floorNumberFocus.hasFocus) {
      _customerFormData.roomNumberFocus.requestFocus();
    } else if (_customerFormData.roomNumberFocus.hasFocus) {
      _customerFormData.locationCodeFocus.requestFocus();
    } else if (_customerFormData.locationCodeFocus.hasFocus) {
      _customerFormData.serviceDayFocus.requestFocus();
    } else if (_customerFormData.serviceDayFocus.hasFocus) {
      _customerFormData.weeklyConsumptionFocus.requestFocus();
    } else if (_customerFormData.weeklyConsumptionFocus.hasFocus) {
      _customerFormData.customerIdFocus.requestFocus();
    } else if (_customerFormData.customerIdFocus.hasFocus) {
      _customerFormData.customerCategoryFocus.requestFocus();
    } else if (_customerFormData.customerCategoryFocus.hasFocus) {
      _customerFormData.streetNameFocus.requestFocus();
    } else if (_customerFormData.streetNameFocus.hasFocus) {
      _customerFormData.mainRoadFocus.requestFocus();
    } else if (_customerFormData.mainRoadFocus.hasFocus) {
      _customerFormData.salesManFocus.requestFocus();
    } else if (_customerFormData.salesManFocus.hasFocus) {
      _customerFormData.salesExecutiveFocus.requestFocus();
    } else if (_customerFormData.salesExecutiveFocus.hasFocus) {
      _customerFormData.emiratesFocus.requestFocus();
    } else if (_customerFormData.emiratesFocus.hasFocus) {
      _customerFormData.routeFocus.requestFocus();
    } else if (_customerFormData.routeFocus.hasFocus) {
      _customerFormData.buildingNameSecondFocus.requestFocus();
    } else if (_customerFormData.buildingNameSecondFocus.hasFocus) {
      _customerFormData.landMarkFocus.requestFocus();
    } else if (_customerFormData.landMarkFocus.hasFocus) {
      _customerFormData.locationNameFocus.requestFocus();
    } else if (_customerFormData.locationNameFocus.hasFocus) {
      _customerFormData.customerPrizeFocus.requestFocus();
    } else if (_customerFormData.customerPrizeFocus.hasFocus) {
      _customerFormData.nextServiceDateFocus.requestFocus();
    } else if (_customerFormData.nextServiceDateFocus.hasFocus) {
      _customerFormData.customerNameFocus.requestFocus();
    } else if (_customerFormData.customerNameFocus.hasFocus) {
      _customerFormData.emailFocus.requestFocus();
    } else if (_customerFormData.emailFocus.hasFocus) {
      _customerFormData.joinedDateFocus.requestFocus();
    } else if (_customerFormData.joinedDateFocus.hasFocus) {
      _customerFormData.previousSupplierFocus.requestFocus();
    } else if (_customerFormData.previousSupplierFocus.hasFocus) {
      _customerFormData.previousWeeklyConsumptionFocus.requestFocus();
    }
  }

  void _focusPreviousField() {
    if (_customerFormData.previousWeeklyConsumptionFocus.hasFocus) {
      _customerFormData.previousSupplierFocus.requestFocus();
    } else if (_customerFormData.previousSupplierFocus.hasFocus) {
      _customerFormData.joinedDateFocus.requestFocus();
    } else if (_customerFormData.joinedDateFocus.hasFocus) {
      _customerFormData.emailFocus.requestFocus();
    } else if (_customerFormData.emailFocus.hasFocus) {
      _customerFormData.customerNameFocus.requestFocus();
    } else if (_customerFormData.customerNameFocus.hasFocus) {
      _customerFormData.nextServiceDateFocus.requestFocus();
    } else if (_customerFormData.nextServiceDateFocus.hasFocus) {
      _customerFormData.customerPrizeFocus.requestFocus();
    } else if (_customerFormData.customerPrizeFocus.hasFocus) {
      _customerFormData.locationNameFocus.requestFocus();
    } else if (_customerFormData.locationNameFocus.hasFocus) {
      _customerFormData.landMarkFocus.requestFocus();
    } else if (_customerFormData.landMarkFocus.hasFocus) {
      _customerFormData.buildingNameSecondFocus.requestFocus();
    } else if (_customerFormData.buildingNameSecondFocus.hasFocus) {
      _customerFormData.routeFocus.requestFocus();
    } else if (_customerFormData.routeFocus.hasFocus) {
      _customerFormData.emiratesFocus.requestFocus();
    } else if (_customerFormData.emiratesFocus.hasFocus) {
      _customerFormData.salesExecutiveFocus.requestFocus();
    } else if (_customerFormData.salesExecutiveFocus.hasFocus) {
      _customerFormData.salesManFocus.requestFocus();
    } else if (_customerFormData.salesManFocus.hasFocus) {
      _customerFormData.mainRoadFocus.requestFocus();
    } else if (_customerFormData.mainRoadFocus.hasFocus) {
      _customerFormData.streetNameFocus.requestFocus();
    } else if (_customerFormData.streetNameFocus.hasFocus) {
      _customerFormData.customerCategoryFocus.requestFocus();
    } else if (_customerFormData.customerCategoryFocus.hasFocus) {
      _customerFormData.customerIdFocus.requestFocus();
    } else if (_customerFormData.customerIdFocus.hasFocus) {
      _customerFormData.weeklyConsumptionFocus.requestFocus();
    } else if (_customerFormData.weeklyConsumptionFocus.hasFocus) {
      _customerFormData.serviceDayFocus.requestFocus();
    } else if (_customerFormData.serviceDayFocus.hasFocus) {
      _customerFormData.locationCodeFocus.requestFocus();
    } else if (_customerFormData.locationCodeFocus.hasFocus) {
      _customerFormData.roomNumberFocus.requestFocus();
    } else if (_customerFormData.roomNumberFocus.hasFocus) {
      _customerFormData.floorNumberFocus.requestFocus();
    } else if (_customerFormData.floorNumberFocus.hasFocus) {
      _customerFormData.buildingNameFocus.requestFocus();
    } else if (_customerFormData.buildingNameFocus.hasFocus) {
      _customerFormData.whatsappNumberFocus.requestFocus();
    } else if (_customerFormData.whatsappNumberFocus.hasFocus) {
      _customerFormData.phoneNumberFocus.requestFocus();
    }
  }

  void _clearFormFields() {
    _customerFormData.clearAll();
    _customerMessageController.clear();
    setState(() {
      searchResults.clear(); // Clear search results
    });
  }

  Widget _buildFormField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required FocusNode focusNode,
    FocusNode? nextFocus,
    bool isRequired = false,
    TextInputType keyboardType = TextInputType.text,
    Widget? suffix,
    bool readOnly = false,
    VoidCallback? onTap,
    double? width,
  }) {
    return Container(
      width: width,
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 4),
            child: Row(
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF545454),
                  ),
                ),
                // if (isRequired)
                //   const Text(
                //     ' *',
                //     style: TextStyle(
                //       fontSize: 12,
                //       color: Colors.red,
                //       fontWeight: FontWeight.bold,
                //     ),
                //   ),
              ],
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: Color(0xFFFF4F4F4),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  offset: const Offset(0, 4),
                  blurRadius: 8,
                  spreadRadius: -1,
                ),
              ],
            ),
            child: TextFormField(
              controller: controller,
              focusNode: focusNode,
              keyboardType: keyboardType,
              readOnly: readOnly,
              onTap: onTap,
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: TextStyle(
                  fontSize: 13,
                  color: Colors.grey[400],
                  fontFamily: 'Google Popins',
                ),
                contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                border: InputBorder.none,
                suffixIcon: suffix,
              ),
              validator: isRequired
                  ? (value) => (value == null || value.isEmpty)
                  ? 'This field is required'
                  : null
                  : null,
              onFieldSubmitted: (_) {
                if (nextFocus != null) {
                  nextFocus.requestFocus();
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  // Function to perform search using the provider
  Future<void> _performSearch() async {
    final provider = Provider.of<CustomerCareWebMainProvider>(context, listen: false);

    final nameQuery = _customerFormData.customerNameController.text;
    final emailQuery = _customerFormData.emailController.text;
    final placeQuery = _customerFormData.locationNameController.text;
    final phoneQuery = _customerFormData.phoneNumberController.text;
    final streetQuery = _customerFormData.streetNameController.text;
    final buildingQuery = _customerFormData.buildingNameController.text;
    final routeQuery = _customerFormData.routeController.text;
    if (nameQuery.isEmpty &&
        emailQuery.isEmpty &&
        placeQuery.isEmpty &&
        phoneQuery.isEmpty &&
        streetQuery.isEmpty &&
        buildingQuery.isEmpty &&
        routeQuery.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please enter at least one field to search.'),
          backgroundColor: Colors.red,
        ),
      );
      return; // Exit early
    }
    final results = await provider.searchCustomers(
      nameQuery: nameQuery.isNotEmpty ? nameQuery : null,
      emailQuery: emailQuery.isNotEmpty ? emailQuery : null,
      placeQuery: placeQuery.isNotEmpty ? placeQuery : null,
      phoneQuery: phoneQuery.isNotEmpty ? phoneQuery : null,
      streetQuery: streetQuery.isNotEmpty ? streetQuery : null,
      buildingQuery: buildingQuery.isNotEmpty ? buildingQuery : null,
      routeQuery: routeQuery.isNotEmpty ? routeQuery : null,
    );
  print(results.length.toString() + " results found");
    setState(() {
      searchResults = results;
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final formWidth = (width - 80) / 3; // Calculate width for form fields

    return KeyboardListener(
      autofocus: true,
      focusNode: formFocusNode,
      onKeyEvent: (KeyEvent event) {
        if (event is KeyDownEvent) {
          if (event.logicalKey == LogicalKeyboardKey.altLeft ||
              event.logicalKey == LogicalKeyboardKey.altRight) {
            isAltPressed = true;
          } else if (event.logicalKey == LogicalKeyboardKey.controlLeft ||
              event.logicalKey == LogicalKeyboardKey.controlRight) {
            isCtrlPressed = true;
          }

          // Define keyboard shortcuts
          if (isAltPressed) {
            switch (event.logicalKey) {
              case LogicalKeyboardKey.keyS:
              //_submitForm(context); // Alt + S to submit
                break;
              case LogicalKeyboardKey.keyC:
                _clearFormFields(); // Alt + C to clear
                break;
              case LogicalKeyboardKey.keyX:
                Navigator.pop(context); // Alt + X to exit
                break;
              case LogicalKeyboardKey.keyR:
                _customerFormData.customerNameFocus
                    .requestFocus(); // Alt + R to focus customer name
                break;
            // Add more shortcuts as needed
            }
          } else if (isCtrlPressed) {
            switch (event.logicalKey) {
              case LogicalKeyboardKey.keyS:
              //_submitForm(context); // Ctrl + S to submit
                break;
            // Add more Ctrl combinations
            }
          } else {
            // Handle arrow key navigation
            if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
              _focusNextField();
            } else if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
              _focusPreviousField();
            }
          }
        } else if (event is KeyUpEvent) {
          if (event.logicalKey == LogicalKeyboardKey.altLeft ||
              event.logicalKey == LogicalKeyboardKey.altRight) {
            isAltPressed = false;
          } else if (event.logicalKey == LogicalKeyboardKey.controlLeft ||
              event.logicalKey == LogicalKeyboardKey.controlRight) {
            isCtrlPressed = false;
          }
        }
      },
      child: Scaffold(
        backgroundColor: whiteF7F7,
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                sizedBoxHT25,
                const ContainerWithBackButton(),
                sizedBoxHT10,

                // Customer Message Container
                Container(
                  margin: const EdgeInsets.only(top: 5),
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.5),
                        spreadRadius: -4,
                        blurRadius: 5,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(
                        text: "Customer Message",
                        fontSize: font13,
                        fontweight: wt600,
                        color: blue3F9D,
                      ),
                      TextField(
                        keyboardType: TextInputType.text,
                        controller: _customerMessageController,
                        focusNode: _customerMessageFocus,
                        decoration: InputDecoration(
                          border: const OutlineInputBorder(
                            borderSide: BorderSide.none,
                          ),
                          hintText: "Type here...",
                          contentPadding: EdgeInsets.zero,
                          hintStyle: TextStyle(
                            color: grey9B9B,
                            fontSize: font12,
                            fontWeight: wt500,
                          ),
                        ),
                        onSubmitted: (_) {
                          _customerFormData.phoneNumberFocus.requestFocus();
                        },
                      ),
                    ],
                  ),
                ),
                sizedBoxHT15,

                // Search Form Container
                Container(
                  margin: const EdgeInsets.only(top: 5),
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.3),
                        spreadRadius: -4,
                        blurRadius: 5,
                        blurStyle: BlurStyle.outer,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // Form Fields - First Row
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // First Column
                          Expanded(
                            child: Column(
                              children: [
                                _buildFormField(
                                  controller:
                                  _customerFormData.phoneNumberController,
                                  label: "Phone Number",
                                  hint: "Enter phone number",
                                  focusNode: _customerFormData.phoneNumberFocus,
                                  nextFocus:
                                  _customerFormData.whatsappNumberFocus,
                                  isRequired: true,
                                  keyboardType: TextInputType.phone,
                                  width: formWidth,
                                ),
                                _buildFormField(
                                  controller:
                                  _customerFormData.buildingNameController,
                                  label: "Building Name",
                                  hint: "Enter building name",
                                  focusNode:
                                  _customerFormData.buildingNameFocus,
                                  nextFocus: _customerFormData.floorNumberFocus,
                                  isRequired: true,

                                  width: formWidth,
                                ),
                                // _buildFormField(
                                //   controller:
                                //   _customerFormData.locationCodeController,
                                //   label: "Location Code",
                                //   hint: "Enter location code",
                                //   focusNode:
                                //   _customerFormData.locationCodeFocus,
                                //   nextFocus: _customerFormData.serviceDayFocus,
                                //   isRequired: true,
                                //   width: formWidth,
                                // ),
                                _buildFormField(
                                  controller: _customerFormData
                                      .weeklyConsumptionController,
                                  label: "Weekly Consumption",
                                  hint: "Enter consumption",
                                  focusNode:
                                  _customerFormData.weeklyConsumptionFocus,
                                  nextFocus: _customerFormData.customerIdFocus,
                                  isRequired: true,
                                  keyboardType: TextInputType.number,
                                  width: formWidth,
                                ),
                                _buildFormField(
                                  controller: _customerFormData
                                      .customerCategoryController,
                                  label: "Customer Category",
                                  hint: "Select category",
                                  focusNode:
                                  _customerFormData.customerCategoryFocus,
                                  nextFocus: _customerFormData.streetNameFocus,
                                  isRequired: true,
                                  width: formWidth,
                                ),
                                _buildFormField(
                                  controller:
                                  _customerFormData.mainRoadController,
                                  label: "Main Road",
                                  hint: "Enter main road",
                                  focusNode: _customerFormData.mainRoadFocus,
                                  nextFocus: _customerFormData.salesManFocus,
                                  isRequired: true,
                                  width: formWidth,
                                ),
                                // _buildFormField(
                                //   controller: _customerFormData
                                //       .salesExecutiveController,
                                //   label: "Sales Executive",
                                //   hint: "Select executive",
                                //   focusNode:
                                //   _customerFormData.salesExecutiveFocus,
                                //   nextFocus: _customerFormData.emiratesFocus,
                                //   isRequired: true,
                                //   width: formWidth,
                                // ),
                              ],
                            ),
                          ),
                          sizedBoxWT15,
                          // Second Column
                          Expanded(
                            child: Column(
                              children: [
                                _buildFormField(
                                  controller: _customerFormData
                                      .whatsappNumberController,
                                  label: "Whatsapp Number",
                                  hint: "Enter whatsapp number",
                                  focusNode:
                                  _customerFormData.whatsappNumberFocus,
                                  nextFocus:
                                  _customerFormData.buildingNameFocus,
                                  isRequired: true,
                                  keyboardType: TextInputType.phone,
                                  width: formWidth,
                                ),
                                Row(
                                  children: [
                                    Expanded(
                                      child: _buildFormField(
                                        controller: _customerFormData
                                            .floorNumberController,
                                        label: "Floor Number",
                                        hint: "Floor",
                                        focusNode:
                                        _customerFormData.floorNumberFocus,
                                        nextFocus:
                                        _customerFormData.roomNumberFocus,
                                        isRequired: true,
                                        keyboardType: TextInputType.number,
                                        width: (formWidth - 10) / 2,
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: _buildFormField(
                                        controller: _customerFormData
                                            .roomNumberController,
                                        label: "Room Number",
                                        hint: "Room",
                                        focusNode:
                                        _customerFormData.roomNumberFocus,
                                        nextFocus:
                                        _customerFormData.locationCodeFocus,
                                        isRequired: true,
                                        keyboardType: TextInputType.number,
                                        width: (formWidth - 10) / 2,
                                      ),
                                    ),
                                  ],
                                ),
                                _buildFormField(
                                  controller:
                                  _customerFormData.serviceDayController,
                                  label: "Service Day",
                                  hint: "Select day",
                                  focusNode: _customerFormData.serviceDayFocus,
                                  nextFocus:
                                  _customerFormData.weeklyConsumptionFocus,
                                  isRequired: true,
                                  width: formWidth,
                                ),
                                _buildFormField(
                                  controller:
                                  _customerFormData.customerIdController,
                                  label: "Customer ID",
                                  hint: "Enter customer ID",
                                  focusNode: _customerFormData.customerIdFocus,
                                  nextFocus:
                                  _customerFormData.customerCategoryFocus,
                                  isRequired: true,
                                  width: formWidth,
                                ),
                                _buildFormField(
                                  controller:
                                  _customerFormData.streetNameController,
                                  label: "Street Name",
                                  hint: "Enter street name",
                                  focusNode: _customerFormData.streetNameFocus,
                                  nextFocus: _customerFormData.mainRoadFocus,
                                  isRequired: true,
                                  width: formWidth,
                                ),
                                // _buildFormField(
                                //   controller:
                                //   _customerFormData.salesManController,
                                //   label: "Sales Man",
                                //   hint: "Select sales man",
                                //   focusNode: _customerFormData.salesManFocus,
                                //   nextFocus:
                                //   _customerFormData.salesExecutiveFocus,
                                //   isRequired: true,
                                //   width: formWidth,
                                // ),
                              ],
                            ),
                          ),
                          sizedBoxWT15,
                          // Third Column
                          Expanded(
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: _buildFormField(
                                        controller: _customerFormData
                                            .emiratesController,
                                        label: "Emirates",
                                        hint: "Select emirates",
                                        focusNode:
                                        _customerFormData.emiratesFocus,
                                        nextFocus: _customerFormData.routeFocus,
                                        isRequired: true,
                                        width: (formWidth - 10) / 2,
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: _buildFormField(
                                        controller:
                                        _customerFormData.routeController,
                                        label: "Route",
                                        hint: "Select route",
                                        focusNode: _customerFormData.routeFocus,
                                        nextFocus: _customerFormData
                                            .buildingNameSecondFocus,
                                        isRequired: true,
                                        width: (formWidth - 10) / 2,
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    // Expanded(
                                    //   child: _buildFormField(
                                    //     controller: _customerFormData
                                    //         .buildingNameSecondController,
                                    //     label: "Building Name",
                                    //     hint: "Building name",
                                    //     focusNode: _customerFormData
                                    //         .buildingNameSecondFocus,
                                    //     nextFocus:
                                    //     _customerFormData.landMarkFocus,
                                    //     isRequired: true,
                                    //     width: (formWidth - 10) / 2,
                                    //   ),
                                    // ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: _buildFormField(
                                        controller: _customerFormData
                                            .landMarkController,
                                        label: "Land Mark",
                                        hint: "Enter landmark",
                                        focusNode:
                                        _customerFormData.landMarkFocus,
                                        nextFocus:
                                        _customerFormData.locationNameFocus,
                                        isRequired: true,
                                        width: (formWidth - 10) / 2,
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Expanded(
                                      child: _buildFormField(
                                        controller: _customerFormData
                                            .locationNameController,
                                        label: "Location Name",
                                        hint: "Enter location",
                                        focusNode:
                                        _customerFormData.locationNameFocus,
                                        nextFocus: _customerFormData
                                            .customerPrizeFocus,
                                        isRequired: true,
                                        width: (formWidth - 10) / 2,
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    // Expanded(
                                    //   child: _buildFormField(
                                    //     controller: _customerFormData
                                    //         .customerPrizeController,
                                    //     label: "Customer Prize",
                                    //     hint: "Enter prize",
                                    //     focusNode: _customerFormData
                                    //         .customerPrizeFocus,
                                    //     nextFocus: _customerFormData
                                    //         .nextServiceDateFocus,
                                    //     isRequired: true,
                                    //     keyboardType: TextInputType.number,
                                    //     width: (formWidth - 10) / 2,
                                    //   ),
                                    // ),
                                  ],
                                ),
                                _buildFormField(
                                  controller: _customerFormData
                                      .nextServiceDateController,
                                  label: "Next Service Date",
                                  hint: "Select date",
                                  focusNode:
                                  _customerFormData.nextServiceDateFocus,
                                  nextFocus:
                                  _customerFormData.customerNameFocus,
                                  isRequired: true,
                                  readOnly: true,
                                  onTap: () {
                                    // Show date picker
                                    showDatePicker(
                                      context: context,
                                      initialDate: DateTime.now(),
                                      firstDate: DateTime.now(),
                                      lastDate: DateTime.now()
                                          .add(const Duration(days: 365)),
                                    ).then((selectedDate) {
                                      if (selectedDate != null) {
                                        _customerFormData
                                            .nextServiceDateController
                                            .text =
                                        "${selectedDate.day}/${selectedDate.month}/${selectedDate.year}";
                                      }
                                    });
                                  },
                                  suffix: const Icon(Icons.calendar_today,
                                      size: 18),
                                  width: formWidth,
                                ),
                                _buildFormField(
                                  controller:
                                  _customerFormData.customerNameController,
                                  label: "Customer Name",
                                  hint: "Enter customer name",
                                  focusNode:
                                  _customerFormData.customerNameFocus,
                                  nextFocus: _customerFormData.emailFocus,
                                  isRequired: true,
                                  width: formWidth,
                                ),
                                Row(
                                  children: [
                                    Expanded(
                                      child: _buildFormField(
                                        controller:
                                        _customerFormData.emailController,
                                        label: "Email",
                                        hint: "Enter email",
                                        focusNode: _customerFormData.emailFocus,
                                        nextFocus:
                                        _customerFormData.joinedDateFocus,
                                        keyboardType:
                                        TextInputType.emailAddress,
                                        isRequired: true,
                                        width: (formWidth - 10) / 2,
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: _buildFormField(
                                        controller: _customerFormData
                                            .joinedDateController,
                                        label: "Joined Date",
                                        hint: "Select date",
                                        focusNode:
                                        _customerFormData.joinedDateFocus,
                                        nextFocus: _customerFormData
                                            .previousSupplierFocus,
                                        isRequired: true,
                                        readOnly: true,
                                        onTap: () {
                                          // Show date picker
                                          showDatePicker(
                                            context: context,
                                            initialDate: DateTime.now(),
                                            firstDate: DateTime(2000),
                                            lastDate: DateTime.now(),
                                          ).then((selectedDate) {
                                            if (selectedDate != null) {
                                              _customerFormData
                                                  .joinedDateController
                                                  .text =
                                              "${selectedDate.day}/${selectedDate.month}/${selectedDate.year}";
                                            }
                                          });
                                        },
                                        suffix: const Icon(Icons.calendar_today,
                                            size: 18),
                                        width: (formWidth - 10) / 2,
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Expanded(
                                      child: _buildFormField(
                                        controller: _customerFormData
                                            .previousSupplierController,
                                        label: "Previous Supplier",
                                        hint: "Enter supplier",
                                        focusNode: _customerFormData
                                            .previousSupplierFocus,
                                        nextFocus: _customerFormData
                                            .previousWeeklyConsumptionFocus,
                                        isRequired: true,
                                        width: (formWidth - 10) / 2,
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: _buildFormField(
                                        controller: _customerFormData
                                            .previousWeeklyConsumptionController,
                                        label: "Previous Weekly Consumption",
                                        hint: "Enter amount",
                                        focusNode: _customerFormData
                                            .previousWeeklyConsumptionFocus,
                                        keyboardType: TextInputType.number,
                                        isRequired: true,
                                        width: (formWidth - 10) / 2,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      sizedBoxHT25,

                      // Buttons Row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          // Clear All Button
                          InkWell(
                            onTap: () {
                              _customerFormData.clearAll();
                              _customerMessageController.clear();
                            },
                            child: Container(
                              width: width / 2.18,
                              height: 50,
                              decoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                      color: Colors.black12,
                                      blurStyle: BlurStyle.outer,
                                      blurRadius: 5

                                  )
                                ],
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(color: greyE9E9),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(
                                    Icons.settings_backup_restore_sharp,
                                    size: 12,
                                  ),
                                  const SizedBox(width: 8),
                                  Text_Widget(
                                    text: "Clear all",
                                    fontSize: font18,
                                    fontweight: wt600,
                                    color: grey5454,
                                  )
                                ],
                              ),
                            ),
                          ),

                          sizedBoxWT20,

                          // Search Button
                          Consumer<CustomerCareWebMainProvider>(
                            builder: (context,value,child) {
                              return value.searchLoader?Center(child: CircularProgressIndicator(color: Colors.blue,)): InkWell(
                                onTap: () async {
                                  await _performSearch();
                                  // showGeneralDialog(
                                  //   barrierLabel: "Label",
                                  //   barrierDismissible: true,
                                  //   barrierColor: Colors.black.withOpacity(0.5),
                                  //   transitionDuration:
                                  //   const Duration(milliseconds: 700),
                                  //   context: context,
                                  //   pageBuilder: (context, anim1, anim2) {
                                  //     return Align(
                                  //       alignment: Alignment.bottomCenter,
                                  //       child: Results_advancedsearch_transparent(
                                  //         results: searchResults,
                                  //       ),
                                  //     );
                                  //   },
                                  //   transitionBuilder:
                                  //       (context, anim1, anim2, child) {
                                  //     return SlideTransition(
                                  //       position: Tween(
                                  //         begin: const Offset(0, 1),
                                  //         end: const Offset(0, 0),
                                  //       ).animate(anim1),
                                  //       child: child,
                                  //     );
                                  //   },
                                  // );
                                },
                                child: Container(
                                  width: width / 2.18,
                                  height: 50,
                                  decoration: BoxDecoration(
                                    color: blue3F9D,
                                    boxShadow: [
                                      BoxShadow(
                                          color: Colors.black12,
                                          blurStyle: BlurStyle.outer,
                                          blurRadius: 5

                                      )
                                    ],
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Icon(
                                        Icons.search,
                                        size: 15,
                                        color: Colors.white,
                                      ),
                                      const SizedBox(width: 8),
                                      Text_Widget(
                                        text: "Search",
                                        fontSize: font18,
                                        fontweight: wt600,
                                        color: whiteFFFF,
                                      )
                                    ],
                                  ),
                                ),
                              );
                            }
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                sizedBoxHT25,

                // Results Section
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Text_Widget(
                    text: "Results",
                    fontSize: font15,
                    fontweight: wt500,
                  ),
                ),

                sizedBoxHT25,

                // Result Containers
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.spaceAround,
                //   children: searchResults.isNotEmpty
                //       ? searchResults
                //       .map((customer) => resultContainerWidget(
                //     customer: customer,
                //   ))
                //       .toList()
                //       :
                //
                //   const [
                //     // resultContainerWidget(
                //     //   name: 'Muhammed Faris kk',
                //     // ),
                //     // resultContainerWidget(
                //     //   name: 'Sabir Ali MN',
                //     // ),
                //     SizedBox()
                //   ],
                // ),
                Consumer3<CustomerCareWebMainProvider, ActivityLogsProvider, CustomerDetailsProvider>(
                  builder: (context1, carePro, activityLogPro, customerPro, value) {
                    print("${carePro.searchResults.length} search results found");

                    return SizedBox(
                      // height: MediaQuery.of(context).size.height,
                      child: carePro.searchResults.isNotEmpty
                          ? GridView.builder(
                        shrinkWrap: true,
                        // ✅ Allow scrolling
                        physics: const NeverScrollableScrollPhysics(),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2, // 2 cards per row
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          childAspectRatio: 0.12,
                          mainAxisExtent: 450, // Adjust height as needed
                        ),
                        itemCount: carePro.searchResults.length,
                        itemBuilder: (context, index) {
                          final customer = carePro.searchResults[index];
                          return GestureDetector(
                            onTap: () async {
                              carePro.tempCustomerMessageController.clear();
                              carePro.messageController.clear();
                              carePro.notifyListeners();

                              var customers = await carePro.fetchCustomerDetailsNewStructure(
                                customer.customerPhone!,
                                context,
                              );

                              if (customers != null) {
                                String? region = customers.first['REGION'];
                                String? cusID = customers.first['CUSTOMER_ID'];
                                print("customer id ... ${customer.id}");

                                carePro.fetchConsumptionHistory(customer.id);
                                carePro.getGreetingMessage();
                                carePro.getAllProducts(region);
                                activityLogPro.applyInitalActivityLogs("");
                                activityLogPro.fetchLastThreeActivityLogs(customer.id);
                                activityLogPro.getUserName();
                                await customerPro.loadInHandProductData(customer.id);

                                callNext(
                                  ExistingCustomer_Details(
                                    customer: customer.id,
                                    region: customer.region!,
                                    customers: customers,
                                  ),
                                  context,
                                );
                              }
                            },
                            child: resultContainerWidget(customer: customer),
                          );
                        },
                      )
                          : Center(
                        child: Text_Widget(
                          text: "No data found",
                          fontSize: font16,
                          fontweight: wt500,
                          color: black1111,
                        ),
                      ),
                    );
                  },
                ),

                sizedBoxHT120,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Customer Form Data class to manage controllers and focus nodes
class CustomerFormData {
  // Controllers
  final TextEditingController phoneNumberController = TextEditingController();
  final TextEditingController whatsappNumberController =
      TextEditingController();
  final TextEditingController buildingNameController = TextEditingController();
  final TextEditingController floorNumberController = TextEditingController();
  final TextEditingController roomNumberController = TextEditingController();
  final TextEditingController locationCodeController = TextEditingController();
  final TextEditingController serviceDayController = TextEditingController();
  final TextEditingController weeklyConsumptionController =
      TextEditingController();
  final TextEditingController customerIdController = TextEditingController();
  final TextEditingController customerCategoryController =
      TextEditingController();
  final TextEditingController streetNameController = TextEditingController();
  final TextEditingController mainRoadController = TextEditingController();
  final TextEditingController salesManController = TextEditingController();
  final TextEditingController salesExecutiveController =
      TextEditingController();
  final TextEditingController emiratesController = TextEditingController();
  final TextEditingController routeController = TextEditingController();
  final TextEditingController buildingNameSecondController =
      TextEditingController();
  final TextEditingController landMarkController = TextEditingController();
  final TextEditingController locationNameController = TextEditingController();
  final TextEditingController customerPrizeController = TextEditingController();
  final TextEditingController nextServiceDateController =
      TextEditingController();
  final TextEditingController customerNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController joinedDateController = TextEditingController();
  final TextEditingController previousSupplierController =
      TextEditingController();
  final TextEditingController previousWeeklyConsumptionController =
      TextEditingController();

  // Focus Nodes
  final FocusNode phoneNumberFocus = FocusNode();
  final FocusNode whatsappNumberFocus = FocusNode();
  final FocusNode buildingNameFocus = FocusNode();
  final FocusNode floorNumberFocus = FocusNode();
  final FocusNode roomNumberFocus = FocusNode();
  final FocusNode locationCodeFocus = FocusNode();
  final FocusNode serviceDayFocus = FocusNode();
  final FocusNode weeklyConsumptionFocus = FocusNode();
  final FocusNode customerIdFocus = FocusNode();
  final FocusNode customerCategoryFocus = FocusNode();
  final FocusNode streetNameFocus = FocusNode();
  final FocusNode mainRoadFocus = FocusNode();
  final FocusNode salesManFocus = FocusNode();
  final FocusNode salesExecutiveFocus = FocusNode();
  final FocusNode emiratesFocus = FocusNode();
  final FocusNode routeFocus = FocusNode();
  final FocusNode buildingNameSecondFocus = FocusNode();
  final FocusNode landMarkFocus = FocusNode();
  final FocusNode locationNameFocus = FocusNode();
  final FocusNode customerPrizeFocus = FocusNode();
  final FocusNode nextServiceDateFocus = FocusNode();
  final FocusNode customerNameFocus = FocusNode();
  final FocusNode emailFocus = FocusNode();
  final FocusNode joinedDateFocus = FocusNode();
  final FocusNode previousSupplierFocus = FocusNode();
  final FocusNode previousWeeklyConsumptionFocus = FocusNode();

  // Method to dispose all controllers and focus nodes
  void dispose() {
    // Dispose controllers
    phoneNumberController.dispose();
    whatsappNumberController.dispose();
    buildingNameController.dispose();
    floorNumberController.dispose();
    roomNumberController.dispose();
    locationCodeController.dispose();
    serviceDayController.dispose();
    weeklyConsumptionController.dispose();
    customerIdController.dispose();
    customerCategoryController.dispose();
    streetNameController.dispose();
    mainRoadController.dispose();
    salesManController.dispose();
    salesExecutiveController.dispose();
    emiratesController.dispose();
    routeController.dispose();
    buildingNameSecondController.dispose();
    landMarkController.dispose();
    locationNameController.dispose();
    customerPrizeController.dispose();
    nextServiceDateController.dispose();
    customerNameController.dispose();
    emailController.dispose();
    joinedDateController.dispose();
    previousSupplierController.dispose();
    previousWeeklyConsumptionController.dispose();

    // Dispose focus nodes
    phoneNumberFocus.dispose();
    whatsappNumberFocus.dispose();
    buildingNameFocus.dispose();
    floorNumberFocus.dispose();
    roomNumberFocus.dispose();
    locationCodeFocus.dispose();
    serviceDayFocus.dispose();
    weeklyConsumptionFocus.dispose();
    customerIdFocus.dispose();
    customerCategoryFocus.dispose();
    streetNameFocus.dispose();
    mainRoadFocus.dispose();
    salesManFocus.dispose();
    salesExecutiveFocus.dispose();
    emiratesFocus.dispose();
    routeFocus.dispose();
    buildingNameSecondFocus.dispose();
    landMarkFocus.dispose();
    locationNameFocus.dispose();
    customerPrizeFocus.dispose();
    nextServiceDateFocus.dispose();
    customerNameFocus.dispose();
    emailFocus.dispose();
    joinedDateFocus.dispose();
    previousSupplierFocus.dispose();
    previousWeeklyConsumptionFocus.dispose();
  }

  // Method to clear all fields
  void clearAll() {
    phoneNumberController.clear();
    whatsappNumberController.clear();
    buildingNameController.clear();
    floorNumberController.clear();
    roomNumberController.clear();
    locationCodeController.clear();
    serviceDayController.clear();
    weeklyConsumptionController.clear();
    customerIdController.clear();
    customerCategoryController.clear();
    streetNameController.clear();
    mainRoadController.clear();
    salesManController.clear();
    salesExecutiveController.clear();
    emiratesController.clear();
    routeController.clear();
    buildingNameSecondController.clear();
    landMarkController.clear();
    locationNameController.clear();
    customerPrizeController.clear();
    nextServiceDateController.clear();
    customerNameController.clear();
    emailController.clear();
    joinedDateController.clear();
    previousSupplierController.clear();
    previousWeeklyConsumptionController.clear();
  }
}
