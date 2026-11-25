import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/storeOperator/showAddStoreOperatorDialog.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/serviceAgreementControllerForSE.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/AddEnquiryScreen/AgreementRecieptScreen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/navBar/bottomNavigation_Widget.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Salesman/models/serviceRequestSalesman.dart';
import 'package:riviere/Modules/Salesman/views/navBarScreen/navBarScreen.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../Driver/views/navBarScreen_Driver/navBarScreen_Driver.dart';
import '../../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../../../Sales Executive/models/customerDetailsModel.dart';
import '../../../controllers/ServiceRequestControllers.dart';
import '../../../controllers/serviceAgreementController.dart';
import '../../../pdfGenerate/invoicePdfForSalesMan.dart';

class Serviceagreementinvoicescreen extends StatelessWidget {
  final ServiceRequestSalesMan customerData;
  String billId;
  String userPhone;
  double totalAmount;
  String fromWhere;
  String userDesignation;
  Serviceagreementinvoicescreen({super.key,required this.customerData,required this.billId,required this.userPhone,required this.totalAmount,required this.fromWhere,required this.userDesignation,});

  @override
  Widget build(BuildContext context) {

    var width = MediaQuery.of(context).size.width;
    final provider = Provider.of<ServiceAgreementProviderForSE>(context);
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
          title:'Service Agreement',
          fontSize: 16,
          fontWeight: wt500,
          onBackPressed: null,
          showBackButton: false,
        ),
        body: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Consumer3<ServiceAgreementProviderForSE,SalesManProvider,Servicerequestcontrollers>(
              builder: (context56,provider,salesmanPro,serviceRequestPro,child) {
                return Column(
                  children: [
                    serviceRequestPro.isAccessoryGeneratedServiceRequest?Column(
                      children: [
                        serviceRequestPro.selectedIndexforinvoiceSR == 1
                            ? AspectRatio(
                        aspectRatio: 1 / 1.41,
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
                                  "assets/images/Logo.png",
                                  scale: 4,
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
                                    builder: (context32,agreementPro,child) {
                                      return Text(
                                        "New Agreement",
                                        style: GoogleFonts.inter(
                                          fontSize: 13,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      );
                                    }
                                ),
                                Text(
                                  "${customerData.region}-${customerData.routeno}",
                                  style: GoogleFonts.inter(
                                    fontSize: 11,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Text(
                                  customerData.street,
                                  style: GoogleFonts.inter(
                                    fontSize: 8,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w400,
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
                                    customerData.customerCode.trim().isNotEmpty
                                        ? "Customer Code: ${customerData.customerCode.trim()}"
                                        : "Customer Id  : ${customerData.customerId}",
                                    style: GoogleFonts.inter(
                                      fontSize: 8,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    maxLines: 1,
                                  ),
                                  Text(
                                    "Phone Number 1  : ${customerData.customerPhoneNumbers?.isNotEmpty == true ? customerData.customerPhoneNumbers![0] : 'N/A'}",
                                    style: GoogleFonts.inter(
                                      fontSize: 8,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  Text(
                                    "Phone Number 2  : ${customerData.customerPhoneNumbers?.length == 2 ? customerData.customerPhoneNumbers![1] : 'N/A'}",
                                    style: GoogleFonts.inter(
                                      fontSize: 8,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  Text(
                                    "Email  : ${customerData.email}",
                                    style: GoogleFonts.inter(
                                      fontSize: 8,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  )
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
                                      width: width*.2,
                                      child: Text(
                                        customerData.buildingname,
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
                                  "Building Number:${customerData.buildingno}",
                                  style: GoogleFonts.inter(
                                    fontSize: 8,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                Text(
                                  "Floor Number    : ${customerData.floorno}",
                                  style: GoogleFonts.inter(
                                    fontSize: 8,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                Text(
                                  "Room Number   : ${customerData.roomNo}",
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
                    SizedBox(
                      width: double.infinity,
                      child: Consumer<SalesManProvider>(
                        builder: (context, salesManPro, child) {
                          List<SalesExtraTableItem> tableItems = [];

                          // Debug prints to verify data
                          print('Return Agreement Items: ${salesManPro.getSelectedReturnAgreementItems()}');
                          print('Five Gallon Lost Deposit: ${salesManPro.fiveGallonLostDeposit}');
                          print('Five Gallon Lost Facility: ${salesManPro.fiveGallonLostFacility}');


                          // Add return agreement items (e.g., Filled/Empty Five Gallon Bottles, Accessories)

                            tableItems.add(
                              SalesExtraTableItem(
                                itemName: 'HOT & Cool Dispensor',

                                saleType: 'Facility', // Adjust based on your data (e.g., Sale, Deposit)
                                quantity: 1, serialno: customerData.serviceRequestId,

                              ),
                            );


                          // Add five-gallon lost deposit items




                          // If tableItems is empty, return an empty widget
                          if (tableItems.isEmpty) {
                            print('Table items is empty');
                            return const SizedBox.shrink();
                          }

                          // Return DataTable with populated data
                          return DataTable(
                            columnSpacing: 13,
                            horizontalMargin: 2,
                            dataRowMinHeight: 20,
                            dataRowMaxHeight: 30,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              border: Border.all(color: Colors.grey.shade200),
                            ),
                            headingRowColor: MaterialStateColor.resolveWith(
                                  (states) => whiteFFFF,
                            ),
                            dividerThickness: 0.7,
                            showBottomBorder: true,
                            headingRowHeight: 20,
                            columns: <DataColumn>[
                              DataColumn(
                                label: Text(
                                  "ITEM",
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.inter(
                                    fontSize: 10,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              DataColumn(
                                label: Text(
                                  "SERIAL NUMBER",
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.inter(
                                    fontSize: 10,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  maxLines: 1,
                                ),
                              ),
                              DataColumn(
                                label: Text(
                                  "SALE TYPE",
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.inter(
                                    fontSize: 10,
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
                                    fontSize: 10,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  maxLines: 1,
                                ),
                              ),
                            ],
                            rows: tableItems.map((item) => DataRow(
                              cells: [
                                DataCell(
                                  Text(
                                    item.itemName,
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.inter(
                                      fontSize: 9,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    maxLines: 1,
                                  ),
                                ),
                                DataCell(
                                  Text(
                                   item.serialno,
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.inter(
                                      fontSize: 9,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    maxLines: 1,
                                  ),
                                ),
                                DataCell(
                                  Text(
                                    item.saleType,
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.inter(
                                      fontSize: 9,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    maxLines: 1,
                                  ),
                                ),
                                DataCell(
                                  Text(
                                    item.quantity.toString(),
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.inter(
                                      fontSize: 9,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    maxLines: 1,
                                  ),
                                ),
                              ],
                            )).toList(),
                          );
                        },
                      ),
                    ),
                        sizedBoxHT10,
                        Row(
                          children: [
                            Expanded(
                              child: Consumer<SalesExecutiveProvider>(
                                  builder: (context12,provider,child) {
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
                                            text: "This is agreed between both parties mentioned here under on the ",
                                            style: GoogleFonts.inter(
                                              fontWeight: FontWeight.w400,
                                              color: Colors.black,
                                              fontSize: 8,
                                            ),
                                          ),
                                          TextSpan(
                                            text: "Date of ${outputDateFormat.format(DateTime.now())}",
                                            // text: "Date of ${provider.outputDateFormat.format(customerData.createdAt!)}",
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
                                            text:
                                            customerData.customerName,
                                            style: GoogleFonts.inter(
                                              fontWeight: FontWeight.bold,
                                              color: Colors.black,
                                              fontSize: 8,
                                            ),
                                          ),
                                          TextSpan(
                                            text:
                                            " Shall be called as second party.",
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
                                  }
                              ),
                            ),
                          ],
                        ),
                        sizedBoxHT15,
                        Container(
                          width: double.infinity,
                          alignment: Alignment.centerLeft,
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              color: Colors.white, // Background color of the container
                              border: Border.all(color: grey9B9B.withOpacity(0.3))),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Customer signed and verified details through  OTP",
                                style: GoogleFonts.inter(
                                  fontSize: 9,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Spacer(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  // "Sales Executive Name   : ${customerData.addedByName}",
                                  "Area Salesman Mob No : $userPhone  ",
                                  style: GoogleFonts.inter(
                                    fontSize: 6.69,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  "Service Day : ${customerData.deliveryDay} ",
                                  style: GoogleFonts.inter(
                                    fontSize: 6,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                )
                            : ServiceAgreementReturnContainer(customerData: customerData, totalAmount: totalAmount, userPhone: userPhone,),
                      ],
                    ):AspectRatio(
                      aspectRatio: 1 / 1.41,
                      child:  Container(
                        width: double.infinity,
                        padding:
                        const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
                        decoration: const BoxDecoration(
                          color: Colors.white, // Background color of the container
                          boxShadow: [
                            BoxShadow(
                              color:
                              Color(0x1A000000), // Matches #0000001A
                              offset: Offset(
                                  0, 0), // No horizontal or vertical offset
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
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Image.asset(
                                      "assets/images/Logo.png",
                                      scale: 4,
                                    ),
                                    const SizedBox(
                                      height: 2,
                                    ),
                                    Text(
                                      "Mineral-Water",
                                      style: GoogleFonts.inter(
                                        fontSize: 8,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Text(
                                      "Desalination & Filling Factory ",
                                      style: GoogleFonts.inter(
                                        fontSize: 8,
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
                                      "E-mail: info@rivierewater.com",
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
                                    Text(
                                      "New Agreement",
                                      style: GoogleFonts.inter(
                                        fontSize: 14,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                    sizedBoxHT3,
                                    Text(
                                      " ${customerData.region}_${customerData.routeno}",
                                      style: GoogleFonts.inter(
                                        fontSize: 11,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    sizedBoxHT3,
                                    Text(
                                      " ${customerData.street}_${customerData.location}",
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
                            sizedBoxHT3,
                            Divider(
                              color: grey9B9B.withOpacity(0.5),
                            ),
                            sizedBoxHT5,
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Consumer<SalesManProvider>(
                                      builder: (context34,salesmanPro,child) {
                                        return Row(
                                          crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                          children: [
                                            Column(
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
                                                  customerData.customerCode.trim().isNotEmpty
                                                      ? "Customer Code: ${customerData.customerCode.trim()}"
                                                      : "Customer Id  : ${customerData.customerId}",
                                                  style: GoogleFonts.inter(
                                                    fontSize: 8,
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                  maxLines: 1,
                                                ),
                                                Text(
                                                  "Phone Number 1  : ${customerData.customerPhoneNumbers?.isNotEmpty == true ? customerData.customerPhoneNumbers![0] : 'N/A'}",
                                                  style: GoogleFonts.inter(
                                                    fontSize: 8,
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                                Text(
                                                  "Phone Number 2  : ${customerData.customerPhoneNumbers?.length == 2 ? customerData.customerPhoneNumbers![1] : 'N/A'}",
                                                  style: GoogleFonts.inter(
                                                    fontSize: 8,
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                                Text(
                                                  "Email Id  : ${customerData.email}",
                                                  style: GoogleFonts.inter(
                                                    fontSize: 8,
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            sizedBoxWT10,

                                            Column(
                                              children: [
                                                Text(
                                                  'Building Name  : ${customerData.buildingname}',
                                                  style: const TextStyle(fontWeight: FontWeight.w500,fontSize: 10),
                                                ),
                                                Text(
                                                  'Building Number  : ${customerData.buildingno}',
                                                  style: const TextStyle(fontWeight: FontWeight.w500,fontSize: 10),
                                                ),
                                                Text(
                                                  'Floor Number  : ${customerData.floorno}',
                                                  style: const TextStyle(fontWeight: FontWeight.w500,fontSize: 10),
                                                ),
                                                Text(
                                                  'Room Number  : ${customerData.roomNo}',
                                                  style: const TextStyle(fontWeight: FontWeight.w500,fontSize: 10),
                                                ),
                                              ],
                                            ),

                                          ],
                                        );
                                      }
                                  ),
                                ),
                              ],
                            ),
                            sizedBoxHT10,
                            SizedBox(
                              width: double.infinity,
                              child: Consumer<SalesManProvider>(
                                builder: (context, salesManPro, child) {
                                  List<SalesTableItem> tableItems = [];

                                  // Add return agreement items
                                  for (var item in salesManPro.getSelectedReturnAgreementItems()) {
                                    tableItems.add(
                                      SalesTableItem(
                                        itemName: item.productName,
                                        saleType: 'Facility',
                                        price: item.price ?? 0, // Use price from ProductsModel if available, else 0
                                        quantity: item.salesCount,
                                        amount: item.price != null ? item.price! * item.salesCount : 0, // Calculate amount if price exists
                                      ),
                                    );
                                  }

                                  // Debug print to inspect data
                                  print('Return Agreement Items: ${salesManPro.getSelectedReturnAgreementItems()}');
                                  print('Table Items: $tableItems');

                                  if (tableItems.isEmpty) {
                                    return const Text(
                                      'No return agreement items available',
                                      style: TextStyle(fontSize: 12, color: Colors.grey),
                                    );
                                  }

                                  return Container(
                                    padding: const EdgeInsets.all(1),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(5),
                                      border: Border.all(color: Colors.grey.shade200),
                                    ),
                                    child: DataTable(
                                      columnSpacing: 13,
                                      horizontalMargin: 2,
                                      dataRowMinHeight: 7,
                                      dataRowMaxHeight: 20,
                                      headingRowColor: MaterialStateColor.resolveWith((states) => Colors.white),
                                      dividerThickness: 0.7,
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
                                      rows: tableItems.map((item) => DataRow(
                                        cells: [
                                          DataCell(
                                            Text(
                                              item.itemName,
                                              textAlign: TextAlign.center,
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
                                              item.saleType,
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
                                              item.price.toStringAsFixed(2),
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
                                              item.quantity.toString(),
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
                                              item.amount.toStringAsFixed(2),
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
                                  );
                                },
                              ),
                            ),
                            const Spacer(),
                            Row(
                              children: [
                                Expanded(
                                  child: Consumer<SalesExecutiveProvider>(
                                      builder: (context12,provider,child) {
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
                                                text: "This is agreed between both parties mentioned here under on the ",
                                                style: GoogleFonts.inter(
                                                  fontWeight: FontWeight.w400,
                                                  color: Colors.black,
                                                  fontSize: 8,
                                                ),
                                              ),
                                              TextSpan(
                                                text: "Date of ${outputDateFormat.format(DateTime.now())}",
                                                // text: "Date of ${provider.outputDateFormat.format(customerData.createdAt!)}",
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
                                                text:
                                                customerData.customerName,
                                                style: GoogleFonts.inter(
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.black,
                                                  fontSize: 8,
                                                ),
                                              ),
                                              TextSpan(
                                                text:
                                                " Shall be called as second party.",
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
                                      }
                                  ),
                                ),
                              ],
                            ),
                            sizedBoxHT15,
                            Container(
                              width: double.infinity,
                              alignment: Alignment.centerLeft,
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5),
                                  color: Colors.white, // Background color of the container
                                  border: Border.all(color: grey9B9B.withOpacity(0.3))),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Customer signed and verified details through  OTP",
                                    style: GoogleFonts.inter(
                                      fontSize: 9,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Spacer(),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      // "Sales Executive Name   : ${customerData.addedByName}",
                                      "Area Salesman Mob No : $userPhone  ",
                                      style: GoogleFonts.inter(
                                        fontSize: 6.69,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      "Service Day : ${customerData.deliveryDay} ",
                                      style: GoogleFonts.inter(
                                        fontSize: 6,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      )
                    ),

                    serviceRequestPro.isAccessoryGeneratedServiceRequest?
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 15.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomIconButton(
                            index: 1,
                            onTap: () {
                              serviceRequestPro.updateIndexforinvoiceSR(1);
                            },
                            icon: Icons.keyboard_arrow_left,
                          ),
                          sizedBoxWT15,
                          CustomIconButton(
                            index: 0,
                            onTap: () {
                              serviceRequestPro.updateIndexforinvoiceSR(0);
                            },
                            icon: Icons.keyboard_arrow_right,
                          ),
                        ],
                      ),
                    ):const SizedBox.shrink()
                  ],
                );
              }
          ),
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Row(
            children: [
              Expanded(
                child: Consumer2<SalesManProvider,Servicerequestcontrollers>(
                    builder: (context32,salesmanPro,agreementPro,child) {
                      return SecondaryButton_Widget(
                        text: "Share Invoice",
                        onPressed: () async {
                          if(agreementPro.selectedIndexforinvoiceSR == 1){
                            InvoicePdfExportSR.generateAndSharePdf(
                              context: context,
                              customerData: customerData,
                              salesmanPro: Provider.of<SalesManProvider>(context, listen: false),
                              addedByPhone: userPhone
                            );
                          }else{
                            await
                            AgreementPdfExportSR.generateAndShareAgreementPdf(
                              customerData: customerData,
                              totalAmount: totalAmount,
                              userPhone: userPhone, salesmanPro: Provider.of<SalesManProvider>(context, listen: false), agreementType: salesmanPro.serviceAgreementType(null),
                            );
                          }

                        },
                      );
                    }
                ),
              ),
              sizedBoxWT10,
              Expanded(
                child: Consumer2<SalesManProvider,DriverProvider>(
                    builder: (context32,salesmanPro,driverPro,child) {
                      return PrimaryButton_Widget(
                        text: "Home",
                        onPressed: () async {
                          final prefs = await SharedPreferences.getInstance();

                          String? userId = prefs.getString('userId');
                          String? userName = prefs.getString('userName');
                          String? phoneNumber = prefs.getString('phoneNumber');
                          String? route =  prefs.getString('route');
                          String? region =   prefs.getString('region');
                          String? regionId = prefs.getString('regionId');
                          String? jobRole = prefs.getString('job_role');
                          List<String>? routeId = prefs.getStringList('routeId');

                          if(fromWhere=="DRIVER"||(userDesignation=="Driver"&&fromWhere=="PHONE_ORDER")){
                            DateTime day = DateTime.now();
                            DateTime firstDate = DateTime(day.year, day.month, day.day);
                            DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                            driverPro.fetchSharedToDriverPendingBuilding(firstDate,endDate,route!,regionId!);
                            pushAndRemoveUntil(NavBarScreen_Driver(userId: userId!, userName: userName!, userPhone: phoneNumber!, userRouteNumber: route, userRegionId: regionId!, userRegion: region!, userDesignation:jobRole!, userRouteId: routeId!.first,), context);
                          }else if(fromWhere=="SALES_EXECUTIVE"||(userDesignation=="Sales Executive"&&fromWhere=="PHONE_ORDER")){
                            pushAndRemoveUntil(BottomNavigation(userId: userId!, userName: userName!, userPhone: phoneNumber!, region: region!, regionId: regionId!,), context);
                          } else{
                            pushAndRemoveUntil(NavBarScreenForSaleMan(userId: userId!, userName: userName!, userPhone: phoneNumber!, region:region!,
                              regionId: regionId!, route: route!, userDesignation: jobRole!, routeId: routeId!.first,), context);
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
  }
}

class ServiceAgreementReturnContainer extends StatelessWidget {
  final ServiceRequestSalesMan customerData;
  final double totalAmount;
  String userPhone;
  ServiceAgreementReturnContainer({super.key,required this.customerData,required this.totalAmount,required this.userPhone,});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return AspectRatio(
      aspectRatio: 1 / 1.41,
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
                      "assets/images/Logo.png",
                      scale: 4,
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
                        builder: (context32,agreementPro,child) {
                          return Text(
                            "Return Agreement",
                            style: GoogleFonts.inter(
                              fontSize: 13,
                              color: Colors.black,
                              fontWeight: FontWeight.w800,
                            ),
                          );
                        }
                    ),
                    Text(
                      "${customerData.region}-${customerData.routeno}",
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      customerData.street,
                      style: GoogleFonts.inter(
                        fontSize: 8,
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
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
                        customerData.customerCode.trim().isNotEmpty
                            ? "Customer Code: ${customerData.customerCode.trim()}"
                            : "Customer Id  : ${customerData.customerId}",
                        style: GoogleFonts.inter(
                          fontSize: 8,
                          color: Colors.black,
                          fontWeight: FontWeight.w400,
                        ),
                        maxLines: 1,
                      ),
                      Text(
                        "Phone Number 1  : ${customerData.customerPhoneNumbers?.isNotEmpty == true ? customerData.customerPhoneNumbers![0] : 'N/A'}",
                        style: GoogleFonts.inter(
                          fontSize: 8,
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        "Phone Number 2  : ${customerData.customerPhoneNumbers?.length == 2 ? customerData.customerPhoneNumbers![1] : 'N/A'}",
                        style: GoogleFonts.inter(
                          fontSize: 8,
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        "Email  : ${customerData.email}",
                        style: GoogleFonts.inter(
                          fontSize: 8,
                          color: Colors.black,
                          fontWeight: FontWeight.w400,
                        ),
                      )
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
                          width: width*.2,
                          child: Text(
                            customerData.buildingname,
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
                      "Building Number:${customerData.buildingno}",
                      style: GoogleFonts.inter(
                        fontSize: 8,
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      "Floor Number    : ${customerData.floorno}",
                      style: GoogleFonts.inter(
                        fontSize: 8,
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      "Room Number   : ${customerData.roomNo}",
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
            SizedBox(
              width: double.infinity,
              child: Consumer<SalesManProvider>(
                builder: (context, salesManPro, child) {
                  List<SalesReturnTableItem> tableItems = [];

                  // Debug prints to verify data
                  print('Return Agreement Items: ${salesManPro.getSelectedReturnAgreementItems()}');
                  print('Five Gallon Lost Deposit: ${salesManPro.fiveGallonLostDeposit}');
                  print('Five Gallon Lost Facility: ${salesManPro.fiveGallonLostFacility}');

                  // Add return agreement items (e.g., Filled/Empty Five Gallon Bottles, Accessories)

                  tableItems.add(
                    SalesReturnTableItem(
                      itemName: 'Hot & Cool Dispensor',

                      saleType: 'Facility', // Adjust based on your data (e.g., Sale, Deposit)
                      quantity: 1, serialno: customerData.serviceRequestId,

                    ),
                  );


                  // Add five-gallon lost deposit items




                  // If tableItems is empty, return an empty widget
                  if (tableItems.isEmpty) {
                    print('Table items is empty');
                    return const SizedBox.shrink();
                  }

                  // Return DataTable with populated data
                  return DataTable(
                    columnSpacing: 13,
                    horizontalMargin: 2,
                    dataRowMinHeight: 20,
                    dataRowMaxHeight: 30,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    headingRowColor: MaterialStateColor.resolveWith(
                          (states) => whiteFFFF,
                    ),
                    dividerThickness: 0.7,
                    showBottomBorder: true,
                    headingRowHeight: 20,
                    columns: <DataColumn>[
                      DataColumn(
                        label: Text(
                          "ITEM",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.inter(
                            fontSize: 10,
                            color: Colors.black,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          "SERIAL NUMBER",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.inter(
                            fontSize: 10,
                            color: Colors.black,
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 1,
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          "SALE TYPE",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.inter(
                            fontSize: 10,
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
                            fontSize: 10,
                            color: Colors.black,
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 1,
                        ),
                      ),
                    ],
                    rows: tableItems.map((item) => DataRow(
                      cells: [
                        DataCell(
                          Text(
                            item.itemName,
                            textAlign: TextAlign.center,
                            style: GoogleFonts.inter(
                              fontSize: 9,
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 1,
                          ),
                        ),
                        DataCell(
                          Text(
                            item.serialno,
                            textAlign: TextAlign.center,
                            style: GoogleFonts.inter(
                              fontSize: 9,
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 1,
                          ),
                        ),
                        DataCell(
                          Text(
                            item.saleType,
                            textAlign: TextAlign.center,
                            style: GoogleFonts.inter(
                              fontSize: 9,
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 1,
                          ),
                        ),
                        DataCell(
                          Text(
                            item.quantity.toString(),
                            textAlign: TextAlign.center,
                            style: GoogleFonts.inter(
                              fontSize: 9,
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 1,
                          ),
                        ),
                      ],
                    )).toList(),
                  );
                },
              ),
            ),
            sizedBoxHT10,
            Row(
              children: [
                Expanded(
                  child: Consumer<SalesExecutiveProvider>(
                      builder: (context12,provider,child) {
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
                                text: "This is agreed between both parties mentioned here under on the ",
                                style: GoogleFonts.inter(
                                  fontWeight: FontWeight.w400,
                                  color: Colors.black,
                                  fontSize: 8,
                                ),
                              ),
                              TextSpan(
                                text: "Date of ${outputDateFormat.format(DateTime.now())}",
                                // text: "Date of ${provider.outputDateFormat.format(customerData.createdAt!)}",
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
                                text:
                                customerData.customerName,
                                style: GoogleFonts.inter(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                  fontSize: 8,
                                ),
                              ),
                              TextSpan(
                                text:
                                " Shall be called as second party.",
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
                      }
                  ),
                ),
              ],
            ),
            sizedBoxHT15,
            Container(
              width: double.infinity,
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  color: Colors.white, // Background color of the container
                  border: Border.all(color: grey9B9B.withOpacity(0.3))),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Customer signed and verified details through  OTP",
                    style: GoogleFonts.inter(
                      fontSize: 9,
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      // "Sales Executive Name   : ${customerData.addedByName}",
                      "Area Salesman Mob No : $userPhone  ",
                      style: GoogleFonts.inter(
                        fontSize: 6.69,
                        color: Colors.black,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "Service Day : ${customerData.deliveryDay} ",
                      style: GoogleFonts.inter(
                        fontSize: 6,
                        color: Colors.black,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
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
    final provider = Provider.of<Servicerequestcontrollers>(context);
    final selectedIndex = provider.selectedIndexforinvoiceSR;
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
class SalesTableItem {
  final String itemName;
  final String saleType; // Sale, Facility, Return, etc.
  final double price;
  final int quantity;
  final double amount;

  SalesTableItem({
    required this.itemName,
    required this.saleType,
    required this.price,
    required this.quantity,
    required this.amount,
  });
}
