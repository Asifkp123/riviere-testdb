import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/addNewCustomer.dart';

import '../../../Models/productModel.dart';
import '../../Sales Executive/controller/salesExecutiveProvider.dart';

// Widget accessoryProductListWidget(List<ExistingProductModel> existingAccessoriesList, CustomerFormData customerFormData){
//   return Column(
//     children: List.generate(existingAccessoriesList.length, (index) {
//       final item = existingAccessoriesList[index];
//
// // Create unique focus nodes for sale and facility if not already assigned
//       final saleFocus = FocusNode();
//       final facilityFocus = FocusNode();
//
// // Determine next focus node or null if it's the last item
//       final nextSaleFocus = index < existingAccessoriesList.length - 1
//           ? FocusNode()
//           : customerFormData.remarkFocus;
//
//       return Row(
//         children: [
//           Expanded(
//             child: _buildFormField(
//               controller: item.productSaleQuantity,
//               label: "${item.productName} Sale",
//               hint: "Enter Count",
//               focusNode: saleFocus,
//               nextFocus: facilityFocus,
//               onEditingComplete: () {
// // Optional: Perform actions when editing complete
// // Example: log.addProduct(item, "Sale");
//               },
//             ),
//           ),
//           const SizedBox(width: 8),
//           Expanded(
//             child: _buildFormField(
//               controller: item.productFacilityQuantity,
//               label: "${item.productName} Facility",
//               hint: "Enter Count",
//               focusNode: facilityFocus,
//               nextFocus: nextSaleFocus,
//               onEditingComplete: () {
// // Optional: Perform actions when editing complete
// // Example: log.addProduct(item, "Facility");
//               },
//             ),
//           ),
//         ],
//       );
//     }),
//   );
//
// }

Widget accessoryProductListWidget(
    List<ExistingProductModel> existingAccessoriesList,
    CustomerFormData customerFormData,
    ) {
  print("Rendering accessoryProductListWidget with ${existingAccessoriesList.length} items");
  print("Accessories: ${existingAccessoriesList.map((p) => '${p.productName}: Sale=${p.productSaleQuantity.text}, Facility=${p.productFacilityQuantity.text}, SalesCount=${p.salesCount}, Plans=${p.plans}, IsSelected=${p.isSelected}').toList()}");

  customerFormData.initializeAccessoryFocusNodes(existingAccessoriesList.length);

  return Consumer<SalesExecutiveProvider>(
    builder: (context, salesProvider, child) {
      print("Consumer rebuilding with ${salesProvider.existingAccessoriesList.length} items");
      return Column(
        children: List.generate(existingAccessoriesList.length, (index) {
          final item = existingAccessoriesList[index];

          final saleFocus = customerFormData.accessorySaleFocusNodes[index];
          final facilityFocus = customerFormData.accessoryFacilityFocusNodes[index];
          final nextSaleFocus = index < existingAccessoriesList.length - 1
              ? customerFormData.accessorySaleFocusNodes[index + 1]
              : customerFormData.remarkFocus;

          return Row(
            children: [
              Expanded(
                child: _buildFormField(
                  controller: item.productSaleQuantity,
                  label: "${item.productName} Sale",
                  hint: "Enter Count",
                  focusNode: saleFocus,
                  nextFocus: facilityFocus,
                  isNumeric: true,
                  onChanged: (value) {
                    final qty = int.tryParse(value) ?? 0;
                    item.salesCount = qty + (int.tryParse(item.productFacilityQuantity.text) ?? 0);
                    item.isSelected = item.salesCount > 0;
                    item.plans = qty > 0 ? 'Sale' : (int.tryParse(item.productFacilityQuantity.text) ?? 0) > 0 ? 'Facility' : '';
                    print("Updated ${item.productName}: Sale=$value, SalesCount=${item.salesCount}, Plans=${item.plans}, IsSelected=${item.isSelected}");
                    salesProvider.notifyListeners();
                  },
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildFormField(
                  controller: item.productFacilityQuantity,
                  label: "${item.productName} Facility",
                  hint: "Enter Count",
                  focusNode: facilityFocus,
                  nextFocus: nextSaleFocus,
                  isNumeric: true,
                  onChanged: (value) {
                    final qty = int.tryParse(value) ?? 0;
                    item.salesCount = (int.tryParse(item.productSaleQuantity.text) ?? 0) + qty;
                    item.isSelected = item.salesCount > 0;
                    item.plans = qty > 0 ? 'Facility' : (int.tryParse(item.productSaleQuantity.text) ?? 0) > 0 ? 'Sale' : '';
                    print("Updated ${item.productName}: Facility=$value, SalesCount=${item.salesCount}, Plans=${item.plans}, IsSelected=${item.isSelected}");
                    salesProvider.notifyListeners();
                  },
                ),
              ),
            ],
          );
        }),
      );
    },
  );
}


Widget _buildFormField({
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
  InputDecoration? decoration,// NEW: Option to allow only numbers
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
            style: TextStyle(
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