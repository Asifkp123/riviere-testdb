import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/models/customerDetailsModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';


import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Branch Manager (web)/views/sales/customers/customersScreen_BM.dart';

class UpdateFOCAndPriceScreen extends StatefulWidget {
  final CustomerDetailsModel customerData;
  final String addedById;
  final String addedByName;
  final String addedByPhone;

  const UpdateFOCAndPriceScreen({
    super.key,
    required this.customerData,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
  });

  @override
  State<UpdateFOCAndPriceScreen> createState() => _UpdateFOCAndPriceScreenState();
}

class _UpdateFOCAndPriceScreenState extends State<UpdateFOCAndPriceScreen> {
  @override
  void initState() {
    super.initState();
    final exe = Provider.of<SalesExecutiveProvider>(context, listen: false);
    exe.enquiryCustomerFOCBottleCt.text =
        widget.customerData.approvedFocBottles.toString();
    exe.enquiryCustomerMarketingFOCBottleCt.text =
        (widget.customerData.approvedMarketingFocBottles ?? 0).toString();
    exe.enquiryCustomerPriceUpdateRequestCt.text =
        widget.customerData.customerPrice.toString();
  }

  @override
  Widget build(BuildContext context) {
    final exe = Provider.of<SalesExecutiveProvider>(context);
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF1F1,
      appBar: AppBar(
        title: Text_Widget(
          text: 'Update FOC & Price',
          fontSize: 18,
          fontweight: wt600,
        ),
        backgroundColor: whiteFFFF,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: black1111),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSection(
              title: "Customer Details",
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text_Widget(
                    text: widget.customerData.customerName,
                    fontSize: 16,
                    fontweight: wt600,
                    color: blue3F9D,
                  ),
                  sizedBoxHT5,
                  Text_Widget(
                    text: "ID: ${widget.customerData.customerId}",
                    fontSize: 12,
                    color: grey9B9B,
                  ),
                ],
              ),
            ),
            sizedBoxHT20,
            _buildSection(
              title: "FOC Details",
              child: Column(
                children: [
                  _buildInputField(
                    label: "FOC Quantity",
                    controller: exe.enquiryCustomerFOCBottleCt,
                    keyboardType: TextInputType.number,
                    hint: "Enter FOC Quantity",
                  ),
                  sizedBoxHT15,
                  _buildInputField(
                    label: "Marketing FOC Quantity",
                    controller: exe.enquiryCustomerMarketingFOCBottleCt,
                    keyboardType: TextInputType.number,
                    hint: "Enter M-FOC Quantity",
                  ),
                ],
              ),
            ),
            sizedBoxHT20,
            _buildSection(
              title: "Pricing Details",
              child: _buildInputField(
                label: "Customer Price (AED)",
                controller: exe.enquiryCustomerPriceUpdateRequestCt,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                hint: "Enter Customer Price",
              ),
            ),
            sizedBoxHT40,
            exe.isSavingFOC
                ? const Center(child: CircularProgressIndicator(color: blue3F9D))
                : PrimaryButton_Widget(
                    onPressed: () async {
                      await exe.saveFocBottleDetails(
                        context: context,
                        userId: widget.addedById,
                        userName: widget.addedByName,
                        userPhone: widget.addedByPhone,
                        customerId: widget.customerData.customerId,
                        enquiryId: widget.customerData.enquiryId,
                        initialFoc: widget.customerData.approvedFocBottles,
                        initialMfoc: widget.customerData.approvedMarketingFocBottles ?? 0,
                        initialPrice: widget.customerData.customerPrice,
                      );

                      // Explicit fetch calls for the UI to reflect changes (synced with provider)
                      await exe.getCustomerDetailsFromCustomers(widget.customerData.customerId);
                      exe.fetchFocRequestStatus(widget.customerData.customerId);
                      exe.fetchMarketingFocRequestStatus(widget.customerData.customerId);
                      exe.fetchPriceApprovalStatus(widget.customerData.customerId, widget.customerData.enquiryId);

                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Details updated successfully'),
                            backgroundColor: Colors.green,
                          ),
                        );
                      }
                    },
                    text: "Save Changes",
                    width: width,
                  ),
            sizedBoxHT30,
            Consumer<SalesExecutiveProvider>(
              builder: (context, salesExePro, child) {
                // Show "Recent Requests" heading only if there's at least one request across any category
                if (salesExePro.focRequestsList.isEmpty &&
                    salesExePro.marketingFocRequestsList.isEmpty &&
                    salesExePro.priceApprovalRequestsList.isEmpty) {
                  return const SizedBox();
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text_Widget(
                      text: "Recent Requests",
                      fontSize: font16,
                      fontweight: wt600,
                    ),
                    sizedBoxHT15,
                    // List FOC Requests
                    ...salesExePro.focRequestsList.map((data) => _buildRequestCard(
                          title: "FOC Request",
                          value: "${data['NUMBER_OF_BOTTLES']} Bottles",
                          status: data['STATUS'] ?? 'PENDING',
                          date: data['ADDED_DATE'],
                        )),

                    // List Marketing FOC Requests
                    ...salesExePro.marketingFocRequestsList.map((data) => _buildRequestCard(
                          title: "Marketing FOC",
                          value: "${data['NUMBER_OF_BOTTLES']} Bottles",
                          status: data['STATUS'] ?? 'PENDING',
                          date: data['ADDED_DATE'],
                        )),

                    // List Price Approval Requests
                    ...salesExePro.priceApprovalRequestsList.map((data) => _buildRequestCard(
                          title: "Price Approval",
                          value: "${data['DISCOUNT_PRICE']} AED",
                          status: data['APPROVAL_STATUS'] ?? 'PENDING',
                          date: data['ADDED_DATE'],
                        )),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRequestCard({
    required String title,
    required String value,
    required String status,
    dynamic date,
  }) {
    Color? statusColor;
    switch (status.toUpperCase()) {
      case 'APPROVED':
        statusColor = greenCB00;
        break;
      case 'REJECTED':
        statusColor = red30000;
        break;
      default:
        statusColor = yellowD300;
    }

    String formattedDate = "N/A";
    if (date != null) {
      if (date is Timestamp) {
        formattedDate = DateFormat('dd MMM yyyy, hh:mm a').format(date.toDate());
      } else if (date is DateTime) {
        formattedDate = DateFormat('dd MMM yyyy, hh:mm a').format(date);
      }
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: greyEBEB, width: 0.5),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: statusColor!.withOpacity(0.1),
            radius: 20,
            child: Icon(Icons.history, color: statusColor, size: 20),
          ),
          sizedBoxWT15,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text_Widget(text: title, fontweight: wt600, fontSize: font14),
                    Text_Widget(
                      text: status.toUpperCase(),
                      fontSize: font10,
                      fontweight: wt700,
                      color: statusColor,
                    ),
                  ],
                ),
                sizedBoxHT5,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text_Widget(text: value, fontSize: font13, color: blue3F9D, fontweight: wt500),
                    Text_Widget(text: formattedDate, fontSize: font11, color: grey9B9B),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection({required String title, required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text_Widget(
            text: title,
            fontSize: 14,
            fontweight: wt600,
            color: grey9B9B,
          ),
          const Divider(height: 24),
          child,
        ],
      ),
    );
  }

  Widget _buildInputField({
    required String label,
    required TextEditingController controller,
    required TextInputType keyboardType,
    required String hint,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text_Widget(text: label, fontSize: 13, fontweight: wt500),
        sizedBoxHT10,
        Container(
          decoration: BoxDecoration(
            color: greyF4F5,
            borderRadius: BorderRadius.circular(12),
          ),
          child: TextField(
            controller: controller,
            keyboardType: keyboardType,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(color: grey9B9B, fontSize: 14),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
          ),
        ),
      ],
    );
  }
}
