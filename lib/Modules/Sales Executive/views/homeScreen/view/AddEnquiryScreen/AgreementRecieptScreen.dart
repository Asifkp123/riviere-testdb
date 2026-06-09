
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/storeOperator/showAddStoreOperatorDialog.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/views/navBar/bottomNavigation_Widget.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../../Constants/pdfGenerate.dart';
import '../../../../../../Widgets/AlertBoxes/alertBox_Approved.dart';
import '../../../../../Driver/views/navBarScreen_Driver/navBarScreen_Driver.dart';
import '../../../../../Salesman/controllers/salesManProvider.dart';
import '../../../../../Salesman/controllers/serviceAgreementController.dart';
import '../../../../../Salesman/views/homeScreen/views/InvoiceScreen.dart';
import '../../../../../Salesman/views/navBarScreen/navBarScreen.dart';
import '../../../../controller/serviceAgreementControllerForSE.dart';
import '../../../../models/customerDetailsModel.dart';

class AgreementReceiptScreenSE extends StatefulWidget {
  String userId,
      userName,
      userPhone,
      region,
      regionId,
      route,
      loginUserType,
      docId,
      agreementId,
     staffPhone;
  final CustomerDetailsModel customerData;
  final List<Map<String, dynamic>> items;
  final List<Map<String, dynamic>> agreementItems;
  final double totalAmount;

  AgreementReceiptScreenSE(
      {super.key,
        required this.customerData,
        required this.items,
        required this.totalAmount,
        required this.userId,
        required this.userName,
        required this.userPhone,
        required this.region,
        required this.regionId,
        required this.route,
        required this.loginUserType,
        required this.docId,
        required this.staffPhone,
        required this.agreementId,
        required this.agreementItems
      });

  @override
  State<AgreementReceiptScreenSE> createState() => _AgreementReceiptScreenSEState();
}

class _AgreementReceiptScreenSEState extends State<AgreementReceiptScreenSE> {
  // Helper method to get credit customer status from bill data
  // If APPROVED_CREDIT_CUSTOMER is "YES" then show Delivery Note
  String getCreditCustomerStatus(SalesManProvider salesmanPro, String billId) {
    // Only return bill data after it's loaded (don't use customer data while loading)
    if (!salesmanPro.isBillDataLoadingFor(billId)) {
      String? billStatus = salesmanPro.getBillCreditCustomerStatus(billId);
      return billStatus ?? "PENDING";
    }
    // Return PENDING while loading (don't use customer data)
    return "PENDING";
  }

