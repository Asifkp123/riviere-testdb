import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/HeadCashierMainProvider.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/headCashierDashboardScreenController.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/head_cashier_controllers.dart';
import 'package:riviere/Modules/Head%20Cashier/model/BankTransferModel.dart';
import 'package:riviere/Modules/Head%20Cashier/views/Corporate%20Customers/views/payment_history.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';

import '../../../Salesman/pdfGenerate/invoicePdfForSalesMan.dart';



class HeadCashierBankTransferDetailsScreen extends StatefulWidget {
  final String customerId;
  final BankTransferModel? customer;
  final String moduleKey;
  HeadCashierBankTransferDetailsScreen({
    super.key,
    required this.customerId,
    required this.customer,
    this.moduleKey = 'bank_transfer',
  });

  @override
  _HeadCashierBankTransferDetailsScreenState createState() =>
      _HeadCashierBankTransferDetailsScreenState();
}

class _HeadCashierBankTransferDetailsScreenState
    extends State<HeadCashierBankTransferDetailsScreen> {
  BankTransferModel? customer;
  bool isApproving = false;
  bool isRejecting = false;

  @override
  void initState() {
    super.initState();
    customer = widget.customer;
  }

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
                      _buildCustomerDetailsCard(context, customer!),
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

  Uint8List? _getImageBytes(dynamic imageSrc) {
    if (imageSrc == null) return null;
    try {
      if (imageSrc is Blob) {
        return Uint8List.fromList(imageSrc.bytes);
      } else if (imageSrc is Uint8List) {
        return Uint8List.fromList(imageSrc);
      } else if (imageSrc is List) {
        return Uint8List.fromList(List<int>.from(imageSrc));
      } else if (imageSrc.runtimeType.toString() == 'Blob') {
        final bytes = (imageSrc as dynamic).bytes;
        if (bytes != null) {
          return Uint8List.fromList(List<int>.from(bytes));
        }
      }
    } catch (e) {
      print('Error extracting image bytes: $e');
    }
    return null;
  }

  Widget _buildCustomerDetailsCard(
      BuildContext context, BankTransferModel customer) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Consumer<HeadCashierProvider>(
        builder: (context, controller, child) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              sizedBoxHT10,
              _buildTopSection(context, customer),
              sizedBoxHT10,
              _buildCustomerInfoGrid(controller.isExpanded),
              sizedBoxHT10,
              _buildViewLessButton(),
              sizedBoxHT10,
              Wrap(
                alignment: WrapAlignment.center,
                runSpacing: 12,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  if (customer.transactionImage != null && customer.transactionImage.toString().isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(right: 20),
                      child: GestureDetector(
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (_) => Dialog(
                              child: Builder(
                                builder: (context) {
                                  if (customer.transactionImage is String) {
                                    return Image.network(
                                      customer.transactionImage as String,
                                      errorBuilder: (_, __, ___) => const Icon(Icons.broken_image),
                                    );
                                  }
                                  final imageBytes = _getImageBytes(customer.transactionImage);
                                  if (imageBytes != null && imageBytes.isNotEmpty) {
                                    return Image.memory(
                                      imageBytes,
                                      errorBuilder: (_, __, ___) => const Icon(Icons.broken_image),
                                    );
                                  }
                                  return const Icon(Icons.broken_image);
                                },
                              ),
                            ),
                          );
                        },
                        child: Container(
                          width: 250,
                          height: 150,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade300),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          clipBehavior: Clip.hardEdge,
                          child: Builder(
                            builder: (context) {
                              if (customer.transactionImage is String) {
                                return Image.network(
                                  customer.transactionImage as String,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => const Icon(Icons.broken_image),
                                );
                              }
                              final imageBytes = _getImageBytes(customer.transactionImage);
                              return imageBytes != null && imageBytes.isNotEmpty
                                  ? Image.memory(
                                      imageBytes,
                                      fit: BoxFit.cover,
                                      errorBuilder: (_, __, ___) => const Icon(Icons.broken_image),
                                    )
                                  : const Icon(Icons.broken_image);
                            },
                          ),
                        ),
                      ),
                    ),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildInfoItem(
                        label: 'Reference Code',
                        value: customer.referenceNo,
                      ),
                      sizedBoxHT10,
                      if (customer.status == 'PENDING' && Provider.of<AdminProvider>(context).canEdit(widget.moduleKey))
                        Wrap(
                          spacing: 12,
                          runSpacing: 10,
                          children: [
                            PrimaryButton_Widget(
                              height: 40,
                              width: 250,
                              text: "Approve",
                              backgroundColor: Colors.green,
                              showLoader: isApproving,
                              onPressed: () async {
                                if (isApproving || isRejecting) return;
                                setState(() {
                                  isApproving = true;
                                });
                                try {
                                  final pro = Provider.of<HeadCashierMainProvider>(context, listen: false);
                                  await pro.updateBankTransferStatus(customer.id, 'APPROVED', widget.moduleKey);
                                  final hcPro = Provider.of<HeadCashierProvider>(context, listen: false);
                                  hcPro.updateBankTransferStatusInList(customer.customerId, 'APPROVED');
                                  hcPro.updatePaymentLinkStatusInList(customer.customerId, 'APPROVED');
                                  if (mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text('Approved successfully'),
                                        backgroundColor: Colors.green,
                                        duration: Duration(seconds: 2),
                                      ),
                                    );
                                    Navigator.pop(context);
                                  }
                                } catch (e) {
                                  if (mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('Error: $e'),
                                        backgroundColor: Colors.red,
                                        duration: const Duration(seconds: 2),
                                      ),
                                    );
                                  }
                                } finally {
                                  if (mounted) {
                                    setState(() {
                                      isApproving = false;
                                    });
                                  }
                                }
                              },
                            ),
                            PrimaryButton_Widget(
                              height: 40,
                              width: 250,
                              text: "Reject",
                              backgroundColor: Colors.red,
                              showLoader: isRejecting,
                              onPressed: () async {
                                if (isApproving || isRejecting) return;
                                setState(() {
                                  isRejecting = true;
                                });
                                try {
                                  final pro = Provider.of<HeadCashierMainProvider>(context, listen: false);
                                  await pro.updateBankTransferStatus(customer.id, 'REJECTED', widget.moduleKey);
                                  final hcPro = Provider.of<HeadCashierProvider>(context, listen: false);
                                  hcPro.updateBankTransferStatusInList(customer.customerId, 'REJECTED');
                                  hcPro.updatePaymentLinkStatusInList(customer.customerId, 'REJECTED');
                                  if (mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text('Rejected successfully'),
                                        backgroundColor: Colors.red,
                                        duration: Duration(seconds: 2),
                                      ),
                                    );
                                    Navigator.pop(context);
                                  }
                                } catch (e) {
                                  if (mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('Error: $e'),
                                        backgroundColor: Colors.red,
                                        duration: const Duration(seconds: 2),
                                      ),
                                    );
                                  }
                                } finally {
                                  if (mounted) {
                                    setState(() {
                                      isRejecting = false;
                                    });
                                  }
                                }
                              },
                            ),
                          ],
                        )
                      else
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 20),
                          child: Text_Widget(
                            text: "Status: ${customer.status}",
                            fontSize: 18,
                            fontweight: wt600,
                            color: customer.status == 'APPROVED' ? Colors.green : Colors.red,
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }


  Widget _buildTopSection(
      BuildContext context, BankTransferModel customer) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildCompanyInfo(context, customer),
        _buildContactActions(),
        
      ],
    );
  }

  Widget _buildCompanyInfo(
      BuildContext context, BankTransferModel customer) {
    final provider = Provider.of<HeadCashierDashboardScreenProvider>(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: () {
            Navigator.pop(context);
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
            _buildCustomerTypeChip(customer.customerCategory),
          ],
        ),
      ],
    );
  }

  Widget _buildCustomerTypeChip(String custCategory) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 1),
      decoration: BoxDecoration(
        color: blueF3FF,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text_Widget(
        text: custCategory,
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


  Widget _buildCustomerInfoGrid(bool isExpanded) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _buildInfoColumn1(isExpanded, customer!)),
        sizedBoxWT20,
        Expanded(child: _buildInfoColumn2(isExpanded, customer!)),
        sizedBoxWT20,
        Expanded(child: _buildInfoColumn3(isExpanded, customer!)),
      ],
    );
  }

  Widget _buildInfoColumn1(bool isExpanded, BankTransferModel customer) {
    return _buildInfoColumnContent(
      [
        _buildInfoItem(
          label: 'Customer Status',
          value: customer.customerStatus,
          valueColor: greenCB00,
          valueWeight: wt700,
        ),
        _buildInfoItem(
          label: 'Phone Number',
          value: customer.customerPhone,
        ),
        // _buildInfoItem(
        //   label: 'Phone Number 4',
        //   value: customer.customerPhone,
        // ),
      ],
      isExpanded
          ? [
              // _buildInfoItem(
              //   label: 'Authority Name',
              //   value: customer.authorityName,
              // ),
              _buildInfoItem(
                label: 'Customer ID',
                value: customer.customerId,
              ),
              _buildInfoItem(
                label: 'Email',
                value: customer.emailId,
              ),
              _buildInfoItem(
                label: 'Street Name',
                value: customer.streetName,
              ),
              // _buildInfoItem(
              //   label: 'Sales Executive',
              //   value: customer.staffName,
              // ),
              _buildInfoItem(
                label: 'Building Number',
                value: customer.buildingNumber,
              ),
              // _buildInfoItem(
              //   label: 'Previous Supplier',
              //   value: customer.currentSupplier,
              // ),
        _buildInfoItem(
          label: 'Route',
          value: customer.routeNumber,
        ),
            ]
          : [],
    );
  }


  Widget _buildInfoColumn2(bool isExpanded, BankTransferModel customer) {
    return _buildInfoColumnContent(
      [
        _buildInfoItem(
          label: 'Weekly Average Consumption',
          value: customer.currentWeeklyConsumption.toString(),
          valueColor: blue8ED0,
          valueWeight: wt700,
        ),
        // _buildInfoItem(
        //   label: 'Phone Number 2',
        //   value: customer.customerPhone,
        // ),
        _buildInfoItem(
          label: 'WhatsApp Number',
          value: customer.whatsappNumber,
        ),
      ],
      isExpanded
          ? [
              // _buildInfoItem(
              //   label: 'Designation',
              //   value: customer.designation,
              // ),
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
              // _buildInfoItem(
              //   label: 'Salesman',
              //   value: customer.staffName,
              // ),
              _buildInfoItem(
                label: 'Floor',
                value: customer.floor,
              ),
              // _buildInfoItem(
              //   label: 'Previous Weekly Consumption',
              //   value: '5',
              // ),
        _buildInfoItem(
          label: 'Added By',
          value: customer.addedByName,
        ),
            ]
          : [],
    );
  }

  Widget _buildInfoColumn3(bool isExpanded, BankTransferModel customer) {
    return _buildInfoColumnContent(
      [
        _buildInfoItem(
          label: 'Customer Price',
          value: customer.customerPrice.toStringAsFixed(2),
          valueColor: blue3F9D,
          valueWeight: wt700,
        ),
        // _buildInfoItem(
        //   label: 'Phone Number 3',
        //   value: customer.customerPhone,
        // ),
        _buildInfoItem(
          label: 'Joined Date',
          value: customer.addedTime.toString(),
        ),
      ],
      isExpanded
          ? [
              // _buildInfoItem(
              //   label: 'Mobile Number',
              //   value: customer.customerPhone,
              // ),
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



}

class HeadCashierBankTransferDetailsScreenBM extends StatefulWidget {
  final String customerId;
  final BankTransferModel? customer;
  HeadCashierBankTransferDetailsScreenBM({
    super.key,
    required this.customerId,
    required this.customer,
  });

  @override
  _HeadCashierBankTransferDetailsScreenBMState createState() =>
      _HeadCashierBankTransferDetailsScreenBMState();
}

class _HeadCashierBankTransferDetailsScreenBMState
    extends State<HeadCashierBankTransferDetailsScreenBM> {
  BankTransferModel? customer;

  @override
  void initState() {
    super.initState();
    _fetchCustomerDetails();
  }

  void _fetchCustomerDetails() {
    final provider =
        Provider.of<HeadCashierMainProvider>(context, listen: false);
    // setState(() {
    //   customer = provider.corporatesCustomerModelList.firstWhere(
    //     (c) => c.id == widget.customerId,
    //     orElse: () => widget.customer!,
    //   );
    // });
  }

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
                      _buildCustomerDetailsCard(context, customer!),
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

  Widget _buildCustomerDetailsCard(
      BuildContext context, BankTransferModel customer) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Consumer<HeadCashierProvider>(
        builder: (context, controller, child) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              sizedBoxHT10,
              _buildTopSection(context, customer),
              sizedBoxHT10,

              _buildCustomerInfoGrid(controller.isExpanded),
              sizedBoxHT10,
              _buildViewLessButton(),
              sizedBoxHT10,
              _buildPaymentMethod(context, customer),
              sizedBoxHT10,
              // _buildCashReceivedButton(context,customer),
            ],
          );
        },
      ),
    );
  }

  Widget _buildCashReceivedButton(
      BuildContext context, BankTransferModel customer) {
    final provider =
        Provider.of<HeadCashierDashboardScreenProvider>(context, listen: false);
    return Consumer<HeadCashierMainProvider>(
        builder: (context11, value2, child) {
      return Consumer<HeadCashierProvider>(
        builder: (context1, value1, child) {
          final amount = value2.grandTotalForCorporateCustomer ?? 0.0;
          if (amount <= 0 || !Provider.of<AdminProvider>(context).canEdit('bank_transfer')) {
            return SizedBox.shrink();
          }
          return StatefulBuilder(
            builder: (context2, setState) {
              bool isLoading = false;

              if (isLoading) {
                return Center(
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
                  ),
                );
              }

              return PrimaryButton_Widget(
                text: 'Cash Received',
                onPressed: () async {
                  if (value1.isSelectedForPayment(0) &&
                      value1.checkNumberController.text.isEmpty) {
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
                        customer.staffId,
                        customer.addedByAdminType,
                        customer.customerName,
                        customer.customerPhone,
                        customer.region,
                        customer.regionId,
                        customer.routeNumber);
                    Navigator.pop(context);
                    DateTime today = DateTime.now();
                    DateTime startOfDay =
                        DateTime(today.year, today.month, today.day);
                    DateTime endOfDay = DateTime(
                        today.year, today.month, today.day, 23, 59, 59);
                    value2.fetchInitialCorporateCustomerBm(
                        startOfDay, endOfDay, customer.regionId);
                    back(context);
                    ScaffoldMessenger.of(context1).showSnackBar(
                      SnackBar(
                        content: Text(
                            'Payment updated successfully for customer: ${customer.customerName}'),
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
              );
            },
          );
        },
      );
    });
  }

  Widget _buildTopSection(
      BuildContext context, BankTransferModel customer) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [

        _buildCompanyInfo(context, customer),
        _buildContactActions(),
        
      ],
    );
  }

  Widget _buildCompanyInfo(
      BuildContext context, BankTransferModel customer) {
    final provider = Provider.of<HeadCashierDashboardScreenProvider>(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: () {
            back(context);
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

  Widget _buildPaymentHistoryButton(
      BuildContext context, BankTransferModel customer) {
    final provider =
        Provider.of<HeadCashierDashboardScreenProvider>(context, listen: false);
    final value = Provider.of<HeadCashierMainProvider>(context, listen: false);
    return InkWell(
      onTap: () async {
        await value.fetchPaymentHistory(customer.customerId);
        // provider.showPaymentHistory(customer);
        // callNext(
        //     PaymentHistoryForHeadCashierBm(
        //       customer: customer,
        //     ),
        //     context);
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
        Expanded(child: _buildInfoColumn1(isExpanded, customer!)),
        sizedBoxWT20,
        Expanded(child: _buildInfoColumn2(isExpanded, customer!)),
        sizedBoxWT20,
        Expanded(child: _buildInfoColumn3(isExpanded, customer!)),
      ],
    );
  }

  Widget _buildInfoColumn1(bool isExpanded, BankTransferModel customer) {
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
                value: customer.authorityName,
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
                value: customer.currentSupplier,
              ),
            ]
          : [],
    );
  }

  Widget _buildInfoColumn2(bool isExpanded, BankTransferModel customer) {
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
                value: customer.floor,
              ),
              // _buildInfoItem(
              //   label: 'Previous Weekly Consumption',
              //   value: '5',
              // ),
            ]
          : [],
    );
  }

  Widget _buildInfoColumn3(bool isExpanded, BankTransferModel customer) {
    return _buildInfoColumnContent(
      [
        _buildInfoItem(
          label: 'Customer Price',
          value: customer.customerPrice.toStringAsFixed(2),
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

  Widget _buildPaymentMethod(
      BuildContext context, BankTransferModel customer) {
    return Row(
      children: [
        Expanded(
          child: _buildReceivedAmountCard(customer, context),
        ),
        sizedBoxWT10,
        Expanded(
          child: _buildPaymentMethodSection(context),
        ),
      ],
    );
  }

  Widget _buildReceivedAmountCard(
      BankTransferModel customer, BuildContext context) {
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
            text: 'AED ${customer.totalPrice.abs().toStringAsFixed(2)}',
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
        // sizedBoxHT10,
        _buildPaymentMethodOptions(context),
        // sizedBoxHT10,
        // Row(
        //   children: [
        //     Consumer<HeadCashierProvider>(
        //       builder: (context, provider, child) {
        //         if (provider.isSelectedForPayment(0)) {
        //           return Expanded(
        //             child: Consumer<HeadCashierMainProvider>(
        //                 builder: (context22, value22, child) {
        //               return TextField(
        //                 controller: provider.checkNumberController,
        //                 decoration: InputDecoration(
        //                   hintText: 'Enter a Check Number Here',
        //                   hintStyle: TextStyle(
        //                     fontSize: 14,
        //                     fontWeight: wt400,
        //                     color: grey5454,
        //                   ),
        //                   border: const UnderlineInputBorder(),
        //                 ),
        //               );
        //             }),
        //           );
        //         }
        //         return const SizedBox.shrink();
        //       },
        //     ),
        //     Expanded(child: _buildCashReceivedButton(context, customer!)),
        //   ],
        // ),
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
    final bool isSelected = selectionProvider.isSelectedForPayment(index);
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
              selectionProvider.updateSelectedIndexForPaymnet(index);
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
