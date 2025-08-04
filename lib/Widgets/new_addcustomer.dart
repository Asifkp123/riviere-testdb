import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Admin(web)/widgets/custom_dropdown_for_add_customer.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/AdvancedSearch.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/PendingTasksForCustomerCare/pendingTaskCallBackFor_CC.dart';
import 'package:riviere/Widgets/textWidget/widgets.dart';

class NewAddcustomer extends StatelessWidget {
  const NewAddcustomer({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: SafeArea(
          child: SingleChildScrollView(
        child: Padding(
          // padding: const EdgeInsetsGeometry.all(16.0),
          padding: EdgeInsets.all(16),
          child: Form(
              child: Column(
            children: [
              const header(),
              const SizedBox(height: 16),
              const messageContainer(),
              const SizedBox(height: 16),
              Consumer<CustomerCareWebMainProvider>(
                builder: (context, tabProvider, child) {
                  return Container(
                    padding: const EdgeInsets.all(8),
                    child: Row(
                      children: [
                        buildTabItem(
                          text: 'New Customer',
                          index: 0,
                          isSelected: tabProvider.selectedIndex == 0,
                          onTap: () => tabProvider.changeTab(0, context),
                        ),
                        const SizedBox(width: 16),
                        buildTabItem(
                          text: 'Existing Customer',
                          index: 1,
                          isSelected: tabProvider.selectedIndex == 1,
                          onTap: () => tabProvider.changeTab(1, context),
                        ),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 20),
              buildRegionSelector(),
              const SizedBox(height: 20),
              const CustomerFormSection(),
              const SizedBox(height: 20),
            ],
          )),
        ),
      )),
    );
  }
}

class CustomerFormSection extends StatefulWidget {
  const CustomerFormSection({super.key});

  @override
  State<CustomerFormSection> createState() => _CustomerFormSectionState();
}

class _CustomerFormSectionState extends State<CustomerFormSection> {
  final List<TextEditingController> phoneControllers = [
    TextEditingController()
  ];
  final TextEditingController whatsappController = TextEditingController();
  final int maxNumbers = 4;

  // Other controllers for the fields
  final Map<String, TextEditingController> controllers = {
    "Customer Name": TextEditingController(),
    "Customer Type": TextEditingController(),
    "Route": TextEditingController(),
    "Location": TextEditingController(),
    "Building Name": TextEditingController(),
    "Building Number": TextEditingController(),
    "Floor Number": TextEditingController(),
    "Room Number": TextEditingController(),
    "Street Name": TextEditingController(),
    "Building Location": TextEditingController(),
    "Current Supplier": TextEditingController(),
    "Current Weekly Consumption": TextEditingController(),
    "Required Bottles": TextEditingController(),
    "Current Price": TextEditingController(),
    "Email": TextEditingController(),
    "Remarks": TextEditingController(), // New field seen in UI
  };

  void _addPhoneField() {
    if (phoneControllers.length < maxNumbers) {
      setState(() {
        phoneControllers.add(TextEditingController());
      });
    }
  }

  Widget buildFormField2({
    required String label,
    String? hint,
    TextEditingController? controller,
    FocusNode? focusNode,
    FocusNode? nextFocus,
    bool isRequired = false,
    bool readOnly = false,
    bool isNumeric = false,
    int? maxLength,
    TextInputType keyboardType = TextInputType.text,
    void Function()? onTap,
    Widget? suffix,
    required bool isPhonenumber,
    void Function()? onEditingComplete,
  }) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(label),
              isRequired
                  ? const Text(
                      "*",
                      style: TextStyle(color: Colors.red),
                    )
                  : sizedBoxHT10
            ],
          ),
          sizedBoxHT10,
          Container(
            height: 50,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: TextFormField(
              controller: controller,
              focusNode: focusNode,
              keyboardType: keyboardType,
              readOnly: readOnly,
              onTap: onTap,
              onEditingComplete: onEditingComplete,
              inputFormatters: [
                if (maxLength != null)
                  LengthLimitingTextInputFormatter(maxLength),
                if (isNumeric) FilteringTextInputFormatter.digitsOnly,
              ],
              style: const TextStyle(
                fontSize: 15,
                fontFamily: 'Google Poppins',
              ),
              decoration: InputDecoration(
                // // labelText: label,
                // hintText: hint,
                hintStyle: TextStyle(
                  fontSize: 13,
                  color: Colors.grey[400],
                  fontFamily: 'Google Poppins',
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
          const SizedBox(
            height: 5,
          ),
          isPhonenumber
              ? Row(
                  children: [
                    Radio(
                      value: true,
                      groupValue: hint,
                      onChanged: (value) {},
                    ),
                    const Text("Same as Whataspp Number")
                  ],
                )
              : const SizedBox(
                  height: 5,
                )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final _customerFormData = CustomerFormData();

    return LayoutBuilder(
      builder: (context, constraints) {
        int columns = constraints.maxWidth > 1000
            ? 3
            : constraints.maxWidth > 600
                ? 2
                : 1;

        double spacing = 20;
        double fieldWidth =
            (constraints.maxWidth - (columns - 1) * spacing) / columns;

        return SingleChildScrollView(
          child: Wrap(
            spacing: spacing,
            runSpacing: 20,
            children: [
              SizedBox(
                width: fieldWidth,
                child: buildFormField2(
                  label: "Customer Name",
                  controller: controllers["Customer Name"],
                  isPhonenumber: false,
                  isRequired: true,
                ),
              ),

              // Phone Fields
              for (int i = 0; i < phoneControllers.length; i++)
                SizedBox(
                  width: fieldWidth,
                  child: buildFormField2(
                    isPhonenumber: true,
                    label: i == 0
                        ? "Primary Phone Number"
                        : "Phone Number ${i + 1}",
                    controller: phoneControllers[i],
                    keyboardType: TextInputType.phone,
                    isRequired: i == 0,
                  ),
                ),

              // Add button
              if (phoneControllers.length < maxNumbers)
                SizedBox(
                  width: fieldWidth,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      icon: const Icon(Icons.add_circle_outline),
                      onPressed: _addPhoneField,
                    ),
                  ),
                ),
              // WhatsApp Number
              SizedBox(
                width: fieldWidth,
                child: buildFormField2(
                  label: "WhatsApp Number",
                  controller: whatsappController,
                  isPhonenumber: false,
                  keyboardType: TextInputType.phone,
                  isRequired: true,
                ),
              ),

              // Customer Type Dropdown
              SizedBox(
                width: fieldWidth,
                child: Consumer<CustomerCareWebMainProvider>(
                  builder: (context, databaseProvider, child) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Customer Type"),
                        sizedBoxHT10,
                        CustomDropdownForAddCustomer(
                          showShadow: false,
                          width: double.infinity,
                          borderColor: whiteFFFF,
                          borderRadius: 12,
                          title: 'Customer Type',
                          showTitle: false,
                          hintText: 'Customer Type',
                          hintTextWeight: FontWeight.w400,
                          hintTextSize: 13,
                          hintTextColor: Colors.grey[400],
                          titleStyle: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                            fontFamily: 'Google Poppins',
                          ),
                          focusNode: _customerFormData.customerTypeFocusNode,
                          nextFocusNode: _customerFormData.customerNameFocus,
                          options: databaseProvider.customerTypeNames,
                          onSelected: (String? selected) {
                            if (selected != null) {
                              databaseProvider.updateCustomerType(selected);
                            }
                          },
                        ),
                      ],
                    );
                  },
                ),
              ),

              // FOC Field (only if type is Watchman)
              Consumer<CustomerCareWebMainProvider>(
                builder: (context, log, child) {
                  return log.selectedCustomerType == "Watchman"
                      ? SizedBox(
                          width: fieldWidth,
                          child: buildFormField2(
                            isPhonenumber: false,
                            controller: log.customerfocController,
                            label: "Enter FOC",
                            hint: "Enter FOC",
                            focusNode: _customerFormData.customerNameFocus,
                            nextFocus: _customerFormData.customerNameFocus,
                            isRequired: true,
                            keyboardType: TextInputType.number,
                          ),
                        )
                      : const SizedBox.shrink();
                },
              ),

              // Route and Location
              SizedBox(
                width: fieldWidth,
                child: buildFormField2(
                  label: "Route",
                  controller: controllers["Route"],
                  isPhonenumber: false,
                ),
              ),
              SizedBox(
                width: fieldWidth,
                child: buildFormField2(
                  label: "Location",
                  controller: controllers["Location"],
                  isPhonenumber: false,
                ),
              ),

              // Remaining fields manually
              SizedBox(
                width: fieldWidth,
                child: buildFormField2(
                  label: "Building Name",
                  controller: controllers["Building Name"],
                  isPhonenumber: false,
                ),
              ),
              SizedBox(
                width: fieldWidth,
                child: buildFormField2(
                  label: "Current Weekly Consumption",
                  controller: controllers["Current Weekly Consumption"],
                  isPhonenumber: false,
                  isNumeric: true,
                ),
              ),
              SizedBox(
                width: fieldWidth,
                child: buildFormField2(
                  label: "Remarks",
                  controller: controllers["Remarks"],
                  isPhonenumber: false,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

Widget buildFormField({
  required TextEditingController controller,
  required String label,
  required String hint,
  required FocusNode focusNode,
  FocusNode? nextFocus,
  bool isRequired = false,
  TextInputType keyboardType = TextInputType.text, // Default: Text input
  Widget? suffix,
  bool readOnly = false,
  VoidCallback? onTap,
  VoidCallback? onEditingComplete,
  int? maxLength, // Optional: Limit input length
  bool isNumeric = false,
  Function(String)? onChanged,
  String? Function(String?)? validator,
  InputDecoration? decoration, // NEW: Option to allow only numbers
}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 5),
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
            // boxShadow: [
            //   BoxShadow(
            //     color: Colors.black.withOpacity(0.1),
            //     offset: const Offset(0, 4),
            //     blurRadius: 8,
            //     spreadRadius: -1,
            //   ),
            // ],
          ),
          child: TextFormField(
            onEditingComplete: onEditingComplete,
            controller: controller,
            focusNode: focusNode,
            keyboardType: keyboardType,
            readOnly: readOnly,
            onTap: onTap,
            inputFormatters: [
              if (maxLength != null)
                LengthLimitingTextInputFormatter(maxLength), // Limit input
              if (isNumeric)
                FilteringTextInputFormatter.digitsOnly, // Allow only numbers
            ],
            style: const TextStyle(
              fontSize: 15,
              fontFamily: 'Google Poppins',
            ),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(
                fontSize: 13,
                color: Colors.grey[400],
                fontFamily: 'Google Poppins',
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