  @override
  void initState() {
    super.initState();
    // Set selectedIndex and isAccessoryGenerated based on whether there's a NEW agreement
    // If agreementItems.isEmpty → set to 1 (Tax Invoice only) and isAccessoryGenerated = false
    // If agreementItems.isNotEmpty → set to 0 (Service Agreement) and isAccessoryGenerated = true
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      ServiceAgreementProviderForSE provider = Provider.of<ServiceAgreementProviderForSE>(context, listen: false);
      SalesExecutiveProvider executiveProvider = Provider.of<SalesExecutiveProvider>(context, listen: false);

      bool hasNewAgreement = widget.agreementItems.any((item) => !(item['name']?.toString().toLowerCase().contains('coupon') ?? false));

      // Check if there are FOC or M-FOC items in widget.items
      bool hasFocInItems = widget.items.any((item) {
        final name = (item['name'] ?? '').toString().toLowerCase();
        return name.contains('foc') || name.startsWith('m-foc');
      });
      print("hasFocInItems: $hasFocInItems");
      provider.updateIndex(hasNewAgreement ? 0 : 1);
      provider.notifyAgreementPdf(hasNewAgreement); // Set isAccessoryGenerated based on agreementItems
      // if (executiveProvider.saleGrandTotalAmount == 0.0) {
      //   // If there are FOC items, show the agreement even if total is 0.0
      //   if (hasFocInItems) {
      //     provider.notifyAgreementPdf(true);
      //     provider.updateIndex(0);
      //   } else {
      //     provider.notifyAgreementPdf(false);
      //   }
      // } else {
      //   provider.notifyAgreementPdf(true);
      // }provider.isAccessoryGenerated
      if (executiveProvider.saleGrandTotalAmount == 0.0) {
        if (hasFocInItems || widget.agreementItems.any((item) => !(item['name']?.toString().toLowerCase().contains('coupon') ?? false))) {
          provider.notifyAgreementPdf(true);
          provider.updateIndex(0);
        } else {
          provider.notifyAgreementPdf(false);
        }
      } else {
        provider.notifyAgreementPdf(true);
      }
      print("   After update - selectedIndex: ${provider.selectedIndex}");
      print("   After update - isAccessoryGenerated: ${provider.isAccessoryGenerated}");

      // Fetch bill details when screen loads
      if (widget.docId.isNotEmpty) {
        SalesManProvider salesmanPro = Provider.of<SalesManProvider>(context, listen: false);
        await salesmanPro.fetchBillDetailsForEx(widget.docId,widget.route);
      }
    });
  }


  @override
  Widget build(BuildContext context) {
    print(widget.docId);
    print("docId");

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final provider = Provider.of<ServiceAgreementProviderForSE>(context);
    print( widget.customerData.creditCustomerStatus == "PENDING"||widget.customerData.creditCustomerStatus == ""?"true":"false");
    print(widget.customerData.creditCustomerStatus);
    print("widget.customerData.creditCustomerStatus");

    print("🔍 DEBUG AgreementRecieptScreen build:");
    print("   selectedIndex: ${provider.selectedIndex}");
    print("   isAccessoryGenerated: ${provider.isAccessoryGenerated}");
    print("   agreementItems.length: ${widget.agreementItems.length}");
    print("ITEMSdasdasd: ${widget.items}");
    // print("   filteredItems.length: ${filteredItems.length} (from ${widget.items.length})");
    // print("   filteredTotalAmount: $filteredTotalAmount");

    return PopScope(
      canPop: false,
      child: Consumer<ServiceAgreementProviderForSE>(
        builder: (context, provider, child) {
          // 🔍 DEBUG PRINTS
          print("🔍 DEBUG AgreementRecieptScreen build - AppBar Title:");
          print("   selectedIndex: ${provider.selectedIndex}");
          print("   isAccessoryGenerated: ${provider.isAccessoryGenerated}");
          print("   agreementItems.length: ${widget.agreementItems.length}");
          
          // Determine title based on selectedIndex and isAccessoryGenerated
          // Show Tax Invoice if selectedIndex == 1 OR if no agreement (isAccessoryGenerated == false)
          final String appBarTitle = (provider.selectedIndex == 1 || !provider.isAccessoryGenerated) 
              ? "Tax Invoice" 
              : 'Service Agreement';
          
          print("   Calculated title: $appBarTitle");
          
          return Scaffold(
            backgroundColor: whiteF7F7,
            appBar: Appbar_Widget(
              showBackButton: false,
              title: appBarTitle,
              backgroundColor: whiteFFFF,
              fontSize: 15,
              fontWeight: wt500,
            ),
        body: Padding(
          padding: const EdgeInsets.all(15.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  height: 50,
                  decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                          image: AssetImage("assets/tickgif.gif"))),
                ),
                sizedBoxHT10,
                Text_Widget(
                  text: "Successfully Delivered",
                  fontSize: 13,
                  fontweight: wt500,
                ),
                sizedBoxHT5,
                Text_Widget(
                  text: "Please Confirm Payment Received",
                  fontSize: 11,
                  fontweight: wt400,
                  color: grey5454,
                ),
                sizedBoxHT10,
                Consumer<ServiceAgreementProviderForSE>(
                    builder: (context56, provider, child) {
                      print('${provider.isAccessoryGenerated} iRFJIRJFRF ${provider.selectedIndex}');
                      return Column(
                        children: [
                          provider.isAccessoryGenerated
                              ? Column(
                            children: [
                              provider.selectedIndex == 1

                              ///ASIF NEW CODE
                                  ?
                              // Show Tax Invoice if NOT an approved credit customer (APPROVED_CREDIT_CUSTOMER == "YES" shows Delivery Note)
                              Consumer<SalesManProvider>(
                                builder: (context, salesmanPro, child) {
                                  // Use route_docId format to match how bill data is stored
                                  final String billId = "${widget.customerData.route}_${widget.docId}";
                                  final bool showDeliveryNote = getCreditCustomerStatus(salesmanPro, billId) == "YES";
                                  return showDeliveryNote == false ?
                              AspectRatio(
                                aspectRatio: 1 / 1.43,
                                child: Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 20),
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    // Background color of the container
                                    boxShadow: [
                                      BoxShadow(
                                        color: Color(0x1A000000),
                                        // Matches #0000001A
                                        offset: Offset(0, 0),
                                        // No horizontal or vertical offset
                                        blurRadius: 6,
                                        // Creates a 6px blur
                                        spreadRadius: 0, // No spread
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    children: [
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Image.asset(
                                                "assets/images/agitha.png",
                                                width: 90,
                                                height: 50,
                                                fit: BoxFit.contain,
                                              ),
                                              const SizedBox(width: 8),
                                              Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    "RIVIERE MINERAL WATER DESALINATION\nAND FILLING FACTORY - L.L.C - S.P.C",
                                                    style: GoogleFonts.inter(
                                                      fontSize: 7,
                                                      fontWeight: FontWeight.w800,
                                                      color: Colors.black,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 2),
                                                  RichText(
                                                    text: TextSpan(
                                                      style: GoogleFonts.inter(
                                                        fontSize: 6,
                                                        fontWeight: FontWeight.w500,
                                                        color: Colors.black,
                                                        height: 1.4,
                                                      ),
                                                      children: [
                                                        const TextSpan(
                                                          text: "Plot No 504, ICAD 1, Mussaffah, 9745, Abu Dhabi\n"
                                                              "Tel: +9712500280\n"
                                                              "email: accounts.riviere@agthia.com\n",
                                                        ),
                                                        TextSpan(
                                                          text: "TRN: 100264623800003",
                                                          style: GoogleFonts.inter(
                                                            fontSize: 6.5,
                                                            fontWeight: FontWeight.w800,
                                                            color: Colors.black,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                          Text(
                                            "Tax Invoice",
                                            style: GoogleFonts.inter(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w800,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ],
                                      ),
                                      sizedBoxHT10,
                                      Divider(
                                        color:
                                        grey9B9B.withOpacity(0.5),
                                      ),
                                      sizedBoxHT5,

                                      ///bill to and invoice details row
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          // Bill to container
                                          Expanded(
                                            flex: 3,
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Container(
                                                  width: double.infinity,
                                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                  decoration: BoxDecoration(
                                                    border: Border.all(color: grey9B9B.withOpacity(0.3)),
                                                    borderRadius: BorderRadius.circular(4),
                                                    color: Colors.white,
                                                  ),
                                                  child: Text(
                                                    "Bill to",
                                                    style: GoogleFonts.inter(
                                                      fontSize: 7.5,
                                                      fontWeight: FontWeight.w700,
                                                      color: Colors.black,
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(height: 4),
                                                Container(
                                                  width: double.infinity,
                                                  padding: const EdgeInsets.all(8),
                                                  decoration: BoxDecoration(
                                                    border: Border.all(color: grey9B9B.withOpacity(0.3)),
                                                    borderRadius: BorderRadius.circular(4),
                                                    color: Colors.white,
                                                  ),
                                                  child: Consumer<SalesExecutiveProvider>(
                                                    builder: (context34, salesExPro, child) {
                                                      return Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          Text(
                                                            widget.customerData.customerName,
                                                            style: GoogleFonts.inter(
                                                              fontSize: 7.5,
                                                              fontWeight: FontWeight.w600,
                                                              color: Colors.black,
                                                            ),
                                                          ),
                                                          const SizedBox(height: 1),
                                                          Text(
                                                            "${widget.customerData.buildingName}, ${widget.customerData.buildingNumber},\n"
                                                            "${widget.customerData.region}, ${widget.customerData.route}",
                                                            style: GoogleFonts.inter(
                                                              fontSize: 7,
                                                              fontWeight: FontWeight.w400,
                                                              color: Colors.black,
                                                              height: 1.2,
                                                            ),
                                                          ),
                                                          const SizedBox(height: 1),
                                                          Text(
                                                            "TEL: ${widget.customerData.customerPhone}",
                                                            style: GoogleFonts.inter(
                                                              fontSize: 7,
                                                              fontWeight: FontWeight.w400,
                                                              color: Colors.black,
                                                            ),
                                                          ),
                                                          if (widget.customerData.trnNumber.isNotEmpty) ...[
                                                            const SizedBox(height: 2),
                                                            Text(
                                                              "TRN: ${widget.customerData.trnNumber}",
                                                              style: GoogleFonts.inter(
                                                                fontSize: 7.5,
                                                                fontWeight: FontWeight.w700,
                                                                color: Colors.black,
                                                              ),
                                                            ),
                                                          ],
                                                        ],
                                                      );
                                                    },
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          // Date and Invoice Number table
                                          Expanded(
                                            flex: 2,
                                            child: Consumer<SalesExecutiveProvider>(
                                                builder: (context34, salesExPro, child) {
                                                  return Column(
                                                    children: [
                                                      Table(
                                                        border: TableBorder.all(
                                                          color: grey9B9B.withOpacity(0.3),
                                                          width: 1.0,
                                                        ),
                                                        columnWidths: const {
                                                          0: FlexColumnWidth(1),
                                                          1: FlexColumnWidth(1),
                                                        },
                                                        children: [
                                                          TableRow(
                                                            children: [
                                                              TableCell(
                                                                verticalAlignment: TableCellVerticalAlignment.middle,
                                                                child: Padding(
                                                                  padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 4),
                                                                  child: Text(
                                                                    "Date",
                                                                    textAlign: TextAlign.center,
                                                                    style: GoogleFonts.inter(
                                                                      fontSize: 7.5,
                                                                      fontWeight: FontWeight.w700,
                                                                      color: Colors.black,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                              TableCell(
                                                                verticalAlignment: TableCellVerticalAlignment.middle,
                                                                child: Padding(
                                                                  padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 4),
                                                                  child: Text(
                                                                    "Invoice #",
                                                                    textAlign: TextAlign.center,
                                                                    style: GoogleFonts.inter(
                                                                      fontSize: 7.5,
                                                                      fontWeight: FontWeight.w700,
                                                                      color: Colors.black,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          TableRow(
                                                            children: [
                                                              TableCell(
                                                                verticalAlignment: TableCellVerticalAlignment.middle,
                                                                child: Padding(
                                                                  padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
                                                                  child: Text(
                                                                    outputDateFormat.format(DateTime.now()),
                                                                    textAlign: TextAlign.center,
                                                                    style: GoogleFonts.inter(
                                                                      fontSize: 7.5,
                                                                      fontWeight: FontWeight.w500,
                                                                      color: Colors.black,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                              TableCell(
                                                                verticalAlignment: TableCellVerticalAlignment.middle,
                                                                child: Padding(
                                                                  padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
                                                                  child: Text(
                                                                    '${widget.customerData.route}_${widget.docId}',
                                                                    textAlign: TextAlign.center,
                                                                    style: GoogleFonts.inter(
                                                                      fontSize: 7,
                                                                      fontWeight: FontWeight.w500,
                                                                      color: Colors.black,
                                                                    ),
                                                                    maxLines: 1,
                                                                    overflow: TextOverflow.ellipsis,
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  );
                                                }),
                                          ),
                                        ],
                                      ),

                                      sizedBoxHT10,
                                      ///table for items
                                      _buildInvoiceTableAndDetails(widget.items),
                                    ],
                                  ),
                                ),
                              ):
                              /// delivery note
                              AspectRatio(
                                aspectRatio: 1 / 1.43,
                                child: Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 20),
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    // Background color of the container
                                    boxShadow: [
                                      BoxShadow(
                                        color: Color(0x1A000000),
                                        // Matches #0000001A
                                        offset: Offset(0, 0),
                                        // No horizontal or vertical offset
                                        blurRadius: 6,
                                        // Creates a 6px blur
                                        spreadRadius: 0, // No spread
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    children: [
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Image.asset(
                                                "assets/images/agitha.png",
                                                width: 90,
                                                height: 50,
                                                fit: BoxFit.contain,
                                              ),
                                              const SizedBox(width: 8),
                                              Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    "RIVIERE MINERAL WATER DESALINATION\nAND FILLING FACTORY - L.L.C - S.P.C",
                                                    style: GoogleFonts.inter(
                                                      fontSize: 7,
                                                      fontWeight: FontWeight.w800,
                                                      color: Colors.black,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 2),
                                                  RichText(
                                                    text: TextSpan(
                                                      style: GoogleFonts.inter(
                                                        fontSize: 6,
                                                        fontWeight: FontWeight.w500,
                                                        color: Colors.black,
                                                        height: 1.4,
                                                      ),
                                                      children: [
                                                        const TextSpan(
                                                          text: "Plot No 504, ICAD 1, Mussaffah, 9745, Abu Dhabi\n"
                                                              "Tel: +9712500280\n"
                                                              "email: accounts.riviere@agthia.com\n",
                                                        ),
                                                        TextSpan(
                                                          text: "TRN: 100264623800003",
                                                          style: GoogleFonts.inter(
                                                            fontSize: 6.5,
                                                            fontWeight: FontWeight.w800,
                                                            color: Colors.black,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                          Text(
                                            "Delivery Note",
                                            style: GoogleFonts.inter(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w800,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ],
                                      ),
                                      sizedBoxHT10,
                                      Divider(
                                        color:
                                        grey9B9B.withOpacity(0.5),
                                      ),
                                      sizedBoxHT5,

                                      ///bill to and invoice details row
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          // Bill to container
                                          Expanded(
                                            flex: 3,
                                            child: Container(
                                              // height: height / 8,
                                              padding: const EdgeInsets.all(10),
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius: BorderRadius.circular(6),
                                                border: Border.all(
                                                  color: grey9B9B.withOpacity(0.3),
                                                  width: 1,
                                                ),
                                              ),
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    "Bill to:",
                                                    style: GoogleFonts.inter(
                                                      fontSize: 9,
                                                      color: Colors.black,
                                                      fontWeight: FontWeight.w600,
                                                    ),
                                                  ),
                                                  sizedBoxHT3,
                                                  Consumer<SalesExecutiveProvider>(
                                                      builder: (context34, salesExPro, child) {
                                                        return Column(
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          children: [
                                                            Text(
                                                              widget.customerData.customerName,
                                                              style: GoogleFonts.inter(
                                                                fontSize: 9,
                                                                color: Colors.black,
                                                                fontWeight: FontWeight.w500,
                                                              ),
                                                            ),
                                                            Row(
                                                              children: [
                                                                Text(
                                                                  "${widget.customerData.buildingName}, ${widget.customerData.buildingNumber}",
                                                                  style: GoogleFonts.inter(
                                                                    fontSize: 9,
                                                                    color: Colors.black,
                                                                    fontWeight: FontWeight.w400,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                            Text(
                                                              "TEL: ${widget.customerData.customerPhone}",
                                                              style: GoogleFonts.inter(
                                                                fontSize: 9,
                                                                color: Colors.black,
                                                                fontWeight: FontWeight.w400,
                                                              ),
                                                            ),
                                                            Text(
                                                              "${widget.customerData.region}, ${widget.customerData.route}",
                                                              style: GoogleFonts.inter(
                                                                fontSize: 9,
                                                                color: Colors.black,
                                                                fontWeight: FontWeight.w400,
                                                              ),
                                                            ),
                                                            // sizedBoxHT3,

                                                            Text(
                                                              "${widget.customerData.location}, ${widget.customerData.mainRoad}",
                                                              style: GoogleFonts.inter(
                                                                fontSize: 9,
                                                                color: Colors.black,
                                                                fontWeight: FontWeight.w400,
                                                              ),
                                                            ),
                                                            // sizedBoxHT5,
                                                            if(widget.customerData.trnNumber.isNotEmpty)

                                                              Text(
                                                                "TRN : ${widget.customerData.trnNumber}",
                                                                style: const TextStyle(
                                                                  fontSize: 9,
                                                                  color: Colors.black,
                                                                ),
                                                              ),

                                                          ],
                                                        );
                                                      }),
                                                ],
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          // Date and Invoice Number table
                                          Expanded(
                                            flex: 2,
                                            child: Consumer<SalesExecutiveProvider>(
                                                builder: (context34, salesExPro, child) {
                                                  return Column(
                                                    children: [
                                                      Table(
                                                        border: TableBorder.all(
                                                          color: grey9B9B.withOpacity(0.3),
                                                          width: 1.0,
                                                        ),
                                                        columnWidths: const {
                                                          0: FlexColumnWidth(1),
                                                          1: FlexColumnWidth(1),
                                                        },
                                                        children: [
                                                          TableRow(
                                                            children: [
                                                              TableCell(
                                                                verticalAlignment: TableCellVerticalAlignment.middle,
                                                                child: Padding(
                                                                  padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 4),
                                                                  child: Text(
                                                                    "Date",
                                                                    textAlign: TextAlign.center,
                                                                    style: GoogleFonts.inter(
                                                                      fontSize: 7.5,
                                                                      fontWeight: FontWeight.w700,
                                                                      color: Colors.black,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                              TableCell(
                                                                verticalAlignment: TableCellVerticalAlignment.middle,
                                                                child: Padding(
                                                                  padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 4),
                                                                  child: Text(
                                                                    "Delivery Note #",
                                                                    textAlign: TextAlign.center,
                                                                    style: GoogleFonts.inter(
                                                                      fontSize: 7.5,
                                                                      fontWeight: FontWeight.w700,
                                                                      color: Colors.black,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          TableRow(
                                                            children: [
                                                              TableCell(
                                                                verticalAlignment: TableCellVerticalAlignment.middle,
                                                                child: Padding(
                                                                  padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
                                                                  child: Text(
                                                                    outputDateFormat.format(DateTime.now()),
                                                                    textAlign: TextAlign.center,
                                                                    style: GoogleFonts.inter(
                                                                      fontSize: 7.5,
                                                                      fontWeight: FontWeight.w500,
                                                                      color: Colors.black,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                              TableCell(
                                                                verticalAlignment: TableCellVerticalAlignment.middle,
                                                                child: Padding(
                                                                  padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
                                                                  child: Text(
                                                                    '${widget.customerData.route}_${widget.docId}',
                                                                    textAlign: TextAlign.center,
                                                                    style: GoogleFonts.inter(
                                                                      fontSize: 7,
                                                                      fontWeight: FontWeight.w500,
                                                                      color: Colors.black,
                                                                    ),
                                                                    maxLines: 1,
                                                                    overflow: TextOverflow.ellipsis,
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ],
                                                      ),
                                                      const SizedBox(height: 8),
                                                      Table(
                                                        border: TableBorder.all(
                                                          color: grey9B9B.withOpacity(0.3),
                                                          width: 1.0,
                                                        ),
                                                        columnWidths: const {
                                                          0: FlexColumnWidth(1),
                                                          1: FlexColumnWidth(1),
                                                        },
                                                        children: [
                                                          TableRow(
                                                            children: [
                                                              TableCell(
                                                                verticalAlignment: TableCellVerticalAlignment.middle,
                                                                child: Padding(
                                                                  padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 4),
                                                                  child: Text(
                                                                    "P.O.Number",
                                                                    textAlign: TextAlign.center,
                                                                    style: GoogleFonts.inter(
                                                                      fontSize: 7.5,
                                                                      fontWeight: FontWeight.w700,
                                                                      color: Colors.black,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                              TableCell(
                                                                verticalAlignment: TableCellVerticalAlignment.middle,
                                                                child: Padding(
                                                                  padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 4),
                                                                  child: Text(
                                                                    "Terms",
                                                                    textAlign: TextAlign.center,
                                                                    style: GoogleFonts.inter(
                                                                      fontSize: 7.5,
                                                                      fontWeight: FontWeight.w700,
                                                                      color: Colors.black,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          TableRow(
                                                            children: [
                                                              TableCell(
                                                                verticalAlignment: TableCellVerticalAlignment.middle,
                                                                child: Padding(
                                                                  padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
                                                                  child: Text(
                                                                    widget.customerData.poNumber!,
                                                                    textAlign: TextAlign.center,
                                                                    style: GoogleFonts.inter(
                                                                      fontSize: 7.5,
                                                                      fontWeight: FontWeight.w500,
                                                                      color: Colors.black,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                              TableCell(
                                                                verticalAlignment: TableCellVerticalAlignment.middle,
                                                                child: Padding(
                                                                  padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
                                                                  child: Text(
                                                                    "Credit",
                                                                    textAlign: TextAlign.center,
                                                                    style: GoogleFonts.inter(
                                                                      fontSize: 7.5,
                                                                      fontWeight: FontWeight.w500,
                                                                      color: Colors.black,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  );
                                                }),
                                          ),
                                        ],
                                      ),

                                      sizedBoxHT10,
                                      _buildInvoiceTableAndDetails(widget.items),
                                    ],
                                  ),
                                ),
                              );
                                }
                              )
                                  :
                              ///foc included
                              ServiceAgreementContainer(
                                customerData: widget.customerData,
                                totalAmount: widget.totalAmount,
                                userPhone: widget.userPhone,
                                items: widget.agreementItems,
                                docId: widget.docId,
                                agreementId: widget.agreementId,
                              ),
                            ],
                          )
                              : AspectRatio(
                            aspectRatio: 1 / 1.43,
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 20),
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                // Background color of the container
                                boxShadow: [
                                  BoxShadow(
                                    color: Color(0x1A000000),
                                    // Matches #0000001A
                                    offset: Offset(0, 0),
                                    // No horizontal or vertical offset
                                    blurRadius: 6,
                                    // Creates a 6px blur
                                    spreadRadius: 0, // No spread
                                  ),
                                ],
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Image.asset(
                                            "assets/images/agitha.png",
                                            width: 90,
                                            height: 50,
                                            fit: BoxFit.contain,
                                          ),
                                          const SizedBox(width: 8),
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                "RIVIERE MINERAL WATER DESALINATION\nAND FILLING FACTORY - L.L.C - S.P.C",
                                                style: GoogleFonts.inter(
                                                  fontSize: 7,
                                                  fontWeight: FontWeight.w800,
                                                  color: Colors.black,
                                                ),
                                              ),
                                              const SizedBox(height: 2),
                                              RichText(
                                                text: TextSpan(
                                                  style: GoogleFonts.inter(
                                                    fontSize: 6,
                                                    fontWeight: FontWeight.w500,
                                                    color: Colors.black,
                                                    height: 1.4,
                                                  ),
                                                  children: [
                                                    const TextSpan(
                                                      text: "Plot No 504, ICAD 1, Mussaffah, 9745, Abu Dhabi\n"
                                                          "Tel: +9712500280\n"
                                                          "email: accounts.riviere@agthia.com\n",
                                                    ),
                                                    TextSpan(
                                                      text: "TRN: 100264623800003",
                                                      style: GoogleFonts.inter(
                                                        fontSize: 6.5,
                                                        fontWeight: FontWeight.w800,
                                                        color: Colors.black,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      Text(
                                        "Tax Invoice",
                                        style: GoogleFonts.inter(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w800,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                  sizedBoxHT10,
                                  Divider(
                                    color: grey9B9B.withOpacity(0.5),
                                  ),
                                  sizedBoxHT5,
                                  // Bill to + Date/Invoice# row — matches shared PDF layout
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      // Bill to container
                                      Expanded(
                                        flex: 3,
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              width: double.infinity,
                                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                              decoration: BoxDecoration(
                                                color: Colors.grey.shade100,
                                                border: Border.all(color: grey9B9B.withOpacity(0.3)),
                                                borderRadius: BorderRadius.circular(4),
                                              ),
                                              child: Text(
                                                "Bill to:",
                                                style: GoogleFonts.inter(
                                                  fontSize: 7.5,
                                                  fontWeight: FontWeight.w700,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ),
                                            Container(
                                              width: double.infinity,
                                              padding: const EdgeInsets.all(8),
                                              decoration: BoxDecoration(
                                                border: Border.all(color: grey9B9B.withOpacity(0.3)),
                                                borderRadius: const BorderRadius.only(
                                                  bottomLeft: Radius.circular(4),
                                                  bottomRight: Radius.circular(4),
                                                ),
                                                color: Colors.white,
                                              ),
                                              child: Consumer<SalesExecutiveProvider>(
                                                builder: (context34, salesExPro, child) {
                                                  return Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      Text(
                                                        widget.customerData.customerName,
                                                        style: GoogleFonts.inter(
                                                          fontSize: 8,
                                                          fontWeight: FontWeight.w700,
                                                          color: Colors.black,
                                                        ),
                                                      ),
                                                      const SizedBox(height: 2),
                                                      Text(
                                                        "${widget.customerData.buildingName}, ${widget.customerData.buildingNumber}",
                                                        style: GoogleFonts.inter(
                                                          fontSize: 7,
                                                          fontWeight: FontWeight.w400,
                                                          color: Colors.black,
                                                        ),
                                                      ),
                                                      Text(
                                                        "TEL: ${widget.customerData.customerPhone}",
                                                        style: GoogleFonts.inter(
                                                          fontSize: 7,
                                                          fontWeight: FontWeight.w400,
                                                          color: Colors.black,
                                                        ),
                                                      ),
                                                      Text(
                                                        widget.customerData.location,
                                                        style: GoogleFonts.inter(
                                                          fontSize: 7,
                                                          fontWeight: FontWeight.w400,
                                                          color: Colors.black,
                                                        ),
                                                      ),
                                                      if (widget.customerData.trnNumber.isNotEmpty) ...[
                                                        const SizedBox(height: 2),
                                                        Text(
                                                          "TRN: ${widget.customerData.trnNumber}",
                                                          style: GoogleFonts.inter(
                                                            fontSize: 7,
                                                            fontWeight: FontWeight.w700,
                                                            color: Colors.black,
                                                          ),
                                                        ),
                                                      ],
                                                    ],
                                                  );
                                                },
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      // Date and Invoice Number table
                                      Expanded(
                                        flex: 2,
                                        child: Table(
                                          border: TableBorder.all(
                                            color: grey9B9B.withOpacity(0.3),
                                            width: 0.8,
                                          ),
                                          columnWidths: const {
                                            0: FlexColumnWidth(1),
                                            1: FlexColumnWidth(1),
                                          },
                                          children: [
                                            TableRow(
                                              decoration: BoxDecoration(color: Colors.grey.shade100),
                                              children: [
                                                TableCell(
                                                  verticalAlignment: TableCellVerticalAlignment.middle,
                                                  child: Padding(
                                                    padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 4),
                                                    child: Text(
                                                      "Date",
                                                      textAlign: TextAlign.center,
                                                      style: GoogleFonts.inter(
                                                        fontSize: 7,
                                                        fontWeight: FontWeight.w700,
                                                        color: Colors.black,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                TableCell(
                                                  verticalAlignment: TableCellVerticalAlignment.middle,
                                                  child: Padding(
                                                    padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 4),
                                                    child: Text(
                                                      "Invoice Number",
                                                      textAlign: TextAlign.center,
                                                      style: GoogleFonts.inter(
                                                        fontSize: 7,
                                                        fontWeight: FontWeight.w700,
                                                        color: Colors.black,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            TableRow(
                                              children: [
                                                TableCell(
                                                  verticalAlignment: TableCellVerticalAlignment.middle,
                                                  child: Padding(
                                                    padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
                                                    child: Text(
                                                      outputDateTimeInvoiceFormat.format(DateTime.now()),
                                                      textAlign: TextAlign.center,
                                                      style: GoogleFonts.inter(
                                                        fontSize: 7,
                                                        fontWeight: FontWeight.w500,
                                                        color: Colors.black,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                TableCell(
                                                  verticalAlignment: TableCellVerticalAlignment.middle,
                                                  child: Padding(
                                                    padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
                                                    child: Text(
                                                      '${widget.customerData.route}_${widget.docId}',
                                                      textAlign: TextAlign.center,
                                                      style: GoogleFonts.inter(
                                                        fontSize: 7,
                                                        fontWeight: FontWeight.w500,
                                                        color: Colors.black,
                                                      ),
                                                      maxLines: 2,
                                                      overflow: TextOverflow.ellipsis,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  _buildInvoiceTableAndDetails(widget.items),
                                ],
                              ),
                            ),
                          ),
                          // provider.isAccessoryGenerated
                          provider.isAccessoryGenerated &&
                              widget.items.any((item) => (item['quantity'] is num ? item['quantity'].toDouble() : double.tryParse(item['quantity'].toString()) ?? 0) > 0)
                              ?  Padding(
                            padding:
                            const EdgeInsets.symmetric(vertical: 15.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CustomIconButton(
                                  index: 1,
                                  onTap: () {
                                    provider.updateIndex(1);
                                  },
                                  icon: Icons.keyboard_arrow_left,
                                ),
                                sizedBoxWT15,
                                CustomIconButton(
                                  index: 0,
                                  onTap: () {
                                    provider.updateIndex(0);
                                  },
                                  icon: Icons.keyboard_arrow_right,
                                ),
                              ],
                            ),
                          )
                              : const SizedBox.shrink()
                        ],
                      );
                    }),
              ],
            ),
          ),
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Row(
              children: [
                Expanded(
                  child: Consumer<SalesExecutiveProvider>(
                      builder: (context12, provider, child) {
                        return Consumer<ServiceAgreementProviderForSE>(
                            builder: (context15, seProvider, child) {
          
                              return provider.isDownloading
                                  ? Container(
                                height: 30,
                                alignment: Alignment.center,
                                child: const Padding(
                                  padding: EdgeInsets.only(right: 15),
                                  child: SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(
                                        color: blue0DED,
                                      )),
                                ),
                              )
                                  : SecondaryButton_Widget(
                                fontSize: 13,
                                // text:seProvider.selectedIndex == 1? "Share Tax Invoice":"Share Agreement",
                                text:"Share",
                                onPressed: () async {
                                  if (provider.isDownloading) {
                                    showCustomSnackBar(context);
                                    return; // Exit if already processing
                                  }
                                  provider.downloadLoaderOn();
                                  // Show Delivery Note if customer is an approved credit customer (from bill data)
                                  // Use route_docId format to match how bill data is stored
                                  final salesmanPro = Provider.of<SalesManProvider>(context, listen: false);
                                  final String billId = "${widget.customerData.route}_${widget.docId}";
                                  final bool showDeliveryNote = getCreditCustomerStatus(salesmanPro, billId) == "YES";
          
                                  final font       = await PdfGoogleFonts.interRegular();
                                  final fontBold   = await PdfGoogleFonts.interBold();
                                  final fontMedium = await PdfGoogleFonts.interMedium();
                                  final logoImage  = (await rootBundle.load('assets/images/agitha.png')).buffer.asUint8List();
                                  final backImage  = (await rootBundle.load('assets/invoice_backside.png')).buffer.asUint8List();

          
                                  // if(seProvider.isAccessoryGenerated){
                                  final bool hasInvoiceItems = widget.items.any((item) =>
                                  (item['quantity'] is num
                                      ? item['quantity'].toDouble()
                                      : double.tryParse(item['quantity'].toString()) ?? 0) > 0);
                                  // final List<Map<String, dynamic>> filteredItems = widget.items.where((item) {
                                  //   double qty = (item['quantity'] is num)
                                  //       ? item['quantity'].toDouble()
                                  //       : double.tryParse(item['quantity'].toString()) ?? 0;
                                  //   return qty > 0;
                                  // }).toList();
                                  final List<Map<String, dynamic>> filteredItems = widget.items.where((item) {
                                    double qty = (item['quantity'] is num)
                                        ? item['quantity'].toDouble()
                                        : double.tryParse(item['quantity'].toString()) ?? 0;
                                    if ((item['name'] ?? '').toString().toLowerCase().contains('five gallon') &&
                                        (item['type'] ?? '').toString().toLowerCase() == 'deposit') return false;
                                    if (item['productStatus'] == "COUPON_PRODUCT") return false;
                                    return qty > 0;
                                  }).toList();
                                  if(seProvider.isAccessoryGenerated && hasInvoiceItems){
                                    print("22222222222");
                                    final pdf = pw.Document();
                                    pdf.addPage(
                                      pw.Page(
                                        pageFormat: PdfPageFormat.a4,
                                        build: (_) => InvoicePDFGenerator.buildPage(
                                          font: font,
                                          fontBold: fontBold,
                                          fontMedium: fontMedium,
                                          logoImage: logoImage,
                                          customerName: widget.customerData.customerName,
                                          address: '${widget.customerData.region}, Route ${widget.customerData.route}, ${widget.customerData.buildingName},${widget.customerData.buildingNumber},',
                                          buildingName: widget.customerData.buildingName,
                                          buildingNumber: widget.customerData.buildingNumber,
                                          floorNumber: widget.customerData.floor,
                                          roomNumber: widget.customerData.roomNumber,
                                          phone: widget.customerData.customerPhone,
                                          email: widget.customerData.email,
                                          refNo: widget.customerData.customerId.substring(widget.customerData.customerId.length - 3),
                                          date: provider.outputDateFormat.format(widget.customerData.createdAt!),
                                          serviceDay: widget.customerData.serviceDay.join(", "),
                                          salesExecutive: widget.customerData.serviceDay.join(", "),
                                          paymentType: widget.customerData.paymentType.join(", ").toUpperCase(),
                                          items: filteredItems,
                                          totalAmount: widget.totalAmount,
                                          route: widget.customerData.route,
                                          billid: widget.docId,
                                          region: widget.customerData.region,
                                          showDeliveryNote: showDeliveryNote,
                                          poNumber: widget.customerData.poNumber,
                                          trnNumber: widget.customerData.trnNumber,
                                          taxCategory: widget.customerData.customerTaxCategory ?? "EXCLUDING",
                                        ),
                                      ),
                                    );
                                    pdf.addPage(
                                      pw.Page(
                                        pageFormat: PdfPageFormat.a4,
                                        build: (_) => AgreementPDFGenerator.buildPage(
                                          font: font,
                                          fontBold: fontBold,
                                          fontMedium: fontMedium,
                                          logoImage: logoImage,
                                          customerName: widget.customerData.customerName,
                                          address: '${widget.customerData.region}, Route ${widget.customerData.route}, ${widget.customerData.buildingName},${widget.customerData.buildingNumber},',
                                          buildingName: widget.customerData.buildingName,
                                          buildingNumber: widget.customerData.buildingNumber,
                                          floorNumber: widget.customerData.floor,
                                          roomNumber: widget.customerData.roomNumber,
                                          phone: widget.customerData.customerPhone,
                                          staffPhone: widget.staffPhone,
                                          email: widget.customerData.email,
                                          refNo: widget.customerData.customerId.substring(widget.customerData.customerId.length - 3),
                                          date: provider.outputDateFormat.format(widget.customerData.createdAt!),
                                          serviceDay: widget.customerData.serviceDay.join(", "),
                                          salesExecutive: widget.customerData.serviceDay.join(", "),
                                          paymentType: widget.customerData.paymentType.join(", ").toUpperCase(),
                                          items: widget.agreementItems.where((item) {
                                            final name = item['name']?.toString().toLowerCase() ?? '';
                                            final status = (item['PRODUCT_STATUS'] ?? item['productStatus'] ?? '').toString();
                                            return !name.contains('coupon') || name.contains('cooler') || name.contains('dispenser') || status == "COUPON_PRODUCT";
                                          }).toList(),
                                          totalAmount: widget.agreementItems.where((item) {
                                            final name = item['name']?.toString().toLowerCase() ?? '';
                                            final status = (item['PRODUCT_STATUS'] ?? item['productStatus'] ?? '').toString();
                                            return !name.contains('coupon') || name.contains('cooler') || name.contains('dispenser') || status == "COUPON_PRODUCT";
                                          }).fold(0.0, (price, item) => price + (double.tryParse(item['amount'].toString()) ?? 0.0)),
                                          route: widget.customerData.route,
                                          billid: widget.docId,
                                          region: widget.customerData.region,
                                          agreementID: widget.agreementId,
                                          context: context,
                                        ),
                                      ),
                                    );
                                    pdf.addPage(
                                      pw.Page(
                                        pageFormat: PdfPageFormat.a4,
                                        build: (pw.Context context) {
                                          return pw.Container(
                                            width: double.infinity,
                                            padding: const pw.EdgeInsets.symmetric(horizontal: 15, vertical: 20),
                                            decoration: pw.BoxDecoration(
                                              image: pw.DecorationImage(
                                                image: pw.MemoryImage(backImage),
                                                fit: pw.BoxFit.cover,
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    );
          
                                    final mergedBytes = await pdf.save();
                                    final fileName = 'agreement_invoice_${Random().nextInt(99)}.pdf';
                                    await Printing.sharePdf(bytes: mergedBytes, filename: fileName);
                                    provider.downloadLoaderOff();
                                  }
                                  else if(seProvider.isAccessoryGenerated && !hasInvoiceItems){

                                    print("44444444444444");
                                    final pdf = pw.Document();
                                    pdf.addPage(
                                      pw.Page(
                                        pageFormat: PdfPageFormat.a4,
                                        build: (_) => AgreementPDFGenerator.buildPage(
                                          font: font,
                                          fontBold: fontBold,
                                          fontMedium: fontMedium,
                                          logoImage: logoImage,
                                          customerName: widget.customerData.customerName,
                                          address: '${widget.customerData.region}, Route ${widget.customerData.route}, ${widget.customerData.buildingName},${widget.customerData.buildingNumber},',
                                          buildingName: widget.customerData.buildingName,
                                          buildingNumber: widget.customerData.buildingNumber,
                                          floorNumber: widget.customerData.floor,
                                          roomNumber: widget.customerData.roomNumber,
                                          phone: widget.customerData.customerPhone,
                                          staffPhone: widget.staffPhone,
                                          email: widget.customerData.email,
                                          refNo: widget.customerData.customerId.substring(widget.customerData.customerId.length - 3),
                                          date: provider.outputDateFormat.format(widget.customerData.createdAt!),
                                          serviceDay: widget.customerData.serviceDay.join(','),
                                          salesExecutive: widget.customerData.serviceDay.join(','),
                                          paymentType: widget.customerData.paymentType.join(", ").toUpperCase(),
                                          items: widget.agreementItems.where((item) {
                                            final name = item['name']?.toString().toLowerCase() ?? '';
                                            final status = (item['PRODUCT_STATUS'] ?? item['productStatus'] ?? '').toString();
                                            return !name.contains('coupon') || name.contains('cooler') || name.contains('dispenser') || status == "COUPON_PRODUCT";
                                          }).toList(),
                                          totalAmount: widget.agreementItems.where((item) {
                                            final name = item['name']?.toString().toLowerCase() ?? '';
                                            final status = (item['PRODUCT_STATUS'] ?? item['productStatus'] ?? '').toString();
                                            return !name.contains('coupon') || name.contains('cooler') || name.contains('dispenser') || status == "COUPON_PRODUCT";
                                          }).fold(0.0, (price, item) => price + (double.tryParse(item['amount'].toString()) ?? 0.0)),
                                          route: widget.customerData.route,
                                          billid: widget.docId,
                                          region: widget.customerData.region,
                                          agreementID: widget.agreementId,
                                          context: context,
                                        ),
                                      ),
                                    );
                                    final mergedBytes = await pdf.save();
                                    final fileName = 'agreement_${Random().nextInt(99)}.pdf';
                                    await Printing.sharePdf(bytes: mergedBytes, filename: fileName);
                                    provider.downloadLoaderOff();
                                  }
                                  else{
                                    print("33333333333333");
                                    final pdfBytes = await   InvoicePDFGenerator.generateInvoicePDF(  // Static call
                                      customerName: widget.customerData.customerName,
                                      address: '${widget.customerData.region}, Route ${widget.customerData.route}, ${widget.customerData.buildingName},${widget.customerData.buildingNumber},',
                                      buildingName: widget.customerData.buildingName,
                                      buildingNumber: widget.customerData.buildingNumber,
                                      floorNumber: widget.customerData.floor,
                                      roomNumber: widget.customerData.roomNumber,
                                      phone: widget.customerData.customerPhone,
                                      email: widget.customerData.email,
                                      refNo: widget.customerData.customerId.substring(widget.customerData.customerId.length - 3),
                                      date: provider.outputDateFormat.format(widget.customerData.createdAt!),
                                      serviceDay: widget.customerData.serviceDay.join(", "),
                                      salesExecutive: widget.customerData.serviceDay.join(", "),
                                      paymentType: widget.customerData.paymentType.join(", ").toUpperCase(),
                                      items: filteredItems,
                                      totalAmount: filteredItems.fold<double>(0.0, (sum, item) {
                                        double quantity = (item['quantity'] is num)
                                            ? item['quantity'].toDouble()
                                            : double.tryParse(item['quantity'].toString()) ?? 0;
                                        double rate = (item['rate'] is num)
                                            ? item['rate'].toDouble()
                                            : double.tryParse(item['rate'].toString()) ?? 0;
                                        return sum + (quantity * rate);
                                      }),
                                      route: widget.customerData.route,
                                      billid: widget.docId,
                                      region: widget.customerData.region, context: context,
                                      model: widget.customerData,
          
                                    );
                                    var random = Random();
                                    int randomNumber = random.nextInt(99);
                                    String filename = 'invoice_$randomNumber.pdf';
                                    await Printing.sharePdf(bytes: pdfBytes, filename: filename);
                                  }
          
          
          
          
                                },
                              );
                            }
                        );
                      }),
                ),
                sizedBoxWT10,
                Expanded(
                  child: Consumer2<SalesManProvider,SalesExecutiveProvider>(
                      builder: (context34,salesmanPro,salesExPro,child) {
                        return PrimaryButton_Widget(
                          text: "Home",
                          onPressed: () async {
                            final userData = await salesmanPro.getUserData();
                            print('${userData["job_role"]} JOB ROLE ');
                            if (userData["job_role"] == "Sales Executive") {
                              DateTime day = DateTime.now();
                              DateTime firstDate = DateTime(day.year, day.month, day.day);
                              DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                              salesExPro.fetchEnquiries(widget.userId,"SAVED",widget.regionId,salesExPro.selectedRoute,firstDate,endDate);
                              pushAndRemoveUntil(
                                  BottomNavigation(
                                    userId: widget.userId,
                                    userName: widget.userName,
                                    userPhone: widget.userPhone,
                                    region: widget.region,
                                    regionId: widget.regionId,
                                  ),
                                  context);
                            }else if (userData["job_role"] == "Driver") {
                              pushAndRemoveUntil(
                                  NavBarScreen_Driver(
                                    userPhone: widget.userPhone,
                                    userId: widget.userId,
                                    userName: widget.userName, userRouteNumber:salesExPro.selectedRoute,
                                    userRegionId: widget.regionId, userRegion: widget.region,
                                    userDesignation: 'Driver', userRouteId:userData["routeId"]??"" ,
                                  ),
                                  context);
                            } else {
                              DateTime day = DateTime.now();
                              DateTime firstDate = DateTime(day.year, day.month, day.day);
                              DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                              salesExPro.fetchEnquiries(widget.userId,"SAVED",widget.regionId,salesExPro.selectedRoute,firstDate,endDate);
                              pushAndRemoveUntil(
                                  NavBarScreenForSaleMan(
                                    userId: widget.userId,
                                    userName: widget.userName,
                                    userPhone: widget.userPhone,
                                    region: widget.region,
                                    regionId: widget.regionId,
                                    route: widget.route, userDesignation: 'Salesman', routeId: userData["routeId"]??"",
                                  ),
                                  context);
                            }
                          },
                        );
                      }
                  ),
                ),
          
               ],
            ),
          ),
        ),
          );
        },
      ),
    );
  }

  Widget _buildInvoiceTableAndDetails(List<Map<String, dynamic>> rawItems) {
    final _headerStyle = GoogleFonts.inter(
      fontSize: 6.5,
      fontWeight: FontWeight.w700,
      color: Colors.black,
    );
    final _cellStyle = GoogleFonts.inter(
      fontSize: 6.5,
      fontWeight: FontWeight.w500,
      color: Colors.black,
    );

    // Filter items
    final List<Map<String, dynamic>> filteredItems = rawItems.where((item) {
      double qty = (item['quantity'] is num)
          ? item['quantity'].toDouble()
          : double.tryParse(item['quantity'].toString()) ?? 0;
      if ((item['name'] ?? '').toString().toLowerCase().contains('five gallon') &&
          (item['type'] ?? '').toString().toLowerCase() == 'deposit') return false;
      if (item['productStatus'] == "COUPON_PRODUCT") return false;
      return qty > 0;
    }).toList();

    // Helper to extract UOM from product name
    String getUom(String productName) {
      final name = productName.toLowerCase();
      final regExp = RegExp(r'\((\d+)\s*pcs?\)');
      final match = regExp.firstMatch(name);
      if (match != null) {
        return '${match.group(1)} PCS'.toUpperCase();
      }
      return '1 PCS';
    }

    double subtotal = 0;
    double vatTotal = 0;
    for (var item in filteredItems) {
      double quantity = (item['quantity'] is num)
          ? item['quantity'].toDouble()
          : double.tryParse(item['quantity'].toString()) ?? 0;
      double rate = (item['rate'] is num)
          ? item['rate'].toDouble()
          : double.tryParse(item['rate'].toString()) ?? 0;
      double unitPrice = widget.customerData.customerTaxCategory == "INCLUDING" ? rate / 1.05 : rate;
      double grossAmount = quantity * unitPrice;
      double vatAmount = grossAmount * 0.05;
      subtotal += grossAmount;
      vatTotal += vatAmount;
    }
    double netTotal = subtotal + vatTotal;

    return Expanded(
      child: Column(
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: Colors.grey.shade300, width: 0.5),
              ),
              child: SingleChildScrollView(
                child: DataTable(
                  border: TableBorder(
                    verticalInside: BorderSide(color: Colors.grey.shade300, width: 0.5),
                  ),
                  columnSpacing: 4,
                  horizontalMargin: 4,
                  dataRowMinHeight: 12,
                  dataRowMaxHeight: 22,
                  headingRowHeight: 28,
                  headingRowColor: MaterialStateColor.resolveWith((states) => Colors.grey.shade100),
                  dividerThickness: 0.5,
                  showBottomBorder: true,
                  columns: [
                    DataColumn(label: Center(child: Text("S.No", textAlign: TextAlign.center, style: _headerStyle))),
                    DataColumn(label: Center(child: Text("Description", textAlign: TextAlign.center, style: _headerStyle))),
                    DataColumn(label: Center(child: Text("UOM", textAlign: TextAlign.center, style: _headerStyle))),
                    DataColumn(label: Center(child: Text("Quantity", textAlign: TextAlign.center, style: _headerStyle))),
                    DataColumn(label: Center(child: Text("Price\n(AED)", textAlign: TextAlign.center, style: _headerStyle))),
                    DataColumn(label: Center(child: Text("Taxable\nValue\n(AED)", textAlign: TextAlign.center, style: _headerStyle))),
                    DataColumn(label: Center(child: Text("Vat Rate\n(AED)", textAlign: TextAlign.center, style: _headerStyle))),
                    DataColumn(label: Center(child: Text("VAT Amt.\n(AED)", textAlign: TextAlign.center, style: _headerStyle))),
                    DataColumn(label: Center(child: Text("Total\nAmount\n(AED)", textAlign: TextAlign.center, style: _headerStyle))),
                  ],
                  rows: filteredItems.asMap().entries.map((entry) {
                    int index = entry.key;
                    var item = entry.value;
                    double quantity = (item['quantity'] is num)
                        ? item['quantity'].toDouble()
                        : double.tryParse(item['quantity'].toString()) ?? 0;
                    double rate = (item['rate'] is num)
                        ? item['rate'].toDouble()
                        : double.tryParse(item['rate'].toString()) ?? 0;
                    double unitPrice = widget.customerData.customerTaxCategory == "INCLUDING" ? rate / 1.05 : rate;
                    double grossAmount = quantity * unitPrice;
                    double vatPercentage = 5.0;
                    double vatAmount = grossAmount * 0.05;
                    double netAmount = grossAmount + vatAmount;

                    String productName = item['name'] ?? '';
                    String uomStr = item['uom'] ?? item['UOM'] ?? getUom(productName);

                    return DataRow(
                      cells: [
                        DataCell(Center(child: Text("${index + 1}", style: _cellStyle))),
                        DataCell(Text(productName, style: _cellStyle)),
                        DataCell(Center(child: Text(uomStr, style: _cellStyle))),
                        DataCell(Center(child: Text(quantity.toStringAsFixed(0), style: _cellStyle))),
                        DataCell(Center(child: Text(unitPrice.toStringAsFixed(4), style: _cellStyle))),
                        DataCell(Center(child: Text(grossAmount.toStringAsFixed(2), style: _cellStyle))),
                        DataCell(Center(child: Text(vatPercentage.toStringAsFixed(2), style: _cellStyle))),
                        DataCell(Center(child: Text(vatAmount.toStringAsFixed(2), style: _cellStyle))),
                        DataCell(Center(child: Text(netAmount.toStringAsFixed(2), style: _cellStyle))),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 175,
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  border: Border.all(color: grey9B9B.withOpacity(0.3)),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Please make your payments in favour of:",
                      style: GoogleFonts.inter(
                        fontSize: 5.5,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 1),
                    Text(
                      "Account Name: RIVIERE MNRL WTR DESLN&FLNG FCT LLC\n"
                      "Account Number: 0004269398061\n"
                      "Swift Code: NRAKAEAK\n"
                      "IBAN: AE330400000004269398061\n"
                      "Bank Name: RAK bank\n"
                      "Address: Abu Dhabi Branch",
                      style: GoogleFonts.inter(
                        fontSize: 5,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                        height: 1.2,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  SizedBox(
                    width: 140,
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.black, width: 0.8),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Subtotal:",
                                style: GoogleFonts.inter(
                                  fontSize: 6.5,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.black,
                                ),
                              ),
                              Text(
                                "AED ${subtotal.toStringAsFixed(2)}",
                                style: GoogleFonts.inter(
                                  fontSize: 6.5,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 4),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Rounding:",
                                style: GoogleFonts.inter(
                                  fontSize: 6.5,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.black,
                                ),
                              ),
                              Text(
                                "AED 0.00",
                                style: GoogleFonts.inter(
                                  fontSize: 6.5,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 2),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Total Before Tax:",
                                style: GoogleFonts.inter(
                                  fontSize: 6.5,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.black,
                                ),
                              ),
                              Text(
                                "AED ${subtotal.toStringAsFixed(2)}",
                                style: GoogleFonts.inter(
                                  fontSize: 6.5,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 2),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Total Tax Amount:",
                                style: GoogleFonts.inter(
                                  fontSize: 6.5,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.black,
                                ),
                              ),
                              Text(
                                "AED ${vatTotal.toStringAsFixed(2)}",
                                style: GoogleFonts.inter(
                                  fontSize: 6.5,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.black, width: 0.8),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Total Amount",
                                style: GoogleFonts.inter(
                                  fontSize: 6.5,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.black,
                                ),
                              ),
                              Text(
                                "AED ${netTotal.toStringAsFixed(2)}",
                                style: GoogleFonts.inter(
                                  fontSize: 6.5,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: 175,
                    padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black, width: 0.8),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        amountToWords(netTotal),
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(
                          fontSize: 7,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 25),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 110,
                    height: 0.8,
                    color: Colors.black,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Customer Signature",
                    style: GoogleFonts.inter(
                      fontSize: 7,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 110,
                    height: 0.8,
                    color: Colors.black,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "For Riviere Mineral Water",
                    style: GoogleFonts.inter(
                      fontSize: 7,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 2),
                  // Text(
                  //   "Carry Over: 0.00",
                  //   style: GoogleFonts.inter(
                  //     fontSize: 6,
                  //     fontWeight: FontWeight.w400,
                  //     color: Colors.black,
                  //   ),
                  // ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            children: List.generate(
              150,
              (index) => Expanded(
                child: Container(
                  color: index % 2 == 0 ? Colors.transparent : Colors.grey.shade400,
                  height: 1,
                ),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            "Note: If no comments Received from customer within 15 days, the invoice is deemed to be accepted and the amount is due as per the credit terms.",
            style: GoogleFonts.inter(
              fontSize: 6,
              color: Colors.grey.shade600,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class ServiceAgreementContainer extends StatelessWidget {
  final CustomerDetailsModel customerData;
  final double totalAmount;
  final List<Map<String, dynamic>> items;

  String userPhone;
  String docId;
  String agreementId;

  ServiceAgreementContainer(
      {super.key,
        required this.customerData,
        required this.totalAmount,
        required this.userPhone,
        required this.items,
        required this.docId,
        required this.agreementId,
      });

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    final filteredItems = items.where((item) {
      final name = (item['name'] ?? item['NAME'] ?? '').toString().toLowerCase();
      final quantity = (item['quantity'] ?? item['QUANTITY'] ?? 0);
      final qty = (quantity is num) ? quantity.toDouble() : (double.tryParse(quantity.toString()) ?? 0);

      final status = (item['PRODUCT_STATUS'] ?? item['productStatus'] ?? '').toString();
      return qty > 0 && (
          !name.contains('coupon') ||
          name.contains('cooler') ||
          name.contains('dispenser') ||
          status == "COUPON_PRODUCT"
      );
    }).toList();

    return AspectRatio(
      aspectRatio: 1 / 1.43,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
        decoration: const BoxDecoration(
          color: Colors.white, // Background color of the container
          gradient: LinearGradient(
            colors: [Colors.white, Colors.white],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Color(0x1A000000), // Matches #0000001A
              offset: Offset(0, 0), // No horizontal or vertical offset
              blurRadius: 6, // Creates a 6px blur
              spreadRadius: 0, // No spread
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(
                      "assets/images/agitha.png",
                      width: 50,
                      height: 50,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(
                      height: 2,
                    ),
                    Text(
                      "Mineral-Water",
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(
                      height: 3,
                    ),
                    Text(
                      "Inside (ICAD - Building #504 - Al Jazair St - 1)",
                      style: GoogleFonts.inter(
                        fontSize: 7,
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      "Toll Free 800 50005",
                      style: GoogleFonts.inter(
                        fontSize: 8,
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      "email: info@rivierawater.com",
                      style: GoogleFonts.inter(
                        fontSize: 8,
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    )
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Consumer<ServiceAgreementProviderForSalesMan>(
                        builder: (context32, agreementPro, child) {
                          return Text(
                            "New Agreement",
                            style: GoogleFonts.inter(
                              fontSize: 13,
                              color: Colors.black,
                              fontWeight: FontWeight.w800,
                            ),
                          );
                        }),
                    Text(
                      agreementId,
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      "${customerData.region}-${customerData.route}",
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                  ],
                ),
              ],
            ),
            sizedBoxHT5,
            Divider(
              color: grey9B9B.withOpacity(0.5),
            ),
            sizedBoxHT5,
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        customerData.customerName,
                        style: GoogleFonts.inter(
                          fontSize: 10,
                          color: Colors.black,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        customerData.customerId,
                        style: GoogleFonts.inter(
                          fontSize: 8,
                          color: Colors.black,
                          fontWeight: FontWeight.w400,
                        ),
                        maxLines: 1,
                      ),
                      Text(
                        customerData.customerPhone,
                        style: GoogleFonts.inter(
                          fontSize: 8,
                          color: Colors.black,
                          fontWeight: FontWeight.w400,
                        ),
                      ),

                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Building Name  :",
                          style: GoogleFonts.inter(
                            fontSize: 8,
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SizedBox(
                          width: width * .2,
                          child: Text(
                            customerData.buildingName,
                            style: GoogleFonts.inter(
                              fontSize: 8,
                              color: Colors.black,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      "Building Number:${customerData.buildingNumber}",
                      style: GoogleFonts.inter(
                        fontSize: 8,
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      "Floor Number    : ${customerData.floor}",
                      style: GoogleFonts.inter(
                        fontSize: 8,
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      "Room Number   : ${customerData.roomNumber}",
                      style: GoogleFonts.inter(
                        fontSize: 8,
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                )
              ],
            ),
            sizedBoxHT10,
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(1),
              decoration: BoxDecoration(
                  borderRadius:
                  BorderRadius.circular(5),
                  border:
                  Border.all(color: grey.shade300)),
              child:Consumer<SalesManProvider>(
                  builder: (context, salesManPro, child) {
                    // List<SalesTableItem> tableItems = [];
                    // if (salesManPro.extraFiveGallonDepositQty != 0) {
                    //   tableItems.add(
                    //     SalesTableItem(
                    //       itemName: 'Five Gallon',
                    //       saleType: 'Deposit',
                    //       price: salesManPro.extraFiveGallonTotalPrice / salesManPro.extraFiveGallonDepositQty,
                    //       quantity: salesManPro.extraFiveGallonDepositQty,
                    //       amount: salesManPro.extraFiveGallonTotalPrice,
                    //     ),
                    //   );
                    // }
                    // if (salesManPro.extraFiveGallonFacilityQty != 0) {
                    //   tableItems.add(
                    //     SalesTableItem(
                    //       itemName: 'Five Gallon',
                    //       saleType: 'Facility',
                    //       price: 0,
                    //       quantity: salesManPro.extraFiveGallonFacilityQty,
                    //       amount: 0,
                    //     ),
                    //   );
                    // }
                    //
                    // for (var item in salesManPro.getSelectedExtraAgreementItems()) {
                    //   tableItems.add(
                    //     SalesTableItem(
                    //       itemName: item.productName,
                    //       saleType: item.plans,
                    //       price: item.plans == "Sale" ? item.price : 0,
                    //       quantity: item.salesCount,
                    //       amount: item.plans == "Sale" ? item.price * item.salesCount : 0,
                    //     ),
                    //   );
                    // }
                    // if (salesManPro.fiveGallonReturnDeposit != 0) {
                    //   tableItems.add(
                    //     SalesTableItem(
                    //       itemName: 'Five Gallon',
                    //       saleType: 'Deposit',
                    //       price: widget.customerData.fiveGallonBottle.depositPrice,
                    //       quantity: salesManPro.fiveGallonReturnDeposit,
                    //       amount: salesManPro.fiveGallonReturnDeposit * widget.customerData.fiveGallonBottle.depositPrice,
                    //     ),
                    //   );
                    // }
                    // if (salesManPro.fiveGallonReturnFacility != 0) {
                    //   tableItems.add(
                    //     SalesTableItem(
                    //       itemName: 'Five Gallon',
                    //       saleType: 'Facility',
                    //       price: 0,
                    //       quantity: salesManPro.fiveGallonReturnFacility,
                    //       amount: 0,
                    //     ),
                    //   );
                    // }
                    // // Add return agreement items
                    // for (var item in salesManPro.getSelectedReturnAgreementItems()) {
                    //   tableItems.add(
                    //     SalesTableItem(
                    //       itemName: item.productName,
                    //       saleType: 'Facility',
                    //       price: 0,
                    //       quantity: item.salesCount,
                    //       amount: 0,
                    //     ),
                    //   );
                    // }
                    // //lost agreement container
                    // if (salesManPro.fiveGallonLostDeposit != 0) {
                    //   tableItems.add(
                    //     SalesTableItem(
                    //       itemName: 'Five Gallon',
                    //       saleType: 'Deposit',
                    //       price: widget.customerData.fiveGallonBottle.depositPrice,
                    //       quantity: salesManPro.fiveGallonLostDeposit,
                    //       amount: 0,
                    //     ),
                    //   );
                    // }
                    // if (salesManPro.fiveGallonLostFacility != 0) {
                    //   tableItems.add(
                    //     SalesTableItem(
                    //       itemName: 'Five Gallon',
                    //       saleType: 'Facility',
                    //       price: 0,
                    //       quantity: salesManPro.fiveGallonLostFacility,
                    //       amount: salesManPro.fiveGallonLostFacility*widget.customerData.fiveGallonBottle.depositPrice,
                    //     ),
                    //   );
                    // }
                    // for (var item in salesManPro.getSelectedLostAgreementItems()) {
                    //   tableItems.add(
                    //     SalesTableItem(
                    //       itemName: item.productName,
                    //       saleType: 'Facility',
                    //       price: item.price,
                    //       quantity: item.salesCount,
                    //       amount: item.price*item.salesCount,
                    //     ),
                    //   );
                    // }
                    // if( salesManPro.isCancelAgreement=="YES"){
                    //   if (widget.customerData.fiveGallonBottle.deposit != 0) {
                    //     tableItems.add(
                    //       SalesTableItem(
                    //         itemName: 'Five Gallon',
                    //         saleType: 'Deposit',
                    //         price: widget.customerData.fiveGallonBottle.depositPrice,
                    //         quantity: widget.customerData.fiveGallonBottle.deposit,
                    //         amount: widget.customerData.fiveGallonBottle.deposit*widget.customerData.fiveGallonBottle.depositPrice,
                    //       ),
                    //     );
                    //   }
                    //   if (widget.customerData.fiveGallonBottle.facility != 0) {
                    //     tableItems.add(
                    //       SalesTableItem(
                    //         itemName: 'Five Gallon',
                    //         saleType: 'Facility',
                    //         price: 0,
                    //         quantity: widget.customerData.fiveGallonBottle.facility,
                    //         amount: 0,
                    //       ),
                    //     );
                    //   }
                    //   for (var item in salesManPro.getSelectedCancelAgreementItems(customerData)) {
                    //     tableItems.add(
                    //       SalesTableItem(
                    //         itemName: '${item.productName}',
                    //         saleType: 'Facility',
                    //         price: item.price,
                    //         quantity: item.quantity,
                    //         amount:0,
                    //       ),
                    //     );
                    //   }
                    // }
                    if (items.isEmpty) {
                      return const SizedBox.shrink();
                    }
                    return Column(
                      children: [
                        SizedBox(
                          width: double.infinity,
                          child: DataTable(
                            columnSpacing: 20,
                            horizontalMargin: 3,
                            dataRowMinHeight: 7,
                            dataRowMaxHeight: 18,
                            headingRowColor:
                            MaterialStateColor
                                .resolveWith(
                                  (states) => whiteFFFF,
                            ),
                            dividerThickness: 1.01,
                            showBottomBorder: true,
                            headingRowHeight: 20,
                            columns: <DataColumn>[
                              DataColumn(
                                label: Text(
                                  "ITEM",
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.inter(
                                    fontSize: 8,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),

                              DataColumn(
                                label: Text(
                                  "SALE TYPE",
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.inter(
                                    fontSize: 8,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  maxLines: 1,
                                ),
                              ),
                              DataColumn(
                                label: Text(
                                  "PRICE",
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.inter(
                                    fontSize: 8,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  maxLines: 1,
                                ),
                              ),
                              DataColumn(
                                label: Text(
                                  "QTY",
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.inter(
                                    fontSize: 8,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  maxLines: 1,
                                ),
                              ),
                              DataColumn(
                                label: Text(
                                  "TOTAL",
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.inter(
                                    fontSize: 8,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  maxLines: 1,
                                ),
                              ),
                            ],
                            rows: filteredItems.map((item) => DataRow(
                              cells: [
                                DataCell(
                                  Text(
                                    item['name'] ?? item['NAME'] ?? '',
                                    textAlign: TextAlign.start,
                                    style: GoogleFonts.inter(
                                      fontSize: 7.45,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    maxLines: 1,
                                  ),
                                ),

                                DataCell(
                                  Text(
                                    item['type'] ?? item['TYPE'] ?? item['PLAN'] ?? '',
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.inter(
                                      fontSize: 7,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    maxLines: 1,
                                  ),
                                ),
                                DataCell(
                                  Text(
                                    (item['rate'] ?? item['RATE'] ?? item['PRICE'] ?? 0).toString(),
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.inter(
                                      fontSize: 7,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    maxLines: 1,
                                  ),
                                ),
                                DataCell(
                                  Text(
                                    (item['quantity'] ?? item['QUANTITY'] ?? 0).toString(),
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.inter(
                                      fontSize: 7,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    maxLines: 1,
                                  ),
                                ),
                                DataCell(
                                  Text(
                                    (((item['rate'] ?? item['RATE'] ?? item['PRICE'] ?? 0) is num ? (item['rate'] ?? item['RATE'] ?? item['PRICE'] ?? 0).toDouble() : double.tryParse((item['rate'] ?? item['RATE'] ?? item['PRICE'] ?? 0).toString()) ?? 0) *
                                        ((item['quantity'] ?? item['QUANTITY'] ?? 0) is num ? (item['quantity'] ?? item['QUANTITY'] ?? 0).toDouble() : double.tryParse((item['quantity'] ?? item['QUANTITY'] ?? 0).toString()) ?? 0))
                                        .toStringAsFixed(2),
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.inter(
                                      fontSize: 7,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    maxLines: 1,
                                  ),
                                ),
                              ],
                            )).toList(),
                          ),
                        ),
                        sizedBoxHT5,
                        Padding(
                          padding:
                          const EdgeInsets
                              .only(right: 8),
                          child: Row(
                            mainAxisAlignment:
                            MainAxisAlignment
                                .end,
                            children: [
                              RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text:
                                      "Total Amount",
                                      style: GoogleFonts
                                          .inter(
                                        fontSize:
                                        9,
                                        color: Colors
                                            .black,
                                        fontWeight:
                                        FontWeight
                                            .w600,
                                      ),
                                    ),
                                    TextSpan(
                                      text:
                                      ": ",
                                      style: GoogleFonts
                                          .inter(
                                        fontSize:
                                        9,
                                        color: Colors
                                            .black,
                                        fontWeight:
                                        FontWeight
                                            .w600,
                                      ),
                                    ),
                                    TextSpan(
                                      text:
                                      "${filteredItems.fold(0.0, (sum, item) {
                                        final rate = (item['rate'] ?? item['RATE'] ?? item['PRICE'] ?? 0);
                                        final quantity = (item['quantity'] ?? item['QUANTITY'] ?? 0);
                                        final r = (rate is num) ? rate.toDouble() : (double.tryParse(rate.toString()) ?? 0);
                                        final q = (quantity is num) ? quantity.toDouble() : (double.tryParse(quantity.toString()) ?? 0);
                                        return sum + (r * q);
                                      }).toStringAsFixed(2)} AED",
                                      style: GoogleFonts
                                          .inter(
                                        fontSize:
                                        9,
                                        color: Colors
                                            .black,
                                        fontWeight:
                                        FontWeight
                                            .w800,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                        sizedBoxHT5,
                      ],
                    );

                  }
              ),
            ),

            // SizedBox(
            //   width: double.infinity,
            //   child:Consumer<
            //       SalesExecutiveProvider>(
            //       builder: (context,
            //           salesManPro, child) {
            //         return DataTable(
            //           columnSpacing: 20,
            //           horizontalMargin: 3,
            //           dataRowMinHeight: 7,
            //           dataRowMaxHeight: 18,
            //           decoration: BoxDecoration(
            //               borderRadius: BorderRadius.circular(5),
            //               border: Border.all(color: Colors.grey.shade200)
            //           ),
            //           headingRowColor: MaterialStateColor.resolveWith(
            //                 (states) => whiteFFFF,
            //           ),
            //           dividerThickness: 0.7,
            //           showBottomBorder: true,
            //           headingRowHeight: 20,
            //           columns: <DataColumn>[
            //             DataColumn(
            //               label: Text(
            //                 "ITEM",
            //                 textAlign: TextAlign.center,
            //                 style: GoogleFonts.inter(
            //                   fontSize: 8,
            //                   color: Colors.black,
            //                   fontWeight: FontWeight.w600,
            //                 ),
            //               ),
            //             ),
            //             DataColumn(
            //               label: Text(
            //                 "SERIAL NUMBER",
            //                 textAlign: TextAlign.center,
            //                 style: GoogleFonts.inter(
            //                   fontSize: 8,
            //                   color: Colors.black,
            //                   fontWeight: FontWeight.w600,
            //                 ),
            //                 maxLines: 1,
            //               ),
            //             ),
            //             DataColumn(
            //               label: Text(
            //                 "SALE TYPE",
            //                 textAlign: TextAlign.center,
            //                 style: GoogleFonts.inter(
            //                   fontSize: 8,
            //                   color: Colors.black,
            //                   fontWeight: FontWeight.w600,
            //                 ),
            //                 maxLines: 1,
            //               ),
            //             ),
            //             DataColumn(
            //               label: Text(
            //                 "QTY",
            //                 textAlign: TextAlign.center,
            //                 style: GoogleFonts.inter(
            //                   fontSize: 8,
            //                   color: Colors.black,
            //                   fontWeight: FontWeight.w600,
            //                 ),
            //                 maxLines: 1,
            //               ),
            //             ),
            //           ],
            //           rows: widget.items
            //               .map((item) => DataRow(
            //             cells: [
            //               DataCell(
            //                 Text(
            //                   item['name'],
            //                   textAlign:
            //                   TextAlign
            //                       .center,
            //                   style:
            //                   GoogleFonts
            //                       .inter(
            //                     fontSize:
            //                     7.45,
            //                     color: Colors
            //                         .black,
            //                     fontWeight:
            //                     FontWeight
            //                         .w500,
            //                   ),
            //                   maxLines: 1,
            //                 ),
            //               ),
            //               DataCell(
            //                 Text(
            //                   item['type'],
            //                   textAlign:
            //                   TextAlign
            //                       .center,
            //                   style:
            //                   GoogleFonts
            //                       .inter(
            //                     fontSize: 7,
            //                     color: Colors
            //                         .black,
            //                     fontWeight:
            //                     FontWeight
            //                         .w500,
            //                   ),
            //                   maxLines: 1,
            //                 ),
            //               ),
            //               DataCell(
            //                 Text(
            //                   '--',
            //                   textAlign:
            //                   TextAlign
            //                       .center,
            //                   style:
            //                   GoogleFonts
            //                       .inter(
            //                     fontSize: 7,
            //                     color: Colors
            //                         .black,
            //                     fontWeight:
            //                     FontWeight
            //                         .w500,
            //                   ),
            //                   maxLines: 1,
            //                 ),
            //               ),
            //               DataCell(
            //                 Text(
            //                   '${item['quantity']}',
            //                   textAlign:
            //                   TextAlign
            //                       .center,
            //                   style:
            //                   GoogleFonts
            //                       .inter(
            //                     fontSize: 7,
            //                     color: Colors
            //                         .black,
            //                     fontWeight:
            //                     FontWeight
            //                         .w500,
            //                   ),
            //                   maxLines: 1,
            //                 ),
            //               ),
            //
            //             ],
            //           ))
            //               .toList(),
            //
            //         );
            //       }
            //   ),
            // ),
            sizedBoxHT10,
            Row(
              children: [
                Expanded(
                  child: Consumer<SalesExecutiveProvider>(
                      builder: (context12, provider, child) {
                        return RichText(
                          textAlign: TextAlign.start,
                          text: TextSpan(
                            style: GoogleFonts.inter(
                              fontSize: 7,
                              color: Colors.black,
                              fontWeight: FontWeight.w400,
                            ),
                            children: [
                              TextSpan(
                                text:
                                "This is agreed between both parties mentioned here under on the ",
                                style: GoogleFonts.inter(
                                  fontWeight: FontWeight.w400,
                                  color: Colors.black,
                                  fontSize: 8,
                                ),
                              ),
                              TextSpan(
                                text:
                                "Date of ${outputDateFormat.format(DateTime.now())}",
                                // text: "Date of ${provider.outputDateFormat.format(widget.customerData.createdAt!)}",
                                style: GoogleFonts.inter(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                  fontSize: 8,
                                ),
                              ),
                              TextSpan(
                                text:
                                " Riviere Mineral Water desalination & filling factory shall be called first party and ",
                                style: GoogleFonts.inter(
                                  fontWeight: FontWeight.w400,
                                  color: Colors.black,
                                  fontSize: 8,
                                ),
                              ),
                              TextSpan(
                                text: customerData.customerName,
                                style: GoogleFonts.inter(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                  fontSize: 8,
                                ),
                              ),
                              TextSpan(
                                text: " Shall be called as second party.",
                                style: GoogleFonts.inter(
                                  fontWeight: FontWeight.w400,
                                  color: Colors.black,
                                  fontSize: 8,
                                ),
                              ),
                            ],
                          ),
                          softWrap: true,
                          overflow: TextOverflow.visible,
                        );
                      }),
                ),
              ],
            ),
            sizedBoxHT15,
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  color: Colors.white, // Background color of the container
                  border: Border.all(color: grey9B9B.withOpacity(0.3))),
              alignment: Alignment.centerLeft,
              child:  Text(
                "Customer signed and verified details through  OTP",
                style: GoogleFonts.inter(
                  fontSize: 9,
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        // "Sales Executive Name   : ${widget.customerData.addedByName}",
                        "Area Salesman Mob No : $userPhone  ",
                        style: GoogleFonts.inter(
                          fontSize: 6.69,
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        "Service Day : ${customerData.serviceDay.join(", ")} ",
                        style: GoogleFonts.inter(
                          fontSize: 6,
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.end,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class AgreementBackContainer extends StatelessWidget {
  const AgreementBackContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1 / 1.43,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
        decoration: const BoxDecoration(
          image: DecorationImage(
              image: AssetImage('assets/invoice_backside.png'),
              fit: BoxFit.cover),
          color: Colors.white, // Background color of the container
          boxShadow: [
            BoxShadow(
              color: Color(0x1A000000), // Matches #0000001A
              offset: Offset(0, 0), // No horizontal or vertical offset
              blurRadius: 6, // Creates a 6px blur
              spreadRadius: 0, // No spread
            ),
          ],
        ),
      ),
    );
  }
}

class CustomIconButton extends StatelessWidget {
  final double? size;
  final int index;
  final IconData icon;
  final VoidCallback onTap;

  const CustomIconButton(
      {super.key,
        this.size,
        required this.icon,
        required this.onTap,
        required this.index});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ServiceAgreementProviderForSE>(context);
    final selectedIndex = provider.selectedIndex;
    final isSelected = selectedIndex == index;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: size ?? 50,
        width: size ?? 50,
        decoration: BoxDecoration(
          border: Border.all(
              color: !isSelected
                  ? grey
                  : const Color.fromARGB(122, 158, 158, 158)),
          borderRadius: BorderRadius.circular(100),
          color: !isSelected ? whiteFFFF : whiteF4F4,
          boxShadow: [
            !isSelected
                ? const BoxShadow(
              color: Colors.grey,
              offset: Offset(0, 0),
              blurRadius: 4,
              spreadRadius: 0,
            )
                : const BoxShadow(
              color: whiteF4F4,
              offset: Offset(0, 0),
              blurRadius: 4,
              spreadRadius: 0,
            ),
          ],
        ),
        child: Icon(
          icon,
          color: !isSelected ? black0000 : const Color.fromARGB(104, 0, 0, 0),
        ),
      ),
    );
  }
}
