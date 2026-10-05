import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/HeadCashierMainProvider.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/headCashierDashboardScreenController.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/head_cashier_controllers.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';

import '../../../model/CorporateRequestModelClass.dart';

class CorporateCustomerRequestsDetailScreen extends StatelessWidget {
  CustomerEnquiry? corporateCustomerRequest;
  CorporateCustomerRequestsDetailScreen({super.key,required this.corporateCustomerRequest});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        offset: const Offset(0, 4),
                        blurRadius: 4,
                        spreadRadius: -1,
                      ),
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        offset: const Offset(0, 16),
                        blurRadius: 16,
                        spreadRadius: -2,
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      _buildCustomerDetailsCard(context),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildCustomerDetailsCard(BuildContext context) {
    final provider = Provider.of<HeadCashierDashboardScreenProvider>(context);
    final value = Provider.of<HeadCashierMainProvider>(context,listen: false);
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Consumer<HeadCashierProvider>(
        builder: (context, controller, child) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTopSection(context),
              // sizedBoxHT10,
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.end,
              //   children: [
              //     Image.asset(
              //       'assets/finantialManager/phone.png',
              //       scale: 4,
              //     ),
              //     sizedBoxWT10,
              //     Image.asset(
              //       'assets/finantialManager/whatsapp.png',
              //       scale: 4,
              //     ),
              //   ],
              // ),
              _buildCustomerInfoGrid(controller.isExpanded),
              sizedBoxHT10,

              if (Provider.of<AdminProvider>(context).canEdit('corporate_customers'))
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    SecondaryButton_Widget(
                        text: 'Reject',
                        onPressed: () {
                          value.poController.clear();
                          provider.backToPreviousCorporateRequestScreen();
                        }),
                    sizedBoxWT10,
                    value.copUpdating
                        ? const CircularProgressIndicator()
                        : PrimaryButton_Widget(
                      text: 'Accept',
                      onPressed: () async {

                        try {
                          await value.acceptCorporateCustomerRequest(
                              corporateCustomerRequest!.customerId);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: const Text(
                                'Request accepted successfully!',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              backgroundColor: Colors.green[700],
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              duration: const Duration(seconds: 3),
                            ),
                          );
                          DateTime today = DateTime.now();
                          DateTime startOfDay = DateTime(today.year, today.month, today.day);
                          DateTime endOfDay = DateTime(today.year, today.month, today.day, 23, 59, 59);
                          value.fetchCorporateCustomersDateWiseRequests(startOfDay, endOfDay);
                          provider.backToPreviousCorporateRequestScreen();
                        } catch (e) {

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: const Text(
                                'Failed to accept request. Please try again.',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              backgroundColor: Colors.red[700],
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              duration: const Duration(seconds: 3),
                            ),
                          );
                        }
                      },
                    ),
                  ],
                ),
              // _buildViewLessButton(),
              // sizedBoxHT10,
              // _buildPaymentMethod(context),
              // sizedBoxHT10,
              // _buildCashReceivedButton(context),
            ],
          );
        },
      ),
    );
  }


  Widget _buildTopSection(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildCompanyInfo(context),
        // _buildContactActions(),
        // _buildPaymentHistoryButton(context),
      ],
    );
  }

  Widget _buildCompanyInfo(BuildContext context) {
    final provider = Provider.of<HeadCashierDashboardScreenProvider>(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: () {
            provider.backToPreviousCorporateRequestScreen();
          },
          child: const Icon(
            Icons.arrow_back_ios_new,
            size: 20,
            color: black1111,
          ),
        ),
        sizedBoxWT8,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text_Widget(
              text:corporateCustomerRequest!.customerName,
              fontSize: 18,
              fontweight: wt500,
              color: black1111,
            ),
            // _buildCustomerTypeChip(),
          ],
        ),
      ],
    );
  }

  Widget _buildCustomerTypeChip() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 1),
      decoration: BoxDecoration(
        color: blueF3FF,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text_Widget(
        text: 'Corporate Customer',
        fontSize: 12,
        fontweight: wt600,
        color: blue3F9D,
      ),
    );
  }

  Widget _buildContactActions() {
    return Row(
      children: [
        _buildIconButton('assets/whatsAppButton.png', scale: 2.8),
        sizedBoxWT20,
        _buildIconButton('assets/icons/phoneButton.png', scale: 4.5),
      ],
    );
  }

  Widget _buildIconButton(String assetPath, {double scale = 1.0}) {
    return GestureDetector(
      onTap: () {},
      child: Image.asset(
        assetPath,
        scale: scale,
      ),
    );
  }

  Widget _buildPaymentHistoryButton(BuildContext context) {
    final provider = Provider.of<HeadCashierDashboardScreenProvider>(context);
    return InkWell(
      onTap: () {
        // provider.showPaymentHistory();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: blue8ED0,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Text_Widget(
          text: 'Payment History',
          fontSize: 14,
          fontweight: wt400,
          color: whiteFFFF,
        ),
      ),
    );
  }

  Widget _buildCustomerInfoGrid(bool isExpanded) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _buildInfoColumn1(isExpanded)),
        sizedBoxWT20,
        Expanded(child: _buildInfoColumn2(isExpanded)),
        sizedBoxWT20,
        Expanded(child: _buildInfoColumn3(isExpanded)),
      ],
    );
  }

  Widget _buildInfoColumn1(bool isExpanded) {
    return _buildInfoColumnContent([
      // _buildInfoItem(
      //   label: 'Customer Status',
      //   value: 'Active',
      //   valueColor: greenCB00,
      //   valueWeight: wt700,
      // ),
      _buildInfoItem(
        label: 'Phone Number 1',
        value: corporateCustomerRequest!.customerPhoneNumbers[0],
      ),
      _buildInfoItem(
        label: 'Phone Number 4',
        value: corporateCustomerRequest!.customerPhoneNumbers.length > 3
            ? corporateCustomerRequest!.customerPhoneNumbers[3]
            : 'N/A',
      ),
    ], [
      _buildInfoItem(
        label: 'Authority Name',
        value: corporateCustomerRequest!.authorityName,
      ),
      _buildInfoItem(
        label: 'Customer ID',
        value:corporateCustomerRequest!.customerId,
      ),
      _buildInfoItem(
        label: 'Email',
        value: corporateCustomerRequest!.emailId,
      ),
      _buildInfoItem(
        label: 'Street Name',
        value: corporateCustomerRequest!.streetName,
      ),
      _buildInfoItem(
        label: 'Sales Executive',
        value: corporateCustomerRequest!.addedByName,
      ),
      _buildInfoItem(
        label: 'Building Number',
        value:  corporateCustomerRequest!.buildingNumber,
      ),
      _buildInfoItem(
        label: 'Previous Supplier',
        value:corporateCustomerRequest!.currentSupplier,
      ),
      _buildInfoItem(
        label: 'Current Price',
        value:
        corporateCustomerRequest!.currentPrize.toString(),
      ),
      _buildInfoItem(
        label: 'Remarks',
        value:
        corporateCustomerRequest!.remarks,
      ),
      if(corporateCustomerRequest!.customerCategory=="Corporate Customer")
        _buildInfoItem(
          label: 'Payment Mode',
          value: corporateCustomerRequest!.paymentMode.toString(),
        ),
    ]);
  }

  Widget _buildInfoColumn2(bool isExpanded) {
    return _buildInfoColumnContent([
      // _buildInfoItem(
      //   label: 'Weekly Average Consumption',
      //   value: '14',
      //   valueColor: blue8ED0,
      //   valueWeight: wt700,
      // ),
      _buildInfoItem(
        label: 'Phone Number 2',
        value:corporateCustomerRequest!.customerPhoneNumbers.length > 1
            ? corporateCustomerRequest!.customerPhoneNumbers[1]
            : 'N/A',
      ),
      _buildInfoItem(
        label: 'WhatsApp Number',
        value: corporateCustomerRequest!.whatsappNumber,
      ),
    ], [
      _buildInfoItem(
        label: 'Designation',
        value:  corporateCustomerRequest!.designation,
      ),
      _buildInfoItem(
        label: 'Service Day',
        value: corporateCustomerRequest!.deliveryDay.join(', '),
      ),
      _buildInfoItem(
        label: 'Emirates',
        value:  corporateCustomerRequest!.region,
      ),
      _buildInfoItem(
        label: 'Main Road',
        value: corporateCustomerRequest!.mainRoad,
      ),
      _buildInfoItem(
        label: 'Salesman',
        value: corporateCustomerRequest!.addedByName,
      ),
      _buildInfoItem(
        label: 'Floor',
        value:  corporateCustomerRequest!.floor,
      ),
      _buildInfoItem(
        label: 'Previous Weekly Consumption',
        value: corporateCustomerRequest!.currentWeeklyConsumption.toString(),
      ),
      if(corporateCustomerRequest!.customerCategory=="Corporate Customer")
      _buildInfoItem(
        label: 'Credit Limit',
        value: corporateCustomerRequest!.creditLimit.toString(),
      ),
      if(corporateCustomerRequest!.customerCategory=="Corporate Customer")
        _buildInfoItem(
          label: 'Payment Mode',
          value: corporateCustomerRequest!.paymentMode.toString(),
        ),

      if(corporateCustomerRequest!.customerCategory=="Corporate Customer")
        Consumer<HeadCashierMainProvider>(
          builder: (context45,v,child) {
            return _buildFormField(
              label: 'P.O Number',
              controller: v.poController,
            );
          }
        ),

    ]);
  }

  Widget _buildFormField({
    required String label,
    required TextEditingController controller,
    Color? labelColor,
    Color? textColor,
    FontWeight? labelWeight,
    double? fontSize,
    String? hintText,
    bool readOnly = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text_Widget(
            text: label,
            fontSize: 12,
            fontweight: labelWeight ?? wt400,
            color: labelColor ?? grey9B9B,
          ),
          const SizedBox(height: 4),
          SizedBox(width: 200,
            height: 45,
            child: TextFormField(
              controller: controller,
              readOnly: readOnly,
              keyboardType: keyboardType,
              style: GoogleFonts.poppins(
                fontSize: fontSize ?? 14,
                color: textColor ?? Colors.black,
                fontWeight: FontWeight.w400,
              ),
              enabled: true,
              inputFormatters: [
                LengthLimitingTextInputFormatter(30)
              ],
              decoration: InputDecoration(
                
                hintText: hintText,
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 12,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Colors.grey),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Colors.grey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Colors.grey),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoColumn3(bool isExpanded) {
    return _buildInfoColumnContent([
      // _buildInfoItem(
      //   label: 'Customer Price',
      //   value: '4 AED',
      //   valueColor: blue3F9D,
      //   valueWeight: wt700,
      // ),
      _buildInfoItem(
        label: 'Phone Number 3',
        value: corporateCustomerRequest!.customerPhoneNumbers.length > 2
            ? corporateCustomerRequest!.customerPhoneNumbers[2]
            : 'N/A',
      ),
      _buildInfoItem(
        label: 'Joined Date',
        value: DateFormat('dd/MM/yyyy').format(corporateCustomerRequest!.addedByDate),
      ),
    ], [
      _buildInfoItem(
        label: 'Mobile Number',
        value: '+971${corporateCustomerRequest!.customerPhone}',
      ),
      _buildInfoItem(
        label: 'Next Service Date',
        value: '10-12-2024',
      ),
      _buildInfoItem(
        label: 'Location',
        value: "${double.parse(corporateCustomerRequest!.latitude .toString())},${double.parse(corporateCustomerRequest!.longitude .toString())}",
        valueColor: blue8ED0,
      ),
      _buildInfoItem(
        label: 'Landmark',
        value: corporateCustomerRequest!.landMark,
      ),
      _buildInfoItem(
        label: 'Building Name',
        value: corporateCustomerRequest!.buildingName,
      ),
      _buildInfoItem(
        label: 'Room Number',
        value:corporateCustomerRequest!.roomNumber,
      ),
      _buildInfoItem(
        label: 'Route',
        value: corporateCustomerRequest!.routeNumber,
      ), _buildInfoItem(
        label: 'Required Bottles',
        value: corporateCustomerRequest!.requiredBottles.toString(),
      ),
      if(corporateCustomerRequest!.customerCategory=="Corporate Customer")
        _buildInfoItem(
          label: 'Payment Term',
          value: corporateCustomerRequest!.paymentTerm,
        ),
    ]);
  }

  Widget _buildInfoColumnContent(
      List<Widget> baseItems, List<Widget> expandedItems) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ...baseItems,
        if (expandedItems.isNotEmpty) ...[
          sizedBoxHT10,
          ...expandedItems,
        ],
      ],
    );
  }

  Widget _buildViewLessButton() {
    return Consumer<HeadCashierProvider>(
      builder: (context, controller, child) {
        return GestureDetector(
          onTap: controller.toggleExpansion,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 7),
            decoration: BoxDecoration(
              color: whiteF4F4,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  controller.isExpanded
                      ? 'assets/icons/compactModeIcon.png'
                      : 'assets/icons/ExpandModeIcon.png',
                  color: controller.isExpanded ? blue3F9D : null,
                  scale: 3.5,
                ),
                sizedBoxWT5,
                Text_Widget(
                  text: controller.isExpanded ? 'View Less' : 'View More',
                  fontSize: 16,
                  fontweight: wt400,
                  color: blue3F9D,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildInfoItem({
    required String label,
    required String value,
    Color? labelColor,
    Color? valueColor,
    FontWeight? labelWeight,
    FontWeight? valueWeight,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text_Widget(
            text: label,
            fontSize: 12,
            fontweight: labelWeight ?? wt400,
            color: labelColor ?? grey9B9B,
          ),
          Text_Widget(
            text: value,
            fontSize: 14,
            fontweight: valueWeight ?? wt400,
            color: valueColor ?? black1111,
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentMethod(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _buildReceivedAmountCard(),
        ),
        sizedBoxWT10,
        Expanded(
          child: _buildPaymentMethodSection(context),
        ),
      ],
    );
  }

  Widget _buildReceivedAmountCard() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 30),
      decoration: BoxDecoration(
        color: blueF3FF,
        borderRadius: BorderRadius.circular(9),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A000000),
            offset: Offset(0, 4),
            blurRadius: 4,
            spreadRadius: -1,
          ),
          BoxShadow(
            color: Color(0x33000000),
            offset: Offset(0, 8),
            blurRadius: 16,
            spreadRadius: -2,
          ),
        ],
      ),
      child: Column(
        children: [
          Text_Widget(
            text: '1500.00 AED',
            fontSize: 24,
            fontweight: wt500,
            color: black1111,
          ),
          Text_Widget(
            text: 'Received Amount',
            fontSize: 14,
            fontweight: wt500,
            color: grey9B9B,
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentMethodSection(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text_Widget(
          text: 'Payment Method',
          fontSize: 14,
          fontweight: wt400,
          color: grey5454,
        ),
        sizedBoxHT10,
        _buildPaymentMethodOptions(context),
        _buildCheckNumberTextField(),
      ],
    );
  }

  Widget _buildPaymentMethodOptions(BuildContext context) {
    return Row(
      children: [
        _buildPaymentMethodChip('Check', context, 0),
        sizedBoxWT10,
        _buildPaymentMethodChip('Bank Transfer', context, 1),
      ],
    );
  }

  Widget _buildPaymentMethodChip(
      String label, BuildContext context, int index) {
    final selectionProvider = Provider.of<HeadCashierProvider>(context);
    final bool isSelected = selectionProvider.isSelected(index);
    return Container(
      padding: const EdgeInsets.only(top: 3, bottom: 3, left: 4, right: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: grey9B9B),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              selectionProvider.updateSelectedIndex(index);
            },
            child: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? red3B30 : Colors.transparent,
                border: Border.all(
                  color: isSelected ? Colors.transparent : grey9B9B,
                ),
              ),
              child: isSelected
                  ? const Icon(
                      Icons.check,
                      size: 14,
                      color: whiteFFFF,
                    )
                  : null,
            ),
          ),
          sizedBoxWT5,
          Text_Widget(
            text: label,
            fontSize: 12,
            fontweight: wt400,
            color: grey5454,
          ),
        ],
      ),
    );
  }

  Widget _buildCheckNumberTextField() {
    return TextField(
      decoration: InputDecoration(
        hintText: 'Enter a Check Number Here',
        hintStyle: TextStyle(
          fontSize: 14,
          fontWeight: wt400,
          color: grey5454,
        ),
        border: const UnderlineInputBorder(),
      ),
    );
  }
}
