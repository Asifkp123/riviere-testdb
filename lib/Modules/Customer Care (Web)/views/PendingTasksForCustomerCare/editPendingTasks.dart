import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Admin(web)/widgets/custom_dropdown_for_add_customer.dart';
import '../../../Admin(web)/widgets/keyboardAutoCompleteTextField.dart';
import '../../../Store Operator/modals/staffDetails.dart';
import '../../Controllers/CustomerCareWebMainProvider.dart';
import '../../Controllers/pendingTasksProvider.dart';
import '../../Widgets/AddotherProduct_DropDown.dart';
import '../../Widgets/showDialogs/addNewCustomer.dart';

class CustomerFormScreen extends StatefulWidget {
  String id,from;
  final List<String>? existingMobileNumbers;
  final Set<int>? existingWhatsAppIndexes;
  final List<String>? existingManualWhatsApp;
  final bool isEditing;
   CustomerFormScreen({Key? key,required this.id,required this.from, this.existingMobileNumbers,
  this.existingWhatsAppIndexes,
  this.existingManualWhatsApp,
  this.isEditing = false,}) : super(key: key);

  @override
  State<CustomerFormScreen> createState() => _CustomerFormScreenState();
}

class _CustomerFormScreenState extends State<CustomerFormScreen> {
  // Focus nodes for form navigation
  final _customerFormData = CustomerFormData();
  String _selectedRegion = 'Dubai';
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _customerFormData.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit details'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
      ),
      backgroundColor: Colors.grey[50],
      body: Consumer<CustomerCareWebMainProvider>(
        builder: (context, log, child) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Left Column
                    Expanded(
                      child: _buildLeftColumn(log),
                    ),
                    const SizedBox(width: 16),

                    // Middle Column
                    Expanded(
                      child: _buildMiddleColumn(log),
                    ),
                    const SizedBox(width: 16),

                    // Right Column
                    Expanded(
                      child: _buildRightColumn(log),
                    ),
                  ],
                ),
                _buildFormField(
                  controller: log.remarkController,
                  label: "Remarks",
                  hint: "Enter any additional notes",
                  focusNode: _customerFormData.remarkFocus,
                  nextFocus: null,
                ),
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Consumer<CustomerCareWebMainProvider>(
                      builder: (context, value, child) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  "Order Details",
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.keyboard_arrow_up),
                                  onPressed: () {},
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints(),
                                ),
                              ],
                            ),
                            const Divider(),


                            Padding(
                              padding:
                              const EdgeInsets.only(top: 8, bottom: 16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "Delivery Date",
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xFF9B9B9B),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  InkWell(
                                    onTap: () async {
                                      final pickedDate = await showDatePicker(
                                        context: context,
                                        initialDate: log
                                            .selectedDeliveryDate, // Use provider value
                                        firstDate: DateTime.now()
                                            .subtract(const Duration(days: 30)),
                                        lastDate: DateTime.now()
                                            .add(const Duration(days: 365)),
                                      );
                                      if (pickedDate != null) {
                                        log.setDeliveryDate(
                                            pickedDate); // Use provider method
                                      }
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 16, vertical: 12),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                            color: const Color(0xFFEEEEEE)),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            "${log.selectedDeliveryDate.day}-${log.selectedDeliveryDate.month}-${log.selectedDeliveryDate.year}", // Use provider value
                                            style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                          const Icon(
                                            Icons.calendar_month,
                                            color: Color(0xFF3F9DD1),
                                            size: 18,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),



                            value.selectedProductsForCC.isNotEmpty
                                ? ListView.builder(
                              shrinkWrap: true,
                              itemCount: value.selectedProductsForCC.length,
                              itemBuilder: (context, index) {
                                final product = value.selectedProductsForCC[index];
                                return Container(
                                  padding: const EdgeInsets.symmetric(vertical: 4),
                                  margin: const EdgeInsets.symmetric(vertical: 4),
                                  decoration: BoxDecoration(
                                    color: whiteFFFF,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 12),
                                    child: Column(
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text_Widget(
                                              text: product.productName!,
                                              fontSize: font12,
                                              fontweight: wt400,
                                              color: blue3F9D,
                                            ),
                                            Text_Widget(
                                              text: product.displayPrice,
                                              fontSize: font12,
                                              fontweight: wt400,
                                              color: blue3F9D,
                                            ),
                                          ],
                                        ),
                                        const SizedBox(
                                          height: 15,
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              children: [
                                                const Icon(Icons.sell_outlined,
                                                    size: 17),
                                                const SizedBox(
                                                  width: 15,
                                                ),
                                                Text_Widget(
                                                  text: "Sales",
                                                  fontSize: font12,
                                                  fontweight: wt600,
                                                  color: black1111,
                                                ),
                                              ],
                                            ),
                                            Row(
                                              children: [
                                                GestureDetector(
                                                  onTap: () {
                                                    print(index);
                                                    print("asdasdasdads");
                                                    print(value.selectedProductsForCC.length.toString()+"asdvascasd");
                                                    value.decrement(index);
                                                    value.selectedProducts[index].proQuantity.text =
                                                        value.getCount(index).toStringAsFixed(1); // Sync controller
                                                  },
                                                  child: const CircleAvatar(
                                                    backgroundColor: blueF3FF,
                                                    radius: 12,
                                                    child: Icon(
                                                      Icons.remove,
                                                      color: blue3F9D,
                                                      size: 15,
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(
                                                  width: 15,
                                                ), // Ensure this is SizedBox(width: 10)
                                                SizedBox(
                                                  width: 50,

                                                  child: TextField(
                                                    controller: value.selectedProducts[index].proQuantity, // Use proQuantity
                                                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                                    textAlign: TextAlign.center,
                                                    style:  TextStyle(
                                                      fontSize: font14,
                                                      fontWeight: FontWeight.w500,
                                                      color: black1111,
                                                    ),
                                                    decoration: const InputDecoration(
                                                      border: InputBorder.none,
                                                      contentPadding: EdgeInsets.zero,
                                                    ),
                                                    inputFormatters: [
                                                      FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')), // Allow up to 2 decimals
                                                    ],
                                                    onChanged: (newValue) {
                                                      final parsedValue = double.tryParse(newValue) ?? 1.0;
                                                      value.updateQuantity(index, parsedValue);
                                                    },
                                                  ),
                                                ),
                                                const SizedBox(
                                                  width: 15,
                                                ), // Ensure this is SizedBox(width: 10)
                                                GestureDetector(
                                                  onTap: () {
                                                    value.increment(index);
                                                    value.selectedProducts[index].proQuantity.text =
                                                        value.getCount(index).toStringAsFixed(1); // Sync controller
                                                  },
                                                  child: const CircleAvatar(
                                                    radius: 12,
                                                    backgroundColor: blueF3FF,
                                                    child: Icon(
                                                      Icons.add,
                                                      color: blue3F9D,
                                                      size: 15,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            )
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            )
                                : const Text("No Products"),

                            const SizedBox(
                              height: 8,
                            ),
                            AddOtherProductDropDown(region: _selectedRegion, from: '',),
                            const SizedBox(
                              height: 8,
                            ),
                            InkWell(
                              onTap: () {
                                log.toggleUrgency(!log.isUrgent);
                              },
                              borderRadius: BorderRadius.circular(20),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 8),
                                decoration: BoxDecoration(
                                  color:
                                  log.isUrgent ? green00A82A : Colors.white,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: log.isUrgent
                                        ? Colors.transparent
                                        : const Color(0xFFEEEEEE),
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      log.isUrgent
                                          ? Icons.check_circle
                                          : Icons.circle_outlined,
                                      size: 16,
                                      color: log.isUrgent
                                          ? Colors.white
                                          : const Color(0xFF9B9B9B),
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      "Very Urgent Order",
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: log.isUrgent
                                            ? Colors.white
                                            : const Color(0xFF545454),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 8,
                            ),

                            Align(
                              alignment: Alignment.center,
                              child: SizedBox(
                                width: MediaQuery.of(context).size.width / 2,
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      flex: 2,
                                      child: SecondaryButton_Widget(
                                        text: 'Cancel',
                                        onPressed: () {
                                          Navigator.pop(context);
                                        },
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 15,
                                    ),
                                    Expanded(
                                      flex: 2,
                                      child: Consumer<CustomerCareWebMainProvider>(
                                        builder: (context, log, child) {
                                          return log.isSubmitting
                                              ? const Center(child: CircularProgressIndicator())
                                              : PrimaryButton_Widget(
                                            text: 'Submit',
                                            onPressed: () async {
                                              final logPending = Provider.of<PendingTasksProvider>(context, listen: false);
                                              final success = await log.submitData(context, widget.id);

                                              if (success) {
                                                if (widget.from == "Existing") {
                                                  logPending.fetchInitalPendingTasks("EXISTING CUSTOMER", context);
                                                } else if (widget.from == "New") {
                                                  logPending.fetchInitalPendingTasks("NEW CUSTOMER", context);
                                                } else if (widget.from == "New Connection") {
                                                  logPending.fetchInitalPendingTasks("NEW_CONNECTION", context);
                                                }
                                              }
                                            },
                                          );
                                        },
                                      ),
                                    )


                                  ],
                                ),
                              ),
                            ),
                          ],
                        );
                      }),
                ),



              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildLeftColumn(CustomerCareWebMainProvider log) {
    return Column(
      children: [
        // Customer Type Dropdown
        // _buildCustomerTypeDropdown(log),
        // const SizedBox(height: 10),

        // Customer Name Field
        _buildFormField(
          controller: log.customerNameController,
          label: "Customer Name",
          hint: "Enter customer name",
          focusNode: _customerFormData.customerNameFocus,
          nextFocus: _customerFormData.mobileNumberFocus,
          isRequired: true,
          keyboardType: TextInputType.text,
        ),

        // Mobile Number Form
        // MobileNumberForms(
        //   initialMobileNumbers: widget.existingMobileNumbers,
        //   initialSelectedWhatsAppIndexes: widget.existingWhatsAppIndexes,
        //   initialManualWhatsappNumbers: widget.existingManualWhatsApp,
        //   onNumbersChanged: (List<String> mobileNumbers, Set<int> whatsappIndexes, [List<String> manualWhatsappNumbers = const []]) {
        //     log.updateMobileNumbers(mobileNumbers, whatsappIndexes, manualWhatsappNumbers);
        //     // Handle the updated data
        //     print('Mobile Numbers: $mobileNumbers');
        //     print('WhatsApp Indexes: $whatsappIndexes');
        //     print('Manual WhatsApp: $manualWhatsappNumbers');
        //   },
        // ),
        //
        // // // WhatsApp Numbers Display
        // if (log.whatsappNumbers.isNotEmpty) _buildWhatsAppNumbersList(log),

        _buildFormField(
          controller: log.mobileNumberController,
          label: "Mobile Number",
          hint: "Enter Mobile Number",
          focusNode:
          _customerFormData.mobileNumberFocus,
          nextFocus: _customerFormData.whatsappNumberFocus,
          keyboardType: TextInputType.phone,

        ),
        _buildFormField(
          controller: log.whatsAppNumberController,
          label: "WhatsApp Number",
          hint: "Enter WhatsApp number",
          focusNode:
          _customerFormData.whatsappNumberFocus,
          nextFocus: _customerFormData.emailFocus,
          keyboardType: TextInputType.phone,

        ),
        _buildFormField(
          controller: log.emailController,
          // controller: _customerFormData.emailController,
          label: "Email",
          hint: "Enter email",
          focusNode: _customerFormData.emailFocus,
          nextFocus: _customerFormData.routeFocus,
          keyboardType: TextInputType.emailAddress,
        ),



        // Route Selection
        _buildRouteSelection(log),
      ],
    );
  }

  Widget _buildMiddleColumn(CustomerCareWebMainProvider log) {
    return Column(
      children: [
        // Location Selection
        _buildLocationSelection(log),
        const SizedBox(height: 15),

        // Building Name Selection
        _buildBuildingNameSelection(log),
        const SizedBox(height: 15),
        _buildFormField(
          controller: log.customerBuildingLocation,
          // controller: _customerFormData
          //     .buildingLocationController,
          label: "Building Location",
          hint: "Enter Building Location",
          focusNode:
          _customerFormData.buildingLocationFocus,
          nextFocus: _customerFormData.streetNameFocus,
          isRequired: true,
        ),
        _buildFormField(
          controller: log.streetNameController,
          // _customerFormData.streetNameController,
          label: "Street Name",
          hint: "Enter street name",
          focusNode: _customerFormData.streetNameFocus,
          nextFocus: _customerFormData.mainRoadFocus,
        ),


        _buildFormField(
          controller: log.mainRoadController,
          // _customerFormData.mainRoadController,
          label: "Main Road",
          hint: "Enter Main Road",
          focusNode: _customerFormData.mainRoadFocus,
          nextFocus: _customerFormData.landmarkFocus,
        ),
        _buildFormField(
          controller: log.landMarkController,
          // _customerFormData.landmarkController,
          label: "Landmark",
          hint: "Enter landmark",
          focusNode: _customerFormData.landmarkFocus,
          nextFocus: _customerFormData.buildingNameFocus,
        ),
        // Consumer<CustomerCareWebMainProvider>(
        //     builder: (context, nValue, child) {
        //       final selectedBuildingNAme =
        //           nValue.buildingName;
        //       return FutureBuilder<List<String>>(
        //           future: nValue.getBuldingNameByLocationCC(
        //               context, selectedBuildingNAme),
        //           builder: (context, snapshot) {
        //             print(
        //                 "buildingname dropdown - Data available: ${snapshot.hasData}, Data: ${snapshot.data}");
        //             List<String> availablenames = [];
        //             // When data is available, use it
        //             if (snapshot.hasData &&
        //                 snapshot.data != null) {
        //               availablenames = snapshot.data!;
        //             }
        //             print(
        //                 "Locations for dropdown: $availablenames");
        //             return Column(
        //               crossAxisAlignment:
        //               CrossAxisAlignment.start,
        //               children: [
        //                  Text(
        //                   'Building Name',
        //                   style: TextStyle(
        //                     color: grey5454,
        //                     fontSize: 12,
        //                   ),
        //                 ),
        //                 const SizedBox(height: 5),
        //                 Consumer<CustomerCareWebMainProvider>(
        //                   builder: (context, nValue, child) {
        //                     bool isLocationSelected = nValue.locationController.text.isNotEmpty;
        //
        //                     return KeyboardAutocompleteTextFieldNew(
        //                       hint: 'Select Building Name',
        //                       nextFocusNode: _customerFormData.buildingNumberFocus,
        //                       options: availablenames,
        //                       controller: nValue.buildingNameController,
        //                       focusNode: _customerFormData.buildingNameFocus,
        //                       onTap: () {
        //                         if (!isLocationSelected) {
        //                           // Show SnackBar and prevent interaction if no location is selected
        //                           ScaffoldMessenger.of(context).showSnackBar(
        //                             const SnackBar(
        //                               backgroundColor: Colors.red,
        //                               content: Text('Please select a location first.'),
        //                               duration: Duration(seconds: 2),
        //                             ),
        //                           );
        //                           // Prevent the field from gaining focus
        //                           _customerFormData.buildingNameFocus.unfocus();
        //                           return;
        //                         }
        //                         // Allow interaction if a location is selected
        //                         _customerFormData.buildingNameFocus.requestFocus();
        //                       },
        //                       onOptionSelected: (String selection) {
        //                         if (!isLocationSelected) {
        //                           // Prevent selection if no location is selected
        //                           ScaffoldMessenger.of(context).showSnackBar(
        //                             const SnackBar(
        //                               backgroundColor: Colors.red,
        //                               content: Text('Please select a location first.'),
        //                               duration: Duration(seconds: 2),
        //                             ),
        //                           );
        //                           return;
        //                         }
        //
        //                         // Proceed with the selection logic if a location is selected
        //                         nValue.setBuildingNAme(selection);
        //                         nValue.setBuildingNameSelection(selection);
        //                         // Set the building ID when a name is selected
        //                         String buildingId = nValue.buildingIdMap[selection] ?? "";
        //                         nValue.setBuildingId(buildingId);
        //                         print("Selected buildingname-----: $selection");
        //                         print("Selected building ID: $buildingId");
        //                       },
        //                     );
        //                   },
        //                 ),
        //               ],
        //             );
        //           });
        //     }),
        const SizedBox(height: 15),
        Row(
          children: [
            Expanded(
              child: _buildFormField(
                controller: log.buildingNumberController,
                // _customerFormData
                //     .buildingNumberController,
                label: "Building Number",
                hint: "Number",
                focusNode:
                _customerFormData.buildingNumberFocus,
                nextFocus: _customerFormData.floorFocus,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildFormField(
                controller: log.floorController,
                // _customerFormData.floorController,
                label: "Floor",
                hint: "Floor",
                focusNode: _customerFormData.floorFocus,
                nextFocus:
                _customerFormData.roomNumberFocus,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child:
              Consumer<CustomerCareWebMainProvider>(
                  builder: (context, pro, child) {
                    return _buildFormField(
                      controller: log.roomController,
                      // _customerFormData.roomNumberController,
                      label: "Room",
                      hint: "Room",
                      focusNode:
                      _customerFormData.roomNumberFocus,
                      nextFocus: pro.selectedIndex == 0
                          ? _customerFormData
                          .currentSupplierFocus
                          : _customerFormData
                          .weeklyConsumptionFocus,
                    );
                  }),
            ),
          ],
        ),




      ],
    );
  }

  Widget _buildRightColumn(CustomerCareWebMainProvider log) {
    return Column(
      children: [
        // Current Supplier and Consumption (Tab 0)
        Consumer<CustomerCareWebMainProvider>(
          builder: (context, tabProvider, child) {
            return
              widget.from == "New" ?
            Column(
              children: [
                _buildFormField(
                  controller: log.currentSupplierController,
                  label: "Current Supplier",
                  hint: "Enter supplier",
                  focusNode: _customerFormData.currentSupplierFocus,
                  nextFocus: _customerFormData.currentWeeklyConsumptionFocus,
                ),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: TextFormField(
                    controller: log.weeklyConsumptionController,
                    focusNode: _customerFormData.weeklyConsumptionFocus,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    enabled: true,
                    decoration: InputDecoration(
                      hintText: 'Enter amount',
                      hintStyle: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[400],
                        fontFamily: 'Google Popins', // Update to 'Poppins' if using GoogleFonts.poppins
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      border: InputBorder.none,
                    ),
                    onChanged: (String value) {
                      print("onChanged triggered with value: $value");
                      log.fetchBottlePriceCalculation(value);
                    },
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter Bottle Count';
                      }
                      int? bottleCount = int.tryParse(value);
                      if (bottleCount == null || bottleCount <= 0) {
                        return 'Please enter a valid number greater than zero';
                      }
                      return null;
                    },
                    onFieldSubmitted: (_) {
                      print("onFieldSubmitted triggered");
                      if (_customerFormData.bottlePrizeFocus != null) {
                        FocusScope.of(context).requestFocus(_customerFormData.bottlePrizeFocus);
                      }
                    },
                    onTap: () {
                      print("TextFormField tapped");
                    },
                  ),
                ),
              ],
            )
                : const SizedBox();
          },
        ),

        // Weekly Consumption and Bottle Price
        _buildWeeklyConsumptionRow(log),

        // Accessories Tab (Tab 1)
        Consumer<CustomerCareWebMainProvider>(
          builder: (context, tabProvider, child) {
            return
              widget.from == "Existing" ?
              _buildAccessoriesSection(log)
                : const SizedBox();
          },
        ),

        // Number of Dispenser (Tab 0)
        Consumer<CustomerCareWebMainProvider>(
          builder: (context, tabProvider, child) {
            return
              widget.from == "New" ?
            _buildFormField(
              controller: log.noOfDispenserController,
              label: "Number Of Dispenser",
              hint: "Enter number of dispenser",
              focusNode: _customerFormData.numberofDispenserFocus,
              nextFocus: _customerFormData.remarkFocus,
              keyboardType: TextInputType.number,
              isNumeric: true,
            )
                : const SizedBox();
          },
        ),

        // Do Not Disturb Toggle
        _buildDoNotDisturbToggle(log),
      ],
    );
  }

  // Widget _buildCustomerTypeDropdown(CustomerCareWebMainProvider log) {
  //   return Column(
  //     children: [
  //       const Padding(
  //         padding: EdgeInsets.only(left: 4, bottom: 4),
  //         child: Row(
  //           children: [
  //             Text(
  //               'Customer Type',
  //               style: TextStyle(
  //                 fontSize: 12,
  //                 fontWeight: FontWeight.w500,
  //                 color: Color(0xFF545454),
  //               ),
  //             ),
  //             Text(
  //               ' *',
  //               style: TextStyle(
  //                 fontSize: 12,
  //                 color: Colors.red,
  //                 fontWeight: FontWeight.bold,
  //               ),
  //             ),
  //           ],
  //         ),
  //       ),
  //       Consumer<CustomerCareWebMainProvider>(
  //         builder: (context, databaseProvider, child) {
  //           return CustomDropdownForAddCustomer(
  //             showShadow: true,
  //             width: double.infinity,
  //             borderColor: Colors.white,
  //             borderRadius: 12,
  //             title: 'Customer Type',
  //             showTitle: false,
  //             hintText: 'Customer Type',
  //             focusNode: _customerFormData.customerTypeFocusNode,
  //             nextFocusNode: _customerFormData.customerNameFocus,
  //             options: databaseProvider.customerTypeNames,
  //             onSelected: (String? selected) {
  //               if (selected != null) {
  //                 databaseProvider.updateCustomerType(selected);
  //               }
  //             },
  //           );
  //         },
  //       ),
  //     ],
  //   );
  // }

  Widget _buildWhatsAppNumbersList(CustomerCareWebMainProvider log) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),
        const Text(
          'Selected WhatsApp Numbers',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: Color(0xFF545454),
          ),
        ),
        const SizedBox(height: 4),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: log.whatsappNumbers.length,
          itemBuilder: (context, index) {
            return Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.green.shade300),
              ),
              child: Text(log.whatsappNumbers[index]),
            );
          },
        ),
      ],
    );
  }

  // Widget _buildRouteSelection(CustomerCareWebMainProvider log) {
  //   return Consumer<CustomerCareWebMainProvider>(
  //     builder: (context, routeValue, child) {
  //       final selectedRegion = routeValue.regionName;
  //
  //       return FutureBuilder<List<RouteModel>>(
  //         key: ValueKey(selectedRegion),
  //         future: routeValue.getRoutesByRegionCC(context, selectedRegion),
  //         builder: (context, snapshot) {
  //           List<RouteModel> availableRoutes = [];
  //
  //           if (snapshot.connectionState == ConnectionState.waiting) {
  //             return _buildRouteField(
  //               hint: 'Loading Routes...',
  //               options: [],
  //               controller: routeValue.routeController,
  //               onOptionSelected: (RouteModel selection) {},
  //             );
  //           }
  //
  //           if (snapshot.hasData) {
  //             availableRoutes = snapshot.data!;
  //           }
  //
  //           if (snapshot.hasError) {
  //             return _buildRouteField(
  //               hint: 'Error loading routes',
  //               options: [],
  //               controller: routeValue.routeController,
  //               onOptionSelected: (RouteModel selection) {},
  //             );
  //           }
  //
  //           return _buildRouteField(
  //             hint: 'Select Route',
  //             options: availableRoutes,
  //             controller: routeValue.routeController,
  //             onOptionSelected: (RouteModel selection) async {
  //               routeValue.setroute(selection.routeName);
  //               routeValue.setRouteSelection(selection.routeName);
  //               print("Selected route: $selection");
  //
  //               try {
  //                 List<String> routesLocation = await routeValue.getLocationByRoutesCC(context, selection.routeName);
  //                 print("Selected route: $selection, Available Locations: $routesLocation");
  //               } catch (e) {
  //                 print("Error fetching locations: $e");
  //               }
  //             },
  //           );
  //         },
  //       );
  //     },
  //   );
  // }

  // Widget _buildRouteField({
  //   required String hint,
  //   required List<RouteModel> options,
  //   required TextEditingController controller,
  //   required Function(RouteModel) onOptionSelected,
  // }) {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       const Text(
  //         'Route',
  //         style: TextStyle(
  //           color: Color(0xFF545454),
  //           fontSize: 12,
  //         ),
  //       ),
  //       const SizedBox(height: 5),
  //       KeyboardAutocompleteTextFieldNewForRoute(
  //         hint: hint,
  //         nextFocusNode: _customerFormData.locationFocus,
  //         options: options,
  //         controller: controller,
  //         focusNode: _customerFormData.routeFocus,
  //         onOptionSelected: onOptionSelected,
  //       ),
  //     ],
  //   );
  // }
  Widget _buildRouteField({
    required String hint,
    required List<String> options,
    required TextEditingController controller,
    required Function(String) onOptionSelected,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Route',
          style: TextStyle(
            color: Color(0xFF545454),
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 5),
        KeyboardAutocompleteTextFieldNew(
          hint: hint,
          nextFocusNode: _customerFormData.locationFocus,
          options: options,
          controller: controller,
          focusNode: _customerFormData.routeFocus,
          onOptionSelected: onOptionSelected,
        ),
      ],
    );
  }

  Widget _buildRouteSelection(CustomerCareWebMainProvider log) {
    return Consumer<CustomerCareWebMainProvider>(
      builder: (context, routeValue, child) {
        final selectedRegion = routeValue.regionName;

        return FutureBuilder<List<String>>(
          key: ValueKey(selectedRegion),
          future: routeValue.getRoutesByRegionCC(context, selectedRegion),
          builder: (context, snapshot) {
            List<String> availableRoutes = [];

            if (snapshot.connectionState == ConnectionState.waiting) {
              return _buildRouteField(
                hint: 'Loading Routes...',
                options: [],
                controller: routeValue.routeController,
                onOptionSelected: (String selection) {},
              );
            }

            if (snapshot.hasData) {
              availableRoutes = snapshot.data!;
            }

            if (snapshot.hasError) {
              return _buildRouteField(
                hint: 'Error loading routes',
                options: [],
                controller: routeValue.routeController,
                onOptionSelected: (String selection) {},
              );
            }

            return _buildRouteField(
              hint: 'Select Route',
              options: availableRoutes,
              controller: routeValue.routeController,
              onOptionSelected: (String selection) async {
                routeValue.setroute(selection,"");
                routeValue.setRouteSelection(selection);
                print("Selected route: $selection");

                try {
                  List<String> routesLocation = await routeValue.getLocationByRoutesCC(context, selection);
                  print("Selected route: $selection, Available Locations: $routesLocation");
                } catch (e) {
                  print("Error fetching locations: $e");
                }
              },
            );
          },
        );
      },
    );
  }


  Widget _buildLocationSelection(CustomerCareWebMainProvider log) {
    return Consumer<CustomerCareWebMainProvider>(
      builder: (context, locValue, child) {
        final selectedRoute = locValue.routeNo;
        print("selectedRoute11111111111: $selectedRoute");

        return FutureBuilder<List<String>>(
          key: ValueKey(selectedRoute),
          future: locValue.getLocationByRoutesCC(context, selectedRoute),
          builder: (context, snapshot) {
            List<String> availableLoc = [];

            if (snapshot.connectionState == ConnectionState.waiting) {
              return _buildLocationField(
                hint: 'Loading Locations...',
                options: [],
                controller: locValue.locationController,
                onOptionSelected: (String selection) {},
                onTap: () {},
              );
            }

            if (snapshot.hasData && snapshot.data != null) {
              availableLoc = snapshot.data!;
            }

            if (snapshot.hasError) {
              return _buildLocationField(
                hint: 'Error loading locations',
                options: [],
                controller: locValue.locationController,
                onOptionSelected: (String selection) {},
                onTap: () {},
              );
            }

            return _buildLocationField(
              hint: 'Select Location',
              options: availableLoc,
              controller: locValue.locationController,
              onOptionSelected: (String selection) async {
                final routeValue = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
                bool isRouteSelected = routeValue.routeController.text.isNotEmpty;

                if (!isRouteSelected) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      backgroundColor: Colors.red,
                      content: Text('Please select a route first.'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                  return;
                }

                // locValue.setBuildingNAme(selection);
                locValue.setLocationSelection(selection);
                print("Selected location-----: $selection");

                try {
                  List locationBuildingNAme = await locValue.getBuldingNameByLocationCC(context, selection);
                  print("Selected location--: $selection, Available Buildings: $locationBuildingNAme");
                } catch (e) {
                  print("Error fetching buildings: $e");
                }
              },
              onTap: () {
                final routeValue = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
                bool isRouteSelected = routeValue.routeController.text.isNotEmpty;

                if (!isRouteSelected) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      backgroundColor: Colors.red,
                      content: Text('Please select a route first.'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                  _customerFormData.locationFocus.unfocus();
                  return;
                }
                _customerFormData.locationFocus.requestFocus();
              },
            );
          },
        );
      },
    );
  }

  Widget _buildLocationField({
    required String hint,
    required List<String> options,
    required TextEditingController controller,
    required Function(String) onOptionSelected,
    required VoidCallback onTap,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Location',
          style: TextStyle(
            color: Color(0xFF545454),
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 8),
        KeyboardAutocompleteTextFieldNew(
          hint: hint,
          nextFocusNode: _customerFormData.buildingLocationFocus,
          options: options,
          controller: controller,
          focusNode: _customerFormData.locationFocus,
          onOptionSelected: onOptionSelected,
          onTap: onTap,
        ),
      ],
    );
  }

  Widget _buildBuildingNameSelection(CustomerCareWebMainProvider log) {
    return Consumer<CustomerCareWebMainProvider>(
      builder: (context, nValue, child) {
        final selectedBuildingNAme = nValue.buildingName;
        return FutureBuilder<List<String>>(
          future: nValue.getBuldingNameByLocationCC(context, selectedBuildingNAme),
          builder: (context, snapshot) {
            List<String> availablenames = [];
            if (snapshot.hasData && snapshot.data != null) {
              availablenames = snapshot.data!;
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Building Name',
                  style: TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 5),
                Consumer<CustomerCareWebMainProvider>(
                  builder: (context, nValue, child) {
                    bool isLocationSelected = nValue.locationController.text.isNotEmpty;

                    return KeyboardAutocompleteTextFieldNew(
                      hint: 'Select Building Name',
                      nextFocusNode: _customerFormData.buildingNumberFocus,
                      options: availablenames,
                      controller: nValue.buildingNameController,
                      focusNode: _customerFormData.buildingNameFocus,
                      onTap: () {
                        if (!isLocationSelected) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              backgroundColor: Colors.red,
                              content: Text('Please select a location first.'),
                              duration: Duration(seconds: 2),
                            ),
                          );
                          _customerFormData.buildingNameFocus.unfocus();
                          return;
                        }
                        _customerFormData.buildingNameFocus.requestFocus();
                      },
                      onOptionSelected: (String selection) {
                        if (!isLocationSelected) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              backgroundColor: Colors.red,
                              content: Text('Please select a location first.'),
                              duration: Duration(seconds: 2),
                            ),
                          );
                          return;
                        }

                        // nValue.setBuildingNAme(selection);
                        nValue.setBuildingNameSelection(selection);
                        String buildingId = nValue.buildingIdMap[selection] ?? "";
                        nValue.setBuildingId(buildingId);
                        print("Selected buildingname-----: $selection");
                        print("Selected building ID: $buildingId");
                      },
                    );
                  },
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildWeeklyConsumptionRow(CustomerCareWebMainProvider log) {
    return Row(
      children: [
        Expanded(
          child: Consumer<CustomerCareWebMainProvider>(
            builder: (context, pro, child) {
              if (log.weeklyConsumptionController == null) {
                print("Warning: weeklyConsumptionController is null");
                log.weeklyConsumptionController = TextEditingController();
              }
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(left: 4, bottom: 4),
                      child: Text(
                        'Weekly Consumption',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF545454),
                        ),
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: TextFormField(
                        controller: log.weeklyConsumptionController,
                        focusNode: _customerFormData.weeklyConsumptionFocus,
                        keyboardType: TextInputType.number,
                        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                        enabled: true,
                        decoration: InputDecoration(
                          hintText: 'Enter amount',
                          hintStyle: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[400],
                            fontFamily: 'Poppins',
                          ),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          border: InputBorder.none,
                        ),
                        onChanged: (String value) {
                          print("onChanged triggered with value: $value");
                          pro.fetchBottlePriceCalculation(value);
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter Bottle Count';
                          }
                          int? bottleCount = int.tryParse(value);
                          if (bottleCount == null || bottleCount <= 0) {
                            return 'Please enter a valid number greater than zero';
                          }
                          return null;
                        },
                        onFieldSubmitted: (_) {
                          print("onFieldSubmitted triggered");
                          if (_customerFormData.bottlePrizeFocus != null) {
                            FocusScope.of(context).requestFocus(_customerFormData.bottlePrizeFocus);
                          }
                        },
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(left: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Consumer<CustomerCareWebMainProvider>(
                  builder: (context, pro, child) {
                    return Text(
                      "Bottle Price ",
                      style: GoogleFonts.poppins(
                        textStyle: const TextStyle(
                          color: Color(0xFF545454),
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 10),
                Consumer<CustomerCareWebMainProvider>(
                  builder: (context, pro, child) {
                    print("Bottle Price updated: ${pro.bottlePriceController.text}");
                    return Text(
                      '${pro.enquiryBottlePrice == 0 ? pro.waterPrice : pro.bottlePriceController.text.toString()} AED',
                      style: GoogleFonts.poppins(
                        textStyle: const TextStyle(
                          color: Color(0xFF000000),
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAccessoriesSection(CustomerCareWebMainProvider log) {
    return Column(
      children: [
        // Five Gallon Row
        Row(
          children: [
            Expanded(
              child: _buildFormField(
                controller: log.fiveGallonDepositController,
                label: "Five Gallon Deposit",
                hint: "Enter Count",
                focusNode: _customerFormData.fiveGalloneDepositFocusNode,
                nextFocus: _customerFormData.fiveGallonFacilityFocusNode,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildFormField(
                controller: log.fiveGallonFacilityController,
                label: "Five Gallon Facility",
                hint: "Enter Count",
                focusNode: _customerFormData.fiveGallonFacilityFocusNode,
                nextFocus: _customerFormData.miniDispenserSaleFocusNode,
              ),
            ),
          ],
        ),
        // Mini Dispenser Row
        Row(
          children: [
            Expanded(
              child: _buildFormField(
                controller: log.miniDispenserSaleController,
                label: "Mini Water Dispenser Sale",
                hint: "Enter Count",
                focusNode: _customerFormData.miniDispenserSaleFocusNode,
                nextFocus: _customerFormData.miniDispenserFacilityFocusNode,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildFormField(
                controller: log.miniDispenserFacilityController,
                label: "Mini Water Dispenser Facility",
                hint: "Enter Count",
                focusNode: _customerFormData.miniDispenserFacilityFocusNode,
                nextFocus: _customerFormData.hotCoolSaleFocusNode,
              ),
            ),
          ],
        ),
        // Hot & Cool Dispenser Row
        Row(
          children: [
            Expanded(
              child: _buildFormField(
                controller: log.hotCoolDispenserSaleController,
                label: "Hot & Cool Dispenser Sale",
                hint: "Enter Count",
                focusNode: _customerFormData.hotCoolSaleFocusNode,
                nextFocus: _customerFormData.hotCoolFacilityFocusNode,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildFormField(
                controller: log.hotCoolDispenserFacilityController,
                label: "Hot & Cool Dispenser Facility",
                hint: "Enter Count",
                focusNode: _customerFormData.hotCoolFacilityFocusNode,
                nextFocus: _customerFormData.manualPumpSaleFocusNode,
              ),
            ),
          ],
        ),
        // Manual Pump Row
        Row(
          children: [
            Expanded(
              child: _buildFormField(
                controller: log.manualPumpSaleController,
                label: "Manual Pump Sale",
                hint: "Enter Count",
                focusNode: _customerFormData.manualPumpSaleFocusNode,
                nextFocus: _customerFormData.manualPumpFacilityFocusNode,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildFormField(
                controller: log.manualPumpFacilityController,
                label: "Manual Pump Facility",
                hint: "Enter Count",
                focusNode: _customerFormData.manualPumpFacilityFocusNode,
                nextFocus: _customerFormData.bottleRackSaleFocusNode,
              ),
            ),
          ],
        ),
        // Bottle Rack Row
        Row(
          children: [
            Expanded(
              child: _buildFormField(
                controller: log.bottleRackSaleController,
                label: "Bottle Rack Sale",
                hint: "Enter Count",
                focusNode: _customerFormData.bottleRackSaleFocusNode,
                nextFocus: _customerFormData.bottleRackFacilityFocusNode,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildFormField(
                controller: log.bottleRackFacilityController,
                label: "Bottle Rack Facility",
                hint: "Enter Count",
                focusNode: _customerFormData.bottleRackFacilityFocusNode,
                nextFocus: _customerFormData.remarkFocus,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDoNotDisturbToggle(CustomerCareWebMainProvider log) {
    return Container(
      height: 50,
      margin: const EdgeInsets.symmetric(vertical: 16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Row(
            children: [
              Icon(
                Icons.remove_circle,
                color: Color(0xFFFF3030),
                size: 18,
              ),
              SizedBox(width: 8),
              Text(
                "Do Not Disturb",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          Consumer<CustomerCareWebMainProvider>(
            builder: (context, val, child) {
              return Switch(
                value: val.isDoNotDisturb == "yes",
                onChanged: (value) {
                  val.toggleDND(value ? "yes" : "no");
                },
                activeColor: const Color(0xFF3F9DD1),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFormField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required FocusNode focusNode,
    FocusNode? nextFocus,
    bool isRequired = false,
    TextInputType keyboardType = TextInputType.text,
    bool isNumeric = false,
    Widget? suffix,
    VoidCallback? onEditingComplete,
  }) {
    return Padding(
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
                if (isRequired)
                  const Text(
                    ' *',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
              ],
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: TextFormField(
              controller: controller,
              focusNode: focusNode,
              keyboardType: keyboardType,
              inputFormatters: isNumeric ? [FilteringTextInputFormatter.digitsOnly] : null,
              onEditingComplete: onEditingComplete,
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: TextStyle(
                  fontSize: 13,
                  color: Colors.grey[400],
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                border: InputBorder.none,
                suffixIcon: suffix,
              ),
              onFieldSubmitted: (_) {
                if (nextFocus != null) {
                  FocusScope.of(context).requestFocus(nextFocus);
                }
              },
            ),
          ),


        ],
      ),
    );
  }
}
class MobileNumberForms extends StatefulWidget {
  final Function(List<String>, Set<int>, [List<String>]) onNumbersChanged;

  // Add these parameters for editing support
  final List<String>? initialMobileNumbers;
  final Set<int>? initialSelectedWhatsAppIndexes;
  final List<String>? initialManualWhatsappNumbers;

  MobileNumberForms({
    Key? key,
    required this.onNumbersChanged,
    this.initialMobileNumbers,
    this.initialSelectedWhatsAppIndexes,
    this.initialManualWhatsappNumbers,
  }) : super(key: key);

  @override
  State<MobileNumberForms> createState() => _MobileNumberFormsState();
}

class _MobileNumberFormsState extends State<MobileNumberForms> {
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _whatsappController = TextEditingController();
  final FocusNode _mobileFocus = FocusNode();
  final FocusNode _whatsappFocus = FocusNode();

  List<String> mobileNumbers = [];
  Set<int> selectedWhatsAppIndexes = {};
  List<String> manualWhatsappNumbers = [];
  String? lastSelectedWhatsAppNumber;

  @override
  void initState() {
    super.initState();
    _initializeWithExistingData();
  }

  // Initialize form with existing data when editing
  void _initializeWithExistingData() {
    if (widget.initialMobileNumbers != null) {
      mobileNumbers = List<String>.from(widget.initialMobileNumbers!);
    }

    if (widget.initialSelectedWhatsAppIndexes != null) {
      selectedWhatsAppIndexes = Set<int>.from(widget.initialSelectedWhatsAppIndexes!);
    }

    if (widget.initialManualWhatsappNumbers != null) {
      manualWhatsappNumbers = List<String>.from(widget.initialManualWhatsappNumbers!);
    }

    // Update parent with initial data
    if (mobileNumbers.isNotEmpty || manualWhatsappNumbers.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _updateParent();
      });
    }
  }

  void _addMobileNumber() {
    String number = _mobileController.text.trim();

    if (number.isNotEmpty &&
        number.length == 10 &&
        mobileNumbers.length < 4 &&
        !mobileNumbers.contains(number)) {
      setState(() {
        mobileNumbers.add(number);
        _mobileController.clear();
      });
      _updateParent();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Enter a valid and unique 10-digit number (max 4)'),
        ),
      );
    }
  }

  void _addWhatsappNumber() {
    String number = _whatsappController.text.trim();

    // Calculate total WhatsApp numbers (selected + manual)
    int totalWhatsappNumbers = selectedWhatsAppIndexes.length + manualWhatsappNumbers.length;

    if (number.isNotEmpty &&
        number.length == 10 &&
        totalWhatsappNumbers < 2 &&
        !manualWhatsappNumbers.contains(number)) {
      // Check if this number is already in mobileNumbers to avoid duplication
      if (mobileNumbers.contains(number)) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
                'This number is already in your mobile numbers. Please use the checkbox to select it as WhatsApp.'),
          ),
        );
        return;
      }

      setState(() {
        manualWhatsappNumbers.add(number);
        _whatsappController.clear();
        lastSelectedWhatsAppNumber = null;
      });
      _updateParent();
    } else if (totalWhatsappNumbers >= 2) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('You can only have up to 2 WhatsApp numbers in total'),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Enter a valid and unique 10-digit WhatsApp number'),
        ),
      );
    }
  }

  // New method to edit mobile number
  void _editMobileNumber(int index, String currentNumber) {
    TextEditingController editController = TextEditingController(text: currentNumber);

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Edit Mobile Number ${index + 1}'),
          content: TextFormField(
            controller: editController,
            keyboardType: TextInputType.phone,
            inputFormatters: [LengthLimitingTextInputFormatter(10)],
            decoration: const InputDecoration(
              hintText: 'Enter mobile number',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                String newNumber = editController.text.trim();
                if (newNumber.isNotEmpty &&
                    newNumber.length == 10 &&
                    newNumber != currentNumber &&
                    !mobileNumbers.contains(newNumber)) {
                  setState(() {
                    mobileNumbers[index] = newNumber;
                    // If this number was selected as WhatsApp, update the WhatsApp field
                    if (selectedWhatsAppIndexes.contains(index)) {
                      _whatsappController.text = newNumber;
                      lastSelectedWhatsAppNumber = newNumber;
                    }
                  });
                  _updateParent();
                  Navigator.of(context).pop();
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Enter a valid and unique 10-digit number'),
                    ),
                  );
                }
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  // New method to edit manual WhatsApp number
  void _editManualWhatsappNumber(int index, String currentNumber) {
    TextEditingController editController = TextEditingController(text: currentNumber);

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Edit WhatsApp Number'),
          content: TextFormField(
            controller: editController,
            keyboardType: TextInputType.phone,
            inputFormatters: [LengthLimitingTextInputFormatter(10)],
            decoration: const InputDecoration(
              hintText: 'Enter WhatsApp number',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                String newNumber = editController.text.trim();
                if (newNumber.isNotEmpty &&
                    newNumber.length == 10 &&
                    newNumber != currentNumber &&
                    !manualWhatsappNumbers.contains(newNumber) &&
                    !mobileNumbers.contains(newNumber)) {
                  setState(() {
                    manualWhatsappNumbers[index] = newNumber;
                  });
                  _updateParent();
                  Navigator.of(context).pop();
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Enter a valid and unique 10-digit WhatsApp number'),
                    ),
                  );
                }
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  void _updateParent() {
    widget.onNumbersChanged(mobileNumbers, selectedWhatsAppIndexes, manualWhatsappNumbers);
  }

  Widget _buildFormField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required FocusNode focusNode,
    VoidCallback? onAddPressed,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Color(0xFF545454),
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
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
                    keyboardType: TextInputType.phone,
                    inputFormatters: [LengthLimitingTextInputFormatter(10)],
                    onChanged: (value) {
                      setState(() {
                        if (controller == _whatsappController && value.isNotEmpty) {
                          lastSelectedWhatsAppNumber = null;
                        }
                      });
                    },
                    decoration: InputDecoration(
                      hintText: hint,
                      suffixIcon: controller.text.isNotEmpty
                          ? IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () {
                          controller.clear();
                          setState(() {
                            lastSelectedWhatsAppNumber = null;
                          });
                        },
                      )
                          : null,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Container(
                height: 48,
                width: 48,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      offset: const Offset(0, 3),
                      blurRadius: 6,
                    ),
                  ],
                ),
                child: IconButton(
                  icon: const Icon(
                    Icons.add,
                    color: Colors.black,
                    size: 20,
                  ),
                  onPressed: onAddPressed,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    int totalWhatsappNumbers = selectedWhatsAppIndexes.length + manualWhatsappNumbers.length;
    bool canAddMoreWhatsApp = totalWhatsappNumbers < 2;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFormField(
          controller: _mobileController,
          label: 'Mobile Number',
          hint: 'Enter mobile number',
          focusNode: _mobileFocus,
          onAddPressed: _addMobileNumber,
        ),

        // WhatsApp entry field
        Padding(
          padding: const EdgeInsets.only(top: 8, bottom: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text(
                    'WhatsApp Number',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF545454),
                    ),
                  ),
                  const SizedBox(width: 8),
                  if (!canAddMoreWhatsApp)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.red.shade100,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Text(
                        'Max 2 Reached',
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.red,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 4),
              if (canAddMoreWhatsApp)
                _buildFormField(
                  controller: _whatsappController,
                  label: '',
                  hint: 'Enter separate WhatsApp number',
                  focusNode: _whatsappFocus,
                  onAddPressed: _addWhatsappNumber,
                ),
              const Text(
                'Note: You can select up to 2 WhatsApp numbers in total',
                style: TextStyle(
                  fontSize: 11,
                  fontStyle: FontStyle.italic,
                  color: Color(0xFF888888),
                ),
              ),
            ],
          ),
        ),

        // Display manually entered WhatsApp numbers with edit option
        if (manualWhatsappNumbers.isNotEmpty)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Additional WhatsApp Numbers',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF545454),
                ),
              ),
              const SizedBox(height: 8),
              ...manualWhatsappNumbers.asMap().entries.map((entry) {
                int index = entry.key;
                String number = entry.value;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.green.shade300),
                    ),
                    child: Row(
                      children: [
                        Expanded(child: Text(number)),
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue, size: 20),
                          onPressed: () => _editManualWhatsappNumber(index, number),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close, color: Colors.red, size: 20),
                          onPressed: () {
                            setState(() {
                              manualWhatsappNumbers.removeAt(index);
                            });
                            _updateParent();
                          },
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
              const SizedBox(height: 8),
            ],
          ),

        // List of mobile numbers with WhatsApp checkboxes and edit option
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: mobileNumbers.asMap().entries.map((entry) {
            int index = entry.key;
            String number = entry.value;
            bool isWhatsApp = selectedWhatsAppIndexes.contains(index);

            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Mobile Number ${index + 1}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color: isWhatsApp ? Colors.green.withOpacity(0.05) : Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: isWhatsApp ? Colors.green.shade300 : Colors.grey.shade300),
                    ),
                    child: Row(
                      children: [
                        Expanded(child: Text(number)),
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue, size: 20),
                          onPressed: () => _editMobileNumber(index, number),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close, color: Colors.red, size: 20),
                          onPressed: () {
                            setState(() {
                              mobileNumbers.removeAt(index);
                              selectedWhatsAppIndexes.remove(index);
                              selectedWhatsAppIndexes = selectedWhatsAppIndexes
                                  .map((i) => i > index ? i - 1 : i)
                                  .toSet();
                              if (lastSelectedWhatsAppNumber == number) {
                                _whatsappController.clear();
                                lastSelectedWhatsAppNumber = null;
                              }
                            });
                            _updateParent();
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Checkbox(
                        value: isWhatsApp,
                        onChanged: (isChecked) {
                          setState(() {
                            if (isChecked == true) {
                              if (totalWhatsappNumbers < 2) {
                                selectedWhatsAppIndexes.add(index);
                                _whatsappController.text = number;
                                lastSelectedWhatsAppNumber = number;
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("You can only select up to 2 WhatsApp numbers in total."),
                                  ),
                                );
                              }
                            } else {
                              selectedWhatsAppIndexes.remove(index);
                              if (lastSelectedWhatsAppNumber == number) {
                                _whatsappController.clear();
                                lastSelectedWhatsAppNumber = null;
                              }
                            }
                          });
                          _updateParent();
                        },
                        activeColor: Colors.green,
                        visualDensity: VisualDensity.compact,
                      ),
                      const Text("Same as WhatsApp number",
                          style: TextStyle(fontSize: 12)),
                    ],
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _mobileController.dispose();
    _whatsappController.dispose();
    _mobileFocus.dispose();
    _whatsappFocus.dispose();
    super.dispose();
  }
}
