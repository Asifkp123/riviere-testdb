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
import 'package:riviere/Modules/Head%20Cashier/model/CorpurateCustomerListModel.dart';
import 'package:riviere/Modules/Head%20Cashier/views/Corporate%20Customers/views/payment_history.dart';

import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';

import '../../../../Sales Executive/models/customerDetailsModel.dart';
import '../../../../Salesman/controllers/salesManProvider.dart';
import '../../../../Salesman/models/salesDetailsModel.dart';
import '../../../../Salesman/pdfGenerate/invoicePdfForSalesMan.dart';
import 'invoice_screen.dart';

class CorporateCustomer2DetailScreenForHeadCashier extends StatefulWidget {
  final String customerId;
  final CorporateCustomerModel? customer;
  CorporateCustomer2DetailScreenForHeadCashier({
    super.key,
    required this.customerId,
    required this.customer,
  });

  @override
  _CorporateCustomer2DetailScreenForHeadCashierState createState() =>
      _CorporateCustomer2DetailScreenForHeadCashierState();
}

class _CorporateCustomer2DetailScreenForHeadCashierState
    extends State<CorporateCustomer2DetailScreenForHeadCashier> {
  CorporateCustomerModel? customer;

  @override
  void initState() {
    super.initState();
    _fetchCustomerDetails();
  }

  void _fetchCustomerDetails() {
    final provider =
        Provider.of<HeadCashierMainProvider>(context, listen: false);
    setState(() {
      customer = provider.corporatesCustomerModelList.firstWhere(
        (c) => c.id == widget.customerId,
        // orElse: () => null,
      );
    });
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
      BuildContext context, CorporateCustomerModel customer) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Consumer<HeadCashierProvider>(
        builder: (context, controller, child) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Consumer2<SalesManProvider, HeadCashierDashboardScreenProvider>(
                    builder: (context354, salesmanPro, headPro, child) {
                      return PrimaryButton_Widget(
                        height: 40,
                        text: "View Invoice",
                        onPressed: () async {
                          debugPrint("[DEBUG_CORP_INVOICE] View Invoice clicked for customerId=${customer?.customerId}, customerName=${customer?.customerName}");
                          final customerDetailsModel = await salesmanPro
                              .getCustomerDetails(customer!.customerId);
                          if (customerDetailsModel == null) {
                            debugPrint("[DEBUG_CORP_INVOICE] Customer details not found for customerId=${customer?.customerId}");
                            return;
                          }
                          DateTime endDate = DateTime.now();
                          //  Extract number of days from payment term (like "30 days")
                          String paymentTerm =
                              customerDetailsModel.paymentTerm?.toString() ?? "0";
                          int daysToSubtract = int.tryParse(
                              RegExp(r'\d+').stringMatch(paymentTerm) ?? "0") ??
                              0;
                          DateTime startDate =
                          endDate.subtract(Duration(days: daysToSubtract));
                          debugPrint("[DEBUG_CORP_INVOICE] CustomerDetailsModel: id=${customerDetailsModel.customerId}, name=${customerDetailsModel.customerName}, paymentTerm=$paymentTerm, daysToSubtract=$daysToSubtract");
                          debugPrint("[DEBUG_CORP_INVOICE] Date Range: startDate=$startDate, endDate=$endDate");

                          final completedDetails =
                          await salesmanPro.fetchBillsForCorporateCustomer(
                            endDate: endDate,
                            startDate: startDate,
                            customerId: customer!.customerId,
                          );
                          debugPrint("[DEBUG_CORP_INVOICE] fetchBillsForCorporateCustomer returned count=${completedDetails.length}");

                          callNext(
                            CorporateCustomerInvoiceScreen(
                              customerData: customerDetailsModel,
                              billId:
                              DateTime.now().microsecondsSinceEpoch.toString(),
                              summaryData: completedDetails,
                            ),
                            context,
                          );
                        },
                      );
                    },
                  ),
                  SizedBox(width: 12,),
                  Consumer2<SalesManProvider, HeadCashierDashboardScreenProvider>(
                    builder: (context354, salesmanPro, headPro, child) {
                      return PrimaryButton_Widget(
                        height: 40,
                        text: "Download Invoice",
                        onPressed: () async {
                          // 1️⃣ Fetch customer details
                          final customerDetailsModel = await salesmanPro
                              .getCustomerDetails(customer!.customerId);
                          if (customerDetailsModel == null) {
                            debugPrint("⚠️ Customer details not found!");
                            return;
                          }

                          // 2️⃣ Take today's date as the END date
                          DateTime endDate = DateTime.now();

                          // 3️⃣ Extract number of days from payment term (like "30 days")
                          String paymentTerm =
                              customerDetailsModel.paymentTerm?.toString() ?? "0";
                          int daysToSubtract = int.tryParse(
                              RegExp(r'\d+').stringMatch(paymentTerm) ?? "0") ??
                              0;

                          // 4️⃣ Compute start date = endDate - payment term
                          DateTime startDate =
                          endDate.subtract(Duration(days: daysToSubtract));

                          // 🧾 Debug logs
                          debugPrint("📅 End Date (Today): $endDate");
                          debugPrint("🕓 Payment Term: $paymentTerm");
                          debugPrint("➡️ Start Date: $startDate");

                          // 5️⃣ Fetch bills
                          final completedDetails =
                          await salesmanPro.fetchBillsForCorporateCustomer(
                            endDate: endDate,
                            startDate: startDate,
                            customerId: customer!.customerId,
                          );

                          InvoicePdfNewExport.generateInvoicePdf(
                            customerData: customerDetailsModel,
                            billId:  DateTime.now().microsecondsSinceEpoch.toString(),
                            summaryData:completedDetails,
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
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

  // Widget _buildCashReceivedButton(BuildContext context, CorporateCustomerModel customer) {
  //   final provider = Provider.of<HeadCashierDashboardScreenProvider>(context,listen: false);
  //   return Consumer<HeadCashierMainProvider>(
  //       builder: (context11, value2, child) {
  //         return Consumer<HeadCashierProvider>(
  //           builder: (context1, value1, child) {
  //
  //             bool isLoading = false;
  //             final amount = value2.grandTotalForCorporateCustomer ?? 0.0;
  //             if (amount <= 0) {
  //               return SizedBox.shrink();
  //             }
  //             return StatefulBuilder(
  //               builder: (context2, setState) {
  //                 return PrimaryButton_Widget(
  //                   text: isLoading ? '' : 'Cash Received',
  //                   onPressed: () async {
  //                     if (value1.isSelectedForPayment(0) && value1.checkNumberController.text.isEmpty) {
  //                       ScaffoldMessenger.of(context1).showSnackBar(
  //                         SnackBar(
  //                           content: Text('Please enter a check number'),
  //                           backgroundColor: Colors.red,
  //                           duration: Duration(seconds: 2),
  //                         ),
  //                       );
  //                       return;
  //                     }
  //
  //                     setState(() {
  //                       isLoading = true;
  //                     });
  //
  //                     try {
  //                       await value1.updatePaymentFunction(customer.customerId,
  //                           context, value2.grandTotalForCorporateCustomer.abs(),
  //                           customer.staffId,customer.addedByAdminType,
  //                           customer.customerName,customer.customerPhone,
  //                           customer.region,customer.regionId,customer.routeNumber
  //                       );
  //                       DateTime today = DateTime.now();
  //                       DateTime startOfDay = DateTime(today.year, today.month, today.day);
  //                       DateTime endOfDay = DateTime(today.year, today.month, today.day, 23, 59, 59);
  //                       value2.fetchCorporateCustomerHead(startOfDay, endOfDay);
  //                       provider.backToPreviousScreen();
  //                       ScaffoldMessenger.of(context1).showSnackBar(
  //                         SnackBar(
  //                           content: Text('Payment updated successfully for customer: ${customer.customerName}'),
  //                           backgroundColor: Colors.green,
  //                           duration: Duration(seconds: 2),
  //                         ),
  //                       );
  //                     } catch (e) {
  //                       ScaffoldMessenger.of(context1).showSnackBar(
  //                         SnackBar(
  //                           content: Text('Error updating payment: $e'),
  //                           backgroundColor: Colors.red,
  //                           duration: Duration(seconds: 2),
  //                         ),
  //                       );
  //                     } finally {
  //                       setState(() {
  //                         isLoading = false;
  //                       });
  //                     }
  //                   },
  //                   width: MediaQuery.of(context).size.width,
  //                   child: isLoading
  //                       ? CircularProgressIndicator(
  //                     valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
  //                   )
  //                       : null, // Show CircularProgressIndicator when loading
  //                 );
  //               },
  //             );
  //           },
  //         );
  //       }
  //   );
  // }
  Widget _buildCashReceivedButton(
      BuildContext context, CorporateCustomerModel customer) {
    final provider =
        Provider.of<HeadCashierDashboardScreenProvider>(context, listen: false);
    return Consumer<HeadCashierMainProvider>(
        builder: (context11, value2, child) {
      return Consumer<HeadCashierProvider>(
        builder: (context1, value1, child) {
          final amount = value2.grandTotalForCorporateCustomer ?? 0.0;
          if (amount <= 0 || !Provider.of<AdminProvider>(context).canEdit('corporate_customers')) {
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
                    DateTime today = DateTime.now();
                    DateTime startOfDay =
                        DateTime(today.year, today.month, today.day);
                    DateTime endOfDay = DateTime(
                        today.year, today.month, today.day, 23, 59, 59);
                    value2.fetchInitialCorporateCustomerHead(startDate: startOfDay, endDate: endOfDay);
                    provider.backToPreviousScreen();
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
      BuildContext context, CorporateCustomerModel customer) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildCompanyInfo(context, customer),
        _buildContactActions(),
        _buildPaymentHistoryButton(context, customer),
      ],
    );
  }

  Widget _buildCompanyInfo(
      BuildContext context, CorporateCustomerModel customer) {
    final provider = Provider.of<HeadCashierDashboardScreenProvider>(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: () {
            provider.backToPreviousScreen();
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
      BuildContext context, CorporateCustomerModel customer) {
    final provider =
        Provider.of<HeadCashierDashboardScreenProvider>(context, listen: false);
    final value = Provider.of<HeadCashierMainProvider>(context, listen: false);
    return InkWell(
      onTap: () async {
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

  Widget _buildInfoColumn1(bool isExpanded, CorporateCustomerModel customer) {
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
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Expanded(
                    flex: 1,
                    child: Consumer<HeadCashierMainProvider>(
                      builder: (context45, v, child) {
                        return TextFormField(
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: wt400,
                            color: !v.isPOEditing ? grey9B9B : black1111,
                          ),
                          controller: v.poController,
                          enabled: v.isPOEditing,
                          decoration: InputDecoration(
                            labelText: 'P.O Number',
                            labelStyle: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: wt400,
                              color: grey9B9B,
                            ),
                            filled: true,
                            fillColor: v.isPOEditing
                                ? Colors.white
                                : Colors.grey.shade200, // grey when disabled
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  if (Provider.of<AdminProvider>(context).canEdit('corporate_customers'))
                    Consumer<HeadCashierMainProvider>(
                      builder: (context34, v, child) {
                        return SizedBox(
                          width: 50,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: v.copUpdating
                                ? null
                                : () async {
                                    if (v.isPOEditing) {
                                      await v.updateCorporateCustomerPONumber(
                                          customer.customerId);
                                      v.togglePOEditing();
                                    } else {
                                      v.togglePOEditing();
                                    }
                                  },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: blue3F9D,
                              shape: const CircleBorder(),
                              padding: EdgeInsets.zero,
                            ),
                            child: v.copUpdating
                                ? const SizedBox(
                                    width: 24,
                                    height: 24,
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 2.5,
                                    ),
                                  )
                                : Icon(
                                    v.isPOEditing ? Icons.save : Icons.edit,
                                    color: Colors.white,
                                  ),
                          ),
                        );
                      },
                    ),
                ],
              )
            ]
          : [],
    );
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
          SizedBox(
            width: 200,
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
              inputFormatters: [LengthLimitingTextInputFormatter(30)],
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

  Widget _buildInfoColumn2(bool isExpanded, CorporateCustomerModel customer) {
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

  Widget _buildInfoColumn3(bool isExpanded, CorporateCustomerModel customer) {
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
      BuildContext context, CorporateCustomerModel customer) {
    final canEdit = Provider.of<AdminProvider>(context).canEdit('corporate_customers');
    return Row(
      children: [
        Expanded(
          child: _buildReceivedAmountCard(customer, context),
        ),
        if (canEdit) ...[
          sizedBoxWT10,
          Expanded(
            child: _buildPaymentMethodSection(context),
          ),
        ],
      ],
    );
  }

  Widget _buildReceivedAmountCard(
      CorporateCustomerModel customer, BuildContext context) {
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
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Column(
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
              ],
            ),

          ],
        ),
        Row(
          children: [
            Consumer<HeadCashierProvider>(
              builder: (context, provider, child) {
                if (provider.isSelectedForPayment(0)) {
                  return Expanded(
                    child: Consumer<HeadCashierMainProvider>(
                        builder: (context22, value22, child) {
                      return TextField(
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
                      );
                    }),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
            Expanded(child: _buildCashReceivedButton(context, customer!)),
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

class CorporateCustomer2DetailScreenForHeadCashierBM extends StatefulWidget {
  final String customerId;
  final CorporateCustomerModel? customer;
  CorporateCustomer2DetailScreenForHeadCashierBM({
    super.key,
    required this.customerId,
    required this.customer,
  });

  @override
  _CorporateCustomer2DetailScreenForHeadCashierBMState createState() =>
      _CorporateCustomer2DetailScreenForHeadCashierBMState();
}

class _CorporateCustomer2DetailScreenForHeadCashierBMState
    extends State<CorporateCustomer2DetailScreenForHeadCashierBM> {
  CorporateCustomerModel? customer;

  @override
  void initState() {
    super.initState();
    _fetchCustomerDetails();
  }

  void _fetchCustomerDetails() {
    final provider =
        Provider.of<HeadCashierMainProvider>(context, listen: false);
    setState(() {
      customer = provider.corporatesCustomerModelList.firstWhere(
        (c) => c.id == widget.customerId,
        orElse: () => widget.customer!,
      );
    });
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
      BuildContext context, CorporateCustomerModel customer) {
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
      BuildContext context, CorporateCustomerModel customer) {
    final provider =
        Provider.of<HeadCashierDashboardScreenProvider>(context, listen: false);
    return Consumer<HeadCashierMainProvider>(
        builder: (context11, value2, child) {
      return Consumer<HeadCashierProvider>(
        builder: (context1, value1, child) {
          final amount = value2.grandTotalForCorporateCustomer ?? 0.0;
          if (amount <= 0) {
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

              if (!Provider.of<AdminProvider>(context).canEdit('corporate_customers')) {
                return const SizedBox.shrink();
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
      BuildContext context, CorporateCustomerModel customer) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [

        _buildCompanyInfo(context, customer),
        _buildContactActions(),
        _buildPaymentHistoryButton(context, customer),
      ],
    );
  }

  Widget _buildCompanyInfo(
      BuildContext context, CorporateCustomerModel customer) {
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
      BuildContext context, CorporateCustomerModel customer) {
    final provider =
        Provider.of<HeadCashierDashboardScreenProvider>(context, listen: false);
    final value = Provider.of<HeadCashierMainProvider>(context, listen: false);
    return InkWell(
      onTap: () async {
        await value.fetchPaymentHistory(customer.customerId);
        // provider.showPaymentHistory(customer);
        callNext(
            PaymentHistoryForHeadCashierBm(
              customer: customer,
            ),
            context);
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

  Widget _buildInfoColumn1(bool isExpanded, CorporateCustomerModel customer) {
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

  Widget _buildInfoColumn2(bool isExpanded, CorporateCustomerModel customer) {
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

  Widget _buildInfoColumn3(bool isExpanded, CorporateCustomerModel customer) {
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
      BuildContext context, CorporateCustomerModel customer) {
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
      CorporateCustomerModel customer, BuildContext context) {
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
