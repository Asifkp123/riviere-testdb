import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/addNewCustomer.dart';

import '../../../Models/newProductModel.dart';
import '../../../Models/productModel.dart';
import '../../../Widgets/new_addcustomer.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../Controllers/CustomerCareWebMainProvider.dart';
import '../views/widgets/customerFormData.dart';



Widget accessoryProductListWidget(
    List<ExistingProductModel> existingAccessoriesList,
    CustomerFormData customerFormData,
    ) {
  print("Rendering accessoryProductListWidget with ${existingAccessoriesList.length} items");
  print("Accessories: ${existingAccessoriesList.map((p) => '${p.productName}: Count=${p.productSaleQuantity.text}, SalesCount=${p.salesCount}, Plans=${p.plans}, IsSelected=${p.isSelected}').toList()}");

  customerFormData.initializeAccessoryFocusNodes(existingAccessoriesList.length);

  return Consumer<SalesExecutiveProvider>(
    builder: (context, salesProvider, child) {
      print("Consumer rebuilding with ${salesProvider.existingAccessoriesList.length} items");
      return GridView.builder(
        shrinkWrap: true,
        padding: EdgeInsets.zero, // Remove padding
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 6,
          crossAxisSpacing: 12,
          mainAxisSpacing: 1, // Reduce vertical spacing between items
          childAspectRatio: 3,
        ),
        itemCount: existingAccessoriesList.length,
        itemBuilder: (context, index) {
          final item = existingAccessoriesList[index];
          final focus = customerFormData.accessorySaleFocusNodes[index];
          final nextFocus = index < existingAccessoriesList.length - 1
              ? customerFormData.accessorySaleFocusNodes[index + 1]
              : customerFormData.remarkFocus;

          return _buildFormField(
            controller: item.productSaleQuantity,
            label: item.productName,
            hint: "Enter Count",
            focusNode: focus,
            nextFocus: nextFocus,
            isNumeric: true,
            onChanged: (value) {
              final qty = int.tryParse(value) ?? 0;
              item.salesCount = qty;
              item.isSelected = qty > 0;
              item.plans = qty > 0 ? 'Sale' : '';
              item.productFacilityQuantity.text = '0';
              print("Updated ${item.productName}: Count=$value, SalesCount=${item.salesCount}, Plans=${item.plans}, IsSelected=${item.isSelected}");
              salesProvider.notifyListeners();
            },
          );
        },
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
  TextInputType keyboardType = TextInputType.text,
  Widget? suffix,
  bool readOnly = false,
  VoidCallback? onTap,
  VoidCallback? onEditingComplete,
  int? maxLength,
  bool isNumeric = false,
  Function(String)? onChanged,
  String? Function(String?)? validator,
  InputDecoration? decoration,
}) {
  return Padding(
    padding: EdgeInsets.zero, // Remove padding
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min, // Tighten the layout
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 2), // Minimal bottom padding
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
          ),
          child: TextFormField(
            onEditingComplete: onEditingComplete,
            controller: controller,
            focusNode: focusNode,
            keyboardType: keyboardType,
            readOnly: readOnly,
            onTap: onTap,
            inputFormatters: [
              if (maxLength != null) LengthLimitingTextInputFormatter(maxLength),
              if (isNumeric) FilteringTextInputFormatter.digitsOnly,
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
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10), // Reduced vertical padding
              border: InputBorder.none,
              suffixIcon: suffix,
            ),
            validator: isRequired
                ? (value) => (value == null || value.isEmpty) ? 'This field is required' : null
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

Widget couponProductListWidget(
    List<CouponSelection> couponList,
    CustomerFormData customerFormData,
    ) {
  customerFormData.initializeCouponFocusNodes(couponList.length);

  return GridView.builder(
    padding: EdgeInsets.zero, // Remove padding
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 6,
        crossAxisSpacing: 12,
        mainAxisSpacing: 1, // Reduce vertical spacing between items
        childAspectRatio: 3,
    ),
    itemCount: couponList.length,
    itemBuilder: (context, index) {
      final item = couponList[index];
      final focus = customerFormData.couponFocusNodes[index];
      final nextFocus = index < couponList.length - 1
          ? customerFormData.couponFocusNodes[index + 1]
          : customerFormData.remarkFocus;

      return _buildFormField(
        controller: item.countController,
        label: item.coupon.name,
        hint: "Enter Count",
        focusNode: focus,
        nextFocus: nextFocus,
        isNumeric: true,
        onChanged: (value) {
          final qty = int.tryParse(value) ?? 0;
          print("Coupon ${item.coupon.name} -> $qty");
        },
      );
    },
  );
}

// Main UI Structure
class MyWidget extends StatelessWidget {
  final CustomerFormData _customerFormData;

  MyWidget(this._customerFormData);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min, // Tighten the layout
      children: [
        Text_Widget(
          text: 'In Hand Products',
          fontSize: 18,
          fontweight: FontWeight.w500,
          color: const Color(0xFF000000),
        ),
        Consumer<CustomerCareWebMainProvider>(
          builder: (context, pro, child) {
            return pro.selectedIndex == 1
                ? Row(
              children: [
                Expanded(
                  child: buildFormField(
                    controller: pro.fiveGallonDepositController,
                    label: "Five Gallon Deposit",
                    hint: "Enter Count",
                    focusNode: _customerFormData.fiveGalloneDepositFocusNode,
                    nextFocus: _customerFormData.fiveGallonFacilityFocusNode,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: buildFormField(
                    controller: pro.fiveGallonFacilityController,
                    label: "Five Gallon Facility",
                    hint: "Enter Count",
                    focusNode: _customerFormData.fiveGallonFacilityFocusNode,
                    nextFocus: _customerFormData.miniDispenserSaleFocusNode,
                  ),
                ),
              ],
            )
                : const SizedBox.shrink();
          },
        ),
        Text_Widget(
          text: 'Accessories',
          fontSize: 14,
          fontweight: FontWeight.w400,
          color: const Color(0xFF000000),
        ),
        Consumer2<CustomerCareWebMainProvider, SalesExecutiveProvider>(
          builder: (context, tabProvider, salesPro, child) {
            return tabProvider.selectedIndex == 1
                ? accessoryProductListWidget(salesPro.existingAccessoriesList, _customerFormData)
                : const SizedBox.shrink();
          },
        ),
        Text_Widget(
          text: 'Coupon',
          fontSize: 14,
          fontweight: FontWeight.w400,
          color: const Color(0xFF000000),
        ),
        Consumer2<CustomerCareWebMainProvider, SalesExecutiveProvider>(
          builder: (context, tabProvider, salesPro, child) {
            return tabProvider.selectedIndex == 1
                ? couponProductListWidget(tabProvider.couponSelections, _customerFormData)
                : const SizedBox.shrink();
          },
        ),
      ],
    );
  }
}
