import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/storeOperator/showAddStoreOperatorDialog.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/serviceAgreementControllerForSE.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/AddEnquiryScreen/AgreementRecieptScreen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/navBar/bottomNavigation_Widget.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Salesman/views/navBarScreen/navBarScreen.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../../../Sales Executive/models/customerDetailsModel.dart';

class InvoiceScreenForSalesMan extends StatelessWidget {
  final CustomerDetailsModel customerData;
   const InvoiceScreenForSalesMan({super.key,required this.customerData,});

  @override
  Widget build(BuildContext context) {

    var width = MediaQuery.of(context).size.width;
    final provider = Provider.of<ServiceAgreementProviderForSE>(context);
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: provider.selectedIndexforinvoice==1?"Invoice":'Service Agreement',
        fontSize: 16,
        fontWeight: wt500,
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: SingleChildScrollView(
          child: Consumer2<ServiceAgreementProviderForSE,SalesManProvider>(
            builder: (context56,provider,salesmanPro,child) {
              return Column(
                children: [
                  salesmanPro.isAgreementGenerated?Column(
              children: [
                provider.selectedIndexforinvoice == 1
                    ? AspectRatio(
                  aspectRatio: 1 / 1.41,
                  child: Container(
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
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Invoice",
                                  style: GoogleFonts.inter(
                                    fontSize: 14,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                sizedBoxHT3,
                                Text(
                                  "Ref.No. 1311774",
                                  style: GoogleFonts.inter(
                                    fontSize: 11,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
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
                          ],
                        ),
                        sizedBoxHT3,
                        Divider(
                          color: grey9B9B.withOpacity(0.5),
                        ),
                        sizedBoxHT10,

                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Muhammed Faris KK",
                                    style: GoogleFonts.inter(
                                      fontSize: 10,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    "Dubai,Route 60, Shamkha 21, Al Nasar Building",
                                    style: GoogleFonts.inter(
                                      fontSize: 8,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    maxLines: 1,
                                  ),
                                  Text(
                                    "005 7483347",
                                    style: GoogleFonts.inter(
                                      fontSize: 8,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  Text(
                                    "Faris@gmail.com",
                                    style: GoogleFonts.inter(
                                      fontSize: 8,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  sizedBoxHT5,
                                  const Text(
                                    'Invoice No          : AUHINV24- 1027603',
                                    style: TextStyle(fontWeight: FontWeight.w600,fontSize: 10),
                                  ),
                                  const Text(
                                    'Payment Mode  : Cash',
                                    style: TextStyle(fontWeight: FontWeight.w600,fontSize: 10),
                                  ),
                                  const Text(
                                    'Date & Time       : Dec 2, 2024 at 10:00 AM',
                                    style: TextStyle(fontWeight: FontWeight.w600,fontSize: 10),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        sizedBoxHT10,
                        Container(
                          padding: const EdgeInsets.all(1),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              border:Border.all(color: grey.shade300)
                          ),
                          child: Column(
                            children: [
                              SizedBox(
                                width: double.infinity,
                                child: DataTable(

                                  columnSpacing: 20,
                                  horizontalMargin: 3,
                                  dataRowMinHeight: 7,
                                  dataRowMaxHeight: 18,
                                  headingRowColor:
                                  MaterialStateColor.resolveWith(
                                        (states) => whiteFFFF,
                                  ),
                                  dividerThickness: 1.01,
                                  showBottomBorder: true,
                                  // border: TableBorder.symmetric(
                                  //   borderRadius: BorderRadius.all(Radius.circular(25)),
                                  //     // inside: BorderSide(color: Colors.grey.shade300),
                                  //     // outside: BorderSide(color: Colors.grey.shade300),
                                  //     ),
                                  headingRowHeight: 20,
                                  columns: <DataColumn>[
                                    DataColumn(
                                      label: Text(
                                        "NEW ITEM",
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
                                        "AMOUNT",
                                        style: GoogleFonts.inter(
                                          fontSize: 8,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                  rows: [
                                    DataRow(
                                      cells: [
                                        DataCell(
                                          Text(
                                            "Hot & Cool Dispenser",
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
                                            "Facility",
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
                                            "0.00",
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
                                            "0.00",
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
                                            "0.00",
                                            style: GoogleFonts.inter(
                                              fontSize: 7,
                                              color: Colors.black,
                                              fontWeight: FontWeight.w800,
                                            ),
                                            maxLines: 1,
                                          ),
                                        ),
                                      ],
                                    ),
                                    DataRow(
                                      cells: [
                                        DataCell(
                                          Text(
                                            "Mini Water Dispenser",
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
                                            "Facility",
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
                                            "0.00",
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
                                            "0.00",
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
                                            "0.00",
                                            style: GoogleFonts.inter(
                                              fontSize: 7,
                                              color: Colors.black,
                                              fontWeight: FontWeight.w800,
                                            ),
                                            maxLines: 1,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              sizedBoxHT10,
                              Padding(
                                padding: const EdgeInsets.only(right: 8),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    RichText(
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text: "Total Amount",
                                            style: GoogleFonts.inter(
                                              fontSize: 9,
                                              color: Colors.black,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          TextSpan(
                                            text: ":     ",
                                            style: GoogleFonts.inter(
                                              fontSize: 9,
                                              color: Colors.black,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          TextSpan(
                                            text: "AED 20.00",
                                            style: GoogleFonts.inter(
                                              fontSize: 9,
                                              color: Colors.black,
                                              fontWeight: FontWeight.w800,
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
                          ),
                        ),
                        const Spacer(),
                      ],
                    ),
                  ),
                )
                    : ServiceAgreementContainer(customerData: customerData, items: [], totalAmount: 2500,),
              ],
            ):AspectRatio(
                    aspectRatio: 1 / 1.41,
                    child: Container(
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
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Invoice",
                                    style: GoogleFonts.inter(
                                      fontSize: 14,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  sizedBoxHT3,
                                  Text(
                                    "Ref.No. 1311774",
                                    style: GoogleFonts.inter(
                                      fontSize: 11,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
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
                            ],
                          ),
                          sizedBoxHT3,
                          Divider(
                            color: grey9B9B.withOpacity(0.5),
                          ),
                          sizedBoxHT10,

                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Muhammed Faris KK",
                                      style: GoogleFonts.inter(
                                        fontSize: 10,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    Text(
                                      "Dubai,Route 60, Shamkha 21, Al Nasar Building",
                                      style: GoogleFonts.inter(
                                        fontSize: 8,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      maxLines: 1,
                                    ),
                                    Text(
                                      "005 7483347",
                                      style: GoogleFonts.inter(
                                        fontSize: 8,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Text(
                                      "Faris@gmail.com",
                                      style: GoogleFonts.inter(
                                        fontSize: 8,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    sizedBoxHT5,
                                    const Text(
                                      'Invoice No          : AUHINV24- 1027603',
                                      style: TextStyle(fontWeight: FontWeight.w600,fontSize: 10),
                                    ),
                                    const Text(
                                      'Payment Mode  : Cash',
                                      style: TextStyle(fontWeight: FontWeight.w600,fontSize: 10),
                                    ),
                                    const Text(
                                      'Date & Time       : Dec 2, 2024 at 10:00 AM',
                                      style: TextStyle(fontWeight: FontWeight.w600,fontSize: 10),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          sizedBoxHT10,
                          Container(
                            padding: const EdgeInsets.all(1),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5),
                                border:Border.all(color: grey.shade300)
                            ),
                            child: Column(
                              children: [
                                SizedBox(
                                  width: double.infinity,
                                  child: DataTable(

                                    columnSpacing: 20,
                                    horizontalMargin: 3,
                                    dataRowMinHeight: 7,
                                    dataRowMaxHeight: 18,
                                    headingRowColor:
                                    MaterialStateColor.resolveWith(
                                          (states) => whiteFFFF,
                                    ),
                                    dividerThickness: 1.01,
                                    showBottomBorder: true,
                                    // border: TableBorder.symmetric(
                                    //   borderRadius: BorderRadius.all(Radius.circular(25)),
                                    //     // inside: BorderSide(color: Colors.grey.shade300),
                                    //     // outside: BorderSide(color: Colors.grey.shade300),
                                    //     ),
                                    headingRowHeight: 20,
                                    columns: <DataColumn>[
                                      DataColumn(
                                        label: Text(
                                          "NEW ITEM",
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
                                          "AMOUNT",
                                          style: GoogleFonts.inter(
                                            fontSize: 8,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ],
                                    rows: [
                                      DataRow(
                                        cells: [
                                          DataCell(
                                            Text(
                                              "Hot & Cool Dispenser",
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
                                              "Facility",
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
                                              "0.00",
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
                                              "0.00",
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
                                              "0.00",
                                              style: GoogleFonts.inter(
                                                fontSize: 7,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w800,
                                              ),
                                              maxLines: 1,
                                            ),
                                          ),
                                        ],
                                      ),
                                      DataRow(
                                        cells: [
                                          DataCell(
                                            Text(
                                              "Mini Water Dispenser",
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
                                              "Facility",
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
                                              "0.00",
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
                                              "0.00",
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
                                              "0.00",
                                              style: GoogleFonts.inter(
                                                fontSize: 7,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w800,
                                              ),
                                              maxLines: 1,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                sizedBoxHT10,
                                Padding(
                                  padding: const EdgeInsets.only(right: 8),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      RichText(
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text: "Total Amount",
                                              style: GoogleFonts.inter(
                                                fontSize: 9,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            TextSpan(
                                              text: ":     ",
                                              style: GoogleFonts.inter(
                                                fontSize: 9,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            TextSpan(
                                              text: "AED 20.00",
                                              style: GoogleFonts.inter(
                                                fontSize: 9,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w800,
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
                            ),
                          ),
                          const Spacer(),
                        ],
                      ),
                    ),
                  ),

                  salesmanPro.isAgreementGenerated?
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 15.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomIconButton(
                          index: 1,
                          onTap: () {
                            provider.updateIndexforinvoice(1);
                          },
                          icon: Icons.keyboard_arrow_left,
                        ),
                        sizedBoxWT15,
                        CustomIconButton(
                          index: 0,
                          onTap: () {
                            provider.updateIndexforinvoice(0);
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
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Row(
          children: [
            Expanded(
              child: SecondaryButton_Widget(
                text: "Share Invoice",
                onPressed: () {
                  print("sharebutton pressed");
                  Share.share('Here is your invoice');
                  // Navigator.pop(context);
                },
              ),
            ),
            sizedBoxWT10,
            Expanded(
              child: Consumer<SalesManProvider>(
                builder: (context32,salesmanPro,child) {
                  return PrimaryButton_Widget(
                    text: "Submit",
                    onPressed: () async {
                      final userData = await salesmanPro.getUserData();
                      pushAndRemoveUntil(NavBarScreen(userId: userData["userId"]??"", userName: userData["userName"]??"", userPhone: userData["phoneNumber"]??"", region: userData["region"]??"", regionId: userData["regionId"]??"", route: userData["route"]??""), context);
                    },
                  );
                }
              ),
            ),
          ],
        ),
      ),
    );
  }
}
class ServiceAgreementContainer extends StatelessWidget {
  final CustomerDetailsModel customerData;
  final List<Map<String, dynamic>> items;
  final double totalAmount;
  const ServiceAgreementContainer({super.key,required this.customerData,required this.items,required this.totalAmount});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return AspectRatio(
      aspectRatio: 1 / 1.5,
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
                      "Riviere-Mineral-Water",
                      style: GoogleFonts.inter(
                        fontSize: 8,
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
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
                    Text(
                      "New Agreement",
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        color: Colors.black,
                        fontWeight: FontWeight.w800,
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
                    Text(
                      customerData.landMark,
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
            sizedBoxHT10,
            Divider(
              color: grey9B9B.withOpacity(0.5),
            ),
            sizedBoxHT10,
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        customerData.name,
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
                        customerData.phone,
                        style: GoogleFonts.inter(
                          fontSize: 8,
                          color: Colors.black,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Text(
                        customerData.email,
                        style: GoogleFonts.inter(
                          fontSize: 8,
                          color: Colors.black,
                          fontWeight: FontWeight.w400,
                        ),
                      )
                    ],
                  ),
                ),
                const SizedBox(
                  width: 40,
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
                            "Skyline Towers of Dubai",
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
                      "Building Number:VL 17",
                      style: GoogleFonts.inter(
                        fontSize: 8,
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Consumer<SalesExecutiveProvider>(
                        builder: (context12,provider,child) {
                          return Text(
                            "Floor Number    : 2",
                            // "Issued on: ${provider.outputDateTimeFormat.format(customerData.createdAt!)}",
                            style: GoogleFonts.inter(
                              fontSize: 8,
                              color: Colors.black,
                              fontWeight: FontWeight.w400,
                            ),
                          );
                        }
                    ),
                    Consumer<SalesExecutiveProvider>(
                        builder: (context12,provider,child) {
                          return Text(
                            "Room Number   : 2",
                            // "Issued on: ${provider.outputDateTimeFormat.format(customerData.createdAt!)}",
                            style: GoogleFonts.inter(
                              fontSize: 8,
                              color: Colors.black,
                              fontWeight: FontWeight.w400,
                            ),
                          );
                        }
                    ),
                  ],
                )
              ],
            ),
            sizedBoxHT10,
            Table(
              columnWidths: const {
                0: FixedColumnWidth(120.0),  // Column 0 width fixed to 100 pixels
                1: FlexColumnWidth(1),       // Column 1 takes twice the space of Column 2
                2: FlexColumnWidth(1),       // Column 2 takes normal space
                3: FlexColumnWidth(0.75),       // Column 2 takes normal space
                4: FlexColumnWidth(1),       // Column 2 takes normal space
              },
              border: TableBorder.all(color: Colors.black12,borderRadius: BorderRadius.circular(5)),
              children: [
                // Table header
                const TableRow(
                  children: [
                    Padding(
                      padding: EdgeInsets.all(5),
                      child: Text('NEW ITEM  ',textAlign: TextAlign.center,
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 8)),
                    ),
                    Padding(
                      padding: EdgeInsets.all(5),
                      child: Text('SALE TYPE',textAlign: TextAlign.center,
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 8)),
                    ),
                    Padding(
                      padding: EdgeInsets.all(5),
                      child: Text('RATE',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 8)),
                    ), Padding(
                      padding: EdgeInsets.all(5),
                      child: Text('QTY',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 8)),
                    ),
                    Padding(
                      padding: EdgeInsets.all(5),
                      child: Text('AMOUNT',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 8)),
                    ),
                  ],
                ),
                // Table rows from items list
                ...items.map((item) => TableRow(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(5),
                      child: Text(item['name'],
                          style: const TextStyle(fontSize: 7)),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(5),
                      child: Text(item['type'],
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 7)),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(5),
                      child: Text('${item['rate']} AED',
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 7)),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(5),
                      child: Text('${item['quantity']}',
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 7)),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(5),
                      child: Text('${item['amount']} AED',
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 7)),
                    ),
                  ],
                )),
              ],
            ),
            sizedBoxHT10,
            Row(
              children: [
                Expanded(
                  child: Consumer<SalesExecutiveProvider>(
                      builder: (context12,provider,child) {
                        return RichText(
                          text: TextSpan(
                            style: GoogleFonts.inter(
                              fontSize: 7,
                              color: Colors.black,
                              fontWeight: FontWeight.w400,
                            ),
                            children: [
                              const TextSpan(
                                text: "This agreed between both parties mentioned here under on the ",
                              ),
                              TextSpan(
                                text: "Date of ",
                                // text: "Date of ${provider.outputDateFormat.format(customerData.createdAt!)}",
                                style: GoogleFonts.inter(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                  fontSize: 8,
                                ),
                              ),
                              const TextSpan(
                                text:
                                " Riviere Mineral Water desalination & filling factory shall be called first party and Muhammed Faris KK Shall be called as second party.",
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
                     "Sales Executive Name   : ${customerData.addedByName}",
                     // "\nArea Salesman Mob No : 055 8745216  ",
                     style: GoogleFonts.inter(
                       fontSize: 6.69,
                       color: Colors.black,
                       fontWeight: FontWeight.w500,
                     ),
                   ),
                   Text(
                     // "Sales Executive Name   : ${customerData.addedByName}",
                     "Area Salesman Mob No : 055 8745216  ",
                     style: GoogleFonts.inter(
                       fontSize: 6.69,
                       color: Colors.black,
                       fontWeight: FontWeight.w500,
                     ),
                   ),
                 ],
               ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "Service Day : ${customerData.serviceDay} ",
                      style: GoogleFonts.inter(
                        fontSize: 6,
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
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
    final provider = Provider.of<ServiceAgreementProviderForSE>(context);
    final selectedIndex = provider.selectedIndexforinvoice;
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
