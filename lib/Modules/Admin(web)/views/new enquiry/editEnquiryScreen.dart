import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';

import 'package:riviere/Modules/Admin(web)/widgets/custom_dropdown_for_add_customer.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../GoogleMapLocation/locationPickerWeb.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../Widgets/showBottomSheerCustom.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';
import '../../../Customer Care (Web)/Controllers/mapProvider.dart';
import '../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../../Sales Executive/models/EnquiryModel.dart';
import '../../../Sales Executive/models/buildingModel.dart';
import '../../../Sales Executive/views/homeScreen/widgets/enquiryCustomerDetailScreen.dart';
import '../../../Store Operator/modals/staffDetails.dart';
import '../../controllers/admin_controllers.dart';
import '../../controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';

import '../../widgets/keyboardAutoCompleteTextField.dart';


class EditEnquiryScreen extends StatefulWidget {
  final String adminName;
  final bool isEditing;
  final AdminEnquiryModel? existingEnquiry;

  const EditEnquiryScreen({
    super.key,
    required this.adminName,
    this.isEditing = false,
    this.existingEnquiry,
  });

  @override
  State<EditEnquiryScreen> createState() => _EditEnquiryScreenState();
}

class _EditEnquiryScreenState extends State<EditEnquiryScreen> {
  @override
  void initState() {
    super.initState();
    // Initialize controllers with existing data if editing
    final databaseProvider = Provider.of<AdminProvider>(context, listen: false);
    final enquiry = widget.existingEnquiry;
    // databaseProvider .enqcustomerNameController = TextEditingController(text: enquiry?.customerName ?? '');
    // databaseProvider.phoneNumber1Controller.text = (enquiry?.customerPhone?.isNotEmpty ?? false) ? (enquiry?.customerPhone![0] ?? '') : '';
    // databaseProvider.phoneNumber2Controller.text = (enquiry?.customerPhone?.length ?? 0) > 1 ? (enquiry?.customerPhone![1] ?? '') : '';
    // databaseProvider.phoneNumber3Controller.text = (enquiry?.customerPhone?.length ?? 0) > 2 ? (enquiry?.customerPhone![2] ?? '') : '';
    // databaseProvider.phoneNumber4Controller.text = (enquiry?.customerPhone?.length ?? 0) > 3 ? (enquiry?.customerPhone![3] ?? '') : '';
    // databaseProvider.whatsappNumberController = TextEditingController(text: enquiry?.whatsappNumber ?? '');
    // databaseProvider.emailController = TextEditingController(text: enquiry?.email ?? '');
    // databaseProvider.streetNameController = TextEditingController(text: enquiry?.street ?? '');
    // databaseProvider.buildingNumbersController = TextEditingController(text: enquiry?.buildingNumber ?? '');
    // databaseProvider.floorController = TextEditingController(text: enquiry?.floor ?? '');
    // databaseProvider.roomNumberController = TextEditingController(text: enquiry?.roomNumber ?? '');
    // databaseProvider.requiredBottlesController = TextEditingController(text: enquiry?.dsrBottles?.toString() ?? '');
    // databaseProvider.customerPriceController = TextEditingController(text: enquiry?.customerPrice?.toString() ?? '');
    // databaseProvider.customerTypeController = TextEditingController(text: enquiry?.customerCategory ?? '');
    // databaseProvider.regionController = TextEditingController(text: enquiry?.region ?? '');
    // databaseProvider.locationController = TextEditingController(text: enquiry?.location ?? '');
    // databaseProvider.buildingNamesController = TextEditingController(text: enquiry?.buildingName ?? '');
    // databaseProvider.landmarkController = TextEditingController(text: enquiry?.landmark ?? '');
    // databaseProvider.mainRoadController = TextEditingController(text: enquiry?.road ?? '');
    // databaseProvider.serviceDayController = TextEditingController(text: enquiry?.serviceDay ?? '');
    // databaseProvider.remarkController = TextEditingController(text: enquiry?.remark ?? '');
  }

