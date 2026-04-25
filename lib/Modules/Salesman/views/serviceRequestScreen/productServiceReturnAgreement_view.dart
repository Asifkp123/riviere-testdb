
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Models/productModel.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Driver/Provider/Driver_provider.dart';
import '../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../../Sales Executive/controller/serviceAgreementControllerForSE.dart';
import '../../../Sales Executive/models/customerDetailsModel.dart';
import '../../controllers/salesManProvider.dart';
import '../../controllers/serviceAgreementController.dart';
import '../homeScreen/views/InvoiceScreen.dart';
import '../navBarScreen/navBarScreen.dart';
import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';


class ProductServiceReturnAgreementScreen extends StatefulWidget {
  final CustomerDetailsModel customerData;
  String userPhone,billId;
  String? billIdExtra;
  ServiceProductModel products;
  String? fromNew;
   ProductServiceReturnAgreementScreen({super.key,required this.customerData,required this.userPhone,required this.billId, this.billIdExtra,required this.products,this.fromNew = ""});

  @override
  State<ProductServiceReturnAgreementScreen> createState() => _ProductServiceReturnAgreementScreenState();
}

class _ProductServiceReturnAgreementScreenState
    extends State<ProductServiceReturnAgreementScreen> {
  bool _showExtra = false;
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return  PopScope(
      canPop: false,
      child: Scaffold(
          backgroundColor: whiteF7F7,
          appBar: Appbar_Widget(
            title: 'Service Agreement',
            fontSize: 16,
            fontWeight: wt500,
           showBackButton: false,
          ),
          body: Column(
        children: [
          sizedBoxHT10,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
            child: AspectRatio(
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
                            Text(
                              _showExtra ? "Extra Agreement" : "Return Agreement",
                              style: GoogleFonts.inter(
                                fontSize: 13,
                                color: Colors.black,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              "${widget.customerData.region}-${widget.customerData.route}",
                              style: GoogleFonts.inter(
                                fontSize: 11,
                                color: Colors.black,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              widget.customerData.landMark,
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
                                widget.customerData.customerName,
                                style: GoogleFonts.inter(
                                  fontSize: 10.2,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                widget.customerData.customerId,
                                style: GoogleFonts.inter(
                                  fontSize: 8.5,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w400,
                                ),
                                maxLines: 1,
                              ),
                              Text(
                                widget.customerData.customerPhone,
                                style: GoogleFonts.inter(
                                  fontSize: 8.5,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              Text(
                                widget.customerData.email,
                                style: GoogleFonts.inter(
                                  fontSize: 8.5,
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
                                    fontSize: 8.5,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                SizedBox(
                                  width: width*.2,
                                  child: Text(
                                    widget.customerData.buildingName,
                                    style: GoogleFonts.inter(
                                      fontSize: 8.5,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              "Building Number:${widget.customerData.buildingNumber}",
                              style: GoogleFonts.inter(
                                fontSize: 8.5,
                                color: Colors.black,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            Text(
                              "Floor Number    : ${widget.customerData.floor}",
                              style: GoogleFonts.inter(
                                fontSize: 8.5,
                                color: Colors.black,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            Text(
                              "Room Number   : ${widget.customerData.roomNumber}",
                              style: GoogleFonts.inter(
                                fontSize: 8.5,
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
                      // padding: const EdgeInsets.all(1),
                      decoration: BoxDecoration(
                          borderRadius:
                          BorderRadius.circular(5),
                          border:
                          Border.all(color: grey.shade300)),
                      child:Consumer<SalesManProvider>(
                          builder: (context11, salesManPro, child) {
                            List<SalesTableItem> tableItems = [];

                            if (_showExtra) {
                              final extraItems = salesManPro.getSelectedExtraAgreementItems();
                              for (var item in extraItems) {
                                tableItems.add(
                                  SalesTableItem(
                                    itemName: item.productName,
                                    saleType: item.plans,
                                    price: 0,
                                    quantity: item.salesCount,
                                    amount: 0,
                                  ),
                                );
                              }
                            } else {

                              tableItems.add(
                                SalesTableItem(
                                  itemName: widget.products.productName,
                                  saleType: widget.products.plans,
                                  price: widget.products.plans == "Sale" ? widget.products.price : 0,
                                  quantity: 1,
                                  amount: widget.products.plans == "Sale" ? widget.products.price : 0,
                                ),
                              );
                            }

                            //lost agreement container

                            if (tableItems.isEmpty) {
                              return const SizedBox.shrink();
                            }
                            return Column(
                              children: [
                                SizedBox(
                                  width: double.infinity,
                                  child: DataTable(
                                    columnSpacing: 10,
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
                                      // DataColumn(
                                      //   label: Text(
                                      //     "SERIAL NUMBER",
                                      //     textAlign: TextAlign.center,
                                      //     style: GoogleFonts.inter(
                                      //       fontSize: 8,
                                      //       color: Colors.black,
                                      //       fontWeight: FontWeight.w600,
                                      //     ),
                                      //     maxLines: 1,
                                      //   ),
                                      // ),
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
                                        // DataCell(
                                        //   Text(
                                        //  products.serialNumber,
                                        //     textAlign: TextAlign.center,
                                        //     style: GoogleFonts.inter(
                                        //       fontSize: 7,
                                        //       color: Colors.black,
                                        //       fontWeight: FontWeight.w500,
                                        //     ),
                                        //     maxLines: 1,
                                        //   ),
                                        // ),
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
                                            item.price.toString(),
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
                                            item.amount.toString(),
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

                                if (_showExtra)
                                  Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      "Stand By",
                                      style: GoogleFonts.inter(
                                        fontSize: 8,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w700,
                                      ),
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
                                              "${tableItems.fold(0.0, (price, item) => price +item.amount).toStringAsFixed(2)} AED",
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
                                        widget.customerData.customerName,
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
                              "Area Salesman Mob No : ${widget.userPhone}  ",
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
                              "Service Day : ${widget.customerData.serviceDay} ",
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
            ),
          ),
          if (widget.fromNew == "Standby") ...[
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomIconButton(
                    index: 0,
                    icon: Icons.keyboard_arrow_left,
                    isSelected: !_showExtra,
                    onTap: () {
                      setState(() {
                        _showExtra = false;
                      });
                    },
                  ),
                  const SizedBox(width: 30),
                  CustomIconButton(
                    index: 1,
                    icon: Icons.keyboard_arrow_right,
                    isSelected: _showExtra,
                    onTap: () {
                      setState(() {
                        _showExtra = true;
                      });
                    },
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: SafeArea(
            child: SizedBox(
              height: 50,
              child:Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15.0,),
                child: Row(
                  children: [
                    Consumer2<SalesManProvider, ServiceAgreementProviderForSE>(
                      builder: (ctx, salesmanPro, agreementPro, _) {
                        // agreementPro.isGeneratePdf= false;
                        if (agreementPro.isGeneratePdf) {
                          return const Expanded(
                            child: Center(
                              child: SizedBox(
                                width: 24,
                                height: 24,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  color: blue0DED,
                                ),
                              ),
                            ),
                          );
                        }

                        return Expanded(
                          child: SecondaryButton_Widget(
                            text: "Share",
                            // onPressed:() => runOnce((){
                            //   generateAndSharePdf(widget.customerData,widget.products,widget.userPhone);
                            // }),
                            onPressed: () => runOnce(() {
                              if (_showExtra) {
                                final salesManPro = Provider.of<SalesManProvider>(context, listen: false);
                                final extraItems = salesManPro.getSelectedExtraAgreementItems();
                                generateAndShareExtraPdf(widget.customerData, extraItems, widget.userPhone);
                              } else {

                                generateAndSharePdf(widget.customerData, widget.products, widget.userPhone);
                              }
                            }),
                          ),
                        );
                      },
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
                                pushAndRemoveUntil(NavBarScreenForSaleMan(userId: userId!, userName: userName!, userPhone: phoneNumber!, region:region!,
                                  regionId: regionId!, route: route!, userDesignation: jobRole!, routeId: routeId!.first,), context);
                              },
                            );
                          }
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

Future<Uint8List> generatePdf(customerData, products, userPhone) async {
  final pdf = pw.Document();
  final logoBytes = (await rootBundle.load('assets/images/Logo.png'))
      .buffer
      .asUint8List();
  final backImage  = (await rootBundle.load('assets/invoice_backside.png')).buffer.asUint8List();
  pdf.addPage(
    pw.Page(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(15),
      build: (pw.Context context)  {
        return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.SizedBox(height: 20),
        // Header
        pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
        // Logo + Company info
        pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
        pw.Image(
        pw.MemoryImage(
          logoBytes,
        ),
        width: 60,
        ),
        pw.SizedBox(height: 2),
        pw.Text("Mineral-Water",
        style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold)),
        pw.SizedBox(height: 3),
        pw.Text("Inside (ICAD - Building #504 - Al Jazair St - 1)",
        style: pw.TextStyle(fontSize: 7)),
        pw.Text("Toll Free 800 50005", style: pw.TextStyle(fontSize: 8)),
        pw.Text("email: info@rivierawater.com", style: pw.TextStyle(fontSize: 8)),
        ],
        ),
        // Return Agreement info
        pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.end,
        children: [
        pw.Text("Return Agreement",
        style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold)),
        pw.Text("${customerData.region}-${customerData.route}", style: pw.TextStyle(fontSize: 11)),
        pw.Text(customerData.landMark, style: pw.TextStyle(fontSize: 8)),
        ],
        ),
        ],
        ),

        pw.SizedBox(height: 5),
        pw.Divider(color: PdfColors.grey300),
        pw.SizedBox(height: 5),

        // Customer details
        pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
        // Left column
        pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
        pw.Text(customerData.customerName,
        style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold)),
        pw.Text(customerData.customerId, style: pw.TextStyle(fontSize: 8)),
        pw.Text(customerData.customerPhone, style: pw.TextStyle(fontSize: 8)),
        pw.Text(customerData.email, style: pw.TextStyle(fontSize: 8)),
        ],
        ),
        // Right column
        pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
        pw.Text("Building Name: ${customerData.buildingName}", style: pw.TextStyle(fontSize: 8)),
        pw.Text("Building Number: ${customerData.buildingNumber}", style: pw.TextStyle(fontSize: 8)),
        pw.Text("Floor Number: ${customerData.floor}", style: pw.TextStyle(fontSize: 8)),
        pw.Text("Room Number: ${customerData.roomNumber}", style: pw.TextStyle(fontSize: 8)),
        ],
        ),
        ],
        ),

        pw.SizedBox(height: 10),

        // Table
        pw.Table.fromTextArray(
        headers: ["ITEM", "SALE TYPE", "PRICE", "QTY", "TOTAL"],
        data: [
        [
        products.productName,
        products.plans,
        products.customerPrice.toString(),
        "1",
        products.customerPrice.toString(),
        ]
        ],
        headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 8),
        cellStyle: const pw.TextStyle(fontSize: 7),
        cellAlignment: pw.Alignment.center,
        headerDecoration: const pw.BoxDecoration(),
        columnWidths: {
        0: const pw.FlexColumnWidth(3), // ITEM
        1: const pw.FlexColumnWidth(2), // SALE TYPE
        2: const pw.FlexColumnWidth(1), // PRICE
        3: const pw.FlexColumnWidth(1), // QTY
        4: const pw.FlexColumnWidth(1), // TOTAL
        },
        ),

        pw.SizedBox(height: 5),

        // Total Amount
        pw.Align(
        alignment: pw.Alignment.centerRight,
        child: pw.Text(
        "Total Amount: ${products.customerPrice} AED",
        style: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold),
        ),
        ),

        pw.SizedBox(height: 15),

        // Agreement Text
        pw.Text(
        "This is agreed between both parties on ${DateTime.now().toString().split(' ').first}. "
        "Riviere Mineral Water desalination & filling factory shall be called first party and "
        "${customerData.customerName} shall be called second party.",
        style: pw.TextStyle(fontSize: 8),
        ),

        pw.SizedBox(height: 15),

        // Customer signature
        pw.Container(
        width: double.infinity,
        padding: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: pw.BoxDecoration(
        border: pw.Border.all(color: PdfColors.grey300),
        borderRadius: pw.BorderRadius.circular(5),
        ),
        child: pw.Text(
        "Customer signed and verified details through OTP",
        style: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold),
        ),
        ),

        pw.Spacer(),

        // Footer row
        pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
        pw.Text("Area Salesman Mob No: $userPhone", style: pw.TextStyle(fontSize: 7)),
        pw.Text("Service Day: ${customerData.serviceDay}", style: pw.TextStyle(fontSize: 7)),
        ],
        ),
        ],
        );
      },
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
  return pdf.save();
}

Future<void> generateAndSharePdf(customerData, products, userPhone) async {
  final pdfBytes = await generatePdf(customerData, products, userPhone);

  // 👇 create a dynamic filename
  final fileName = 'Return_Agreement_${DateTime.now().millisecondsSinceEpoch % 100}.pdf';

  await Printing.sharePdf(
    bytes: pdfBytes,
    filename: fileName,
  );
}
Future<Uint8List> generateExtraPdf(
    customerData, List extraItems, String userPhone)
async {
  final pdf = pw.Document();
  final logoBytes =
  (await rootBundle.load('assets/images/Logo.png')).buffer.asUint8List();
  final backImage =
  (await rootBundle.load('assets/invoice_backside.png')).buffer.asUint8List();

  pdf.addPage(
    pw.Page(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(15),
      build: (pw.Context context) {
        return pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.SizedBox(height: 20),
            // Header
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                // Logo + Company info
                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Image(pw.MemoryImage(logoBytes), width: 60),
                    pw.SizedBox(height: 2),
                    pw.Text("Mineral-Water",
                        style: pw.TextStyle(
                            fontSize: 12, fontWeight: pw.FontWeight.bold)),
                    pw.SizedBox(height: 3),
                    pw.Text(
                        "Inside (ICAD - Building #504 - Al Jazair St - 1)",
                        style: pw.TextStyle(fontSize: 7)),
                    pw.Text("Toll Free 800 50005",
                        style: pw.TextStyle(fontSize: 8)),
                    pw.Text("email: info@rivierawater.com",
                        style: pw.TextStyle(fontSize: 8)),
                  ],
                ),
                // Extra Agreement info
                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.end,
                  children: [
                    pw.Text("Extra Agreement",
                        style: pw.TextStyle(
                            fontSize: 13, fontWeight: pw.FontWeight.bold)),
                    pw.Text("${customerData.region}-${customerData.route}",
                        style: pw.TextStyle(fontSize: 11)),
                    pw.Text(customerData.landMark,
                        style: pw.TextStyle(fontSize: 8)),
                  ],
                ),
              ],
            ),
            pw.SizedBox(height: 5),
            pw.Divider(color: PdfColors.grey300),
            pw.SizedBox(height: 5),
            // Customer details
            pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(customerData.customerName,
                        style: pw.TextStyle(
                            fontSize: 10, fontWeight: pw.FontWeight.bold)),
                    pw.Text(customerData.customerId,
                        style: pw.TextStyle(fontSize: 8)),
                    pw.Text(customerData.customerPhone,
                        style: pw.TextStyle(fontSize: 8)),
                    pw.Text(customerData.email,
                        style: pw.TextStyle(fontSize: 8)),
                  ],
                ),
                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                        "Building Name: ${customerData.buildingName}",
                        style: pw.TextStyle(fontSize: 8)),
                    pw.Text(
                        "Building Number: ${customerData.buildingNumber}",
                        style: pw.TextStyle(fontSize: 8)),
                    pw.Text("Floor Number: ${customerData.floor}",
                        style: pw.TextStyle(fontSize: 8)),
                    pw.Text(
                        "Room Number: ${customerData.roomNumber}",
                        style: pw.TextStyle(fontSize: 8)),
                  ],
                ),
              ],
            ),
            pw.SizedBox(height: 10),
            pw.Table.fromTextArray(
              headers: ["ITEM", "SALE TYPE", "PRICE", "QTY", "TOTAL"],
              data: extraItems
                  .map((item) => [
                item.productName,
                item.plans,
                "0.0", // Always 0 for Standby
                item.salesCount.toString(),
                "0.0", // Always 0 for Standby
              ])
                  .toList(),
              headerStyle:
              pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 8),
              cellStyle: const pw.TextStyle(fontSize: 7),
              cellAlignment: pw.Alignment.center,
              headerDecoration: const pw.BoxDecoration(),
              columnWidths: {
                0: const pw.FlexColumnWidth(3),
                1: const pw.FlexColumnWidth(2),
                2: const pw.FlexColumnWidth(1),
                3: const pw.FlexColumnWidth(1),
                4: const pw.FlexColumnWidth(1),
              },
            ),
            pw.SizedBox(height: 12),
            pw.Align(
              alignment: pw.Alignment.centerLeft,
              child: pw.Text(
                "Stand By",
                style: pw.TextStyle(
                  fontSize: 11,
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColors.black,
                ),
              ),
            ),
            pw.SizedBox(height: 5),
            pw.Align(
              alignment: pw.Alignment.centerRight,
              child: pw.Text(
                "Total Amount: 0.00 AED",
                style: pw.TextStyle(
                    fontSize: 9, fontWeight: pw.FontWeight.bold),
              ),
            ),
            pw.SizedBox(height: 15),
            pw.Text(
              "This is agreed between both parties on ${DateTime.now().toString().split(' ').first}. "
                  "Riviere Mineral Water desalination & filling factory shall be called first party and "
                  "${customerData.customerName} shall be called second party.",
              style: pw.TextStyle(fontSize: 8),
            ),
            pw.SizedBox(height: 15),
            pw.Container(
              width: double.infinity,
              padding:
              const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: pw.BoxDecoration(
                border: pw.Border.all(color: PdfColors.grey300),
                borderRadius: pw.BorderRadius.circular(5),
              ),
              child: pw.Text(
                "Customer signed and verified details through OTP",
                style: pw.TextStyle(
                    fontSize: 9, fontWeight: pw.FontWeight.bold),
              ),
            ),
            pw.Spacer(),
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text("Area Salesman Mob No: $userPhone",
                    style: pw.TextStyle(fontSize: 7)),
                pw.Text("Service Day: ${customerData.serviceDay}",
                    style: pw.TextStyle(fontSize: 7)),
              ],
            ),
          ],
        );
      },
    ),
  );

  pdf.addPage(
    pw.Page(
      pageFormat: PdfPageFormat.a4,
      build: (pw.Context context) {
        return pw.Container(
          width: double.infinity,
          padding:
          const pw.EdgeInsets.symmetric(horizontal: 15, vertical: 20),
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

  return pdf.save();
}

Future<void> generateAndShareExtraPdf(
    customerData, List extraItems, String userPhone)
async {
  final pdfBytes = await generateExtraPdf(customerData, extraItems, userPhone);
  final fileName =
      'Extra_Agreement_${DateTime.now().millisecondsSinceEpoch % 100}.pdf';
  await Printing.sharePdf(bytes: pdfBytes, filename: fileName);
}

class CustomIconButton extends StatelessWidget {
  final double? size;
  final int index;
  final IconData icon;
  final VoidCallback onTap;
  final bool isSelected;

  const CustomIconButton({
    super.key,
    this.size,
    required this.icon,
    required this.onTap,
    required this.index,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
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
