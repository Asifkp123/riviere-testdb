import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/dashboardScreenController.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/financeManagerMainProvider.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/finance_manager_controllers.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/Corporate%20Customers/views/payment_history.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Head Cashier/model/CorpurateCustomerListModel.dart';

class CorporateCustomer2DetailScreenFinanace extends StatelessWidget {
  CorporateCustomerModel customer;
  String staffId;
  String staffJobRole;
  CorporateCustomer2DetailScreenFinanace({super.key,required this.customer,required this.staffId,required this.staffJobRole});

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
                      _buildCustomerDetailsCard(context,customer),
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

  Widget _buildCustomerDetailsCard(BuildContext context,CorporateCustomerModel customer) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Consumer<FinanceManagerProvider>(
        builder: (context, controller, child) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTopSection(context,customer),
              sizedBoxHT10,
              _buildCustomerInfoGrid(controller.isExpanded,customer),
              sizedBoxHT10,
              _buildViewLessButton(),
              sizedBoxHT10,
              _buildPaymentMethod(context,customer),
            ],
          );
        },
      ),
    );
  }
    Widget _buildCashReceivedButton(BuildContext context, CorporateCustomerModel customer) {
    final provider = Provider.of<DashboardScreenProvider>(context);
    return Consumer<FinanaceManagerMainProvider>(
        builder: (context11, value2, child) {
        return Consumer<FinanceManagerProvider>(
          builder: (context1, value1, child) {
            bool isLoading = false;
            final amount = value2.grandTotalForCorporateCustomer ?? 0.0;
            if (amount <= 0) {
              return SizedBox.shrink();
            }
            return StatefulBuilder(
              builder: (context2, setState) {
                return PrimaryButton_Widget(
                  text: isLoading ? '' : 'Cash Received',
                  onPressed: () async {
                    if (value1.isSelected(0) && value1.checkNumberController.text.isEmpty) {
                      ScaffoldMessenger.of(context1).showSnackBar(
                        SnackBar(
                          content: Text('Please enter a check number'),
                          backgroundColor: Colors.red,
                          duration: Duration(seconds: 2),
                        ),
                      );
                      return;
                    }

                    setState(() {
                      isLoading = true;
                    });

                    try {
                      await value1.updatePaymentFunction(
                        customer.customerId,
                        context,
                          value2.grandTotalForCorporateCustomer.abs(),
                        staffId,staffJobRole,customer.customerName,customer.customerPhone,customer.region,customer.regionId,customer.routeNumber
                      );
                      await  value2.fetchCorporateCustomer();
                      provider.backToPreviousScreen();
                      ScaffoldMessenger.of(context1).showSnackBar(
                        SnackBar(
                          content: Text('Payment updated successfully for customer: ${customer.customerName}'),
                          backgroundColor: Colors.green,
                          duration: Duration(seconds: 2),
                        ),
                      );
                    } catch (e) {
                      ScaffoldMessenger.of(context1).showSnackBar(
                        SnackBar(
                          content: Text('Error updating payment: $e'),
                          backgroundColor: Colors.red,
                          duration: Duration(seconds: 2),
                        ),
                      );
                    } finally {
                      setState(() {
                        isLoading = false;
                      });
                    }
                  },
                  width: MediaQuery.of(context).size.width,
                  child: isLoading
                      ? CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  )
                      : null, // Show CircularProgressIndicator when loading
                );
              },
            );
          },
        );
      }
    );
  }

  Widget _buildTopSection(BuildContext context,customer) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildCompanyInfo(context,customer),
        _buildContactActions(),
        _buildPaymentHistoryButton(context,customer),
      ],
    );
  }

  Widget _buildCompanyInfo(BuildContext context,CorporateCustomerModel customer) {
    final provider = Provider.of<DashboardScreenProvider>(context);
    final value = Provider.of<FinanaceManagerMainProvider>(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: () {
            provider.backToPreviousScreen();
            value.clearFiltersForPaymentStatus();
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
              text: customer.customerName,
              fontSize: 18,
              fontweight: wt500,
              color: black1111,
            ),
            _buildCustomerTypeChip(),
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

  Widget _buildPaymentHistoryButton(BuildContext context,CorporateCustomerModel customer) {
    final provider = Provider.of<DashboardScreenProvider>(context);
    final value = Provider.of<FinanaceManagerMainProvider>(context);
    return InkWell(
      onTap: ()async {
        await value.fetchPaymentHistory(customer.customerId);
        provider.showPaymentHistory(customer);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: blue8ED0,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Text_Widget(
          text: 'Payment Historys',
          fontSize: 14,
          fontweight: wt400,
          color: whiteFFFF,
        ),
      ),
    );
  }

  Widget _buildCustomerInfoGrid(bool isExpanded,CorporateCustomerModel customer) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _buildInfoColumn1(isExpanded,customer)),
        sizedBoxWT20,
        Expanded(child: _buildInfoColumn2(isExpanded,customer)),
        sizedBoxWT20,
        Expanded(child: _buildInfoColumn3(isExpanded,customer)),
      ],
    );
  }

  Widget _buildInfoColumn1(bool isExpanded,CorporateCustomerModel customer) {
    return _buildInfoColumnContent(
      [
        _buildInfoItem(
          label: 'Customer Status',
          value: customer.customerStatus,
          valueColor: greenCB00,
          valueWeight: wt700,
        ),
        _buildInfoItem(
          label: 'Phone Number 1',
          value: customer.customerPhone,
        ),
        _buildInfoItem(
          label: 'Phone Number 4',
          value: customer.customerPhone,
        ),
      ],
      isExpanded
          ? [
        _buildInfoItem(
          label: 'Authority Name',
          value:customer.authorityName,
        ),
        _buildInfoItem(
          label: 'Customer ID',
          value: customer.id,
        ),
        _buildInfoItem(
          label: 'Email',
          value: customer.emailId,
        ),
        _buildInfoItem(
          label: 'Street Name',
          value: customer.streetName,
        ),
        _buildInfoItem(
          label: 'Sales Executive',
          value: customer.staffName,
        ),
        _buildInfoItem(
          label: 'Building Number',
          value: customer.buildingNumber,
        ),
        _buildInfoItem(
          label: 'Previous Supplier',
          value: "Dubai Water company"
        ),
      ]
          : [],
    );
  }

  Widget _buildInfoColumn2(bool isExpanded,CorporateCustomerModel customer) {
    return _buildInfoColumnContent(
      [
        _buildInfoItem(
          label: 'Weekly Average Consumption',
          value: customer.currentWeeklyConsumption.toString(),
          valueColor: blue8ED0,
          valueWeight: wt700,
        ),
        _buildInfoItem(
          label: 'Phone Number 2',
          value: customer.customerPhone,
        ),
        _buildInfoItem(
          label: 'WhatsApp Number',
          value: customer.customerPhone,
        ),
      ],
      isExpanded
          ? [
        _buildInfoItem(
          label: 'Designation',
          value: customer.designation,
        ),
        _buildInfoItem(
          label: 'Service Day',
          value: customer.deliveryDay,
        ),
        _buildInfoItem(
          label: 'Emirates',
          value: customer.region,
        ),
        _buildInfoItem(
          label: 'Main Road',
          value: customer.mainRoad,
        ),
        _buildInfoItem(
          label: 'Salesman',
          value: customer.staffName,
        ),
        _buildInfoItem(
          label: 'Floor',
          value: '12',
        ),
        _buildInfoItem(
          label: 'Previous Weekly Consumption',
          value: '5',
        ),
      ]
          : [],
    );
  }

  Widget _buildInfoColumn3(bool isExpanded,CorporateCustomerModel customer) {
    return _buildInfoColumnContent(
      [
        _buildInfoItem(
          label: 'Customer Price',
          value: customer.customerPrice.toString(),
          valueColor: blue3F9D,
          valueWeight: wt700,
        ),
        _buildInfoItem(
          label: 'Phone Number 3',
          value: customer.customerPhone,
        ),
        _buildInfoItem(
          label: 'Joined Date',
          value: customer.addedTime.toString(),
        ),
      ],
      isExpanded
          ? [
        _buildInfoItem(
          label: 'Mobile Number',
          value: customer.customerPhone,
        ),
        _buildInfoItem(
          label: 'Next Service Date',
          value: customer.followUpDate.toString(),
        ),
        _buildInfoItem(
          label: 'Location',
          value: customer.location,
          valueColor: blue8ED0,
        ),
        _buildInfoItem(
          label: 'Landmark',
          value: customer.landMark,
        ),
        _buildInfoItem(
          label: 'Building Name',
          value: customer.buildingName,
        ),
        _buildInfoItem(
          label: 'Room Number',
          value: customer.roomNumber,
        ),
        _buildInfoItem(
          label: 'Route',
          value: customer.routeNumber,
        ),
      ]
          : [],
    );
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
    return Consumer<FinanceManagerProvider>(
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

  Widget _buildPaymentMethod(BuildContext context, CorporateCustomerModel customer) {
    return Row(
      children: [
        Expanded(
          child: _buildReceivedAmountCard(customer,context),
        ),
        sizedBoxWT10,
        Expanded(
          child: _buildPaymentMethodSection(context),
        ),

      ],
    );
  }

  Widget _buildReceivedAmountCard( CorporateCustomerModel customer,BuildContext context) {
    final value2 = Provider.of<FinanaceManagerMainProvider>(context);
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
            text: 'AED ${value2.grandTotalForCorporateCustomer.abs().toString()}',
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
        sizedBoxHT10,
        Row(
          children: [
            Consumer<FinanceManagerProvider>(
              builder: (context, provider, child) {
                if (provider.isSelected(0)) {
                  return Expanded(
                    child: TextField(
                      controller: provider.checkNumberController,
                      decoration: InputDecoration(
                        hintText: 'Enter a Check Number Here',
                        hintStyle: TextStyle(
                          fontSize: 14,
                          fontWeight: wt400,
                          color: grey5454,
                        ),
                        border: const UnderlineInputBorder(),
                      ),
                    ),
                  );
                }
                return const SizedBox.shrink();
              },
            ),

              Expanded(child: _buildCashReceivedButton(context,customer)),
          ],
        ),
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
    final selectionProvider = Provider.of<FinanceManagerProvider>(context);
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
}
class CorporateCustomer2DetailScreenGM extends StatelessWidget {
  CorporateCustomerModel customer;
  String staffId;
  String staffJobRole;
  CorporateCustomer2DetailScreenGM({super.key,required this.customer,required this.staffId,required this.staffJobRole});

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
                      _buildCustomerDetailsCard(context,customer),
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

  Widget _buildCustomerDetailsCard(BuildContext context,CorporateCustomerModel customer) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Consumer<FinanceManagerProvider>(
        builder: (context, controller, child) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTopSection(context,customer),
              sizedBoxHT10,
              _buildCustomerInfoGrid(controller.isExpanded,customer),
              sizedBoxHT10,
              _buildViewLessButton(),
              sizedBoxHT10,
              _buildPaymentMethod(context,customer),
            ],
          );
        },
      ),
    );
  }
    Widget _buildCashReceivedButton(BuildContext context, CorporateCustomerModel customer) {
    final provider = Provider.of<DashboardScreenProvider>(context);
    return Consumer<FinanaceManagerMainProvider>(
        builder: (context11, value2, child) {
        return Consumer<FinanceManagerProvider>(
          builder: (context1, value1, child) {
            bool isLoading = false;
            final amount = value2.grandTotalForCorporateCustomer ?? 0.0;
            if (amount <= 0) {
              return SizedBox.shrink();
            }
            return StatefulBuilder(
              builder: (context2, setState) {
                return PrimaryButton_Widget(
                  text: isLoading ? '' : 'Cash Received',
                  onPressed: () async {
                    if (value1.isSelected(0) && value1.checkNumberController.text.isEmpty) {
                      ScaffoldMessenger.of(context1).showSnackBar(
                        SnackBar(
                          content: Text('Please enter a check number'),
                          backgroundColor: Colors.red,
                          duration: Duration(seconds: 2),
                        ),
                      );
                      return;
                    }

                    setState(() {
                      isLoading = true;
                    });

                    try {
                      await value1.updatePaymentFunction(
                        customer.customerId,
                        context,
                          value2.grandTotalForCorporateCustomer.abs(),
                        staffId,staffJobRole,customer.customerName,customer.customerPhone,customer.region,customer.regionId,customer.routeNumber
                      );
                      await  value2.fetchCorporateCustomer();
                      provider.backToPreviousScreen();
                      ScaffoldMessenger.of(context1).showSnackBar(
                        SnackBar(
                          content: Text('Payment updated successfully for customer: ${customer.customerName}'),
                          backgroundColor: Colors.green,
                          duration: Duration(seconds: 2),
                        ),
                      );
                    } catch (e) {
                      ScaffoldMessenger.of(context1).showSnackBar(
                        SnackBar(
                          content: Text('Error updating payment: $e'),
                          backgroundColor: Colors.red,
                          duration: Duration(seconds: 2),
                        ),
                      );
                    } finally {
                      setState(() {
                        isLoading = false;
                      });
                    }
                  },
                  width: MediaQuery.of(context).size.width,
                  child: isLoading
                      ? CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  )
                      : null, // Show CircularProgressIndicator when loading
                );
              },
            );
          },
        );
      }
    );
  }

  Widget _buildTopSection(BuildContext context,customer) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildCompanyInfo(context,customer),
        _buildContactActions(),
        _buildPaymentHistoryButton(context,customer),
      ],
    );
  }

  Widget _buildCompanyInfo(BuildContext context,CorporateCustomerModel customer) {
    final provider = Provider.of<DashboardScreenProvider>(context);
    final value = Provider.of<FinanaceManagerMainProvider>(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: () {
            back(context);
            value.clearFiltersForPaymentStatus();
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
              text: customer.customerName,
              fontSize: 18,
              fontweight: wt500,
              color: black1111,
            ),
            _buildCustomerTypeChip(),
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

  Widget _buildPaymentHistoryButton(BuildContext context,CorporateCustomerModel customer) {
    final provider = Provider.of<DashboardScreenProvider>(context);
    final value = Provider.of<FinanaceManagerMainProvider>(context);
    return InkWell(
      onTap: ()async {
        await value.fetchPaymentHistory(customer.customerId);
        // provider.showPaymentHistory(customer);
        callNext(PaymentHistory(customer:customer,), context);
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

  Widget _buildCustomerInfoGrid(bool isExpanded,CorporateCustomerModel customer) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _buildInfoColumn1(isExpanded,customer)),
        sizedBoxWT20,
        Expanded(child: _buildInfoColumn2(isExpanded,customer)),
        sizedBoxWT20,
        Expanded(child: _buildInfoColumn3(isExpanded,customer)),
      ],
    );
  }

  Widget _buildInfoColumn1(bool isExpanded,CorporateCustomerModel customer) {
    return _buildInfoColumnContent(
      [
        _buildInfoItem(
          label: 'Customer Status',
          value: customer.customerStatus,
          valueColor: greenCB00,
          valueWeight: wt700,
        ),
        _buildInfoItem(
          label: 'Phone Number 1',
          value: customer.customerPhone,
        ),
        _buildInfoItem(
          label: 'Phone Number 4',
          value: customer.customerPhone,
        ),
      ],
      isExpanded
          ? [
        _buildInfoItem(
          label: 'Authority Name',
          value:customer.authorityName,
        ),
        _buildInfoItem(
          label: 'Customer ID',
          value: customer.id,
        ),
        _buildInfoItem(
          label: 'Email',
          value: customer.emailId,
        ),
        _buildInfoItem(
          label: 'Street Name',
          value: customer.streetName,
        ),
        _buildInfoItem(
          label: 'Sales Executive',
          value: customer.staffName,
        ),
        _buildInfoItem(
          label: 'Building Number',
          value: customer.buildingNumber,
        ),
        _buildInfoItem(
          label: 'Previous Supplier',
          value: "Dubai Water company"
        ),
      ]
          : [],
    );
  }

  Widget _buildInfoColumn2(bool isExpanded,CorporateCustomerModel customer) {
    return _buildInfoColumnContent(
      [
        _buildInfoItem(
          label: 'Weekly Average Consumption',
          value: customer.currentWeeklyConsumption.toString(),
          valueColor: blue8ED0,
          valueWeight: wt700,
        ),
        _buildInfoItem(
          label: 'Phone Number 2',
          value: customer.customerPhone,
        ),
        _buildInfoItem(
          label: 'WhatsApp Number',
          value: customer.customerPhone,
        ),
      ],
      isExpanded
          ? [
        _buildInfoItem(
          label: 'Designation',
          value: customer.designation,
        ),
        _buildInfoItem(
          label: 'Service Day',
          value: customer.deliveryDay,
        ),
        _buildInfoItem(
          label: 'Emirates',
          value: customer.region,
        ),
        _buildInfoItem(
          label: 'Main Road',
          value: customer.mainRoad,
        ),
        _buildInfoItem(
          label: 'Salesman',
          value: customer.staffName,
        ),
        _buildInfoItem(
          label: 'Floor',
          value: '12',
        ),
        _buildInfoItem(
          label: 'Previous Weekly Consumption',
          value: '5',
        ),
      ]
          : [],
    );
  }

  Widget _buildInfoColumn3(bool isExpanded,CorporateCustomerModel customer) {
    return _buildInfoColumnContent(
      [
        _buildInfoItem(
          label: 'Customer Price',
          value: customer.customerPrice.toString(),
          valueColor: blue3F9D,
          valueWeight: wt700,
        ),
        _buildInfoItem(
          label: 'Phone Number 3',
          value: customer.customerPhone,
        ),
        _buildInfoItem(
          label: 'Joined Date',
          value: customer.addedTime.toString(),
        ),
      ],
      isExpanded
          ? [
        _buildInfoItem(
          label: 'Mobile Number',
          value: customer.customerPhone,
        ),
        _buildInfoItem(
          label: 'Next Service Date',
          value: customer.followUpDate.toString(),
        ),
        _buildInfoItem(
          label: 'Location',
          value: customer.location,
          valueColor: blue8ED0,
        ),
        _buildInfoItem(
          label: 'Landmark',
          value: customer.landMark,
        ),
        _buildInfoItem(
          label: 'Building Name',
          value: customer.buildingName,
        ),
        _buildInfoItem(
          label: 'Room Number',
          value: customer.roomNumber,
        ),
        _buildInfoItem(
          label: 'Route',
          value: customer.routeNumber,
        ),
      ]
          : [],
    );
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
    return Consumer<FinanceManagerProvider>(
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

  Widget _buildPaymentMethod(BuildContext context, CorporateCustomerModel customer) {
    return Row(
      children: [
        Expanded(
          child: _buildReceivedAmountCard(customer,context),
        ),
        sizedBoxWT10,
        Expanded(
          child: _buildPaymentMethodSection(context),
        ),

      ],
    );
  }

  Widget _buildReceivedAmountCard( CorporateCustomerModel customer,BuildContext context) {
    final value2 = Provider.of<FinanaceManagerMainProvider>(context);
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
            text: 'AED ${value2.grandTotalForCorporateCustomer.abs().toString()}',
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
        sizedBoxHT10,
        Row(
          children: [
            Consumer<FinanceManagerProvider>(
              builder: (context, provider, child) {
                if (provider.isSelected(0)) {
                  return Expanded(
                    child: TextField(
                      controller: provider.checkNumberController,
                      decoration: InputDecoration(
                        hintText: 'Enter a Check Number Here',
                        hintStyle: TextStyle(
                          fontSize: 14,
                          fontWeight: wt400,
                          color: grey5454,
                        ),
                        border: const UnderlineInputBorder(),
                      ),
                    ),
                  );
                }
                return const SizedBox.shrink();
              },
            ),

              Expanded(child: _buildCashReceivedButton(context,customer)),
          ],
        ),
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
    final selectionProvider = Provider.of<FinanceManagerProvider>(context);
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
}
