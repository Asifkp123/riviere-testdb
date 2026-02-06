import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../controllers/admin_controllers.dart';
import '../../models/adminModels.dart';

class CustomerEditDetailScreen extends StatelessWidget {
  final CustomerReportModel customer;

  const CustomerEditDetailScreen({
    super.key,
    required this.customer,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Consumer<AdminProvider>(
          builder: (ctx, provider, _) {


            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// 🔹 TOP SECTION
                  Row(
                    children: [
                      const BackButton(),
                      Text_Widget(
                        text: customer.customerName,
                        fontSize: 18,
                        fontweight: wt500,
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  /// 🔹 READ-ONLY DETAILS
                  _customerInfoGrid(customer),

                  const SizedBox(height: 20),

                  /// 🔹 EDITABLE FIELDS
                  Row(
                    children: [
                      Expanded(
                        child: _editableField(
                          label: "Customer Name",
                          controller: provider.nameController,
                        ),

                      ),
                      SizedBox(width: 20,),

                      Expanded(
                        child: _editableField(
                          label: "Customer Price",
                          controller: provider.priceController,
                          keyboardType: TextInputType.number,
                        ),
                      ),
                      SizedBox(width: 20,),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text_Widget(
                              text: "Tax Category",
                              fontSize: 12,
                              fontweight:FontWeight.w600,
                              color: grey9B9B,
                            ),

                            const SizedBox(height: 8),

                            Row(
                              children: [
                                Row(
                                  children: [
                                    Radio<String>(
                                      value: "INCLUDING",
                                      groupValue: provider.taxCategory,
                                      activeColor: Colors.blue,
                                      onChanged: (value) {
                                        provider.taxCategory = value!;
                                        provider.notifyListeners();
                                      },
                                    ),
                                    const Text("Including"),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Radio<String>(
                                      value: "EXCLUDING",
                                      groupValue: provider.taxCategory,
                                      activeColor: Colors.blue,
                                      onChanged: (value) {
                                        provider.taxCategory = value!;
                                        provider.notifyListeners();
                                      },
                                    ),
                                    const Text("Excluding"),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text_Widget(
                                    text: "Customer Status",
                                    fontSize: 12,
                                    fontweight: FontWeight.w600,
                                    color: grey9B9B,
                                  ),
                                  const SizedBox(height: 8),

                                  Row(
                                    children: [
                                      /// ACTIVE
                                      Row(
                                        children: [
                                          Radio<String>(
                                            value: "ACTIVE",
                                            groupValue: provider.effectiveCustomerStatus,
                                            activeColor: Colors.blue,
                                            onChanged: (value) {
                                              provider.customerStatus = value;
                                              provider.notifyListeners();
                                            },
                                          ),
                                          const Text("Active"),
                                        ],
                                      ),

                                      const SizedBox(width: 20),

                                      /// INACTIVE
                                      Row(
                                        children: [
                                          Radio<String>(
                                            value: "INACTIVE",
                                            groupValue: provider.effectiveCustomerStatus,
                                            activeColor: Colors.blue,
                                            onChanged: (value) async {
                                              bool? confirm = await _confirmInactive(context);

                                              if (confirm == true) {
                                                provider.customerStatus = value;
                                                provider.notifyListeners();
                                              }
                                            },
                                          ),
                                          const Text("Inactive"),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),


                          ],
                        ),
                      ),


                    ],
                  ),

                  const SizedBox(height: 30),

                  /// 🔹 SAVE BUTTON
                  provider.isUpdatingCustomer
                      ? const Center(child: CircularProgressIndicator())
                      : PrimaryButton_Widget(
                    text: "Update Customer",
                    onPressed: () =>
                        _updateCustomer(context, provider),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
  Future<bool?> _confirmInactive(BuildContext context) {
    return showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: const Text("Confirm Action"),
          content: const Text(
            "Are you sure you want to inactive this customer?",
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text("No"),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text("Yes"),
            ),
          ],
        );
      },
    );
  }

  // ===================== READ ONLY GRID =====================

  Widget _customerInfoGrid(CustomerReportModel c) {
    final entries = c.toUiMap().entries.toList();
    const int columnCount = 3;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(columnCount, (col) {
        return Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (int i = col; i < entries.length; i += columnCount)
                _infoItem(
                  label: entries[i].key,
                  value: _formatValue(entries[i].value),
                ),
            ],
          ),
        );
      }),
    );
  }
  String _formatValue(dynamic value) {
    if (value == null) return "-";

    if (value is DateTime) {
      return DateFormat('dd/MM/yyyy').format(value);
    }

    return value.toString().isEmpty ? "-" : value.toString();
  }

  // ===================== EDIT FIELD =====================

  Widget _editableField({
    required String label,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text_Widget(
            text: label,
            fontSize: 12,
            fontweight: wt400,
            color: grey9B9B,
          ),
          const SizedBox(height: 6),
          SizedBox(
            height: 45,
            child: TextFormField(
              controller: controller,
              keyboardType: keyboardType,
              decoration: InputDecoration(
                contentPadding:
                const EdgeInsets.symmetric(horizontal: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ===================== UPDATE =====================

  Future<void> _updateCustomer(
      BuildContext context, AdminProvider provider) async {
    await provider.updateCustomerDetails(
      customerStatus: customer.customerStatus,
      buildingName: customer.buildingName,
      customerPhone: customer.customerPhone,
      location: customer.location,
      region: customer.region,
      customerId: customer.customerId, customerName: provider.nameController.text, customerPrice: double.tryParse( provider.priceController.text), taxCategory: provider.taxCategory??'-'
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Customer updated successfully"),
        backgroundColor: Colors.green,
      ),
    );

    provider.clearCustomerEdit();
    Navigator.pop(context);
  }
}



Widget _infoItem({
  required String label,
  required String value,
}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text_Widget(
          text: label,
          fontSize: 12,
          fontweight: wt400,
          color: grey9B9B,
        ),
        Text_Widget(
          text: value,
          fontSize: 14,
          fontweight: wt400,
          color: black1111,
        ),
      ],
    ),
  );
}
