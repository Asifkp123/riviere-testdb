import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';

import 'package:riviere/Modules/Admin(web)/widgets/custom_dropdown_for_add_customer.dart';

import '../../../../Constants/myColors.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../Widgets/showBottomSheerCustom.dart';
import '../../../Sales Executive/controller/salesExecutiveProvider.dart';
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
    Row(
    children: [
    Expanded(child: buildTextField("Customer Name", databaseWebProvider.enqcustomerNameController)),
    const SizedBox(width: 16),
      Expanded(child: buildTextField("Main Road", databaseWebProvider.mainRoadController))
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
                              databaseProvider.updateCustomerType(selected,context);
                            }
                  },
                ),
                          ),
              ],
            ),),
          const SizedBox(width: 16),
          Expanded(child: buildTextField("LandMark", databaseWebProvider.landmarkController)),
        ],
      ),
      const SizedBox(height: 16),
    Row(
    children: [
    Expanded(child: buildTextField("Phone Number 1", databaseWebProvider.phoneNumber1Controller)),
    const SizedBox(width: 16),
      Expanded(child: buildTextField("Building Name", databaseWebProvider.buildingNamesController)),
    ],
    ),
    const SizedBox(height: 16),
      databaseWebProvider.phoneNumber2Controller.text.isNotEmpty? Row(
        children: [
          Expanded(child: buildTextField("Phone Number 2", databaseWebProvider.phoneNumber2Controller)),
          const SizedBox(width: 16),
          Expanded(
              child: Row(
                children: [
                  Flexible(
                    child: buildTextField("Building Number", databaseWebProvider.buildingNumbersController),
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: buildTextField("Floor", databaseWebProvider.floorController),
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: buildTextField("Room Number", databaseWebProvider.roomNumberController),
                  ),
            ],
          )),

        ],
      ):SizedBox(),
    // Row 4: WhatsApp Number, Email
    Row(
    children: [
    Expanded(child: buildTextField("WhatsApp Number", databaseWebProvider.whatsappNumberController)),
    const SizedBox(width: 16),
      Consumer<SalesExecutiveProvider>(
        builder: (context1,saleExPro,_) {
          String? initialPrevious = widget.isEditing
              ? widget.existingEnquiry!.previousSupplier!.trim().toLowerCase()
              : null;

          List<String> supplierNamesListNormalized =
          databaseProvider.supplierNamesList.map((e) => e.trim().toLowerCase()).toList();

          return Expanded(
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
                  child:
                  CustomDropdownForAddCustomer(
                    title: '',
                    showTitle: false,
                    hintText: 'Previous Supplier',
                    focusNode: databaseProvider.currentSupplierFocusNode,
                    nextFocusNode: databaseProvider.routeFocusNode,
                    options: databaseProvider.supplierNamesList,
                    initialValue: supplierNamesListNormalized.contains(initialPrevious)
                        ? widget.existingEnquiry!.previousSupplier!.trim().toLowerCase()
                        : null,
                    onSelected: (String? selected) {
                      if (selected != null) {
                        databaseProvider.updateSupplier(selected.trim(), context);
                      }
                    },
                  ),
                ),
              ],
            ),);
        }
      ),    ],
    ),
    const SizedBox(height: 16),
    // Row 5: Street Name, Building Number
    Row(
    children: [
    Expanded(child: buildTextField("Email", databaseWebProvider.emailController)),
    const SizedBox(width: 16),
      // Expanded(
      //   child: Column(
      //     crossAxisAlignment: CrossAxisAlignment.start,
      //     children: [
      //       const Text(
      //         "Region",
      //         style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
      //       ),
      //       const SizedBox(height: 6),
      //       Container(
      //         width: double.infinity,
      //         padding: const EdgeInsets.symmetric(horizontal: 10),
      //         decoration: BoxDecoration(
      //           color: const Color(0xffF5F5F5),
      //
      //           borderRadius: BorderRadius.circular(10),
      //         ),
      //         child: Consumer<AdminProvider>(
      //           builder: (context, categoryProvider, child) {
      //             return DropdownButtonHideUnderline(
      //               child: DropdownButton<String>(
      //                 value: categoryProvider.selectedBuildingRegion.isNotEmpty
      //                     ? categoryProvider.selectedBuildingRegion
      //                     : null,
      //                 isExpanded: true,
      //                 items: categoryProvider.regionModelList.map((region) {
      //                   return DropdownMenuItem<String>(
      //                     value: region.regionName,
      //                     child: Text(region.regionName),
      //                   );
      //                 }).toList(),
      //                 onChanged: (value) {
      //                   if (value != null) {
      //                     categoryProvider.updateBuildingRegion(value);
      //                   }
      //                 },
      //               ),
      //             );
      //           },
      //         ),
      //       ),
      //     ],
      //   ),
      // ),

      Expanded(
        child: Row(
          children: [
            Flexible(child: buildTextField("Previous Weekly Consumption", databaseWebProvider.currentWeeklyConsumptionController)),
            const SizedBox(width: 8),
            Flexible(child: buildTextField("Previous Price", databaseWebProvider.currentAmountController)),
          ],
        ),
      )

    ],
    ),

    const SizedBox(height: 16),
    // Row 7: Required Bottles, Customer Price
    Row(
    children: [
    Expanded(child: buildTextField("Required Bottles", databaseWebProvider.requiredBottlesController)),
    const SizedBox(width: 16),
    Expanded(child: buildTextField("Customer Price", databaseWebProvider.customerPriceController)),
    ],
    ),

    const SizedBox(height: 16),
    // Row 9: Building Name, Landmark
    Row(
    children: [
    Expanded(child: buildTextField("Location", databaseWebProvider.locationController)),
    const SizedBox(width: 16),
    Expanded(child: buildTextField("Number of dispenser", databaseWebProvider.requiredBottlesController)),
    ],
    ),
    const SizedBox(height: 16),
    // Row 10: Main Road, Service Day
    Row(
    children: [
      Expanded(child: buildTextField(" Building location", databaseProvider.buildingNumberController)),
    const SizedBox(width: 16),

      Expanded(
        child: Container(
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
      ),

      // Expanded(child: buildTextField("Service Day", databaseWebProvider.serviceDayController)),
    ],
    ),
    const SizedBox(height: 16),
    // Row 11: Remarks
    Row(
    children: [
    Expanded(child: buildTextField("Street Name", databaseWebProvider.streetNameController)),
      SizedBox(width: 16,),
      Expanded(child: buildTextField("Remarks", databaseWebProvider.remarkController)),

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
