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

                  const SizedBox(height: 30),

                  /// 🔹 EDITABLE FIELDS
                  _editableField(
                    label: "Customer Name",
                    controller: provider.nameController,
                  ),

                  _editableField(
                    label: "Customer Price",
                    controller: provider.priceController,
                    keyboardType: TextInputType.number,
                  ),

                  _editableField(
                    label: "VAT Amount",
                    controller: provider.vatAmountController,
                    keyboardType: TextInputType.number,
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

  // ===================== READ ONLY GRID =====================

  Widget _customerInfoGrid(CustomerReportModel c) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _infoItem(label: "Customer ID", value: c.customerId),
              _infoItem(label: "Phone", value: c.customerPhone),
              _infoItem(label: "Route", value: c.route),
              _infoItem(label: "Building", value: c.buildingName),
            ],
          ),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _infoItem(label: "Floor", value: c.floor),
              _infoItem(label: "Room No", value: c.roomNumber),
              _infoItem(label: "Service Day", value: c.serviceDay),
              _infoItem(label: "Region", value: c.region),
            ],
          ),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _infoItem(
                label: "Added Date",
                value: DateFormat('dd/MM/yyyy')
                    .format(c.addedDate ?? DateTime.now()),
              ),
              _infoItem(label: "Salesman", value: c.salesman),
              _infoItem(label: "Status", value: c.customerStatus),
            ],
          ),
        ),
      ],
    );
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
      customerId: customer.customerId, customerName: provider.nameController.text, customerPrice: double.tryParse( provider.priceController.text), vatEnabled: double.tryParse( provider.vatAmountController.text),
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
