import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';

import 'package:riviere/Modules/Admin(web)/widgets/custom_dropdown_for_add_customer.dart';

import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../Sales Executive/models/EnquiryModel.dart';
import '../../controllers/admin_controllers.dart';
import '../../controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';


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
    databaseProvider .enqcustomerNameController = TextEditingController(text: enquiry?.customerName ?? '');
    databaseProvider.phoneNumber1Controller.text = (enquiry?.customerPhone?.isNotEmpty ?? false) ? (enquiry?.customerPhone![0] ?? '') : '';
    databaseProvider.phoneNumber2Controller.text = (enquiry?.customerPhone?.length ?? 0) > 1 ? (enquiry?.customerPhone![1] ?? '') : '';
    databaseProvider.phoneNumber3Controller.text = (enquiry?.customerPhone?.length ?? 0) > 2 ? (enquiry?.customerPhone![2] ?? '') : '';
    databaseProvider.phoneNumber4Controller.text = (enquiry?.customerPhone?.length ?? 0) > 3 ? (enquiry?.customerPhone![3] ?? '') : '';
    databaseProvider.whatsappNumberController = TextEditingController(text: enquiry?.whatsappNumber ?? '');
    databaseProvider.emailController = TextEditingController(text: enquiry?.email ?? '');
    databaseProvider.streetNameController = TextEditingController(text: enquiry?.street ?? '');
    databaseProvider.buildingNumbersController = TextEditingController(text: enquiry?.buildingNumber ?? '');
    databaseProvider.floorController = TextEditingController(text: enquiry?.floor ?? '');
    databaseProvider.roomNumberController = TextEditingController(text: enquiry?.roomNumber ?? '');
    databaseProvider.requiredBottlesController = TextEditingController(text: enquiry?.dsrBottles?.toString() ?? '');
    databaseProvider.customerPriceController = TextEditingController(text: enquiry?.customerPrice?.toString() ?? '');
    databaseProvider.customerTypeController = TextEditingController(text: enquiry?.customerCategory ?? '');
    databaseProvider.regionController = TextEditingController(text: enquiry?.region ?? '');
    databaseProvider.locationController = TextEditingController(text: enquiry?.location ?? '');
    databaseProvider.buildingNamesController = TextEditingController(text: enquiry?.buildingName ?? '');
    databaseProvider.landmarkController = TextEditingController(text: enquiry?.landmark ?? '');
    databaseProvider.mainRoadController = TextEditingController(text: enquiry?.road ?? '');
    databaseProvider.serviceDayController = TextEditingController(text: enquiry?.serviceDay ?? '');
    databaseProvider.remarkController = TextEditingController(text: enquiry?.remark ?? '');
  }

  Widget buildTextField(String label, TextEditingController controller) {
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

  @override
  Widget build(BuildContext context) {
    final databaseProvider = Provider.of<AdminProvider>(context);
    final databaseWebProvider = Provider.of<AdminWebProvider>(context);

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
    Row(
    children: [
    Expanded(child: buildTextField("Customer Name", databaseProvider.enqcustomerNameController)),
    const SizedBox(width: 16),
      Expanded(child: buildTextField("Main Road", databaseProvider.mainRoadController))
    ],
    ),
    const SizedBox(height: 16),
    // Row 2: Phone Number 1, Phone Number 2
      Row(
        children: [

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Customer Type',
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
                  showTitle: false,
                  hintText: 'Customer Type',
                  focusNode: databaseProvider.customerTypeFocusNode,
                  nextFocusNode: databaseProvider.routeFocusNode,
                  options: databaseProvider.customerTypeNames,
                  initialValue: widget.isEditing
                              ? widget.existingEnquiry!.customerCategory
                              : null,
                  onSelected: (String? selected) {
                            if (selected != null) {
                              databaseProvider.updateCustomerType(selected);
                            }
                  },
                ),
                          ),
              ],
            ),),
          const SizedBox(width: 16),
          Expanded(child: buildTextField("LandMark", databaseProvider.landmarkController)),
        ],
      ),
      const SizedBox(height: 16),
    Row(
    children: [
    Expanded(child: buildTextField("Phone Number 1", databaseProvider.phoneNumber1Controller)),
    const SizedBox(width: 16),
      Expanded(child: buildTextField("Building Name", databaseProvider.buildingNamesController)),
    ],
    ),
    const SizedBox(height: 16),
      Row(
        children: [
          Expanded(child: buildTextField("Phone Number 2", databaseProvider.phoneNumber2Controller)),
          const SizedBox(width: 16),
          Expanded(
              child: Row(
                children: [
                  Flexible(
                    child: buildTextField("Building Number", databaseProvider.buildingNumbersController),
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: buildTextField("Floor", databaseProvider.floorController),
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: buildTextField("Room Number", databaseProvider.roomNumberController),
                  ),
            ],
          )),

        ],
      ),
    // Row 4: WhatsApp Number, Email
    Row(
    children: [
    Expanded(child: buildTextField("WhatsApp Number", databaseProvider.whatsappNumberController)),
    const SizedBox(width: 16),
    Expanded(child: buildTextField("Current Supplier", databaseProvider.currentSupplierController)),
    ],
    ),
    const SizedBox(height: 16),
    // Row 5: Street Name, Building Number
    Row(
    children: [
    Expanded(child: buildTextField("Email", databaseProvider.emailController)),
    const SizedBox(width: 16),
      Expanded(child:   Container(
        padding: EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
            color: Color(0xffF5F5F5),
            borderRadius: BorderRadius.circular(10)),

        child: Consumer<AdminProvider>(
          builder: (context, categoryProvider, child) {
            return DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: categoryProvider
                    .selectedBuildingRegion.isNotEmpty
                    ? categoryProvider
                    .selectedBuildingRegion
                    : null,
                items: categoryProvider.regionModelList
                    .map((region) {
                  return DropdownMenuItem<String>(
                    value: region.regionName,
                    child: Text(region.regionName),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    categoryProvider
                        .updateBuildingRegion(value);
                  }
                },
              ),
            );
          },
        ),
      ),),
    ],
    ),

    const SizedBox(height: 16),
    // Row 7: Required Bottles, Customer Price
    Row(
    children: [
    Expanded(child: buildTextField("Required Bottles", databaseProvider.bottlePrizeControllerForAddCustomer)),
    const SizedBox(width: 16),
    Expanded(child: buildTextField("Customer Price", databaseProvider.customerPriceController)),
    ],
    ),

    const SizedBox(height: 16),
    // Row 9: Building Name, Landmark
    Row(
    children: [
    Expanded(child: buildTextField("Location", databaseProvider.locationController)),
    const SizedBox(width: 16),
    Expanded(child: buildTextField("Number of dispenser", databaseProvider.requiredBottlesController)),
    ],
    ),
    const SizedBox(height: 16),
    // Row 10: Main Road, Service Day
    Row(
    children: [
      Expanded(child: buildTextField(" Building location", databaseProvider.buildingNumberController)),
    const SizedBox(width: 16),
    Expanded(child: buildTextField("Service Day", databaseProvider.serviceDayController)),
    ],
    ),
    const SizedBox(height: 16),
    // Row 11: Remarks
    Row(
    children: [
    Expanded(child: buildTextField("Street Name", databaseProvider.streetNameController)),
      SizedBox(width: 16,),
      Expanded(child: buildTextField("Remarks", databaseProvider.remarkController)),

    ],
    ),
      const SizedBox(height: 16),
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
              text: 'Save' ,
              onPressed: () async {
                print("ugfiergfuegfh");
              saveEditedEnquiry(context, widget.existingEnquiry!);


                // finish(context);
                // _submitForm(context);
              },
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

  Future<void> saveEditedEnquiry(BuildContext context, AdminEnquiryModel enquiry) async {
    final provider = Provider.of<AdminProvider>(context, listen: false);
    final providerweb = Provider.of<AdminWebProvider>(context, listen: false);
    final docID = enquiry.enquiryId;

    final List<String> customerPhones = [];
    if (provider.phoneNumber1Controller.text.trim().isNotEmpty) customerPhones.add(provider.phoneNumber1Controller.text.trim());
    if (provider.phoneNumber2Controller.text.trim().isNotEmpty) customerPhones.add(provider.phoneNumber2Controller.text.trim());
    if (provider.phoneNumber3Controller.text.trim().isNotEmpty) customerPhones.add(provider.phoneNumber3Controller.text.trim());
    if (provider.phoneNumber4Controller.text.trim().isNotEmpty) customerPhones.add(provider.phoneNumber4Controller.text.trim());

    final dataToUpdate = {
      'CUSTOMER_NAME': provider.enqcustomerNameController.text.trim(),
      'CUSTOMER_PHONE': customerPhones,
      'WHATSAPP_NUMBER': provider.whatsappNumberController.text.trim(),
      'EMAIL_ID': provider.emailController.text.trim(),
      'STREET_NAME': provider.streetNameController.text.trim(),
      'BUILDING_NUMBER': provider.buildingNumbersController.text.trim(),
      'FLOOR': provider.floorController.text.trim(),
      'ROOM_NUMBER': provider.roomNumberController.text.trim(),
      'REQUIRED_BOTTLES': int.tryParse(provider.requiredBottlesController.text.trim()) ?? 0,
      'CUSTOMER_PRICE': double.tryParse(provider.customerPriceController.text.trim()) ?? 0.0,
      'CUSTOMER_CATEGORY': provider.customerTypeController.text.trim(),
      'REGION': provider.regionController.text.trim(),
      'LOCATION': provider.locationController.text.trim(),
      'BUILDING_NAME': provider.buildingNamesController.text.trim(),
      'LAND_MARK': provider.landmarkController.text.trim(),
      'MAIN_ROAD': provider.mainRoadController.text.trim(),
      'DELIVERY_DAY': provider.serviceDayController.text.trim(),
      'REMARKS': provider.remarkController.text.trim(),
      'LAST_EDITED_AT': FieldValue.serverTimestamp(),
    };

    try {
      await FirebaseFirestore.instance.collection('ENQUIRIES').doc(docID).update(dataToUpdate);
      print('Enquiry $docID updated successfully.');
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Enquiry updated successfully")));
      providerweb.fetchEnquiries(
        'SAVED',
        DateTime.now().subtract(Duration(hours: DateTime.now().hour, minutes: DateTime.now().minute, seconds: DateTime.now().second)),
        DateTime.now(),
      );
      finish(context);

    } catch (e) {
      print('Error updating enquiry: $e');
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Failed to update enquiry")));
    }
  }

}