  Widget buildTextField(String label, TextEditingController controller,) {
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
        const SizedBox(height: 4),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Color(0xFFF5F5F5),
            borderRadius: BorderRadius.circular(14),
          ),
          child: TextField(
            controller: controller,
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: label == "Customer Name" ? "Rahman ali" : "",
            ),
          ),
        ),
      ],
    );
  }

  Widget buildTextDateField(String label, TextEditingController controller,) {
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
        const SizedBox(height: 4),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Color(0xFFF5F5F5),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Consumer<AdminWebProvider>(
            builder: (context,adWebPro,_) {
              return TextField(
                readOnly: true,
                onTap: () async {
                  DateTime? pickedDate = await showDatePicker(
                    context: context,
                    initialDate: adWebPro.followUpDate ?? DateTime.now(),
                    firstDate: DateTime(2000),
                    lastDate: DateTime(2100),
                  );
                  if (pickedDate != null) {
                    adWebPro.setFollowUpDate(pickedDate);
                  }
                },
                controller: controller,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: label == "Customer Name" ? "Rahman ali" : "",
                ),
              );
            }
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final databaseProvider = Provider.of<AdminProvider>(context,listen: false);
    final databaseWebProvider = Provider.of<AdminWebProvider>(context,listen: false);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context); // Navigate back to the previous screen
          },
        ),
        title: Text(
          "Edit New Enquiry",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
    child: Center(
    child: Container(
    padding: const EdgeInsets.all(16),
    child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
    const SizedBox(height: 16),
    // Row 1: Customer Name, Region
      databaseWebProvider.phoneNumber2Controller.text.isNotEmpty? Row(
    children: [
    Expanded(child: buildTextField("Customer Name", databaseWebProvider.enqcustomerNameController)),
    const SizedBox(width: 16),
      Expanded(child: buildTextField("Phone Number 1", databaseWebProvider.phoneNumber1Controller)),
      const SizedBox(width: 16),
      Expanded(child: buildTextField("Phone Number 2", databaseWebProvider.phoneNumber2Controller)),
      const SizedBox(width: 16),
      Expanded(child: buildTextField("WhatsApp Number", databaseWebProvider.whatsappNumberController)),
      const SizedBox(width: 16),
    ],
    ): Row(
        children: [
          Expanded(child: buildTextField("Customer Name", databaseWebProvider.enqcustomerNameController)),
          const SizedBox(width: 16),
          Expanded(child: buildTextField("Phone Number 1", databaseWebProvider.phoneNumber1Controller)),
          const SizedBox(width: 16),
          Expanded(child: buildTextField("WhatsApp Number", databaseWebProvider.whatsappNumberController)),
          ],
      ),
    const SizedBox(height: 16),
      Row(
        children: [
          Expanded(child: buildTextField("Email", databaseWebProvider.emailController)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  ' Customer Type',
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
                const SizedBox(height: 4),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Color(0xFFF5F5F5),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: CustomDropdownForAddCustomer(
                    title: '',
                    backgroundColor:  Color(0xFFF5F5F5),
                    borderColor: Color(0xFFF5F5F5),
                    showTitle: false,
                    hintTextColor: cl000000,
                    hintText: 'Customer Type',
                    focusNode: databaseProvider.customerTypeFocusNode,
                    nextFocusNode: databaseProvider.routeFocusNode,
                    options: databaseProvider.customerTypeNames,
                    initialValue: widget.isEditing
                        ? widget.existingEnquiry!.customerCategory
                        : null,
                    onSelected: (String? selected) {
                      if (selected != null) {
                        databaseProvider.updateCustomerType(selected,context);
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                 Text(
                  "Region",
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
                const SizedBox(height: 6),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    color: const Color(0xffF5F5F5),

                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Consumer2<AdminProvider,AdminWebProvider>(
                    builder: (context2, categoryProvider,adWebPro, child) {
                      return DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: adWebPro.selectedBuildingRegion.isNotEmpty
                              ? adWebPro.selectedBuildingRegion
                              : null,
                          isExpanded: true,
                          items: categoryProvider.regionModelList.map((region) {
                            return DropdownMenuItem<String>(
                              value: region.regionName,
                              child: Text(region.regionName),
                            );
                          }).toList(),
                          onChanged: (value) {
                            if (value != null) {
                              adWebPro.updateBuildingRegion(value);
                              adWebPro.getRoutesByRegionCCForRoute(context,value);
                              adWebPro.clearRegionValues();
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
      const SizedBox(height: 16),
      Row(
        children: [
          Expanded(
            child:  Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Route",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 6),
                Consumer<AdminWebProvider>(
                    builder: (context3434, routeValue, child) {
                      return routeValue.routesLoading
                          ? CircularProgressIndicator()
                          : KeyboardAutocompleteTextFieldNewForRoute(
                        hint: 'Select Route',
                        options: routeValue.availableRoutes,
                        controller: routeValue.routeController,
                        backgroundColor: whiteF5F5,
                        onOptionSelected:
                            (RouteModel selection) async {
                          routeValue.setRoute(
                              selection.routeNo, selection.routeId);
                          routeValue.setRouteSelection(selection.routeNo);
                          routeValue.getLocationByRoutesCC(context, selection.routeNo);
                          routeValue.clearRouteValues();

                        },
                      );
                    }),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child:  Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Location",
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
                const SizedBox(height: 6),
                Consumer<AdminWebProvider>(
                  builder: (context, locValue, child) {
                    final routeValue =
                    Provider.of<AdminWebProvider>(
                        context,
                        listen: false);
                    bool isRouteSelected =
                        routeValue.routeController.text.isNotEmpty;

                    return KeyboardAutocompleteTextFieldNew(
                      hint: 'Select Location',
                      options: locValue.availableLoc,
                      controller: locValue.locationController,
                      backgroundColor: whiteF5F5,
                      onTap: () {
                        if (!isRouteSelected) {
                          // Show SnackBar and prevent interaction if no route is selected
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              backgroundColor: Colors.red,
                              content: Text(
                                  'Please select a route first.'),
                              duration: Duration(seconds: 2),
                            ),
                          );
                          return;
                        }
                      },
                      onOptionSelected: (String selection) async {
                        if (!isRouteSelected) {
                          // Prevent selection if no route is selected
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              backgroundColor: Colors.red,
                              content: Text(
                                  'Please select a route first.'),
                              duration: Duration(seconds: 2),
                            ),
                          );
                          return;
                        }

                        // Proceed with the selection logic if a route is selected
                        // locValue.setBuildingNAme(selection.buildingName);
                        locValue.setLocationSelection(selection);
                        print("Selected location-----: $selection");

                        try {
                          await locValue.getBuldingNameByLocationCCForNew(
                              locValue.selectedBuildingRegion,
                              locValue.routeNo,
                              selection);
                        } catch (e) {
                          print("Error fetching buildingsssssss: $e");
                        }
                      },
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child:  Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Building Name",
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
                const SizedBox(height: 6),
                Consumer<AdminWebProvider>(
                  builder: (context, nValue, child) {
                    bool isLocationSelected =
                        nValue.locationController.text.isNotEmpty;

                    return KeyboardAutocompleteTextFieldNewForBuildingLocation(
                      hint: 'Select Building Name',
                      options: nValue.buildingsList,
                      controller: nValue.buildingNamesController,
                      backgroundColor: whiteF5F5,
                      enabled:
                      isLocationSelected,
                      onTap: () {
                        if (!isLocationSelected) {
                          // Show SnackBar if no location is selected
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              backgroundColor: Colors.red,
                              content: Text(
                                  'Please select a location first.'),
                              duration: Duration(seconds: 2),
                            ),
                          );
                          return; // Prevent further action
                        }
                        // No need to manually request focus here; the widget handles it
                      },
                      onOptionSelected: (BuildingModel selection) {
                        if (!isLocationSelected) {
                          // Prevent selection if no location is selected
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              backgroundColor: Colors.red,
                              content: Text(
                                  'Please select a location first.'),
                              duration: Duration(seconds: 2),
                            ),
                          );
                          return;
                        }

                        // Proceed with the selection logic
                        nValue.setBuildingNAme(selection);
                        nValue.setBuildingNameSelection(
                            selection.buildingName);
                        nValue.setSectionNo(selection.section);

                        // Use buildingId directly from BuildingModel, fallback to map lookup by name
                        String buildingId = selection.buildingId.isNotEmpty
                            ? selection.buildingId
                            : (nValue.buildingIdMap[selection.buildingName] ?? "");
                        nValue.setBuildingId(buildingId);
                        print(
                            "Selected buildingname-----: ${selection.buildingName}");
                        print("Selected building ID: $buildingId");
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    const SizedBox(height: 16),
      Row(
        children: [
          Flexible(
            child: buildTextField("Building Number", databaseWebProvider.buildingNumbersController),
          ),          const SizedBox(width: 16),
          Flexible(child: buildTextField("Floor", databaseWebProvider.floorController),
          ),          const SizedBox(width: 16),
          Flexible(
            child: buildTextField("Room Number", databaseWebProvider.roomNumberController),
          ),        ],
      ),
    const SizedBox(height: 16),
      Row(
        children: [
          Consumer2<MapProvider,AdminWebProvider>(
              builder: (context2,mapPro,adWebPro,_) {
                return Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        ' Building location',
                        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      ),
                      const SizedBox(height: 4),
                      InkWell(
                        onTap: (){
                          callNext(
                            DetailedMapWebScreen(
                              onLocationPicked: (LatLng location, String address) {
                                print('Picked location: $location, Address: $address');
                                Future.delayed(const Duration(seconds: 1),(){
                                  mapPro.setCustomerAddressAddress(address,context);
                                });

                              },
                            ),
                            context,
                          );
                        },
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 16,horizontal: 10),
                          decoration: BoxDecoration(
                            color: Color(0xFFF5F5F5),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                adWebPro.buildingLocationController.text.isEmpty
                                    ? "Building location"
                                    : adWebPro.buildingLocationController.text,
                                style: TextStyle(
                                  color: adWebPro.buildingLocationController.text.isEmpty
                                      ? Colors.grey
                                      : Colors.black,
                                  fontSize: 14,
                                ),
                              ),
                              Container(
                                  height: 35,
                                  width: 35,
                                  child: Image.asset('assets/icons/map.png')),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }
          ),
          const SizedBox(width: 16),
          Expanded(child: buildTextField("Street Name", databaseWebProvider.streetNameController)),
          const SizedBox(width: 16),
          Expanded(child: buildTextField("Main Road", databaseWebProvider.mainRoadController))
        ],
      ),
    const SizedBox(height: 16),
      Row(
        children: [
          Expanded(child: buildTextField("LandMark", databaseWebProvider.landmarkController)),
          const SizedBox(width: 16),
          Expanded(child: buildTextField("Required Bottles", databaseWebProvider.requiredBottlesController)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  ' Service Day',
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
                const SizedBox(height: 4),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Color(0xFFF5F5F5),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: TextFormField(
                    controller: databaseWebProvider.serviceDayController,
                    decoration: InputDecoration(

                      border: InputBorder.none,
                      hintText: "Delivery day",
                    ),
                    onTap: (){
                      databaseWebProvider.setSelectedDeliveryDay();
                      showWeekBottomSheetService(context,databaseWebProvider.serviceDayController.text);
                    },
                    readOnly: true,

                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    const SizedBox(height: 16),
      Row(
        children: [
          Flexible(child: buildTextField("Previous Weekly Consumption", databaseWebProvider.currentWeeklyConsumptionController)),
          const SizedBox(width: 16),
          Flexible(child: buildTextField("Previous Price", databaseWebProvider.currentAmountController)),
          const SizedBox(width: 16),
          Expanded(child: buildTextDateField("Follow Up Date", databaseWebProvider.followUpController,)),
        ],
      ),
    const SizedBox(height: 16),
      Row(
        children: [
          Expanded(child: buildTextField("Remarks", databaseWebProvider.remarkController)),
          const SizedBox(width: 16),
          Expanded(child: buildTextField("Customer Price", databaseWebProvider.customerPriceController)),
          const SizedBox(width: 16),
          Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '',
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 8,horizontal: 10),
                    decoration: BoxDecoration(
                      color: Color(0xFFF5F5F5),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.do_not_disturb_on,
                              color: Colors.red,
                              size: 25,
                            ),
                            const SizedBox(width: 5),
                            Text_Widget(
                                text: 'Do Not Disturb',
                                fontSize: font12)
                          ],
                        ),
                        EnableSwitchDnd(),
                      ],
                    ),
                  ),
                ],
              )),
        ],
      ),
    const SizedBox(height: 16),
    // Row 2: Phone Number 1, Phone Number 2
    //   Row(
    //     children: [
    //       const SizedBox(width: 16),
    //
    //
    //       const SizedBox(width: 16),
    //     ],
    //   ),
    //   const SizedBox(height: 16),
    // Row(
    // children: [
    // const SizedBox(width: 16),
    //   // Expanded(child: buildTextField("Building Name", databaseWebProvider.buildingNamesController)),
    //   const SizedBox(width: 16),
    // ],
    // ),
    // const SizedBox(height: 16),
    //   databaseWebProvider.phoneNumber2Controller.text.isNotEmpty? Row(
    //     children: [
    //       const SizedBox(width: 16),
    //       Expanded(
    //           child: Row(
    //             children: [
    //               const SizedBox(width: 8),
    //
    //               const SizedBox(width: 8),
    //
    //         ],
    //       )),
    //
    //     ],
    //   ):
    //   Row(
    //     children: [
    //       Expanded(
    //         child: buildTextField("Building Number", databaseWebProvider.buildingNumbersController),
    //       ),
    //       const SizedBox(width: 15),
    //       Expanded(
    //         child: buildTextField("Floor", databaseWebProvider.floorController),
    //       ),
    //       const SizedBox(width: 15),
    //       Expanded(
    //         child: buildTextField("Room Number", databaseWebProvider.roomNumberController),
    //       ),
    //
    //     ],
    //   ),
    //   const SizedBox(height: 16),
    // // Row 4: WhatsApp Number, Email
    // Row(
    // children: [
    // const SizedBox(width: 16),
    //   Consumer<SalesExecutiveProvider>(
    //     builder: (context1,saleExPro,_) {
    //       String? initialPrevious = widget.isEditing
    //           ? widget.existingEnquiry!.previousSupplier!.trim().toLowerCase()
    //           : null;
    //
    //       List<String> supplierNamesListNormalized =
    //       databaseProvider.supplierNamesList.map((e) => e.trim().toLowerCase()).toList();
    //
    //       return Expanded(
    //         child: Column(
    //           crossAxisAlignment: CrossAxisAlignment.start,
    //           children: [
    //             Text(
    //               ' Previous Supplier',
    //               style: TextStyle(fontSize: 12, color: Colors.grey[600]),
    //             ),
    //             const SizedBox(height: 4),
    //             Container(
    //               width: double.infinity,
    //               padding: const EdgeInsets.all(8),
    //               decoration: BoxDecoration(
    //                 color: Color(0xFFF5F5F5),
    //                 borderRadius: BorderRadius.circular(14),
    //               ),
    //               child:
    //               CustomDropdownForAddCustomer(
    //                 title: '',
    //                 backgroundColor:  Color(0xFFF5F5F5),
    //                 borderColor: Color(0xFFF5F5F5),
    //                 showTitle: false,
    //                 hintTextColor: cl000000,
    //                 hintText: 'Previous Supplier',
    //                 focusNode: databaseProvider.currentSupplierFocusNode,
    //                 nextFocusNode: databaseProvider.routeFocusNode,
    //                 options: databaseProvider.supplierNamesList,
    //                 initialValue: supplierNamesListNormalized.contains(initialPrevious)
    //                     ? widget.existingEnquiry!.previousSupplier!.trim().toLowerCase()
    //                     : null,
    //                 onSelected: (String? selected) {
    //                   if (selected != null) {
    //                     databaseProvider.updateSupplier(selected.trim(), context);
    //                   }
    //                 },
    //               ),
    //             ),
    //           ],
    //         ),);
    //     }
    //   ),    ],
    // ),
    // const SizedBox(height: 16),
    // // Row 5: Street Name, Building Number
    // Row(
    // children: [
    // const SizedBox(width: 16),
    //
    //   Expanded(
    //     child: Row(
    //       children: [
    //         const SizedBox(width: 8),
    //       ],
    //     ),
    //   )
    //
    // ],
    // ),
    //
    // const SizedBox(height: 16),
    // // Row 7: Required Bottles, Customer Price
    // Row(
    // children: [
    // const SizedBox(width: 16),
    // ],
    // ),
    //
    // // const SizedBox(height: 16),
    // //   databaseWebProvider.customerTypeController.text=="Watchman"?
    // //   Expanded(child: buildTextField("FOC Bottles", databaseWebProvider.requiredBottlesController)):SizedBox(),
    //
    //   const SizedBox(height: 16),
    // // Row 9: Building Name, Landmark
    // Row(
    // children: [
    //   const SizedBox(width: 16),
    //      const SizedBox(width: 16),
    // Expanded(child: buildTextField("Number of dispenser", databaseWebProvider.requiredBottlesController)),
    // ],
    // ),
    // const SizedBox(height: 16),
    // // Row 10: Main Road, Service Day
    // Row(
    // children: [
    //
    // const SizedBox(width: 16),
    //
    //
    //
    //   // Expanded(child: buildTextField("Service Day", databaseWebProvider.serviceDayController)),
    // ],
    // ),
    // const SizedBox(height: 16),
    // // Row 11: Remarks
    // Row(
    // children: [
    //   SizedBox(width: 16,),
    //
    // ],
    // ),
    //
    //   const SizedBox(height: 16),
    //
    //   Row(
    // children: [
    //   SizedBox(width: 16,),
    //
    //
    // ],
    // ),
    //   const SizedBox(height: 16),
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
            child: Consumer<AdminWebProvider>(
              builder: (context, databaseWebProvider, _) {
                return PrimaryButton_Widget(
                  focusNode: databaseProvider.enterButtonFocusNode,
                  text: 'Save',
                  onPressed: databaseWebProvider.editLoader
                      ? null
                      : () {
                    // Allow time for editLoader=true to rebuild UI before long task
                    Future.microtask(() {
                      databaseWebProvider.saveEditedEnquiry(context, widget.existingEnquiry!);
                    });
                  },

                  child: databaseWebProvider.editLoader
                      ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                      : null, // fallback to `text` property
                );
              },
            )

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


}
void showWeekBottomSheetService(BuildContext context, String weekController) {
  TextEditingController searchController = TextEditingController();
  searchController.text = weekController;

  int? selectedIndex;

  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black54,
    builder: (context) {
      return StatefulBuilder(builder: (context56, setState) {
        return Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height * 0.51,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Padding(
            padding: const EdgeInsets.only(
              left: 16,
              right: 16,
              top: 15,
            ),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(left: 8.0),
                      child: Text(
                        "Select delivery day",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    IconButton(
                      icon: Container(
                          height: 23,
                          width: 23,
                          decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.black)),
                          child: const Icon(Icons.close, size: 18, color: Colors.black)),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: Consumer<AdminWebProvider>(
                      builder: (context125, provider, child) {
                        return ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: provider.deliveryDayList.length,
                          separatorBuilder: (_, index) => const Divider(height: 1),
                          itemBuilder: (_, index) {
                            bool isSelected = selectedIndex == index;
                            return InkWell(
                              onTap: () {
                                setState(() {
                                  selectedIndex = index;
                                  provider.pickWeekkk(provider.deliveryDayList[index]);
                                  Navigator.pop(context);
                                });
                              },
                              child: Container(
                                color: isSelected ? Colors.blue.withOpacity(0.1) : Colors.transparent, // Replaced blueDBF3 with a fallback color
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 10,
                                    horizontal: 10,
                                  ),
                                  child: Text(
                                    provider.deliveryDayList[index].day,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontFamily: "Poppins",
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        );
                      }),
                ),
              ],
            ),
          ),
        );
      });
    },
  );
}

class EnableSwitchDnd extends StatefulWidget {
  // final CustomerDetailsModel customerData;
  EnableSwitchDnd({super.key,});

  @override
  _EnableSwitchDndState createState() => _EnableSwitchDndState();
}
class _EnableSwitchDndState extends State<EnableSwitchDnd> {

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminWebProvider>(
        builder: (context23,provider,child) {
          return Transform.scale(
            scale: 0.68,
            child: Switch(
              value:provider.isDndStatusActive,
              onChanged: (val) async {
                if (val) {
                  final confirmed = await showDialog<bool>(
                    context: context,
                    barrierDismissible: false,
                    builder: (_) => AlertDialog(
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      content: Text(
                        'Are you sure you want to mark this enquiry as "Follow-Up Not Required"?\n\nThis means no further follow-up will be taken.',style:GoogleFonts.poppins(
                          textStyle: TextStyle(
                              fontSize: font14,
                              fontWeight: wt400,
                              color: Colors.black)),),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(_, false),
                          child:  Text('Cancel',style:GoogleFonts.poppins(
                              textStyle: TextStyle(
                                  fontSize: font16,
                                  fontWeight: wt500,
                                  color: Colors.blue))),
                        ),
                        TextButton(
                          onPressed: () => Navigator.pop(_, true),
                          child:  Text('Yes',style:GoogleFonts.poppins(
                              textStyle: TextStyle(
                                  fontSize: font16,
                                  fontWeight: wt500,
                                  color: Colors.red))),
                        ),
                      ],
                    ),
                  );
                  if (confirmed != true) return;
                }
                // provider.setDndStatus(val);
                provider.setFollowupNotRequired(val);
                // provider.updateNotRequiredFollowup(widget.customerData);
                // finish(context);
              },
              activeColor: whiteFFFF, // Color when the switch is on
              inactiveThumbColor: whiteFFFF, // Color of the thumb when off
              inactiveTrackColor: grey9F9F, // Color of the track when off
              trackColor: WidgetStateProperty.resolveWith<Color?>(
                    (Set<WidgetState> states) {
                  if (states.contains(WidgetState.selected)) {
                    return red30000; // Color of the track when on
                  }
                  return grey9F9F; // Color of the track when off
                },
              ),
            ),
          );
        }
    );
  }
}
