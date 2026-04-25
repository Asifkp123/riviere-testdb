// import 'package:flutter/material.dart';
// import 'package:riviere/Modules/store%20manager%20(Web)/views/Inventory%20Transfer/inventory_warehouse_storemanager_web.dart';

// class Existingcustomer extends StatelessWidget {
//   const Existingcustomer({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Column(children: [Row(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         // Left column
//                         Expanded(
//                           child: Column(
//                             children: [
//                               Column(
//                                 children: [
//                                   Padding(
//                                     padding: const EdgeInsets.only(
//                                         left: 4, bottom: 4),
//                                     child: Row(
//                                       children: [
//                                         Text(
//                                           'Customer Type',
//                                           style: const TextStyle(
//                                             fontSize: 12,
//                                             fontWeight: FontWeight.w500,
//                                             color: Color(0xFF545454),
//                                           ),
//                                         ),
//                                         const Text(
//                                           ' *',
//                                           style: TextStyle(
//                                             fontSize: 12,
//                                             color: Colors.red,
//                                             fontWeight: FontWeight.bold,
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                   Consumer<CustomerCareWebMainProvider>(builder:
//                                       (context, databaseProvider, child) {
//                                     return CustomDropdownForAddCustomer(
//                                       showShadow: true,
//                                       width: double.infinity,
//                                       borderColor: whiteFFFF, borderRadius: 12,
//                                       title: 'Customer Type',
//                                       showTitle: false,
//                                       hintText: 'Customer Type',
//                                       focusNode: _customerFormData
//                                           .customerTypeFocusNode,
//                                       nextFocusNode:
//                                           _customerFormData.customerNameFocus,
//                                       options: databaseProvider
//                                           .customerTypeNames, // Changed this line
//                                       onSelected: (String? selected) {
//                                         if (selected != null) {
//                                           databaseProvider
//                                               .updateCustomerType(selected);
//                                         }
//                                       },
//                                     );
//                                   }),
//                                 ],
//                               ),
//                               sizedBoxHT10,
//                               _buildFormField(
//                                   controller: log.customerNameController,
//                                   label: "Customer Name",
//                                   hint: "Enter customer name",
//                                   focusNode:
//                                       _customerFormData.customerNameFocus,
//                                   nextFocus:
//                                       _customerFormData.mobileNumberFocus,
//                                   isRequired: true,
//                                   keyboardType: TextInputType.number),
//                               _buildFormField(
//                                 controller: log.mobileNumberController,
//                                 // _customerFormData.mobileNumberController,
//                                 label: "Mobile Number",
//                                 hint: "Enter mobile number",
//                                 focusNode: _customerFormData.mobileNumberFocus,
//                                 nextFocus:
//                                     _customerFormData.whatsappNumberFocus,
//                                 keyboardType: TextInputType.phone,
//                                 maxLength: 10,
//                                 isRequired: true,
//                               ),
//                               // WhatsApp checkbox
//                               Padding(
//                                 padding:
//                                     const EdgeInsets.only(bottom: 25, top: 25),
//                                 child: Row(
//                                   children: [
//                                     Checkbox(
//                                       value: _sameAsWhatsapp,
//                                       onChanged: (value) {
//                                         setState(() {
//                                           _sameAsWhatsapp = value ?? false;
//                                           if (_sameAsWhatsapp) {
//                                             log.whatsAppNumberController.text =
//                                                 log.mobileNumberController.text;
//                                           }
//                                         });
//                                       },
//                                       activeColor: const Color(0xFF3F9DD1),
//                                       visualDensity: VisualDensity.compact,
//                                     ),
//                                     const Text(
//                                       "Same as WhatsApp Number",
//                                       style: TextStyle(
//                                         fontSize: 12,
//                                         color: Color(0xFF545454),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               _buildFormField(
//                                 controller: log.whatsAppNumberController,
//                                 label: "WhatsApp Number",
//                                 hint: "Enter WhatsApp number",
//                                 focusNode:
//                                     _customerFormData.whatsappNumberFocus,
//                                 nextFocus: _customerFormData.emailFocus,
//                                 keyboardType: TextInputType.phone,
//                                 maxLength: 10,
//                               ),
//                               _buildFormField(
//                                 controller: log.emailController,
//                                 // controller: _customerFormData.emailController,
//                                 label: "Email",
//                                 hint: "Enter email",
//                                 focusNode: _customerFormData.emailFocus,
//                                 nextFocus: _customerFormData.routeFocus,
//                                 keyboardType: TextInputType.emailAddress,
//                               ),

//                               Consumer<CustomerCareWebMainProvider>(
//                                   builder: (context, routeValue, child) {
//                                 // final availableRoutes = routeValue.buildings
//                                 //     .where((e) => e["route"] != "-" && e["route"].toString().trim().isNotEmpty)
//                                 //     .map((e) => e["route"].toString())
//                                 //     .toSet()
//                                 //     .toList();
//                                 final selectedRegion = routeValue.regionName;

//                                 return FutureBuilder<List<String>>(
//                                     future: routeValue.getRoutesByRegionCC(
//                                         context, selectedRegion),
//                                     builder: (context, snapshot) {
//                                       List<String> availableRoutes = [];
//                                       // When data is available, use it
//                                       if (snapshot.hasData) {
//                                         availableRoutes = snapshot.data!;
//                                       }
//                                       return KeyboardAutocompleteTextField(
//                                         width:
//                                             MediaQuery.of(context).size.width /
//                                                 3,
//                                         options: availableRoutes,
//                                         title: 'Route',
//                                         hintText: 'Select Routes',
//                                         dropdownHeight: 250,
//                                         focusNode: _customerFormData.routeFocus,
//                                         nextFocusNode:
//                                             _customerFormData.locationFocus,
//                                         autofocus:
//                                             true, // First field gets autofocus
//                                         controller: routeValue
//                                             .routeController, // Add this required parameter
//                                         onOptionSelected:
//                                             (String selection) async {
//                                           routeValue.setroute(selection);
//                                           routeValue
//                                               .setRouteSelection(selection);

//                                           // Your debug prints
//                                           print("Selected route: $selection");
//                                           List<String> routesLocation =
//                                               await routeValue
//                                                   .getLocationByRoutesCC(
//                                                       context, selection);
//                                           print(
//                                               "Selected route: ${selection}, Available Locations: $routesLocation");
//                                         },
//                                       );
//                                     });
//                               })
//                             ],
//                           ),
//                         ),
//                         const SizedBox(width: 16),
//                         Expanded(
//                           child: Column(
//                             children: [
//                               Consumer<CustomerCareWebMainProvider>(
//                                   builder: (context, locValue, child) {
//                                 // final availableLoc=locValue.buildings
//                                 //   .where((element) => element["location"]!="-"&&element["location"].toString().trim().isNotEmpty,)
//                                 //   .map((e) => e["location"].toString(),)
//                                 //   .toSet()
//                                 //   .toList();
//                                 final selectedRoute = locValue.routeNo;
//                                 print(
//                                     "selectedRoute11111111111:$selectedRoute");
//                                 return FutureBuilder<List<String>>(
//                                     future: locValue.getLocationByRoutesCC(
//                                         context, selectedRoute),
//                                     builder: (context, snapshot) {
//                                       print(
//                                           "Location dropdown - Data available: ${snapshot.hasData}, Data: ${snapshot.data}");
//                                       List<String> availableLoc = [];
//                                       // When data is available, use it
//                                       if (snapshot.hasData &&
//                                           snapshot.data != null) {
//                                         availableLoc = snapshot.data!;
//                                       }
//                                       print(
//                                           "Locations for dropdown: $availableLoc");
//                                       return KeyboardAutocompleteTextField(
//                                         width:
//                                             MediaQuery.of(context).size.width /
//                                                 3,
//                                         options: availableLoc,
//                                         title: 'Location',
//                                         hintText: 'Select Location',
//                                         dropdownHeight: 250,
//                                         focusNode:
//                                             _customerFormData.locationFocus,
//                                         nextFocusNode: _customerFormData
//                                             .buildingLocationFocus,
//                                         autofocus: true,
//                                         controller: locValue.locationController,
//                                         onOptionSelected:
//                                             (String selection) async {
//                                           locValue.setBuildingNAme(selection);
//                                           locValue
//                                               .setLocationSelection(selection);
//                                           print(
//                                               "Selected location-----: $selection");
//                                           List<String> locationBuildingNAme =
//                                               await locValue
//                                                   .getBuldingNameByLocationCC(
//                                                       context, selection);
//                                           print(
//                                               "Selected location--: ${selection}, Available Buidings: $locationBuildingNAme");
//                                         },
//                                       );
//                                     });
//                               }),
//                               sizedBoxHT15,
//                               _buildFormField(
//                                 controller: log.buildingLocationController,
//                                 // controller: _customerFormData
//                                 //     .buildingLocationController,
//                                 label: "Building Location",
//                                 hint: "Enter Building Location",
//                                 focusNode:
//                                     _customerFormData.buildingLocationFocus,
//                                 nextFocus: _customerFormData.streetNameFocus,
//                                 isRequired: true,
//                               ),
//                               // Consumer<CustomerCareWebMainProvider>(
//                               //     builder: (context12,provider,child) {
//                               //       return   LocationTextfield_Widget(
//                               //         controller: provider.buildingLocationController,
//                               //         readOnly: true,
//                               //         onPressed:() {
//                               //           callNext(  DetailedMapScreen (
//                               //             onLocationPicked: (LatLng location, String address) {
//                               //               provider.pickLocationLatAndLongForCC(location,address);
//                               //               Navigator.pop(context);
//                               //             },
//                               //           ), context);
//                               //
//                               //         }, validator: (value) {
//                               //         if (value == null || value.isEmpty) {
//                               //           return 'Please select Building Location';
//                               //         }
//                               //         return null;
//                               //       },
//                               //       );
//                               //     }
//                               // ),
//                               _buildFormField(
//                                 controller: log.streetNameController,
//                                 // _customerFormData.streetNameController,
//                                 label: "Street Name",
//                                 hint: "Enter street name",
//                                 focusNode: _customerFormData.streetNameFocus,
//                                 nextFocus: _customerFormData.mainRoadFocus,
//                               ),
//                               // WhatsApp checkbox

//                               _buildFormField(
//                                 controller: log.mainRoadController,
//                                 // _customerFormData.mainRoadController,
//                                 label: "Main Road",
//                                 hint: "Enter Main Road",
//                                 focusNode: _customerFormData.mainRoadFocus,
//                                 nextFocus: _customerFormData.landmarkFocus,
//                               ),
//                               _buildFormField(
//                                 controller: log.landMarkController,
//                                 // _customerFormData.landmarkController,
//                                 label: "Landmark",
//                                 hint: "Enter landmark",
//                                 focusNode: _customerFormData.landmarkFocus,
//                                 nextFocus: _customerFormData.buildingNameFocus,
//                               ),
//                               Consumer<CustomerCareWebMainProvider>(
//                                   builder: (context, nValue, child) {
//                                 final selectedBuildingNAme =
//                                     nValue.buildingName;
//                                 return FutureBuilder<List<String>>(
//                                     future: nValue.getBuldingNameByLocationCC(
//                                         context, selectedBuildingNAme),
//                                     builder: (context, snapshot) {
//                                       print(
//                                           "buildingname dropdown - Data available: ${snapshot.hasData}, Data: ${snapshot.data}");
//                                       List<String> availablenames = [];
//                                       // When data is available, use it
//                                       if (snapshot.hasData &&
//                                           snapshot.data != null) {
//                                         availablenames = snapshot.data!;
//                                       }
//                                       print(
//                                           "Locations for dropdown: $availablenames");
//                                       return KeyboardAutocompleteTextField(
//                                         width:
//                                             MediaQuery.of(context).size.width /
//                                                 3,
//                                         options: availablenames,
//                                         title: 'Building Name',
//                                         hintText: 'Enter Building Name',
//                                         dropdownHeight: 250,
//                                         focusNode:
//                                             _customerFormData.buildingNameFocus,
//                                         nextFocusNode: _customerFormData
//                                             .buildingNumberFocus,
//                                         autofocus: true,
//                                         controller:
//                                             nValue.buildingNameController,
//                                         onOptionSelected: (String selection) {
//                                           nValue.setBuildingNAme(selection);
//                                           nValue.setBuildingNameSelection(
//                                               selection);
//                                           print(
//                                               "Selected buildingname-----: $selection");
//                                         },
//                                       );
//                                     });
//                               }),
//                             ],
//                           ),
//                         ),
//                         const SizedBox(width: 16),
//                         // Right column
//                         Expanded(
//                           child: Column(
//                             children: [
//                               Row(
//                                 children: [
//                                   Expanded(
//                                     child: _buildFormField(
//                                       controller: log.buildingNumberController,
//                                       // _customerFormData
//                                       //     .buildingNumberController,
//                                       label: "Building Number",
//                                       hint: "Number",
//                                       focusNode:
//                                           _customerFormData.buildingNumberFocus,
//                                       nextFocus: _customerFormData.floorFocus,
//                                     ),
//                                   ),
//                                   const SizedBox(width: 8),
//                                   Expanded(
//                                     child: _buildFormField(
//                                       controller: log.floorController,
//                                       // _customerFormData.floorController,
//                                       label: "Floor",
//                                       hint: "Floor",
//                                       focusNode: _customerFormData.floorFocus,
//                                       nextFocus:
//                                           _customerFormData.roomNumberFocus,
//                                     ),
//                                   ),
//                                   const SizedBox(width: 8),
//                                   Expanded(
//                                     child: _buildFormField(
//                                       controller: log.roomController,
//                                       // _customerFormData.roomNumberController,
//                                       label: "Room",
//                                       hint: "Room",
//                                       focusNode:
//                                           _customerFormData.roomNumberFocus,
//                                       nextFocus: _customerFormData
//                                           .currentSupplierFocus,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               _buildFormField(
//                                 controller: log.currentSupplierController,
//                                 // _customerFormData.currentSupplierController,
//                                 label: "Current Supplier",
//                                 hint: "Enter supplier",
//                                 focusNode:
//                                     _customerFormData.currentSupplierFocus,
//                                 nextFocus: _customerFormData
//                                     .currentWeeklyConsumptionFocus,
//                               ),
//                               _buildFormField(
//                                   controller: log
//                                       .currentWeeklyConsumptionAmountController,
//                                   // _customerFormData.currentWeeklyConsumptionController,
//                                   label: "Current Weekly Consumption",
//                                   hint: "Enter amount",
//                                   focusNode: _customerFormData
//                                       .currentWeeklyConsumptionFocus,
//                                   nextFocus:
//                                       _customerFormData.weeklyConsumptionFocus,
//                                   keyboardType: TextInputType.number,
//                                   isNumeric: true),
//                               Row(
//                                 children: [
//                                   Expanded(
//                                     child: _buildFormField(
//                                       controller:
//                                           log.weeklyConsumptionController,
//                                       // _customerFormData.weeklyConsumptionController,
//                                       label: "Weekly Consumption",
//                                       hint: "Enter amount",
//                                       focusNode: _customerFormData
//                                           .weeklyConsumptionFocus,
//                                       nextFocus:
//                                           _customerFormData.bottlePrizeFocus,
//                                       keyboardType: TextInputType.number,
//                                       isNumeric: true,
//                                     ),
//                                   ),
//                                   sizedBoxWT14,
//                                   Expanded(
//                                     child: _buildFormField(
//                                       controller: log.bottlePriceController,
//                                       // _customerFormData .bottlePrizeController,
//                                       label: "Bottle Price",
//                                       hint: "Enter price",
//                                       focusNode:
//                                           _customerFormData.bottlePrizeFocus,
//                                       nextFocus: _customerFormData
//                                           .numberofDispenserFocus,
//                                       keyboardType: TextInputType.number,
//                                       isNumeric: true,
//                                       suffix: const Text(
//                                         "AED",
//                                         style: TextStyle(
//                                           fontSize: 12,
//                                           color: Color(0xFF9B9B9B),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               _buildFormField(
//                                 controller: log.noOfDispenserController,
//                                 // _customerFormData  .numberOfDispenseController,
//                                 label: "Number Of Dispenser",
//                                 hint: "Enter number of dispenser",
//                                 focusNode:
//                                     _customerFormData.numberofDispenserFocus,
//                                 nextFocus: _customerFormData.remarkFocus,
//                                 keyboardType: TextInputType.number,
//                                 isNumeric: true,
//                               ),
//                               Container(
//                                 height: 50,
//                                 margin:
//                                     const EdgeInsets.symmetric(vertical: 16),
//                                 padding: const EdgeInsets.symmetric(
//                                     horizontal: 16, vertical: 12),
//                                 decoration: BoxDecoration(
//                                   color: Colors.white,
//                                   borderRadius: BorderRadius.circular(12),
//                                   boxShadow: [
//                                     BoxShadow(
//                                       color: Colors.black.withOpacity(0.04),
//                                       blurRadius: 4,
//                                       offset: const Offset(0, 2),
//                                     ),
//                                   ],
//                                 ),
//                                 child: Row(
//                                   mainAxisAlignment:
//                                       MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     Row(
//                                       children: [
//                                         Icon(
//                                           Icons.remove_circle,
//                                           color: const Color(0xFFFF3030),
//                                           size: 18,
//                                         ),
//                                         const SizedBox(width: 8),
//                                         const Text(
//                                           "Do Not Disturb",
//                                           style: TextStyle(
//                                             fontSize: 13,
//                                             fontWeight: FontWeight.w500,
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                     Consumer<CustomerCareWebMainProvider>(
//                                         builder: (context, val, child) {
//                                       return Switch(
//                                         value: val.isDoNotDistrub,
//                                         onChanged: (value) {
//                                           val.toggleDND(value);
//                                         },
//                                         activeColor: const Color(0xFF3F9DD1),
//                                       );
//                                     }),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),

//                     // Current supplier section

//                     // Weekly consumption and bottle price

//                     // Do not disturb toggle

//                     // Remarks
//                     _buildFormField(
//                       controller: log.remarkController,
//                       label: "Remarks",
//                       hint: "Enter any additional notes",
//                       focusNode: _customerFormData.remarkFocus,
//                       nextFocus: null,
//                     ),

//                     // Order section
//                     Container(
//                       margin: const EdgeInsets.symmetric(vertical: 12),
//                       padding: const EdgeInsets.all(16),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(16),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black.withOpacity(0.04),
//                             blurRadius: 8,
//                             offset: const Offset(0, 2),
//                           ),
//                         ],
//                       ),
//                       child: Consumer<CustomerCareWebMainProvider>(
//                           builder: (context, value, child) {
//                         return Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 const Text(
//                                   "Order Details",
//                                   style: TextStyle(
//                                     fontSize: 14,
//                                     fontWeight: FontWeight.w600,
//                                   ),
//                                 ),
//                                 IconButton(
//                                   icon: const Icon(Icons.keyboard_arrow_up),
//                                   onPressed: () {},
//                                   padding: EdgeInsets.zero,
//                                   constraints: const BoxConstraints(),
//                                 ),
//                               ],
//                             ),
//                             const Divider(),

//                             // Order date
//                             // Padding(
//                             //   padding:
//                             //       const EdgeInsets.only(top: 8, bottom: 16),
//                             //   child: Column(
//                             //     crossAxisAlignment: CrossAxisAlignment.start,
//                             //     children: [
//                             //       const Text(
//                             //         "Delivery Date",
//                             //         style: TextStyle(
//                             //           fontSize: 12,
//                             //           fontWeight: FontWeight.w500,
//                             //           color: Color(0xFF9B9B9B),
//                             //         ),
//                             //       ),
//                             //       const SizedBox(height: 8),
//                             //       InkWell(
//                             //         onTap: () async {
//                             //           final pickedDate = await showDatePicker(
//                             //             context: context,
//                             //             initialDate: _orderDate,
//                             //             firstDate: DateTime.now()
//                             //                 .subtract(const Duration(days: 30)),
//                             //             lastDate: DateTime.now()
//                             //                 .add(const Duration(days: 365)),
//                             //           );
//                             //           if (pickedDate != null) {
//                             //             setState(() {
//                             //               _orderDate = pickedDate;
//                             //             });
//                             //           }
//                             //         },
//                             //         child: Container(
//                             //           padding: const EdgeInsets.symmetric(
//                             //               horizontal: 16, vertical: 12),
//                             //           decoration: BoxDecoration(
//                             //             color: Colors.white,
//                             //             borderRadius: BorderRadius.circular(12),
//                             //             border: Border.all(
//                             //                 color: const Color(0xFFEEEEEE)),
//                             //           ),
//                             //           child: Row(
//                             //             mainAxisAlignment:
//                             //                 MainAxisAlignment.spaceBetween,
//                             //             children: [
//                             //               Text(
//                             //                 "${_orderDate.day}-${_orderDate.month}-${_orderDate.year}",
//                             //                 style: const TextStyle(
//                             //                   fontSize: 14,
//                             //                   fontWeight: FontWeight.w400,
//                             //                 ),
//                             //               ),
//                             //               const Icon(
//                             //                 Icons.calendar_month,
//                             //                 color: Color(0xFF3F9DD1),
//                             //                 size: 18,
//                             //               ),
//                             //             ],
//                             //           ),
//                             //         ),
//                             //       ),
//                             //     ],
//                             //   ),
//                             // ),
//                             Padding(
//                               padding:
//                                   const EdgeInsets.only(top: 8, bottom: 16),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   const Text(
//                                     "Delivery Date",
//                                     style: TextStyle(
//                                       fontSize: 12,
//                                       fontWeight: FontWeight.w500,
//                                       color: Color(0xFF9B9B9B),
//                                     ),
//                                   ),
//                                   const SizedBox(height: 8),
//                                   InkWell(
//                                     onTap: () async {
//                                       final pickedDate = await showDatePicker(
//                                         context: context,
//                                         initialDate: log
//                                             .selectedDeliveryDate, // Use provider value
//                                         firstDate: DateTime.now()
//                                             .subtract(const Duration(days: 30)),
//                                         lastDate: DateTime.now()
//                                             .add(const Duration(days: 365)),
//                                       );
//                                       if (pickedDate != null) {
//                                         log.setDeliveryDate(
//                                             pickedDate); // Use provider method
//                                       }
//                                     },
//                                     child: Container(
//                                       padding: const EdgeInsets.symmetric(
//                                           horizontal: 16, vertical: 12),
//                                       decoration: BoxDecoration(
//                                         color: Colors.white,
//                                         borderRadius: BorderRadius.circular(12),
//                                         border: Border.all(
//                                             color: const Color(0xFFEEEEEE)),
//                                       ),
//                                       child: Row(
//                                         mainAxisAlignment:
//                                             MainAxisAlignment.spaceBetween,
//                                         children: [
//                                           Text(
//                                             "${log.selectedDeliveryDate.day}-${log.selectedDeliveryDate.month}-${log.selectedDeliveryDate.year}", // Use provider value
//                                             style: const TextStyle(
//                                               fontSize: 14,
//                                               fontWeight: FontWeight.w400,
//                                             ),
//                                           ),
//                                           const Icon(
//                                             Icons.calendar_month,
//                                             color: Color(0xFF3F9DD1),
//                                             size: 18,
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             // Bottle counter
//                             _buildCounter(
//                               label: "Five Gallon Bottle",
//                               price: "6.5 AED / Bottle",
//                               value: log.bottleCount,
//                               onChanged: (value) {
//                                 log.updateBottleCount(value);
//                               },
//                             ),
//                             sizedBoxHT5,
//                             value.selectedProductsForCC.isNotEmpty
//                                 ? ListView.builder(
//                                     shrinkWrap: true,
//                                     itemCount:
//                                         value.selectedProductsForCC.length,
//                                     itemBuilder: (context, index) {
//                                       final product =
//                                           value.selectedProductsForCC[index];
//                                       return Stack(
//                                         children: [
//                                           Container(
//                                             padding: EdgeInsets.symmetric(
//                                                 vertical: 4),
//                                             margin: EdgeInsets.symmetric(
//                                                 vertical: 4, horizontal: 2),
//                                             decoration: BoxDecoration(
//                                               color: whiteFFFF,
//                                               boxShadow: [
//                                                 BoxShadow(
//                                                   color: Colors.black
//                                                       .withOpacity(0.04),
//                                                   blurRadius: 8,
//                                                   offset: const Offset(0, 2),
//                                                 ),
//                                               ],
//                                               borderRadius:
//                                                   BorderRadius.circular(12),
//                                             ),
//                                             child: Padding(
//                                               padding:
//                                                   const EdgeInsets.symmetric(
//                                                       horizontal: 10,
//                                                       vertical: 12),
//                                               child: Column(
//                                                 children: [
//                                                   Row(
//                                                     mainAxisAlignment:
//                                                         MainAxisAlignment
//                                                             .spaceBetween,
//                                                     children: [
//                                                       Text_Widget(
//                                                         text:
//                                                             product.productName,
//                                                         fontSize: font12,
//                                                         fontweight: wt400,
//                                                         color: blue3F9D,
//                                                       ),
//                                                       Text_Widget(
//                                                         text: product
//                                                             .displayPrice,
//                                                         fontSize: font12,
//                                                         fontweight: wt400,
//                                                         color: blue3F9D,
//                                                       ),
//                                                     ],
//                                                   ),
//                                                   sizedBoxHT15,
//                                                   Row(
//                                                     mainAxisAlignment:
//                                                         MainAxisAlignment
//                                                             .spaceBetween,
//                                                     children: [
//                                                       Row(
//                                                         children: [
//                                                           Icon(
//                                                               Icons
//                                                                   .sell_outlined,
//                                                               size: 17),
//                                                           sizedBoxWT10,
//                                                           Text_Widget(
//                                                             text: "Sales",
//                                                             fontSize: font12,
//                                                             fontweight: wt600,
//                                                             color: black1111,
//                                                           ),
//                                                         ],
//                                                       ),
//                                                       Row(
//                                                         children: [
//                                                           GestureDetector(
//                                                             onTap: () {
//                                                               value
//                                                                   .decreaseProductQuantity(
//                                                                       index);
//                                                             },
//                                                             child: CircleAvatar(
//                                                               backgroundColor:
//                                                                   blueF3FF,
//                                                               radius: 12,
//                                                               child: Icon(
//                                                                 Icons.remove,
//                                                                 color: blue3F9D,
//                                                                 size: 15,
//                                                               ),
//                                                             ),
//                                                           ),
//                                                           sizedBoxWT10,
//                                                           Text_Widget(
//                                                             text:
//                                                                 "${value.getProductQuantity(index)}",
//                                                             fontSize: font14,
//                                                             fontweight: wt500,
//                                                             color: black1111,
//                                                           ),
//                                                           sizedBoxWT10,
//                                                           GestureDetector(
//                                                             onTap: () {
//                                                               value
//                                                                   .increaseProductQuantity(
//                                                                       index);
//                                                             },
//                                                             child: CircleAvatar(
//                                                               radius: 12,
//                                                               backgroundColor:
//                                                                   blueF3FF,
//                                                               child: Icon(
//                                                                 Icons.add,
//                                                                 color: blue3F9D,
//                                                                 size: 15,
//                                                               ),
//                                                             ),
//                                                           ),
//                                                         ],
//                                                       ),
//                                                     ],
//                                                   ),
//                                                 ],
//                                               ),
//                                             ),
//                                           ),
//                                           Positioned(
//                                             top: -5,
//                                             right: -5,
//                                             child: IconButton(
//                                               icon: Icon(
//                                                 Icons.close,
//                                                 size: 16,
//                                                 color: black0000,
//                                               ),
//                                               onPressed: () {
//                                                 value.removeProduct(index);
//                                               },
//                                             ),
//                                           )
//                                         ],
//                                       );
//                                     },
//                                   )
//                                 : Text("No Products"),

//                             sizedBoxHT10,
//                             // Add other product dropdown
//                             Align(
//                               alignment: Alignment.center,
//                               child: const AddOtherProductDropDown(),
//                             ),

//                             // Urgent order checkbox
//                             SizedBox(
//                               height: 8,
//                             ),
//                             InkWell(
//                               onTap: () {
//                                 log.toggleUrgency(!log.isUrgent);
//                               },
//                               borderRadius: BorderRadius.circular(20),
//                               child: Container(
//                                 padding: const EdgeInsets.symmetric(
//                                     horizontal: 16, vertical: 8),
//                                 decoration: BoxDecoration(
//                                   color:
//                                       log.isUrgent ? green00A82A : Colors.white,
//                                   borderRadius: BorderRadius.circular(20),
//                                   border: Border.all(
//                                     color: log.isUrgent
//                                         ? Colors.transparent
//                                         : const Color(0xFFEEEEEE),
//                                   ),
//                                 ),
//                                 child: Row(
//                                   mainAxisSize: MainAxisSize.min,
//                                   children: [
//                                     Icon(
//                                       log.isUrgent
//                                           ? Icons.check_circle
//                                           : Icons.circle_outlined,
//                                       size: 16,
//                                       color: log.isUrgent
//                                           ? Colors.white
//                                           : const Color(0xFF9B9B9B),
//                                     ),
//                                     const SizedBox(width: 6),
//                                     Text(
//                                       "Very Urgent Order",
//                                       style: TextStyle(
//                                         fontSize: 12,
//                                         fontWeight: FontWeight.w500,
//                                         color: log.isUrgent
//                                             ? Colors.white
//                                             : const Color(0xFF545454),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                             SizedBox(
//                               height: 8,
//                             ),
//                             // Urgent order checkbox

//                             // Payment section
//                             _buildPaymentSection(),

//                             // Assignment section
//                             _buildAssignmentSection(),

//                             // Submit and Cancel buttons
//                             Align(
//                               alignment: Alignment.center,
//                               child: SizedBox(
//                                 width: MediaQuery.of(context).size.width / 2,
//                                 child: Row(
//                                   mainAxisAlignment:
//                                       MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     Expanded(
//                                       child: SecondaryButton_Widget(
//                                         text: 'Cancel',
//                                         onPressed: () {
//                                           Navigator.pop(context);
//                                         },
//                                       ),
//                                     ),
//                                     SizedBox(
//                                       width: 15,
//                                     ),
//                                     Expanded(
//                                       child: PrimaryButton_Widget(
//                                           text: 'Submit',
//                                           onPressed: () {
//                                             if (_formKey.currentState!
//                                                 .validate()) {
//                                               // Handle form submission
//                                             }
//                                             print("Clicked submit");
//                                             log.addNewCustomerForCC(context);
//                                           }),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ],
//                         );
//                       }),
//                     ),],);
//   }
// }
