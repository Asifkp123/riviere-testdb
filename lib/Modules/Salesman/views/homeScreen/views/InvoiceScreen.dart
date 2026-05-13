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
import 'package:riviere/Modules/Salesman/views/navBarScreen/navBarScreen.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../Driver/views/navBarScreen_Driver/navBarScreen_Driver.dart';
import '../../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../../../Sales Executive/models/customerDetailsModel.dart';
import '../../../controllers/serviceAgreementController.dart';
import '../../../pdfGenerate/invoicePdfForSalesMan.dart';

class InvoiceScreenForSalesMan extends StatefulWidget {
  final CustomerDetailsModel customerData;
  String billId;
  String userPhone;
  double totalAmount;
  String fromWhere;
  String userDesignation;
  InvoiceScreenForSalesMan({
    super.key,
    required this.customerData,
    required this.billId,
    required this.userPhone,
    required this.totalAmount,
    required this.fromWhere,
    required this.userDesignation,
  });

  @override
  State<InvoiceScreenForSalesMan> createState() =>
      _InvoiceScreenForSalesManState();
}

class _InvoiceScreenForSalesManState extends State<InvoiceScreenForSalesMan> {
  @override
  void initState() {
    super.initState();
    // Set selectedIndexforinvoice based on whether there's a NEW agreement
    // If isAgreementGenerated == false → set to 1 (Tax Invoice only)
    // If isAgreementGenerated == true → set to 0 (Service Agreements)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      SalesManProvider salesmanPro =
          Provider.of<SalesManProvider>(context, listen: false);
      ServiceAgreementProviderForSE provider =
          Provider.of<ServiceAgreementProviderForSE>(context, listen: false);

      // 🔍 DEBUG PRINTS
      print("🔍 DEBUG InvoiceScreenForSalesMan initState:");
      print("   isAgreementGenerated: ${salesmanPro.isAgreementGenerated}");
      print(
          "   selectedSaleAgreements.length: ${salesmanPro.selectedSaleAgreements.length}");
      print(
          "   Current selectedIndexforinvoice: ${provider.selectedIndexforinvoice}");

      // If there's an agreement (isAgreementGenerated == true), show Service Agreements
      // If no agreement (isAgreementGenerated == false), show Tax Invoice only
      bool hasNewAgreement = salesmanPro.isAgreementGenerated;

      // Filter out coupons from the check to see if we should show the agreement tab
      bool hasNonCouponAgreementItems = false;
      if (hasNewAgreement) {
        // Check extra items
        if (salesmanPro.extraFiveGallonDepositQty != 0 ||
            salesmanPro.extraFiveGallonFacilityQty != 0 ||
            (widget.customerData.extraRequestedMFOCCount ?? 0) > 0 ||
            (widget.customerData.extraRequestedCount ?? 0) > 0) {
          hasNonCouponAgreementItems = true;
        }

        if (!hasNonCouponAgreementItems) {
          for (var item in salesmanPro.getSelectedExtraAgreementItems(isForInvoice: false)) {
            if (!item.productName.toLowerCase().contains('coupon') || item.productName.toLowerCase().contains('cooler') || item.productName.toLowerCase().contains('dispenser')) {
              hasNonCouponAgreementItems = true;
              break;
            }
          }
        }

        // Standardized check for coupon-associated physical hardware (coolers/dispensers)
        if (!hasNonCouponAgreementItems) {
          bool hasCoolerCoupon = salesmanPro.couponsDataList.any((c) =>
              c.isSelected &&
              (c.couponName.toLowerCase().contains('cooler') ||
               c.couponName.toLowerCase().contains('dispenser')));
          if (hasCoolerCoupon) {
            hasNonCouponAgreementItems = true;
          }
        }

        if (!hasNonCouponAgreementItems &&
            (salesmanPro.fiveGallonReturnDeposit != 0 ||
                salesmanPro.fiveGallonReturnFacility != 0 ||
                salesmanPro.fiveGallonReturnFoc != 0)) {
          hasNonCouponAgreementItems = true;
        }

        if (!hasNonCouponAgreementItems) {
          for (var item in salesmanPro.getSelectedReturnAgreementItems()) {
            if (!item.productName.toLowerCase().contains('coupon') || item.productName.toLowerCase().contains('cooler') || item.productName.toLowerCase().contains('dispenser')) {
              hasNonCouponAgreementItems = true;
              break;
            }
          }
        }

        if (!hasNonCouponAgreementItems &&
            (salesmanPro.fiveGallonLostDeposit != 0 ||
                salesmanPro.fiveGallonLostFacility != 0 ||
                salesmanPro.lostFocQuantity != 0)) {
          hasNonCouponAgreementItems = true;
        }

        if (!hasNonCouponAgreementItems) {
          for (var item in salesmanPro.getSelectedLostAgreementItems()) {
            if (!item.productName.toLowerCase().contains('coupon') || item.productName.toLowerCase().contains('cooler') || item.productName.toLowerCase().contains('dispenser')) {
              hasNonCouponAgreementItems = true;
              break;
            }
          }
        }

        if (!hasNonCouponAgreementItems && salesmanPro.isCancelAgreement == "YES") {
          hasNonCouponAgreementItems = true;
        }
      }

      provider.updateIndexforinvoice(hasNonCouponAgreementItems ? 0 : 1);
      print(
          "   After update - selectedIndexforinvoice: ${provider.selectedIndexforinvoice}");
    });
  }

  @override
  Widget build(BuildContext context) {
    print(widget.fromWhere);
    print(widget.billId);
    print("fromWherefromWhere");
    SalesManProvider salesmanPro =
        Provider.of<SalesManProvider>(context, listen: false);
    var width = MediaQuery.of(context).size.width;
    final provider = Provider.of<ServiceAgreementProviderForSE>(context);
    print("🔴 Lost facility: ${salesmanPro.fiveGallonLostFacility}");
    print("🔴 Lost deposit: ${salesmanPro.fiveGallonLostDeposit}");
    print(
        "🔴 Lost items: ${salesmanPro.getSelectedLostAgreementItems().length}");
    print("🔴 lostFocQuantity: ${salesmanPro.lostFocQuantity}");
    return PopScope(
      canPop: false,
      child: Consumer2<ServiceAgreementProviderForSE, SalesManProvider>(
        builder: (context, provider, salesmanPro, child) {
          // 🔍 DEBUG PRINTS
          print("🔍 DEBUG InvoiceScreenForSalesMan build - AppBar Title:");
          print(
              "   selectedIndexforinvoice: ${provider.selectedIndexforinvoice}");
          print("   isAgreementGenerated: ${salesmanPro.isAgreementGenerated}");
          print("   shouldShowInvoice: ${salesmanPro.shouldShowInvoice()}");

          // Determine title based on isAgreementGenerated
          // If isAgreementGenerated == true → Show Service Agreements (has agreement)
          // If isAgreementGenerated == false → Show Tax Invoice/Delivery Note (no agreement, always show invoice title)
          final String appBarTitle;
          if (salesmanPro.isAgreementGenerated) {
            // Has agreement → Show Service Agreements
            appBarTitle = 'Service Agreements';
          } else {
            // No agreement → Always show Tax Invoice/Delivery Note (even if shouldShowInvoice is false)
            appBarTitle =
                widget.customerData.creditCustomerStatus == "PENDING" ||
                        widget.customerData.creditCustomerStatus == ""
                    ? "Tax Invoice"
                    : 'Delivery Note';
          }

          return Scaffold(
              backgroundColor: whiteF7F7,
              appBar: Appbar_Widget(
                title: appBarTitle,
                fontSize: 16,
                fontWeight: wt500,
                onBackPressed: () {
                  Navigator.pop(context);
                },
              ),
              body: Padding(
                padding: const EdgeInsets.all(15.0),
                child: SingleChildScrollView(
                  child: Consumer2<ServiceAgreementProviderForSE,
                          SalesManProvider>(
                      builder: (context56, provider, salesmanPro, child) {
                    return Column(
                      children: [
                        salesmanPro.isAgreementGenerated
                            ? Column(
                                children: [
                                  // ( provider.selectedIndexforinvoice == 1&&salesmanPro.shouldShowInvoice() ) ||((provider.selectedIndexforinvoice == 1)&&(widget.customerData.extraRequestedCount??0)> 0)||((widget.customerData.extraRequestedMFOCCount??0)> 0 && provider.selectedIndexforinvoice==1)
                                  provider.selectedIndexforinvoice == 1 &&
                                          (salesmanPro
                                                  .shouldShowInvoice() ||
                                              (widget.customerData
                                                          .extraRequestedCount ??
                                                      0) >
                                                  0 ||
                                              (widget.customerData
                                                          .extraRequestedMFOCCount ??
                                                      0) >
                                                  0 ||
                                              salesmanPro.lostFocQuantity > 0)
                                      ? widget.customerData
                                                      .creditCustomerStatus ==
                                                  "PENDING" ||
                                              widget.customerData
                                                      .creditCustomerStatus ==
                                                  "" ||
                                              (widget.customerData
                                                          .extraRequestedCount ??
                                                      0) >
                                                  0 ||
                                              (widget.customerData
                                                          .extraRequestedMFOCCount ??
                                                      0) >
                                                  0
                                          ? AspectRatio(
                                              aspectRatio: 1 / 1.41,
                                              child: Container(
                                                width: double.infinity,
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 15,
                                                        vertical: 20),
                                                decoration: const BoxDecoration(
                                                  color: Colors
                                                      .white, // Background color of the container
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: Color(
                                                          0x1A000000), // Matches #0000001A
                                                      offset: Offset(0,
                                                          0), // No horizontal or vertical offset
                                                      blurRadius:
                                                          6, // Creates a 6px blur
                                                      spreadRadius:
                                                          0, // No spread
                                                    ),
                                                  ],
                                                ),
                                                child: Column(
                                                  children: [
                                                    Row(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              "Tax Invoice",
                                                              style: GoogleFonts
                                                                  .inter(
                                                                fontSize: 14,
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w800,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .end,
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
                                                              style: GoogleFonts
                                                                  .inter(
                                                                fontSize: 8,
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                              ),
                                                            ),
                                                            Text(
                                                              "Desalination & Filling Factory ",
                                                              style: GoogleFonts
                                                                  .inter(
                                                                fontSize: 8,
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400,
                                                              ),
                                                            ),
                                                            Text(
                                                              "Toll Free 800 50005",
                                                              style: GoogleFonts
                                                                  .inter(
                                                                fontSize: 8,
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400,
                                                              ),
                                                            ),
                                                            Text(
                                                              "E-mail: info@rivierewater.com",
                                                              style: GoogleFonts
                                                                  .inter(
                                                                fontSize: 8,
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400,
                                                              ),
                                                            ),
                                                            Text(
                                                              'TRN: 100264623800003',
                                                              style: GoogleFonts
                                                                  .inter(
                                                                fontSize: 8,
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                    sizedBoxHT3,
                                                    Divider(
                                                      color: grey9B9B
                                                          .withOpacity(0.5),
                                                    ),
                                                    sizedBoxHT5,

                                                    /// bill to and invoice details row
                                                    Row(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        // Bill to container
                                                        Expanded(
                                                          flex: 3,
                                                          child: Container(
                                                            padding:
                                                                const EdgeInsets
                                                                    .all(10),
                                                            decoration:
                                                                BoxDecoration(
                                                              color:
                                                                  Colors.white,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          6),
                                                              border:
                                                                  Border.all(
                                                                color: grey9B9B
                                                                    .withOpacity(
                                                                        0.3),
                                                                width: 1,
                                                              ),
                                                            ),
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Text(
                                                                  "Bill to:",
                                                                  style:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontSize: 9,
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                  ),
                                                                ),
                                                                sizedBoxHT3,
                                                                Consumer<
                                                                        SalesManProvider>(
                                                                    builder: (context34,
                                                                        salesmanPro,
                                                                        child) {
                                                                  return Column(
                                                                    crossAxisAlignment:
                                                                        CrossAxisAlignment
                                                                            .start,
                                                                    children: [
                                                                      Text(
                                                                        widget
                                                                            .customerData
                                                                            .customerName,
                                                                        style: GoogleFonts
                                                                            .inter(
                                                                          fontSize:
                                                                              9,
                                                                          color:
                                                                              Colors.black,
                                                                          fontWeight:
                                                                              FontWeight.w500,
                                                                        ),
                                                                      ),
                                                                      Text(
                                                                        "${widget.customerData.buildingName}, ${widget.customerData.buildingNumber}",
                                                                        style: GoogleFonts
                                                                            .inter(
                                                                          fontSize:
                                                                              9,
                                                                          color:
                                                                              Colors.black,
                                                                          fontWeight:
                                                                              FontWeight.w400,
                                                                        ),
                                                                      ),
                                                                      Text(
                                                                        "TEL: ${widget.customerData.customerPhone}",
                                                                        style: GoogleFonts
                                                                            .inter(
                                                                          fontSize:
                                                                              9,
                                                                          color:
                                                                              Colors.black,
                                                                          fontWeight:
                                                                              FontWeight.w400,
                                                                        ),
                                                                      ),
                                                                      Text(
                                                                        "${widget.customerData.region}, ${widget.customerData.route}",
                                                                        style: GoogleFonts
                                                                            .inter(
                                                                          fontSize:
                                                                              9,
                                                                          color:
                                                                              Colors.black,
                                                                          fontWeight:
                                                                              FontWeight.w400,
                                                                        ),
                                                                      ),
                                                                      Text(
                                                                        "${widget.customerData.location}, ${widget.customerData.mainRoad}",
                                                                        style: GoogleFonts
                                                                            .inter(
                                                                          fontSize:
                                                                              9,
                                                                          color:
                                                                              Colors.black,
                                                                          fontWeight:
                                                                              FontWeight.w400,
                                                                        ),
                                                                      ),
                                                                      if (widget
                                                                          .customerData
                                                                          .trnNumber
                                                                          .isNotEmpty)
                                                                        Text(
                                                                          "TRN : ${widget.customerData.trnNumber}",
                                                                          style:
                                                                              GoogleFonts.inter(
                                                                            fontSize:
                                                                                9,
                                                                            color:
                                                                                Colors.black,
                                                                            fontWeight:
                                                                                FontWeight.w400,
                                                                          ),
                                                                        ),
                                                                    ],
                                                                  );
                                                                }),
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                        const SizedBox(
                                                            width: 10),
                                                        // Date and Invoice Number table
                                                        Expanded(
                                                          flex: 2,
                                                          child: Consumer<
                                                                  SalesManProvider>(
                                                              builder: (context34,
                                                                  salesmanPro,
                                                                  child) {
                                                            return Column(
                                                              children: [
                                                                Container(
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    borderRadius:
                                                                        BorderRadius
                                                                            .circular(6),
                                                                    border:
                                                                        Border
                                                                            .all(
                                                                      color: grey9B9B
                                                                          .withOpacity(
                                                                              0.3),
                                                                      width: 1,
                                                                    ),
                                                                  ),
                                                                  child: Column(
                                                                    children: [
                                                                      // Header row
                                                                      Container(
                                                                        padding: const EdgeInsets
                                                                            .symmetric(
                                                                            vertical:
                                                                                6,
                                                                            horizontal:
                                                                                8),
                                                                        decoration:
                                                                            BoxDecoration(
                                                                          color:
                                                                              grey9B9B.withOpacity(0.1),
                                                                          borderRadius:
                                                                              const BorderRadius.only(
                                                                            topLeft:
                                                                                Radius.circular(5),
                                                                            topRight:
                                                                                Radius.circular(5),
                                                                          ),
                                                                        ),
                                                                        child:
                                                                            Row(
                                                                          children: [
                                                                            Expanded(
                                                                              child: Text(
                                                                                "Date",
                                                                                style: GoogleFonts.inter(
                                                                                  fontSize: 8,
                                                                                  color: Colors.black,
                                                                                  fontWeight: FontWeight.w600,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            Expanded(
                                                                              child: Text(
                                                                                "Invoice Number",
                                                                                textAlign: TextAlign.right,
                                                                                style: GoogleFonts.inter(
                                                                                  fontSize: 8,
                                                                                  color: Colors.black,
                                                                                  fontWeight: FontWeight.w600,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                      // Value row
                                                                      Container(
                                                                        padding: const EdgeInsets
                                                                            .symmetric(
                                                                            vertical:
                                                                                6,
                                                                            horizontal:
                                                                                8),
                                                                        child:
                                                                            Row(
                                                                          children: [
                                                                            Expanded(
                                                                              child: Text(
                                                                                outputDateFormat.format(DateTime.now()),
                                                                                style: GoogleFonts.inter(
                                                                                  fontSize: 8,
                                                                                  color: Colors.black,
                                                                                  fontWeight: FontWeight.w400,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            Expanded(
                                                                              child: Text(
                                                                                '${widget.customerData.route}_${widget.billId}',
                                                                                textAlign: TextAlign.right,
                                                                                style: GoogleFonts.inter(
                                                                                  fontSize: 8,
                                                                                  color: Colors.black,
                                                                                  fontWeight: FontWeight.w400,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                              ],
                                                            );
                                                          }),
                                                        ),
                                                      ],
                                                    ),
                                                    sizedBoxHT10,
                                                    Container(
                                                      padding:
                                                          const EdgeInsets.all(
                                                              1),
                                                      decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(5),
                                                          border: Border.all(
                                                              color: grey
                                                                  .shade300)),
                                                      child: Consumer<
                                                              SalesManProvider>(
                                                          builder: (context53,
                                                              salesManPro,
                                                              child) {
                                                        List<SalesTableItem>
                                                            tableItems = [];

                                                        // Calculate water quantity excluding coupon payments
                                                        int waterQuantityForInvoice =
                                                            salesManPro
                                                                .dsrSaleCount;

                                                        if (salesManPro
                                                            .selectedPaymentTypes
                                                            .contains(
                                                                "Coupon")) {
                                                          // Calculate total coupon units from multi-coupon list
                                                          int totalCouponUnits =
                                                              salesManPro
                                                                  .selectedCoupons
                                                                  .fold(
                                                            0,
                                                            (sum, c) =>
                                                                sum +
                                                                c.redeemedCount,
                                                          );
                                                          waterQuantityForInvoice =
                                                              salesManPro
                                                                      .dsrSaleCount -
                                                                  totalCouponUnits;
                                                          if (waterQuantityForInvoice <
                                                              0) {
                                                            waterQuantityForInvoice =
                                                                0; // avoid negative qty
                                                          }
                                                        }

                                                        if (waterQuantityForInvoice >
                                                            0) {
                                                          tableItems.add(
                                                            SalesTableItem(
                                                              itemName: 'Water',
                                                              saleType: 'Sale',
                                                              price: widget
                                                                  .customerData
                                                                  .customerPrice,
                                                              quantity:
                                                                  waterQuantityForInvoice,
                                                              amount: widget
                                                                      .customerData
                                                                      .customerPrice *
                                                                  waterQuantityForInvoice,
                                                            ),
                                                          );
                                                        }

                                                        if (salesManPro
                                                                .soldMFocBottles >
                                                            0) {
                                                          // if ((widget.customerData.extraRequestedMFOCCount??0) >0) {
                                                          tableItems.add(
                                                            SalesTableItem(
                                                              itemName:
                                                                  'MFOC Water',
                                                              saleType:
                                                                  'Facility',
                                                              price: 0.0,
                                                              quantity: salesManPro
                                                                  .soldMFocBottles,
                                                              amount: 0.0,
                                                            ),
                                                          );
                                                        }
                                                        if (salesManPro
                                                                .soldFocBottles >
                                                            0) {
                                                          tableItems.add(
                                                            SalesTableItem(
                                                              itemName:
                                                                  'FOC Water',
                                                              saleType:
                                                                  'Facility',
                                                              price: 0.0,
                                                              quantity: salesManPro
                                                                  .soldFocBottles,
                                                              amount: 0.0,
                                                            ),
                                                          );
                                                        }

                                                        for (var item in salesManPro
                                                            .getSelectedProductsItems()) {
                                                          tableItems.add(
                                                            SalesTableItem(
                                                              itemName: item
                                                                  .productName,
                                                              saleType: "Sale",
                                                              price: item.price,
                                                              quantity: item
                                                                  .salesCount,
                                                              amount: item
                                                                      .price *
                                                                  item.salesCount,
                                                            ),
                                                          );
                                                        }
                                                        // ── Pet bottle FOC rows ──
                                                        for (var item in salesManPro
                                                            .petBottlesWithTissueList
                                                            .where((e) =>
                                                                e.focCount >
                                                                0)) {
                                                          tableItems.add(
                                                            SalesTableItem(
                                                              itemName:
                                                                  '${item.productName} (FOC)',
                                                              saleType: "FOC",
                                                              price: 0.0,
                                                              quantity:
                                                                  item.focCount,
                                                              amount: 0.0,
                                                            ),
                                                          );
                                                        }

                                                        for (var item in salesManPro
                                                            .couponsDataList
                                                            .where((item) => item
                                                                .isSelected)) {
                                                          tableItems.add(
                                                            SalesTableItem(
                                                              itemName: item
                                                                  .couponName,
                                                              saleType: "Sale",
                                                              price: item
                                                                  .couponPrice
                                                                  .toDouble(),
                                                              quantity: item
                                                                  .selectedQuantity,
                                                              amount: item
                                                                      .couponPrice
                                                                      .toDouble() *
                                                                  item.selectedQuantity,
                                                            ),
                                                          );
                                                        }

                                                        if (salesManPro.fiveGallonLostFacility != 0 ||
                                                            salesManPro
                                                                    .fiveGallonLostDeposit !=
                                                                0 ||
                                                            salesManPro
                                                                    .lostFocQuantity !=
                                                                0) {
                                                          if (salesManPro
                                                                      .fiveGallonLostFacility !=
                                                                  0 ||
                                                              salesManPro
                                                                      .lostFocQuantity !=
                                                                  0) {
                                                            final int
                                                                lostTotal =
                                                                salesManPro
                                                                        .fiveGallonLostFacility +
                                                                    salesManPro
                                                                        .lostFocQuantity;
                                                            tableItems.add(
                                                              SalesTableItem(
                                                                itemName:
                                                                    'Five Gallon (Lost)',
                                                                saleType:
                                                                    'Facility',
                                                                price: widget
                                                                    .customerData
                                                                    .fiveGallonBottle
                                                                    .depositPrice,
                                                                // quantity: salesManPro.fiveGallonLostFacility,
                                                                // amount: salesManPro.fiveGallonLostFacility * widget.customerData.fiveGallonBottle.depositPrice,
                                                                quantity:
                                                                    lostTotal,
                                                                amount: lostTotal *
                                                                    widget
                                                                        .customerData
                                                                        .fiveGallonBottle
                                                                        .depositPrice,
                                                              ),
                                                            );
                                                          }
                                                          // Deposit row - amount fixed 0
                                                          if (salesManPro
                                                                  .fiveGallonLostDeposit !=
                                                              0) {
                                                            tableItems.add(
                                                              SalesTableItem(
                                                                itemName:
                                                                    'Five Gallon (Lost)',
                                                                saleType:
                                                                    'Deposit',
                                                                price: 0, // ← 0
                                                                quantity:
                                                                    salesManPro
                                                                        .fiveGallonLostDeposit,
                                                                amount:
                                                                    0, // ← 0
                                                              ),
                                                            );
                                                          }
                                                        }

                                                        for (var item in salesManPro
                                                            .getSelectedLostAgreementItems()) {
                                                          tableItems.add(
                                                            SalesTableItem(
                                                              itemName: item
                                                                  .productName,
                                                              saleType:
                                                                  'Facility',
                                                              price: item.price,
                                                              quantity: item
                                                                  .salesCount,
                                                              amount: item
                                                                      .price *
                                                                  item.salesCount,
                                                            ),
                                                          );
                                                        }

                                                        for (var item in salesManPro
                                                            .getSelectedExtraAgreementItemsForInvoice()) {
                                                          if (item.plans ==
                                                              "Sale") {
                                                            tableItems.add(
                                                              SalesTableItem(
                                                                itemName: item
                                                                    .productName,
                                                                saleType:
                                                                    item.plans,
                                                                price: item.plans ==
                                                                        "Sale"
                                                                    ? item.price
                                                                    : 0,
                                                                quantity: item
                                                                    .salesCount,
                                                                amount: item.plans ==
                                                                        "Sale"
                                                                    ? item.price *
                                                                        item.salesCount
                                                                    : 0,
                                                              ),
                                                            );
                                                          }
                                                        }
                                                        tableItems = tableItems
                                                            .where((item) =>
                                                                item.quantity >
                                                                0)
                                                            .toList();
                                                        double
                                                            invoiceTotalAmount =
                                                            tableItems.fold(
                                                                0.0,
                                                                (price, item) =>
                                                                    price +
                                                                    item.amount);

                                                        return Column(
                                                          children: [
                                                            SizedBox(
                                                              width: double
                                                                  .infinity,
                                                              child: Consumer<
                                                                      SalesManProvider>(
                                                                  builder: (context53,
                                                                      salesManPro,
                                                                      child) {
                                                                if (tableItems
                                                                    .isEmpty) {
                                                                  return const SizedBox
                                                                      .shrink();
                                                                }
                                                                return DataTable(
                                                                  columnSpacing:
                                                                      6,
                                                                  horizontalMargin:
                                                                      3,
                                                                  dataRowMinHeight:
                                                                      7,
                                                                  dataRowMaxHeight:
                                                                      18,
                                                                  headingRowColor:
                                                                      MaterialStateColor
                                                                          .resolveWith(
                                                                    (states) =>
                                                                        whiteFFFF,
                                                                  ),
                                                                  dividerThickness:
                                                                      1.01,
                                                                  showBottomBorder:
                                                                      true,
                                                                  headingRowHeight:
                                                                      20,
                                                                  columns: <DataColumn>[
                                                                    DataColumn(
                                                                      label:
                                                                          Text(
                                                                        "Sl No",
                                                                        textAlign:
                                                                            TextAlign.center,
                                                                        style: GoogleFonts
                                                                            .inter(
                                                                          fontSize:
                                                                              7,
                                                                          color:
                                                                              Colors.black,
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    DataColumn(
                                                                      label:
                                                                          Text(
                                                                        "Description",
                                                                        textAlign:
                                                                            TextAlign.center,
                                                                        style: GoogleFonts
                                                                            .inter(
                                                                          fontSize:
                                                                              7,
                                                                          color:
                                                                              Colors.black,
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    DataColumn(
                                                                      label:
                                                                          Text(
                                                                        "Quantity",
                                                                        textAlign:
                                                                            TextAlign.center,
                                                                        style: GoogleFonts
                                                                            .inter(
                                                                          fontSize:
                                                                              7,
                                                                          color:
                                                                              Colors.black,
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                        ),
                                                                        maxLines:
                                                                            1,
                                                                      ),
                                                                    ),
                                                                    DataColumn(
                                                                      label:
                                                                          Text(
                                                                        "Unit Price",
                                                                        textAlign:
                                                                            TextAlign.center,
                                                                        style: GoogleFonts
                                                                            .inter(
                                                                          fontSize:
                                                                              7,
                                                                          color:
                                                                              Colors.black,
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                        ),
                                                                        maxLines:
                                                                            1,
                                                                      ),
                                                                    ),
                                                                    DataColumn(
                                                                      label:
                                                                          Text(
                                                                        "Gross Amt.",
                                                                        textAlign:
                                                                            TextAlign.center,
                                                                        style: GoogleFonts
                                                                            .inter(
                                                                          fontSize:
                                                                              7,
                                                                          color:
                                                                              Colors.black,
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                        ),
                                                                        maxLines:
                                                                            1,
                                                                      ),
                                                                    ),
                                                                    DataColumn(
                                                                      label:
                                                                          Text(
                                                                        "VAT",
                                                                        textAlign:
                                                                            TextAlign.center,
                                                                        style: GoogleFonts
                                                                            .inter(
                                                                          fontSize:
                                                                              7,
                                                                          color:
                                                                              Colors.black,
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    DataColumn(
                                                                      label:
                                                                          Text(
                                                                        "VAT Amt.",
                                                                        textAlign:
                                                                            TextAlign.center,
                                                                        style: GoogleFonts
                                                                            .inter(
                                                                          fontSize:
                                                                              7,
                                                                          color:
                                                                              Colors.black,
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                        ),
                                                                        maxLines:
                                                                            1,
                                                                      ),
                                                                    ),
                                                                    DataColumn(
                                                                      label:
                                                                          Text(
                                                                        "Net Amount",
                                                                        textAlign:
                                                                            TextAlign.center,
                                                                        style: GoogleFonts
                                                                            .inter(
                                                                          fontSize:
                                                                              7,
                                                                          color:
                                                                              Colors.black,
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                        ),
                                                                        maxLines:
                                                                            1,
                                                                      ),
                                                                    ),
                                                                  ],
                                                                  rows: [
                                                                    ...tableItems
                                                                        .asMap()
                                                                        .entries
                                                                        .map(
                                                                            (entry) {
                                                                      int index =
                                                                          entry
                                                                              .key;
                                                                      var item =
                                                                          entry
                                                                              .value;
                                                                      double quantity = item
                                                                          .quantity
                                                                          .toDouble();
                                                                      double
                                                                          rate =
                                                                          item.price;

                                                                      // Calculate unitPrice based on tax category
                                                                      double
                                                                          unitPrice;
                                                                      if (widget
                                                                              .customerData
                                                                              .customerTaxCategory ==
                                                                          "INCLUDING") {
                                                                        // Rate includes VAT, extract base price
                                                                        unitPrice =
                                                                            rate /
                                                                                1.05;
                                                                      } else {
                                                                        // Rate is base price (EXCLUDING)
                                                                        unitPrice =
                                                                            rate;
                                                                      }

                                                                      double
                                                                          grossAmount =
                                                                          quantity *
                                                                              unitPrice;
                                                                      double
                                                                          vatPercentage =
                                                                          5.0;
                                                                      double
                                                                          vatAmount =
                                                                          grossAmount *
                                                                              (vatPercentage / 100);
                                                                      double
                                                                          netAmount =
                                                                          grossAmount +
                                                                              vatAmount;

                                                                      return DataRow(
                                                                        cells: [
                                                                          DataCell(
                                                                            Text(
                                                                              '${index + 1}',
                                                                              textAlign: TextAlign.center,
                                                                              style: GoogleFonts.inter(
                                                                                fontSize: 6.5,
                                                                                color: Colors.black,
                                                                                fontWeight: FontWeight.w500,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          DataCell(
                                                                            Text(
                                                                              '${item.itemName} (${item.saleType})',
                                                                              textAlign: TextAlign.start,
                                                                              style: GoogleFonts.inter(
                                                                                fontSize: 6.5,
                                                                                color: Colors.black,
                                                                                fontWeight: FontWeight.w500,
                                                                              ),
                                                                              maxLines: 2,
                                                                              overflow: TextOverflow.ellipsis,
                                                                            ),
                                                                          ),
                                                                          DataCell(
                                                                            Text(
                                                                              '${quantity.toStringAsFixed(0)}',
                                                                              textAlign: TextAlign.center,
                                                                              style: GoogleFonts.inter(
                                                                                fontSize: 6.5,
                                                                                color: Colors.black,
                                                                                fontWeight: FontWeight.w500,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          DataCell(
                                                                            Text(
                                                                              unitPrice.toStringAsFixed(2),
                                                                              textAlign: TextAlign.center,
                                                                              style: GoogleFonts.inter(
                                                                                fontSize: 6.5,
                                                                                color: Colors.black,
                                                                                fontWeight: FontWeight.w500,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          DataCell(
                                                                            Text(
                                                                              grossAmount.toStringAsFixed(2),
                                                                              textAlign: TextAlign.center,
                                                                              style: GoogleFonts.inter(
                                                                                fontSize: 6.5,
                                                                                color: Colors.black,
                                                                                fontWeight: FontWeight.w500,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          DataCell(
                                                                            Text(
                                                                              '${vatPercentage.toStringAsFixed(0)}%',
                                                                              textAlign: TextAlign.center,
                                                                              style: GoogleFonts.inter(
                                                                                fontSize: 6.5,
                                                                                color: Colors.black,
                                                                                fontWeight: FontWeight.w500,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          DataCell(
                                                                            Text(
                                                                              vatAmount.toStringAsFixed(2),
                                                                              textAlign: TextAlign.center,
                                                                              style: GoogleFonts.inter(
                                                                                fontSize: 6.5,
                                                                                color: Colors.black,
                                                                                fontWeight: FontWeight.w500,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          DataCell(
                                                                            Text(
                                                                              netAmount.toStringAsFixed(2),
                                                                              textAlign: TextAlign.center,
                                                                              style: GoogleFonts.inter(
                                                                                fontSize: 6.5,
                                                                                color: Colors.black,
                                                                                fontWeight: FontWeight.w800,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      );
                                                                    }).toList(),
                                                                    // Subtotal Row
                                                                    DataRow(
                                                                      cells: [
                                                                        DataCell(
                                                                            Text('')),
                                                                        DataCell(
                                                                          Text(
                                                                            'Subtotal',
                                                                            textAlign:
                                                                                TextAlign.end,
                                                                            style:
                                                                                GoogleFonts.inter(
                                                                              fontSize: 7,
                                                                              color: Colors.black,
                                                                              fontWeight: FontWeight.w600,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        DataCell(
                                                                            Text('')),
                                                                        DataCell(
                                                                            Text('')),
                                                                        DataCell(
                                                                          Text(
                                                                            tableItems.fold<double>(0.0,
                                                                                (sum, item) {
                                                                              double quantity = item.quantity.toDouble();
                                                                              double rate = item.price;

                                                                              // Calculate unitPrice based on tax category
                                                                              double unitPrice;
                                                                              if (widget.customerData.customerTaxCategory == "INCLUDING") {
                                                                                unitPrice = rate / 1.05;
                                                                              } else {
                                                                                unitPrice = rate;
                                                                              }

                                                                              return sum + (quantity * unitPrice);
                                                                            }).toStringAsFixed(2),
                                                                            textAlign:
                                                                                TextAlign.center,
                                                                            style:
                                                                                GoogleFonts.inter(
                                                                              fontSize: 6.5,
                                                                              color: Colors.black,
                                                                              fontWeight: FontWeight.w600,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        DataCell(
                                                                            Text('')),
                                                                        DataCell(
                                                                          Text(
                                                                            tableItems.fold<double>(0.0,
                                                                                (sum, item) {
                                                                              double quantity = item.quantity.toDouble();
                                                                              double rate = item.price;

                                                                              // Calculate unitPrice based on tax category
                                                                              double unitPrice;
                                                                              if (widget.customerData.customerTaxCategory == "INCLUDING") {
                                                                                unitPrice = rate / 1.05;
                                                                              } else {
                                                                                unitPrice = rate;
                                                                              }

                                                                              double grossAmount = quantity * unitPrice;
                                                                              return sum + (grossAmount * 0.05);
                                                                            }).toStringAsFixed(2),
                                                                            textAlign:
                                                                                TextAlign.center,
                                                                            style:
                                                                                GoogleFonts.inter(
                                                                              fontSize: 6.5,
                                                                              color: Colors.black,
                                                                              fontWeight: FontWeight.w600,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        DataCell(
                                                                          Text(
                                                                            tableItems.fold<double>(0.0,
                                                                                (sum, item) {
                                                                              double quantity = item.quantity.toDouble();
                                                                              double rate = item.price;

                                                                              // Calculate unitPrice based on tax category
                                                                              double unitPrice;
                                                                              if (widget.customerData.customerTaxCategory == "INCLUDING") {
                                                                                unitPrice = rate / 1.05;
                                                                              } else {
                                                                                unitPrice = rate;
                                                                              }

                                                                              double grossAmount = quantity * unitPrice;
                                                                              double vatAmount = grossAmount * 0.05;
                                                                              return sum + (grossAmount + vatAmount);
                                                                            }).toStringAsFixed(2),
                                                                            textAlign:
                                                                                TextAlign.center,
                                                                            style:
                                                                                GoogleFonts.inter(
                                                                              fontSize: 6.5,
                                                                              color: Colors.black,
                                                                              fontWeight: FontWeight.w800,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ],
                                                                );
                                                              }),
                                                            ),
                                                            sizedBoxHT10,
                                                            Padding(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .only(
                                                                      right: 8),
                                                              child: Row(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .end,
                                                                children: [
                                                                  RichText(
                                                                    text:
                                                                        TextSpan(
                                                                      children: [
                                                                        TextSpan(
                                                                          text:
                                                                              "Total Amount",
                                                                          style:
                                                                              GoogleFonts.inter(
                                                                            fontSize:
                                                                                9,
                                                                            color:
                                                                                Colors.black,
                                                                            fontWeight:
                                                                                FontWeight.w600,
                                                                          ),
                                                                        ),
                                                                        TextSpan(
                                                                          text:
                                                                              ":     ",
                                                                          style:
                                                                              GoogleFonts.inter(
                                                                            fontSize:
                                                                                9,
                                                                            color:
                                                                                Colors.black,
                                                                            fontWeight:
                                                                                FontWeight.w600,
                                                                          ),
                                                                        ),
                                                                        TextSpan(
                                                                          text:
                                                                              "${tableItems.fold<double>(0.0, (sum, item) {
                                                                            double
                                                                                quantity =
                                                                                item.quantity.toDouble();
                                                                            double
                                                                                rate =
                                                                                item.price;
                                                                            double unitPrice = widget.customerData.customerTaxCategory == "INCLUDING"
                                                                                ? rate / 1.05
                                                                                : rate;
                                                                            double
                                                                                grossAmount =
                                                                                quantity * unitPrice;
                                                                            double
                                                                                vatAmount =
                                                                                grossAmount * 0.05;
                                                                            return sum +
                                                                                (grossAmount + vatAmount);
                                                                          }).toStringAsFixed(2)} AED",
                                                                          style:
                                                                              GoogleFonts.inter(
                                                                            fontSize:
                                                                                9,
                                                                            color:
                                                                                Colors.black,
                                                                            fontWeight:
                                                                                FontWeight.w800,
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
                                                      }),
                                                    ),
                                                    const Spacer(),
                                                    Center(
                                                      child: Text(
                                                        "Thank you",
                                                        style:
                                                            GoogleFonts.inter(
                                                          fontSize: 7,
                                                          color: Colors.black,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            )
                                          : AspectRatio(
                                              aspectRatio: 1 / 1.41,
                                              child: Container(
                                                width: double.infinity,
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 15,
                                                        vertical: 20),
                                                decoration: const BoxDecoration(
                                                  color: Colors
                                                      .white, // Background color of the container
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: Color(
                                                          0x1A000000), // Matches #0000001A
                                                      offset: Offset(0,
                                                          0), // No horizontal or vertical offset
                                                      blurRadius:
                                                          6, // Creates a 6px blur
                                                      spreadRadius:
                                                          0, // No spread
                                                    ),
                                                  ],
                                                ),
                                                child: Column(
                                                  children: [
                                                    Row(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              "Delivery Note",
                                                              style: GoogleFonts
                                                                  .inter(
                                                                fontSize: 14,
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w800,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .end,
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
                                                              style: GoogleFonts
                                                                  .inter(
                                                                fontSize: 8,
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                              ),
                                                            ),
                                                            Text(
                                                              "Desalination & Filling Factory ",
                                                              style: GoogleFonts
                                                                  .inter(
                                                                fontSize: 8,
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400,
                                                              ),
                                                            ),
                                                            Text(
                                                              "Toll Free 800 50005",
                                                              style: GoogleFonts
                                                                  .inter(
                                                                fontSize: 8,
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400,
                                                              ),
                                                            ),
                                                            Text(
                                                              "E-mail: info@rivierewater.com",
                                                              style: GoogleFonts
                                                                  .inter(
                                                                fontSize: 8,
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400,
                                                              ),
                                                            ),
                                                            Text(
                                                              'TRN: 100264623800003',
                                                              style: GoogleFonts
                                                                  .inter(
                                                                fontSize: 8,
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                    sizedBoxHT3,
                                                    Divider(
                                                      color: grey9B9B
                                                          .withOpacity(0.5),
                                                    ),
                                                    sizedBoxHT5,

                                                    /// bill to and invoice details row
                                                    Row(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        // Bill to container
                                                        Expanded(
                                                          flex: 3,
                                                          child: Container(
                                                            padding:
                                                                const EdgeInsets
                                                                    .all(10),
                                                            decoration:
                                                                BoxDecoration(
                                                              color:
                                                                  Colors.white,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          6),
                                                              border:
                                                                  Border.all(
                                                                color: grey9B9B
                                                                    .withOpacity(
                                                                        0.3),
                                                                width: 1,
                                                              ),
                                                            ),
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Text(
                                                                  "Bill to:",
                                                                  style:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontSize: 9,
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                  ),
                                                                ),
                                                                sizedBoxHT3,
                                                                Consumer<
                                                                        SalesManProvider>(
                                                                    builder: (context34,
                                                                        salesmanPro,
                                                                        child) {
                                                                  return Column(
                                                                    crossAxisAlignment:
                                                                        CrossAxisAlignment
                                                                            .start,
                                                                    children: [
                                                                      Text(
                                                                        widget
                                                                            .customerData
                                                                            .customerName,
                                                                        style: GoogleFonts
                                                                            .inter(
                                                                          fontSize:
                                                                              9,
                                                                          color:
                                                                              Colors.black,
                                                                          fontWeight:
                                                                              FontWeight.w500,
                                                                        ),
                                                                      ),
                                                                      Text(
                                                                        "${widget.customerData.buildingName}, ${widget.customerData.buildingNumber}",
                                                                        style: GoogleFonts
                                                                            .inter(
                                                                          fontSize:
                                                                              9,
                                                                          color:
                                                                              Colors.black,
                                                                          fontWeight:
                                                                              FontWeight.w400,
                                                                        ),
                                                                      ),
                                                                      Text(
                                                                        "TEL: ${widget.customerData.customerPhone}",
                                                                        style: GoogleFonts
                                                                            .inter(
                                                                          fontSize:
                                                                              9,
                                                                          color:
                                                                              Colors.black,
                                                                          fontWeight:
                                                                              FontWeight.w400,
                                                                        ),
                                                                      ),
                                                                      Text(
                                                                        "${widget.customerData.region}, ${widget.customerData.route}",
                                                                        style: GoogleFonts
                                                                            .inter(
                                                                          fontSize:
                                                                              9,
                                                                          color:
                                                                              Colors.black,
                                                                          fontWeight:
                                                                              FontWeight.w400,
                                                                        ),
                                                                      ),
                                                                      Text(
                                                                        "${widget.customerData.location}, ${widget.customerData.mainRoad}",
                                                                        style: GoogleFonts
                                                                            .inter(
                                                                          fontSize:
                                                                              9,
                                                                          color:
                                                                              Colors.black,
                                                                          fontWeight:
                                                                              FontWeight.w400,
                                                                        ),
                                                                      ),
                                                                      if (widget
                                                                          .customerData
                                                                          .trnNumber
                                                                          .isNotEmpty)
                                                                        Text(
                                                                          'TRN: ${widget.customerData.trnNumber}',
                                                                          style:
                                                                              GoogleFonts.inter(
                                                                            fontSize:
                                                                                9,
                                                                            color:
                                                                                Colors.black,
                                                                            fontWeight:
                                                                                FontWeight.w400,
                                                                          ),
                                                                        ),
                                                                    ],
                                                                  );
                                                                }),
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                        const SizedBox(
                                                            width: 10),
                                                        // Date and Invoice Number table
                                                        Expanded(
                                                          flex: 2,
                                                          child: Consumer<
                                                                  SalesManProvider>(
                                                              builder: (context34,
                                                                  salesmanPro,
                                                                  child) {
                                                            return Column(
                                                              children: [
                                                                Container(
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    borderRadius:
                                                                        BorderRadius
                                                                            .circular(6),
                                                                    border:
                                                                        Border
                                                                            .all(
                                                                      color: grey9B9B
                                                                          .withOpacity(
                                                                              0.3),
                                                                      width: 1,
                                                                    ),
                                                                  ),
                                                                  child: Column(
                                                                    children: [
                                                                      // Header row
                                                                      Container(
                                                                        padding: const EdgeInsets
                                                                            .symmetric(
                                                                            vertical:
                                                                                6,
                                                                            horizontal:
                                                                                8),
                                                                        decoration:
                                                                            BoxDecoration(
                                                                          color:
                                                                              grey9B9B.withOpacity(0.1),
                                                                          borderRadius:
                                                                              const BorderRadius.only(
                                                                            topLeft:
                                                                                Radius.circular(5),
                                                                            topRight:
                                                                                Radius.circular(5),
                                                                          ),
                                                                        ),
                                                                        child:
                                                                            Row(
                                                                          children: [
                                                                            Expanded(
                                                                              child: Text(
                                                                                "Date",
                                                                                style: GoogleFonts.inter(
                                                                                  fontSize: 8,
                                                                                  color: Colors.black,
                                                                                  fontWeight: FontWeight.w600,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            Expanded(
                                                                              child: Text(
                                                                                "Invoice Number",
                                                                                textAlign: TextAlign.right,
                                                                                style: GoogleFonts.inter(
                                                                                  fontSize: 8,
                                                                                  color: Colors.black,
                                                                                  fontWeight: FontWeight.w600,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                      // Value row
                                                                      Container(
                                                                        padding: const EdgeInsets
                                                                            .symmetric(
                                                                            vertical:
                                                                                6,
                                                                            horizontal:
                                                                                8),
                                                                        child:
                                                                            Row(
                                                                          children: [
                                                                            Expanded(
                                                                              child: Text(
                                                                                outputDateFormat.format(DateTime.now()),
                                                                                style: GoogleFonts.inter(
                                                                                  fontSize: 8,
                                                                                  color: Colors.black,
                                                                                  fontWeight: FontWeight.w400,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            Expanded(
                                                                              child: Text(
                                                                                '${widget.customerData.route}_${widget.billId}',
                                                                                textAlign: TextAlign.right,
                                                                                style: GoogleFonts.inter(
                                                                                  fontSize: 8,
                                                                                  color: Colors.black,
                                                                                  fontWeight: FontWeight.w400,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                                const SizedBox(
                                                                    height: 8),
                                                                // Payment Mode and Terms table
                                                                Container(
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    borderRadius:
                                                                        BorderRadius
                                                                            .circular(6),
                                                                    border:
                                                                        Border
                                                                            .all(
                                                                      color: grey9B9B
                                                                          .withOpacity(
                                                                              0.3),
                                                                      width: 1,
                                                                    ),
                                                                  ),
                                                                  child: Column(
                                                                    children: [
                                                                      // Header row
                                                                      Container(
                                                                        padding: const EdgeInsets
                                                                            .symmetric(
                                                                            vertical:
                                                                                6,
                                                                            horizontal:
                                                                                8),
                                                                        decoration:
                                                                            BoxDecoration(
                                                                          color:
                                                                              grey9B9B.withOpacity(0.1),
                                                                          borderRadius:
                                                                              const BorderRadius.only(
                                                                            topLeft:
                                                                                Radius.circular(5),
                                                                            topRight:
                                                                                Radius.circular(5),
                                                                          ),
                                                                        ),
                                                                        child:
                                                                            Row(
                                                                          children: [
                                                                            Expanded(
                                                                              child: Text(
                                                                                "P.O.Number",
                                                                                style: GoogleFonts.inter(
                                                                                  fontSize: 8,
                                                                                  color: Colors.black,
                                                                                  fontWeight: FontWeight.w600,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            Expanded(
                                                                              child: Text(
                                                                                "Terms",
                                                                                textAlign: TextAlign.right,
                                                                                style: GoogleFonts.inter(
                                                                                  fontSize: 8,
                                                                                  color: Colors.black,
                                                                                  fontWeight: FontWeight.w600,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                      // Value row
                                                                      Container(
                                                                        padding: const EdgeInsets
                                                                            .symmetric(
                                                                            vertical:
                                                                                6,
                                                                            horizontal:
                                                                                8),
                                                                        child:
                                                                            Row(
                                                                          children: [
                                                                            Expanded(
                                                                              child: Text(
                                                                                widget.customerData.poNumber!.isNotEmpty ? widget.customerData.poNumber! : 'N/A',
                                                                                style: GoogleFonts.inter(
                                                                                  fontSize: 8,
                                                                                  color: Colors.black,
                                                                                  fontWeight: FontWeight.w400,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            Expanded(
                                                                              child: Text(
                                                                                "Credit",
                                                                                textAlign: TextAlign.right,
                                                                                style: GoogleFonts.inter(
                                                                                  fontSize: 8,
                                                                                  color: Colors.black,
                                                                                  fontWeight: FontWeight.w400,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                              ],
                                                            );
                                                          }),
                                                        ),
                                                      ],
                                                    ),
                                                    sizedBoxHT10,
                                                    Container(
                                                      padding:
                                                          const EdgeInsets.all(
                                                              1),
                                                      decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(5),
                                                          border: Border.all(
                                                              color: grey
                                                                  .shade300)),
                                                      child: Consumer<
                                                              SalesManProvider>(
                                                          builder: (context53,
                                                              salesManPro,
                                                              child) {
                                                        List<SalesTableItem>
                                                            tableItems = [];
                                                        // Calculate water quantity excluding coupon payments
                                                        int waterQuantityForInvoice =
                                                            salesManPro
                                                                .dsrSaleCount;
                                                        if (salesManPro
                                                            .selectedPaymentTypes
                                                            .contains(
                                                                "Coupon")) {
                                                          int totalCouponUnits =
                                                              salesManPro
                                                                  .selectedCoupons
                                                                  .fold(
                                                            0,
                                                            (sum, c) =>
                                                                sum +
                                                                c.redeemedCount,
                                                          );
                                                          waterQuantityForInvoice =
                                                              salesManPro
                                                                      .dsrSaleCount -
                                                                  totalCouponUnits;
                                                          if (waterQuantityForInvoice <
                                                              0) {
                                                            waterQuantityForInvoice =
                                                                0;
                                                          }
                                                        }

                                                        if (waterQuantityForInvoice >
                                                            0) {
                                                          tableItems.add(
                                                            SalesTableItem(
                                                              itemName: 'Water',
                                                              saleType: 'Sale',
                                                              price: widget
                                                                  .customerData
                                                                  .customerPrice,
                                                              quantity:
                                                                  waterQuantityForInvoice,
                                                              amount: widget
                                                                      .customerData
                                                                      .customerPrice *
                                                                  waterQuantityForInvoice,
                                                            ),
                                                          );
                                                        }
                                                        if (salesManPro
                                                                .soldFocBottles >
                                                            0) {
                                                          tableItems.add(
                                                            SalesTableItem(
                                                              itemName:
                                                                  'FOC Water',
                                                              saleType:
                                                                  'Facility',
                                                              price: 0.0,
                                                              quantity: salesManPro
                                                                  .soldFocBottles,
                                                              amount: 0.0,
                                                            ),
                                                          );
                                                        }
                                                        if (salesManPro
                                                                .soldMFocBottles >
                                                            0) {
                                                          tableItems.add(
                                                            SalesTableItem(
                                                              itemName:
                                                                  'MFOC Water',
                                                              saleType:
                                                                  'Facility',
                                                              price: 0.0,
                                                              quantity: salesManPro
                                                                  .soldMFocBottles,
                                                              amount: 0.0,
                                                            ),
                                                          );
                                                        }
                                                        for (var item in salesManPro
                                                            .getSelectedProductsItems()) {
                                                          tableItems.add(
                                                            SalesTableItem(
                                                              itemName: item
                                                                  .productName,
                                                              saleType: "Sale",
                                                              price: item.price,
                                                              quantity: item
                                                                  .salesCount,
                                                              amount: item
                                                                      .price *
                                                                  item.salesCount,
                                                            ),
                                                          );
                                                        }
                                                        // ── Pet bottle FOC rows ──
                                                        for (var item in salesManPro
                                                            .petBottlesWithTissueList
                                                            .where((e) =>
                                                                e.focCount >
                                                                0)) {
                                                          tableItems.add(
                                                            SalesTableItem(
                                                              itemName:
                                                                  '${item.productName} (FOC)',
                                                              saleType: "FOC",
                                                              price: 0.0,
                                                              quantity:
                                                                  item.focCount,
                                                              amount: 0.0,
                                                            ),
                                                          );
                                                        }

                                                        /// coupons
                                                        for (var item in salesManPro
                                                            .couponsDataList
                                                            .where((item) => item
                                                                .isSelected)) {
                                                          tableItems.add(
                                                            SalesTableItem(
                                                              itemName: item
                                                                  .couponName,
                                                              saleType: "Sale",
                                                              price: item
                                                                  .couponPrice
                                                                  .toDouble(),
                                                              quantity: item
                                                                  .selectedQuantity,
                                                              amount: item
                                                                      .couponPrice
                                                                      .toDouble() *
                                                                  item.selectedQuantity,
                                                            ),
                                                          );
                                                        }
                                                        for (var item in salesManPro
                                                            .getSelectedExtraAgreementItemsForInvoice()) {
                                                          if (item.plans ==
                                                              "Sale") {
                                                            tableItems.add(
                                                              SalesTableItem(
                                                                itemName: item
                                                                    .productName,
                                                                saleType:
                                                                    item.plans,
                                                                price: item.plans ==
                                                                        "Sale"
                                                                    ? item.price
                                                                    : 0,
                                                                quantity: item
                                                                    .salesCount,
                                                                amount: item.plans ==
                                                                        "Sale"
                                                                    ? item.price *
                                                                        item.salesCount
                                                                    : 0,
                                                              ),
                                                            );
                                                          }
                                                        }
                                                        tableItems = tableItems
                                                            .where((item) =>
                                                                item.quantity >
                                                                0)
                                                            .toList();
                                                        double
                                                            invoiceTotalAmount =
                                                            tableItems.fold(
                                                                0.0,
                                                                (price, item) =>
                                                                    price +
                                                                    item.amount);
                                                        return Column(
                                                          children: [
                                                            SizedBox(
                                                              width: double
                                                                  .infinity,
                                                              child: Consumer<
                                                                      SalesManProvider>(
                                                                  builder: (context53,
                                                                      salesManPro,
                                                                      child) {
                                                                if (tableItems
                                                                    .isEmpty) {
                                                                  return const SizedBox
                                                                      .shrink();
                                                                }
                                                                return DataTable(
                                                                  columnSpacing:
                                                                      6,
                                                                  horizontalMargin:
                                                                      3,
                                                                  dataRowMinHeight:
                                                                      7,
                                                                  dataRowMaxHeight:
                                                                      18,
                                                                  headingRowColor:
                                                                      MaterialStateColor
                                                                          .resolveWith(
                                                                    (states) =>
                                                                        whiteFFFF,
                                                                  ),
                                                                  dividerThickness:
                                                                      1.01,
                                                                  showBottomBorder:
                                                                      true,
                                                                  headingRowHeight:
                                                                      20,
                                                                  columns: <DataColumn>[
                                                                    DataColumn(
                                                                      label:
                                                                          Text(
                                                                        "Sl No",
                                                                        textAlign:
                                                                            TextAlign.center,
                                                                        style: GoogleFonts
                                                                            .inter(
                                                                          fontSize:
                                                                              7,
                                                                          color:
                                                                              Colors.black,
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    DataColumn(
                                                                      label:
                                                                          Text(
                                                                        "Description",
                                                                        textAlign:
                                                                            TextAlign.center,
                                                                        style: GoogleFonts
                                                                            .inter(
                                                                          fontSize:
                                                                              7,
                                                                          color:
                                                                              Colors.black,
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    DataColumn(
                                                                      label:
                                                                          Text(
                                                                        "Quantity",
                                                                        textAlign:
                                                                            TextAlign.center,
                                                                        style: GoogleFonts
                                                                            .inter(
                                                                          fontSize:
                                                                              7,
                                                                          color:
                                                                              Colors.black,
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                        ),
                                                                        maxLines:
                                                                            1,
                                                                      ),
                                                                    ),
                                                                  ],
                                                                  rows: [
                                                                    ...tableItems
                                                                        .asMap()
                                                                        .entries
                                                                        .map(
                                                                            (entry) {
                                                                      int index =
                                                                          entry
                                                                              .key;
                                                                      var item =
                                                                          entry
                                                                              .value;
                                                                      double quantity = item
                                                                          .quantity
                                                                          .toDouble();

                                                                      return DataRow(
                                                                        cells: [
                                                                          DataCell(
                                                                            Text(
                                                                              '${index + 1}',
                                                                              textAlign: TextAlign.center,
                                                                              style: GoogleFonts.inter(
                                                                                fontSize: 6.5,
                                                                                color: Colors.black,
                                                                                fontWeight: FontWeight.w500,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          DataCell(
                                                                            Text(
                                                                              '${item.itemName} (${item.saleType})',
                                                                              textAlign: TextAlign.start,
                                                                              style: GoogleFonts.inter(
                                                                                fontSize: 6.5,
                                                                                color: Colors.black,
                                                                                fontWeight: FontWeight.w500,
                                                                              ),
                                                                              maxLines: 2,
                                                                              overflow: TextOverflow.ellipsis,
                                                                            ),
                                                                          ),
                                                                          DataCell(
                                                                            Text(
                                                                              '${quantity.toStringAsFixed(0)}',
                                                                              textAlign: TextAlign.center,
                                                                              style: GoogleFonts.inter(
                                                                                fontSize: 6.5,
                                                                                color: Colors.black,
                                                                                fontWeight: FontWeight.w500,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      );
                                                                    }).toList(),
                                                                  ],
                                                                );
                                                              }),
                                                            ),
                                                          ],
                                                        );
                                                      }),
                                                    ),
                                                    const Spacer(),
                                                    Center(
                                                      child: Text(
                                                        "Thank you",
                                                        style:
                                                            GoogleFonts.inter(
                                                          fontSize: 7,
                                                          color: Colors.black,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ))
                                      : ServiceAgreementContainer(
                                          customerData: widget.customerData,
                                          totalAmount: widget.totalAmount,
                                          userPhone: widget.userPhone,
                                          billId: widget.billId,
                                        ),
                                ],
                              )
                            :
                            // When isAgreementGenerated == false, always show Tax Invoice (no agreement)
                            // Don't check shouldShowInvoice() - show invoice even if empty
                            widget.customerData.creditCustomerStatus ==
                                        "PENDING" ||
                                    widget.customerData.creditCustomerStatus ==
                                        ""
                                ? AspectRatio(
                                    aspectRatio: 1 / 1.41,
                                    child: Container(
                                      width: double.infinity,
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 15, vertical: 20),
                                      decoration: const BoxDecoration(
                                        color: Colors
                                            .white, // Background color of the container
                                        boxShadow: [
                                          BoxShadow(
                                            color: Color(
                                                0x1A000000), // Matches #0000001A
                                            offset: Offset(0,
                                                0), // No horizontal or vertical offset
                                            blurRadius: 6, // Creates a 6px blur
                                            spreadRadius: 0, // No spread
                                          ),
                                        ],
                                      ),
                                      child: Column(
                                        children: [
                                          Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    "Tax Invoice",
                                                    style: GoogleFonts.inter(
                                                      fontSize: 11,
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w800,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.end,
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
                                                      fontWeight:
                                                          FontWeight.w500,
                                                    ),
                                                  ),
                                                  Text(
                                                    "Desalination & Filling Factory ",
                                                    style: GoogleFonts.inter(
                                                      fontSize: 8,
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                    ),
                                                  ),
                                                  Text(
                                                    "Toll Free 800 50005",
                                                    style: GoogleFonts.inter(
                                                      fontSize: 8,
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                    ),
                                                  ),
                                                  Text(
                                                    "E-mail: info@rivierewater.com",
                                                    style: GoogleFonts.inter(
                                                      fontSize: 8,
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                    ),
                                                  ),
                                                  Text(
                                                    'TRN: 100264623800003',
                                                    style: GoogleFonts.inter(
                                                      fontSize: 8,
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w400,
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
                                          sizedBoxHT5,

                                          /// bill to and invoice details row
                                          Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              // Bill to container
                                              Expanded(
                                                flex: 3,
                                                child: Container(
                                                  padding:
                                                      const EdgeInsets.all(10),
                                                  decoration: BoxDecoration(
                                                    color: Colors.white,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            6),
                                                    border: Border.all(
                                                      color: grey9B9B
                                                          .withOpacity(0.3),
                                                      width: 1,
                                                    ),
                                                  ),
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        "Bill to:",
                                                        style:
                                                            GoogleFonts.inter(
                                                          fontSize: 9,
                                                          color: Colors.black,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        ),
                                                      ),
                                                      sizedBoxHT3,
                                                      Consumer<
                                                              SalesManProvider>(
                                                          builder: (context34,
                                                              salesmanPro,
                                                              child) {
                                                        return Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              widget
                                                                  .customerData
                                                                  .customerName,
                                                              style: GoogleFonts
                                                                  .inter(
                                                                fontSize: 9,
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                              ),
                                                            ),
                                                            Text(
                                                              "${widget.customerData.buildingName}, ${widget.customerData.buildingNumber}",
                                                              style: GoogleFonts
                                                                  .inter(
                                                                fontSize: 9,
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400,
                                                              ),
                                                            ),
                                                            Text(
                                                              "TEL: ${widget.customerData.customerPhone}",
                                                              style: GoogleFonts
                                                                  .inter(
                                                                fontSize: 9,
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400,
                                                              ),
                                                            ),
                                                            Text(
                                                              "${widget.customerData.region}, ${widget.customerData.route}",
                                                              style: GoogleFonts
                                                                  .inter(
                                                                fontSize: 9,
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400,
                                                              ),
                                                            ),
                                                            Text(
                                                              "${widget.customerData.location}, ${widget.customerData.mainRoad}",
                                                              style: GoogleFonts
                                                                  .inter(
                                                                fontSize: 9,
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400,
                                                              ),
                                                            ),
                                                            if (widget
                                                                .customerData
                                                                .trnNumber
                                                                .isNotEmpty)
                                                              Text(
                                                                "TRN : ${widget.customerData.trnNumber}",
                                                                style:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontSize: 9,
                                                                  color: Colors
                                                                      .black,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w400,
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
                                                child:
                                                    Consumer<SalesManProvider>(
                                                        builder: (context34,
                                                            salesmanPro,
                                                            child) {
                                                  return Column(
                                                    children: [
                                                      Container(
                                                        decoration:
                                                            BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(6),
                                                          border: Border.all(
                                                            color: grey9B9B
                                                                .withOpacity(
                                                                    0.3),
                                                            width: 1,
                                                          ),
                                                        ),
                                                        child: Column(
                                                          children: [
                                                            // Header row
                                                            Container(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .symmetric(
                                                                      vertical:
                                                                          6,
                                                                      horizontal:
                                                                          8),
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: grey9B9B
                                                                    .withOpacity(
                                                                        0.1),
                                                                borderRadius:
                                                                    const BorderRadius
                                                                        .only(
                                                                  topLeft: Radius
                                                                      .circular(
                                                                          5),
                                                                  topRight: Radius
                                                                      .circular(
                                                                          5),
                                                                ),
                                                              ),
                                                              child: Row(
                                                                children: [
                                                                  Expanded(
                                                                    child: Text(
                                                                      "Date",
                                                                      style: GoogleFonts
                                                                          .inter(
                                                                        fontSize:
                                                                            8,
                                                                        color: Colors
                                                                            .black,
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Expanded(
                                                                    child: Text(
                                                                      "Invoice Number",
                                                                      textAlign:
                                                                          TextAlign
                                                                              .right,
                                                                      style: GoogleFonts
                                                                          .inter(
                                                                        fontSize:
                                                                            8,
                                                                        color: Colors
                                                                            .black,
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                            // Value row
                                                            Container(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .symmetric(
                                                                      vertical:
                                                                          6,
                                                                      horizontal:
                                                                          8),
                                                              child: Row(
                                                                children: [
                                                                  Expanded(
                                                                    child: Text(
                                                                      outputDateFormat
                                                                          .format(
                                                                              DateTime.now()),
                                                                      style: GoogleFonts
                                                                          .inter(
                                                                        fontSize:
                                                                            8,
                                                                        color: Colors
                                                                            .black,
                                                                        fontWeight:
                                                                            FontWeight.w400,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Expanded(
                                                                    child: Text(
                                                                      '${widget.customerData.route}_${widget.billId}',
                                                                      textAlign:
                                                                          TextAlign
                                                                              .right,
                                                                      style: GoogleFonts
                                                                          .inter(
                                                                        fontSize:
                                                                            8,
                                                                        color: Colors
                                                                            .black,
                                                                        fontWeight:
                                                                            FontWeight.w400,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  );
                                                }),
                                              ),
                                            ],
                                          ),

                                          /// bill to

                                          sizedBoxHT10,

                                          /// new table with VAT
                                          /// needed adjust quanity and price based on coupen sale ,dont show sale done by payment type coupen,
                                          /// because coupen is already they purchased coupen with payment and tax
                                          Container(
                                            padding: const EdgeInsets.all(1),
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                                border: Border.all(
                                                    color: grey.shade300)),
                                            child: Consumer<SalesManProvider>(
                                                builder: (context53,
                                                    salesManPro, child) {
                                              List<SalesTableItem> tableItems =
                                                  [];
                                              // Calculate water quantity excluding coupon payments
                                              int waterQuantityForInvoice =
                                                  salesManPro.dsrSaleCount;

                                              if (salesManPro
                                                  .selectedPaymentTypes
                                                  .contains("Coupon")) {
                                                // Calculate total coupon units from multi-coupon list
                                                int totalCouponUnits =
                                                    salesManPro.selectedCoupons
                                                        .fold(
                                                  0,
                                                  (sum, c) =>
                                                      sum + c.redeemedCount,
                                                );

                                                waterQuantityForInvoice =
                                                    salesManPro.dsrSaleCount -
                                                        totalCouponUnits;

                                                if (waterQuantityForInvoice <
                                                    0) {
                                                  waterQuantityForInvoice =
                                                      0; // avoid negative qty
                                                }
                                              }

                                              if (waterQuantityForInvoice > 0) {
                                                tableItems.add(
                                                  SalesTableItem(
                                                    itemName: 'Water',
                                                    saleType: 'Sale',
                                                    price: widget.customerData
                                                        .customerPrice,
                                                    quantity:
                                                        waterQuantityForInvoice,
                                                    amount: widget.customerData
                                                            .customerPrice *
                                                        waterQuantityForInvoice,
                                                  ),
                                                );
                                              }
                                              if (salesManPro.soldMFocBottles >
                                                  0) {
                                                tableItems.add(
                                                  SalesTableItem(
                                                    itemName: 'MFOC Water',
                                                    saleType: 'Facility',
                                                    price: 0.0,
                                                    quantity: salesManPro
                                                        .soldMFocBottles,
                                                    amount: 0.0,
                                                  ),
                                                );
                                              }
                                              if (salesManPro.soldFocBottles >
                                                      0 &&
                                                  widget.customerData
                                                          .extraRequestedCount ==
                                                      0 &&
                                                  (widget.customerData
                                                              .extraRequestedMFOCCount ??
                                                          0) ==
                                                      0) {
                                                tableItems.add(
                                                  SalesTableItem(
                                                    itemName: 'FOC Water',
                                                    saleType: 'Facility',
                                                    price: 0.0,
                                                    quantity: salesManPro
                                                        .soldFocBottles,
                                                    amount: 0.0,
                                                  ),
                                                );
                                              }
                                              if (salesManPro.soldFocBottles ==
                                                      0 &&
                                                  (widget.customerData
                                                              .extraRequestedCount ??
                                                          0) !=
                                                      0 &&
                                                  (widget.customerData
                                                              .extraRequestedMFOCCount ??
                                                          0) ==
                                                      0) {
                                                tableItems.add(
                                                  SalesTableItem(
                                                    itemName: 'FOC Water',
                                                    saleType: 'Facility',
                                                    price: 0.0,
                                                    quantity: (widget
                                                            .customerData
                                                            .extraRequestedCount ??
                                                        0)!,
                                                    amount: 0.0,
                                                  ),
                                                );
                                              }
                                              if (salesManPro.soldFocBottles >
                                                      0 &&
                                                  (widget.customerData
                                                              .extraRequestedCount ??
                                                          0) >
                                                      0 &&
                                                  (widget.customerData
                                                              .extraRequestedMFOCCount ??
                                                          0) >
                                                      0) {
                                                tableItems.add(
                                                  SalesTableItem(
                                                    itemName: 'FOC Water',
                                                    saleType: 'Facility',
                                                    price: 0.0,
                                                    quantity: (salesManPro
                                                        .soldFocBottles),
                                                    amount: 0.0,
                                                  ),
                                                );
                                              }
                                              for (var item in salesManPro
                                                  .getSelectedProductsItems()) {
                                                tableItems.add(
                                                  SalesTableItem(
                                                    itemName: item.productName,
                                                    saleType: "Sale",
                                                    price: item.price,
                                                    quantity: item.salesCount,
                                                    amount: item.price *
                                                        item.salesCount,
                                                  ),
                                                );
                                              }
                                              // ── Pet bottle FOC rows ──
                                              for (var item in salesManPro
                                                  .petBottlesWithTissueList
                                                  .where(
                                                      (e) => e.focCount > 0)) {
                                                tableItems.add(
                                                  SalesTableItem(
                                                    itemName:
                                                        '${item.productName}',
                                                    saleType: "FOC",
                                                    price: 0.0,
                                                    quantity: item.focCount,
                                                    amount: 0.0,
                                                  ),
                                                );
                                              }

                                              /// coupons
                                              for (var item in salesManPro
                                                  .couponsDataList
                                                  .where((item) =>
                                                      item.isSelected)) {
                                                print(
                                                    "DEBUG UI: Adding Coupon to Table: ${item.couponName}, Price: ${item.couponPrice}");
                                                tableItems.add(
                                                  SalesTableItem(
                                                    itemName: item.couponName,
                                                    saleType: "Sale",
                                                    price: item.couponPrice
                                                        .toDouble(),
                                                    quantity:
                                                        item.selectedQuantity,
                                                    amount: item.couponPrice
                                                            .toDouble() *
                                                        item.selectedQuantity,
                                                  ),
                                                );
                                              }

                                              for (var item in salesManPro
                                                  .getSelectedExtraAgreementItemsForInvoice()) {
                                                if (item.plans == "Sale") {
                                                  print("this workds111ee");
                                                  tableItems.add(
                                                    SalesTableItem(
                                                      itemName:
                                                          item.productName,
                                                      saleType: item.plans,
                                                      price:
                                                          item.plans == "Sale"
                                                              ? item.price
                                                              : 0,
                                                      quantity: item.salesCount,
                                                      amount: item.plans ==
                                                              "Sale"
                                                          ? item.price *
                                                              item.salesCount
                                                          : 0,
                                                    ),
                                                  );
                                                }
                                              }
                                              tableItems = tableItems
                                                  .where((item) =>
                                                      item.quantity > 0)
                                                  .toList();

                                              return Column(
                                                children: [
                                                  SizedBox(
                                                    width: double.infinity,
                                                    child: Consumer<
                                                            SalesManProvider>(
                                                        builder: (context53,
                                                            salesManPro,
                                                            child) {
                                                      if (tableItems.isEmpty) {
                                                        return const SizedBox
                                                            .shrink();
                                                      }
                                                      return DataTable(
                                                        columnSpacing: 6,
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
                                                              "Sl No",
                                                              textAlign:
                                                                  TextAlign
                                                                      .center,
                                                              style: GoogleFonts
                                                                  .inter(
                                                                fontSize: 7,
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                              ),
                                                            ),
                                                          ),
                                                          DataColumn(
                                                            label: Text(
                                                              "Description",
                                                              textAlign:
                                                                  TextAlign
                                                                      .center,
                                                              style: GoogleFonts
                                                                  .inter(
                                                                fontSize: 7,
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                              ),
                                                            ),
                                                          ),
                                                          DataColumn(
                                                            label: Text(
                                                              "Quantity",
                                                              textAlign:
                                                                  TextAlign
                                                                      .center,
                                                              style: GoogleFonts
                                                                  .inter(
                                                                fontSize: 7,
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                              ),
                                                              maxLines: 1,
                                                            ),
                                                          ),
                                                          DataColumn(
                                                            label: Text(
                                                              "Unit Price",
                                                              textAlign:
                                                                  TextAlign
                                                                      .center,
                                                              style: GoogleFonts
                                                                  .inter(
                                                                fontSize: 7,
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                              ),
                                                              maxLines: 1,
                                                            ),
                                                          ),
                                                          DataColumn(
                                                            label: Text(
                                                              "Gross Amt.",
                                                              textAlign:
                                                                  TextAlign
                                                                      .center,
                                                              style: GoogleFonts
                                                                  .inter(
                                                                fontSize: 7,
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                              ),
                                                              maxLines: 1,
                                                            ),
                                                          ),
                                                          DataColumn(
                                                            label: Text(
                                                              "VAT",
                                                              textAlign:
                                                                  TextAlign
                                                                      .center,
                                                              style: GoogleFonts
                                                                  .inter(
                                                                fontSize: 7,
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                              ),
                                                            ),
                                                          ),
                                                          DataColumn(
                                                            label: Text(
                                                              "VAT Amt.",
                                                              textAlign:
                                                                  TextAlign
                                                                      .center,
                                                              style: GoogleFonts
                                                                  .inter(
                                                                fontSize: 7,
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                              ),
                                                              maxLines: 1,
                                                            ),
                                                          ),
                                                          DataColumn(
                                                            label: Text(
                                                              "Net Amount",
                                                              textAlign:
                                                                  TextAlign
                                                                      .center,
                                                              style: GoogleFonts
                                                                  .inter(
                                                                fontSize: 7,
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                              ),
                                                              maxLines: 1,
                                                            ),
                                                          ),
                                                        ],
                                                        rows: [
                                                          ...tableItems
                                                              .asMap()
                                                              .entries
                                                              .map((entry) {
                                                            int index =
                                                                entry.key;
                                                            var item =
                                                                entry.value;
                                                            double quantity =
                                                                item.quantity
                                                                    .toDouble();
                                                            double rate =
                                                                item.price;

                                                            // Calculate unitPrice based on tax category
                                                            double unitPrice;
                                                            if (widget
                                                                    .customerData
                                                                    .customerTaxCategory ==
                                                                "INCLUDING") {
                                                              // Rate includes VAT, extract base price
                                                              unitPrice =
                                                                  rate / 1.05;
                                                            } else {
                                                              // Rate is base price (EXCLUDING)
                                                              unitPrice = rate;
                                                            }

                                                            double grossAmount =
                                                                quantity *
                                                                    unitPrice;
                                                            double
                                                                vatPercentage =
                                                                5.0;
                                                            double vatAmount =
                                                                grossAmount *
                                                                    (vatPercentage /
                                                                        100);
                                                            double netAmount =
                                                                grossAmount +
                                                                    vatAmount;

                                                            return DataRow(
                                                              cells: [
                                                                DataCell(
                                                                  Text(
                                                                    '${index + 1}',
                                                                    textAlign:
                                                                        TextAlign
                                                                            .center,
                                                                    style: GoogleFonts
                                                                        .inter(
                                                                      fontSize:
                                                                          6.5,
                                                                      color: Colors
                                                                          .black,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                    ),
                                                                  ),
                                                                ),
                                                                DataCell(
                                                                  Text(
                                                                    '${item.itemName} (${item.saleType})',
                                                                    textAlign:
                                                                        TextAlign
                                                                            .start,
                                                                    style: GoogleFonts
                                                                        .inter(
                                                                      fontSize:
                                                                          6.5,
                                                                      color: Colors
                                                                          .black,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                    ),
                                                                    maxLines: 2,
                                                                    overflow:
                                                                        TextOverflow
                                                                            .ellipsis,
                                                                  ),
                                                                ),
                                                                DataCell(
                                                                  Text(
                                                                    '${quantity.toStringAsFixed(0)}',
                                                                    textAlign:
                                                                        TextAlign
                                                                            .center,
                                                                    style: GoogleFonts
                                                                        .inter(
                                                                      fontSize:
                                                                          6.5,
                                                                      color: Colors
                                                                          .black,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                    ),
                                                                  ),
                                                                ),
                                                                DataCell(
                                                                  Text(
                                                                    unitPrice
                                                                        .toStringAsFixed(
                                                                            2),
                                                                    textAlign:
                                                                        TextAlign
                                                                            .center,
                                                                    style: GoogleFonts
                                                                        .inter(
                                                                      fontSize:
                                                                          6.5,
                                                                      color: Colors
                                                                          .black,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                    ),
                                                                  ),
                                                                ),
                                                                DataCell(
                                                                  Text(
                                                                    grossAmount
                                                                        .toStringAsFixed(
                                                                            2),
                                                                    textAlign:
                                                                        TextAlign
                                                                            .center,
                                                                    style: GoogleFonts
                                                                        .inter(
                                                                      fontSize:
                                                                          6.5,
                                                                      color: Colors
                                                                          .black,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                    ),
                                                                  ),
                                                                ),
                                                                DataCell(
                                                                  Text(
                                                                    '${vatPercentage.toStringAsFixed(0)}%',
                                                                    textAlign:
                                                                        TextAlign
                                                                            .center,
                                                                    style: GoogleFonts
                                                                        .inter(
                                                                      fontSize:
                                                                          6.5,
                                                                      color: Colors
                                                                          .black,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                    ),
                                                                  ),
                                                                ),
                                                                DataCell(
                                                                  Text(
                                                                    vatAmount
                                                                        .toStringAsFixed(
                                                                            2),
                                                                    textAlign:
                                                                        TextAlign
                                                                            .center,
                                                                    style: GoogleFonts
                                                                        .inter(
                                                                      fontSize:
                                                                          6.5,
                                                                      color: Colors
                                                                          .black,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                    ),
                                                                  ),
                                                                ),
                                                                DataCell(
                                                                  Text(
                                                                    netAmount
                                                                        .toStringAsFixed(
                                                                            2),
                                                                    textAlign:
                                                                        TextAlign
                                                                            .center,
                                                                    style: GoogleFonts
                                                                        .inter(
                                                                      fontSize:
                                                                          6.5,
                                                                      color: Colors
                                                                          .black,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w800,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ],
                                                            );
                                                          }).toList(),
                                                          // Subtotal Row
                                                          DataRow(
                                                            cells: [
                                                              DataCell(
                                                                  Text('')),
                                                              DataCell(
                                                                Text(
                                                                  'Subtotal',
                                                                  textAlign:
                                                                      TextAlign
                                                                          .end,
                                                                  style:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontSize: 7,
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                  ),
                                                                ),
                                                              ),
                                                              DataCell(
                                                                  Text('')),
                                                              DataCell(
                                                                  Text('')),
                                                              DataCell(
                                                                Text(
                                                                  tableItems.fold<
                                                                          double>(
                                                                      0.0, (sum,
                                                                          item) {
                                                                    double quantity = item
                                                                        .quantity
                                                                        .toDouble();
                                                                    double
                                                                        rate =
                                                                        item.price;

                                                                    // Calculate unitPrice based on tax category
                                                                    double
                                                                        unitPrice;
                                                                    if (widget
                                                                            .customerData
                                                                            .customerTaxCategory ==
                                                                        "INCLUDING") {
                                                                      unitPrice =
                                                                          rate /
                                                                              1.05;
                                                                    } else {
                                                                      unitPrice =
                                                                          rate;
                                                                    }

                                                                    return sum +
                                                                        (quantity *
                                                                            unitPrice);
                                                                  }).toStringAsFixed(
                                                                      2),
                                                                  textAlign:
                                                                      TextAlign
                                                                          .center,
                                                                  style:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontSize:
                                                                        6.5,
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                  ),
                                                                ),
                                                              ),
                                                              DataCell(
                                                                  Text('')),
                                                              DataCell(
                                                                Text(
                                                                  tableItems.fold<
                                                                          double>(
                                                                      0.0, (sum,
                                                                          item) {
                                                                    double quantity = item
                                                                        .quantity
                                                                        .toDouble();
                                                                    double
                                                                        rate =
                                                                        item.price;

                                                                    // Calculate unitPrice based on tax category
                                                                    double
                                                                        unitPrice;
                                                                    if (widget
                                                                            .customerData
                                                                            .customerTaxCategory ==
                                                                        "INCLUDING") {
                                                                      unitPrice =
                                                                          rate /
                                                                              1.05;
                                                                    } else {
                                                                      unitPrice =
                                                                          rate;
                                                                    }

                                                                    double
                                                                        grossAmount =
                                                                        quantity *
                                                                            unitPrice;
                                                                    return sum +
                                                                        (grossAmount *
                                                                            0.05);
                                                                  }).toStringAsFixed(
                                                                      2),
                                                                  textAlign:
                                                                      TextAlign
                                                                          .center,
                                                                  style:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontSize:
                                                                        6.5,
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                  ),
                                                                ),
                                                              ),
                                                              DataCell(
                                                                Text(
                                                                  tableItems.fold<
                                                                          double>(
                                                                      0.0, (sum,
                                                                          item) {
                                                                    double quantity = item
                                                                        .quantity
                                                                        .toDouble();
                                                                    double
                                                                        rate =
                                                                        item.price;

                                                                    // Calculate unitPrice based on tax category
                                                                    double
                                                                        unitPrice;
                                                                    if (widget
                                                                            .customerData
                                                                            .customerTaxCategory ==
                                                                        "INCLUDING") {
                                                                      unitPrice =
                                                                          rate /
                                                                              1.05;
                                                                    } else {
                                                                      unitPrice =
                                                                          rate;
                                                                    }

                                                                    double
                                                                        grossAmount =
                                                                        quantity *
                                                                            unitPrice;
                                                                    double
                                                                        vatAmount =
                                                                        grossAmount *
                                                                            0.05;
                                                                    return sum +
                                                                        (grossAmount +
                                                                            vatAmount);
                                                                  }).toStringAsFixed(
                                                                      2),
                                                                  textAlign:
                                                                      TextAlign
                                                                          .center,
                                                                  style:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontSize:
                                                                        6.5,
                                                                    color: Colors
                                                                        .black,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w800,
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ],
                                                      );
                                                    }),
                                                  ),
                                                  sizedBoxHT10,
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            right: 8),
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment.end,
                                                      children: [
                                                        RichText(
                                                          text: TextSpan(
                                                            children: [
                                                              TextSpan(
                                                                text:
                                                                    "Total Amount",
                                                                style:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontSize: 9,
                                                                  color: Colors
                                                                      .black,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                ),
                                                              ),
                                                              TextSpan(
                                                                text: ": ",
                                                                style:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontSize: 9,
                                                                  color: Colors
                                                                      .black,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                ),
                                                              ),
                                                              TextSpan(
                                                                text:
                                                                    "${tableItems.fold<double>(0.0, (sum, item) {
                                                                  double
                                                                      quantity =
                                                                      item.quantity
                                                                          .toDouble();
                                                                  double rate =
                                                                      item.price;
                                                                  double
                                                                      unitPrice =
                                                                      widget.customerData.customerTaxCategory ==
                                                                              "INCLUDING"
                                                                          ? rate /
                                                                              1.05
                                                                          : rate;
                                                                  double
                                                                      grossAmount =
                                                                      quantity *
                                                                          unitPrice;
                                                                  double
                                                                      vatAmount =
                                                                      grossAmount *
                                                                          0.05;
                                                                  return sum +
                                                                      (grossAmount +
                                                                          vatAmount);
                                                                }).toStringAsFixed(2)} AED",
                                                                style:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontSize: 9,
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
                                            }),
                                          ),

                                          ///asif commented old code

                                          const Spacer(),
                                          Center(
                                            child: Text(
                                              "Thank you",
                                              style: GoogleFonts.inter(
                                                fontSize: 7,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  )
                                :

                                ///delivery note

                                AspectRatio(
                                    aspectRatio: 1 / 1.41,
                                    child: Container(
                                      width: double.infinity,
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 15, vertical: 20),
                                      decoration: const BoxDecoration(
                                        color: Colors
                                            .white, // Background color of the container
                                        boxShadow: [
                                          BoxShadow(
                                            color: Color(
                                                0x1A000000), // Matches #0000001A
                                            offset: Offset(0,
                                                0), // No horizontal or vertical offset
                                            blurRadius: 6, // Creates a 6px blur
                                            spreadRadius: 0, // No spread
                                          ),
                                        ],
                                      ),
                                      child: Column(
                                        children: [
                                          Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    "Delivery Note",
                                                    style: GoogleFonts.inter(
                                                      fontSize: 14,
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w800,
                                                    ),
                                                  ),
                                                  Text(
                                                    "TRN :${widget.customerData.trnNumber}",
                                                    style: GoogleFonts.inter(
                                                      fontSize: 9,
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.end,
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
                                                      fontWeight:
                                                          FontWeight.w500,
                                                    ),
                                                  ),
                                                  Text(
                                                    "Desalination & Filling Factory ",
                                                    style: GoogleFonts.inter(
                                                      fontSize: 8,
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                    ),
                                                  ),
                                                  Text(
                                                    "Toll Free 800 50005",
                                                    style: GoogleFonts.inter(
                                                      fontSize: 8,
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                    ),
                                                  ),
                                                  Text(
                                                    "E-mail: info@rivierewater.com",
                                                    style: GoogleFonts.inter(
                                                      fontSize: 8,
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                    ),
                                                  ),
                                                  Text(
                                                    'TRN: 100264623800003',
                                                    style: GoogleFonts.inter(
                                                      fontSize: 8,
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w400,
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

                                          /// bill to and invoice details row
                                          Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              // Bill to container
                                              Expanded(
                                                flex: 3,
                                                child: Container(
                                                  padding:
                                                      const EdgeInsets.all(10),
                                                  decoration: BoxDecoration(
                                                    color: Colors.white,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            6),
                                                    border: Border.all(
                                                      color: grey9B9B
                                                          .withOpacity(0.3),
                                                      width: 1,
                                                    ),
                                                  ),
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        "Bill to:",
                                                        style:
                                                            GoogleFonts.inter(
                                                          fontSize: 9,
                                                          color: Colors.black,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        ),
                                                      ),
                                                      sizedBoxHT3,
                                                      Consumer<
                                                              SalesManProvider>(
                                                          builder: (context34,
                                                              salesmanPro,
                                                              child) {
                                                        return Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              widget
                                                                  .customerData
                                                                  .customerName,
                                                              style: GoogleFonts
                                                                  .inter(
                                                                fontSize: 9,
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                              ),
                                                            ),
                                                            Text(
                                                              "${widget.customerData.buildingName}, ${widget.customerData.buildingNumber}",
                                                              style: GoogleFonts
                                                                  .inter(
                                                                fontSize: 9,
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400,
                                                              ),
                                                            ),
                                                            Text(
                                                              "TEL: ${widget.customerData.customerPhone}",
                                                              style: GoogleFonts
                                                                  .inter(
                                                                fontSize: 9,
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400,
                                                              ),
                                                            ),
                                                            Text(
                                                              "${widget.customerData.region}, ${widget.customerData.route}",
                                                              style: GoogleFonts
                                                                  .inter(
                                                                fontSize: 9,
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400,
                                                              ),
                                                            ),
                                                            Text(
                                                              "${widget.customerData.location}, ${widget.customerData.mainRoad}",
                                                              style: GoogleFonts
                                                                  .inter(
                                                                fontSize: 9,
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400,
                                                              ),
                                                            ),
                                                            if (widget
                                                                .customerData
                                                                .trnNumber
                                                                .isNotEmpty)
                                                              Text(
                                                                "TRN :${widget.customerData.trnNumber}",
                                                                style:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontSize: 9,
                                                                  color: Colors
                                                                      .black,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w400,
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
                                                child:
                                                    Consumer<SalesManProvider>(
                                                        builder: (context34,
                                                            salesmanPro,
                                                            child) {
                                                  return Column(
                                                    children: [
                                                      Container(
                                                        decoration:
                                                            BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(6),
                                                          border: Border.all(
                                                            color: grey9B9B
                                                                .withOpacity(
                                                                    0.3),
                                                            width: 1,
                                                          ),
                                                        ),
                                                        child: Column(
                                                          children: [
                                                            // Header row
                                                            Container(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .symmetric(
                                                                      vertical:
                                                                          6,
                                                                      horizontal:
                                                                          8),
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: grey9B9B
                                                                    .withOpacity(
                                                                        0.1),
                                                                borderRadius:
                                                                    const BorderRadius
                                                                        .only(
                                                                  topLeft: Radius
                                                                      .circular(
                                                                          5),
                                                                  topRight: Radius
                                                                      .circular(
                                                                          5),
                                                                ),
                                                              ),
                                                              child: Row(
                                                                children: [
                                                                  Expanded(
                                                                    child: Text(
                                                                      "Date",
                                                                      style: GoogleFonts
                                                                          .inter(
                                                                        fontSize:
                                                                            8,
                                                                        color: Colors
                                                                            .black,
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Expanded(
                                                                    child: Text(
                                                                      "Invoice Number",
                                                                      textAlign:
                                                                          TextAlign
                                                                              .right,
                                                                      style: GoogleFonts
                                                                          .inter(
                                                                        fontSize:
                                                                            8,
                                                                        color: Colors
                                                                            .black,
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                            // Value row
                                                            Container(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .symmetric(
                                                                      vertical:
                                                                          6,
                                                                      horizontal:
                                                                          8),
                                                              child: Row(
                                                                children: [
                                                                  Expanded(
                                                                    child: Text(
                                                                      outputDateFormat
                                                                          .format(
                                                                              DateTime.now()),
                                                                      style: GoogleFonts
                                                                          .inter(
                                                                        fontSize:
                                                                            8,
                                                                        color: Colors
                                                                            .black,
                                                                        fontWeight:
                                                                            FontWeight.w400,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Expanded(
                                                                    child: Text(
                                                                      '${widget.customerData.route}_${widget.billId}',
                                                                      textAlign:
                                                                          TextAlign
                                                                              .right,
                                                                      style: GoogleFonts
                                                                          .inter(
                                                                        fontSize:
                                                                            8,
                                                                        color: Colors
                                                                            .black,
                                                                        fontWeight:
                                                                            FontWeight.w400,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      const SizedBox(height: 8),
                                                      // Payment Mode and Terms table
                                                      Container(
                                                        decoration:
                                                            BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(6),
                                                          border: Border.all(
                                                            color: grey9B9B
                                                                .withOpacity(
                                                                    0.3),
                                                            width: 1,
                                                          ),
                                                        ),
                                                        child: Column(
                                                          children: [
                                                            // Header row
                                                            Container(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .symmetric(
                                                                      vertical:
                                                                          6,
                                                                      horizontal:
                                                                          8),
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: grey9B9B
                                                                    .withOpacity(
                                                                        0.1),
                                                                borderRadius:
                                                                    const BorderRadius
                                                                        .only(
                                                                  topLeft: Radius
                                                                      .circular(
                                                                          5),
                                                                  topRight: Radius
                                                                      .circular(
                                                                          5),
                                                                ),
                                                              ),
                                                              child: Row(
                                                                children: [
                                                                  Expanded(
                                                                    child: Text(
                                                                      "P.O.Number",
                                                                      style: GoogleFonts
                                                                          .inter(
                                                                        fontSize:
                                                                            8,
                                                                        color: Colors
                                                                            .black,
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Expanded(
                                                                    child: Text(
                                                                      "Terms",
                                                                      textAlign:
                                                                          TextAlign
                                                                              .right,
                                                                      style: GoogleFonts
                                                                          .inter(
                                                                        fontSize:
                                                                            8,
                                                                        color: Colors
                                                                            .black,
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                            // Value row
                                                            Container(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .symmetric(
                                                                      vertical:
                                                                          6,
                                                                      horizontal:
                                                                          8),
                                                              child: Row(
                                                                children: [
                                                                  Expanded(
                                                                    child: Text(
                                                                      widget.customerData.poNumber!
                                                                              .isNotEmpty
                                                                          ? widget
                                                                              .customerData
                                                                              .poNumber!
                                                                          : 'N/A',
                                                                      style: GoogleFonts
                                                                          .inter(
                                                                        fontSize:
                                                                            8,
                                                                        color: Colors
                                                                            .black,
                                                                        fontWeight:
                                                                            FontWeight.w400,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Expanded(
                                                                    child: Text(
                                                                      "Credit",
                                                                      textAlign:
                                                                          TextAlign
                                                                              .right,
                                                                      style: GoogleFonts
                                                                          .inter(
                                                                        fontSize:
                                                                            8,
                                                                        color: Colors
                                                                            .black,
                                                                        fontWeight:
                                                                            FontWeight.w400,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  );
                                                }),
                                              ),
                                            ],
                                          ),
                                          sizedBoxHT10,
                                          Container(
                                            padding: const EdgeInsets.all(1),
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                                border: Border.all(
                                                    color: grey.shade300)),
                                            child: Consumer<SalesManProvider>(
                                                builder: (context53,
                                                    salesManPro, child) {
                                              List<SalesTableItem> tableItems =
                                                  [];
                                              // Calculate water quantity excluding coupon payments
                                              int waterQuantityForInvoice =
                                                  salesManPro.dsrSaleCount;
                                              if (salesManPro
                                                  .selectedPaymentTypes
                                                  .contains("Coupon")) {
                                                // Subtract coupon quantity from total water count
                                                waterQuantityForInvoice =
                                                    salesManPro.dsrSaleCount -
                                                        salesManPro
                                                            .numberOfCoupons;
                                              }

                                              if (waterQuantityForInvoice > 0) {
                                                tableItems.add(
                                                  SalesTableItem(
                                                    itemName: 'Water',
                                                    saleType: 'Sale',
                                                    price: widget.customerData
                                                        .customerPrice,
                                                    quantity:
                                                        waterQuantityForInvoice,
                                                    amount: widget.customerData
                                                            .customerPrice *
                                                        waterQuantityForInvoice,
                                                  ),
                                                );
                                              }
                                              if (salesManPro.soldFocBottles >
                                                  0) {
                                                tableItems.add(
                                                  SalesTableItem(
                                                    itemName: 'FOC Water',
                                                    saleType: 'Facility',
                                                    price: 0.0,
                                                    quantity: salesManPro
                                                        .soldFocBottles,
                                                    amount: 0.0,
                                                  ),
                                                );
                                              }
                                              if (salesManPro.soldMfocBottles >
                                                  0) {
                                                tableItems.add(
                                                  SalesTableItem(
                                                    itemName: 'M-FOC Water',
                                                    saleType: 'Facility',
                                                    price: 0.0,
                                                    quantity: salesManPro
                                                        .soldMfocBottles,
                                                    amount: 0.0,
                                                  ),
                                                );
                                              }
                                              for (var item in salesManPro
                                                  .getSelectedProductsItems()) {
                                                tableItems.add(
                                                  SalesTableItem(
                                                    itemName: item.productName,
                                                    saleType: "Sale",
                                                    price: item.price,
                                                    quantity: item.salesCount,
                                                    amount: item.price *
                                                        item.salesCount,
                                                  ),
                                                );
                                              }
                                              // ── Pet bottle FOC rows ──
                                              for (var item in salesManPro
                                                  .petBottlesWithTissueList
                                                  .where(
                                                      (e) => e.focCount > 0)) {
                                                tableItems.add(
                                                  SalesTableItem(
                                                    itemName:
                                                        '${item.productName} (FOC)',
                                                    saleType: "FOC",
                                                    price: 0.0,
                                                    quantity: item.focCount,
                                                    amount: 0.0,
                                                  ),
                                                );
                                              }

                                              /// coupons
                                              for (var item in salesManPro
                                                  .couponsDataList
                                                  .where((item) =>
                                                      item.isSelected)) {
                                                tableItems.add(
                                                  SalesTableItem(
                                                    itemName: item.couponName,
                                                    saleType: "Sale",
                                                    price: item.couponPrice
                                                        .toDouble(),
                                                    quantity:
                                                        item.selectedQuantity,
                                                    amount: item.couponPrice
                                                            .toDouble() *
                                                        item.selectedQuantity,
                                                  ),
                                                );
                                              }
                                              for (var item in salesManPro
                                                  .getSelectedExtraAgreementItemsForInvoice()) {
                                                if (item.plans == "Sale") {
                                                  tableItems.add(
                                                    SalesTableItem(
                                                      itemName:
                                                          item.productName,
                                                      saleType: item.plans,
                                                      price:
                                                          item.plans == "Sale"
                                                              ? item.price
                                                              : 0,
                                                      quantity: item.salesCount,
                                                      amount: item.plans ==
                                                              "Sale"
                                                          ? item.price *
                                                              item.salesCount
                                                          : 0,
                                                    ),
                                                  );
                                                }
                                              }
                                              tableItems = tableItems
                                                  .where((item) =>
                                                      item.quantity > 0)
                                                  .toList();
                                              double invoiceTotalAmount =
                                                  tableItems.fold(
                                                      0.0,
                                                      (price, item) =>
                                                          price + item.amount);

                                              return Column(
                                                children: [
                                                  SizedBox(
                                                    width: double.infinity,
                                                    child: Consumer<
                                                            SalesManProvider>(
                                                        builder: (context53,
                                                            salesManPro,
                                                            child) {
                                                      if (tableItems.isEmpty) {
                                                        return const SizedBox
                                                            .shrink();
                                                      }
                                                      return DataTable(
                                                        columnSpacing: 6,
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
                                                              "Sl No",
                                                              textAlign:
                                                                  TextAlign
                                                                      .center,
                                                              style: GoogleFonts
                                                                  .inter(
                                                                fontSize: 7,
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                              ),
                                                            ),
                                                          ),
                                                          DataColumn(
                                                            label: Text(
                                                              "Description",
                                                              textAlign:
                                                                  TextAlign
                                                                      .center,
                                                              style: GoogleFonts
                                                                  .inter(
                                                                fontSize: 7,
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                              ),
                                                            ),
                                                          ),
                                                          DataColumn(
                                                            label: Text(
                                                              "Quantity",
                                                              textAlign:
                                                                  TextAlign
                                                                      .center,
                                                              style: GoogleFonts
                                                                  .inter(
                                                                fontSize: 7,
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                              ),
                                                              maxLines: 1,
                                                            ),
                                                          ),
                                                        ],
                                                        rows: [
                                                          ...tableItems
                                                              .asMap()
                                                              .entries
                                                              .map((entry) {
                                                            int index =
                                                                entry.key;
                                                            var item =
                                                                entry.value;
                                                            double quantity =
                                                                item.quantity
                                                                    .toDouble();

                                                            return DataRow(
                                                              cells: [
                                                                DataCell(
                                                                  Text(
                                                                    '${index + 1}',
                                                                    textAlign:
                                                                        TextAlign
                                                                            .center,
                                                                    style: GoogleFonts
                                                                        .inter(
                                                                      fontSize:
                                                                          6.5,
                                                                      color: Colors
                                                                          .black,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                    ),
                                                                  ),
                                                                ),
                                                                DataCell(
                                                                  Text(
                                                                    '${item.itemName} (${item.saleType})',
                                                                    textAlign:
                                                                        TextAlign
                                                                            .start,
                                                                    style: GoogleFonts
                                                                        .inter(
                                                                      fontSize:
                                                                          6.5,
                                                                      color: Colors
                                                                          .black,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                    ),
                                                                    maxLines: 2,
                                                                    overflow:
                                                                        TextOverflow
                                                                            .ellipsis,
                                                                  ),
                                                                ),
                                                                DataCell(
                                                                  Text(
                                                                    '${quantity.toStringAsFixed(0)}',
                                                                    textAlign:
                                                                        TextAlign
                                                                            .center,
                                                                    style: GoogleFonts
                                                                        .inter(
                                                                      fontSize:
                                                                          6.5,
                                                                      color: Colors
                                                                          .black,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ],
                                                            );
                                                          }).toList(),
                                                        ],
                                                      );
                                                    }),
                                                  ),
                                                ],
                                              );
                                            }),
                                          ),
                                          const Spacer(),
                                          Center(
                                            child: Text(
                                              "Thank you",
                                              style: GoogleFonts.inter(
                                                fontSize: 7,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    )),

                        // salesmanPro.isAgreementGenerated &&salesmanPro.shouldShowInvoice()?
                        (salesmanPro.isAgreementGenerated &&
                                    salesmanPro.shouldShowInvoice() &&
                                    !(salesmanPro.selectedPaymentTypes.length ==
                                            1 &&
                                        salesmanPro.selectedPaymentTypes
                                            .contains("Coupon"))) ||
                                ((widget.customerData.extraRequestedCount ??
                                            0) >
                                        0 ||
                                    (widget.customerData
                                                .extraRequestedMFOCCount ??
                                            0) >
                                        0) ||
                                (salesmanPro.isAgreementGenerated &&
                                    salesmanPro.lostFocQuantity > 0) ||
                                salesmanPro.isCoolerAdded
                            ? Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 15.0),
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
                              )
                            : const SizedBox.shrink(),
                      ],
                    );
                  }),
                ),
              ),
              bottomNavigationBar: Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: SafeArea(
                  child: SizedBox(
                    height: 50,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15.0,
                      ),
                      child: Row(
                        children: [
                          Consumer2<SalesManProvider,
                              ServiceAgreementProviderForSE>(
                            builder: (ctx, salesmanPro, agreementPro, _) {
                              final bool showDeliveryNote =
                                  !(widget.customerData.creditCustomerStatus ==
                                          "PENDING" ||
                                      (widget.customerData.creditCustomerStatus
                                              ?.isEmpty ??
                                          true));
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
                                  onPressed: () => runOnce(() {
                                    agreementPro.isLoadingPdf(true);
                                    // final combined = salesmanPro.isAgreementGenerated&&salesmanPro.shouldShowInvoice();
                                    final isOnlyCouponPayment = salesmanPro
                                            .selectedPaymentTypes.isNotEmpty &&
                                        salesmanPro.selectedPaymentTypes
                                            .every((p) => p == "Coupon");

                                    final combined =
                                        salesmanPro.isAgreementGenerated &&
                                            salesmanPro.shouldShowInvoice() &&
                                            !isOnlyCouponPayment;
                                    if (combined) {
                                      print("dfgh");
                                      CombinedPdfExport
                                          .generateAndShareCombinedPdf(
                                        context: context,
                                        customerData: widget.customerData,
                                        billId: widget.billId,
                                        salesmanPro: salesmanPro,
                                        totalAmount: widget.totalAmount,
                                        userPhone: widget.userPhone,
                                        agreementType:
                                            salesmanPro.serviceAgreementType(
                                                widget.customerData),
                                        showInvoice: true,
                                        showDeliveryNote: showDeliveryNote,
                                      );
                                    } else if (salesmanPro
                                            .isAgreementGenerated &&
                                        (salesmanPro.shouldShowInvoice() ==
                                                false ||
                                            isOnlyCouponPayment)) {
                                      print("eeeeeee dnende");
                                      CombinedPdfExport
                                          .generateAndShareCombinedPdf(
                                        context: context,
                                        customerData: widget.customerData,
                                        billId: widget.billId,
                                        salesmanPro: salesmanPro,
                                        totalAmount: widget.totalAmount,
                                        userPhone: widget.userPhone,
                                        agreementType:
                                            salesmanPro.serviceAgreementType(
                                                widget.customerData),
                                        showInvoice: ((widget.customerData
                                                            .extraRequestedCount ??
                                                        0) >
                                                    0) ||
                                                (widget.customerData
                                                            .extraRequestedMFOCCount ??
                                                        0) >
                                                    0
                                            ? true
                                            : false,
                                        showDeliveryNote: showDeliveryNote,
                                      );
                                    } else {
                                      print("aesfdeasfd");
                                      InvoicePdfExport.generateAndSharePdf(
                                        context: context,
                                        customerData: widget.customerData,
                                        billId:
                                            "${widget.customerData.route}_${widget.billId}",
                                        salesmanPro:
                                            Provider.of<SalesManProvider>(
                                                context,
                                                listen: false),
                                        totalAmount: widget.totalAmount,
                                        showDeliveryNote: showDeliveryNote,
                                      );
                                    }
                                  }),
                                ),
                              );
                            },
                          ),
                          sizedBoxWT10,
                          Expanded(
                            child: Consumer2<SalesManProvider, DriverProvider>(
                                builder:
                                    (context32, salesmanPro, driverPro, child) {
                              return PrimaryButton_Widget(
                                text: "Home",
                                onPressed: () async {
                                  final prefs =
                                      await SharedPreferences.getInstance();

                                  String? userId = prefs.getString('userId');
                                  String? userName =
                                      prefs.getString('userName');
                                  String? phoneNumber =
                                      prefs.getString('phoneNumber');
                                  String? route = prefs.getString('route');
                                  String? region = prefs.getString('region');
                                  String? regionId =
                                      prefs.getString('regionId');
                                  String? jobRole = prefs.getString('job_role');
                                  String smJobRole =
                                      prefs.getString('SM_job_role') ?? '';
                                  List<String>? routeId =
                                      prefs.getStringList('routeId');
                                  // String jobRole=

                                  if ((jobRole == "Driver" ||
                                          smJobRole == "Driver") ||
                                      (widget.userDesignation == "Driver" &&
                                          widget.fromWhere == "PHONE_ORDER")) {
                                    DateTime day = DateTime.now();
                                    DateTime firstDate =
                                        DateTime(day.year, day.month, day.day);
                                    DateTime endDate = firstDate.add(
                                        const Duration(
                                            hours: 23,
                                            seconds: 59,
                                            minutes: 59));
                                    driverPro
                                        .fetchSharedToDriverPendingBuilding(
                                            firstDate,
                                            endDate,
                                            route!,
                                            regionId!);
                                    pushAndRemoveUntil(
                                        NavBarScreen_Driver(
                                          userId: userId!,
                                          userName: userName!,
                                          userPhone: phoneNumber!,
                                          userRouteNumber: route,
                                          userRegionId: regionId!,
                                          userRegion: region!,
                                          userDesignation: jobRole!,
                                          userRouteId: routeId!.first,
                                        ),
                                        context);
                                  } else if (jobRole == "Sales Executive" ||
                                      (widget.userDesignation ==
                                              "Sales Executive" &&
                                          widget.fromWhere == "PHONE_ORDER")) {
                                    pushAndRemoveUntil(
                                        BottomNavigation(
                                          userId: userId!,
                                          userName: userName!,
                                          userPhone: phoneNumber!,
                                          region: region!,
                                          regionId: regionId!,
                                        ),
                                        context);
                                  } else {
                                    pushAndRemoveUntil(
                                        NavBarScreenForSaleMan(
                                          userId: userId!,
                                          userName: userName!,
                                          userPhone: phoneNumber!,
                                          region: region!,
                                          regionId: regionId!,
                                          route: route!,
                                          userDesignation: jobRole!,
                                          routeId: routeId!.first,
                                        ),
                                        context);
                                  }
                                },
                              );
                            }),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ));
        },
      ),
    );
  }
}

class ServiceAgreementContainer extends StatelessWidget {
  final CustomerDetailsModel customerData;
  final double totalAmount;
  String userPhone;
  String billId;
  ServiceAgreementContainer(
      {super.key,
      required this.customerData,
      required this.totalAmount,
      required this.userPhone,
      required this.billId});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    // Note: This is a StatelessWidget, so use customerData directly, not widget.customerData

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
                    ),
                    Text(
                      'TRN: 100264623800003',
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Consumer<ServiceAgreementProviderForSalesMan>(
                        builder: (context32, agreementPro, child) {
                      return Column(
                        children: [
                          Text(
                            // "${agreementPro.serviceAgreementCategory} Agreement",
                            "${agreementPro.serviceAgreementCategory} Agreement",
                            style: GoogleFonts.inter(
                              fontSize: 13,
                              color: Colors.black,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            "${getShortCategory(agreementPro.serviceAgreementCategory) + billId}",
                            style: GoogleFonts.inter(
                              fontSize: 11,
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      );
                    }),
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
                          fontSize: 10.2,
                          color: Colors.black,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        customerData.customerCode.isNotEmpty
                            ? customerData.customerCode
                            : customerData.customerId,
                        style: GoogleFonts.inter(
                          fontSize: 8.5,
                          color: Colors.black,
                          fontWeight: FontWeight.w400,
                        ),
                        maxLines: 1,
                      ),
                      Text(
                        customerData.customerPhone,
                        style: GoogleFonts.inter(
                          fontSize: 8.5,
                          color: Colors.black,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Text(
                        customerData.email,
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
                          width: width * .2,
                          child: Text(
                            customerData.buildingName,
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
                      "Building Number:${customerData.buildingNumber}",
                      style: GoogleFonts.inter(
                        fontSize: 8.5,
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      "Floor Number    : ${customerData.floor}",
                      style: GoogleFonts.inter(
                        fontSize: 8.5,
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      "Room Number   : ${customerData.roomNumber}",
                      style: GoogleFonts.inter(
                        fontSize: 8.5,
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    if (customerData.trnNumber.isNotEmpty)
                      Text(
                        "TRN : ${customerData.trnNumber}",
                        style: const TextStyle(
                          fontSize: 9,
                          color: Colors.black,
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
                  borderRadius: BorderRadius.circular(5),
                  border: Border.all(color: grey.shade300)),
              child: Consumer2<SalesManProvider,
                      ServiceAgreementProviderForSalesMan>(
                  builder: (context11, salesManPro, agreementPro, child) {
                List<SalesTableItem> tableItems = [];
                if (salesManPro.extraFiveGallonDepositQty != 0) {
                  tableItems.add(
                    SalesTableItem(
                      itemName: 'Five Gallon',
                      saleType: 'Deposit',
                      price: salesManPro.extraFiveGallonTotalPrice /
                          salesManPro.extraFiveGallonDepositQty,
                      quantity: salesManPro.extraFiveGallonDepositQty,
                      amount: salesManPro.extraFiveGallonTotalPrice,
                    ),
                  );
                }
                if ((salesManPro.extraFiveGallonFacilityQty != 0)) {
                  tableItems.add(
                    SalesTableItem(
                      itemName: 'Five Gallon',
                      saleType: 'Facility',
                      price: 0,
                      quantity: salesManPro.extraFiveGallonFacilityQty,
                      amount: 0,
                    ),
                  );
                }
                if ((customerData.extraRequestedMFOCCount ?? 0) > 0) {
                  tableItems.add(
                    SalesTableItem(
                      itemName: 'Five Gallon',
                      saleType: 'Facility',
                      price: 0,
                      quantity: (customerData.extraRequestedMFOCCount ?? 0),
                      amount: 0,
                    ),
                  );
                }
                if (salesManPro.extraFiveGallonFacilityQty == 0 &&
                    (customerData.extraRequestedCount ?? 0) > 0) {
                  tableItems.add(
                    SalesTableItem(
                      itemName: 'Five Gallon',
                      saleType: 'Facility',
                      price: 0,
                      quantity: customerData.extraRequestedCount!,
                      amount: 0,
                    ),
                  );
                }

                for (var item in salesManPro.getSelectedExtraAgreementItems(
                    isForInvoice: false).where((item) => !item.productName.toLowerCase().contains('coupon') || item.productName.toLowerCase().contains('cooler') || item.productName.toLowerCase().contains('dispenser'))) {
                  if (agreementPro.serviceAgreementCategory == "Extra") {
                    tableItems.add(
                      SalesTableItem(
                        itemName: item.productName,
                        saleType: item.plans,
                        price: item.plans == "Sale" ? item.price : 0,
                        quantity: item.salesCount,
                        amount: item.plans == "Sale"
                            ? item.price * item.salesCount
                            : 0,
                      ),
                    );
                  } else {
                    if (item.plans != "Sale") {
                      tableItems.add(
                        SalesTableItem(
                          itemName: item.productName,
                          saleType: item.plans,
                          price: item.plans == "Sale" ? item.price : 0,
                          quantity: item.salesCount,
                          amount: item.plans == "Sale"
                              ? item.price * item.salesCount
                              : 0,
                        ),
                      );
                    }
                  }
                }

                // Add coupon-associated physical hardware (coolers/dispensers) to agreement table
                for (var coupon in salesManPro.couponsDataList.where((c) => c.isSelected)) {
                  final nameLower = coupon.couponName.toLowerCase();
                  if (nameLower.contains('cooler') || nameLower.contains('dispenser')) {
                    String itemName = "Coupon cooler";
                    double itemPrice = coupon.couponPrice.toDouble();
                    int itemQty = coupon.selectedQuantity > 0 ? coupon.selectedQuantity : 1;

                    if (coupon.couponProducts.isNotEmpty) {
                      final firstProduct = coupon.couponProducts.values.first as Map<String, dynamic>;
                      itemName = firstProduct['NAME'] ?? itemName;
                      itemPrice = (firstProduct['PRICE'] as num?)?.toDouble() ?? itemPrice;
                      itemQty = (firstProduct['QUANTITY'] as num?)?.toInt() ?? itemQty;
                    }

                    tableItems.add(
                      SalesTableItem(
                        itemName: itemName,
                        saleType: "Sale",
                        price: itemPrice,
                        quantity: itemQty,
                        amount: itemPrice * itemQty,
                      ),
                    );
                  }
                }
                if (salesManPro.fiveGallonReturnDeposit != 0) {
                  tableItems.add(
                    SalesTableItem(
                      itemName: 'Five Gallon',
                      saleType: 'Deposit',
                      price: customerData.fiveGallonBottle.depositPrice,
                      quantity: salesManPro.fiveGallonReturnDeposit,
                      amount: salesManPro.fiveGallonReturnDeposit *
                          customerData.fiveGallonBottle.depositPrice,
                    ),
                  );
                }
                if (salesManPro.fiveGallonReturnFacility != 0 ||
                    salesManPro.fiveGallonReturnFoc != 0) {
                  tableItems.add(
                    SalesTableItem(
                      itemName: 'Five Gallon',
                      saleType: 'Facility',
                      price: 0,
                      quantity: salesManPro.fiveGallonReturnFacility +
                          salesManPro.fiveGallonReturnFoc,
                      amount: 0,
                    ),
                  );
                }

                for (var item
                    in salesManPro.getSelectedReturnAgreementItems().where((item) => !item.productName.toLowerCase().contains('coupon') || item.productName.toLowerCase().contains('cooler') || item.productName.toLowerCase().contains('dispenser'))) {
                  tableItems.add(
                    SalesTableItem(
                      itemName: item.productName,
                      saleType: 'Facility',
                      price: 0,
                      quantity: item.salesCount,
                      amount: 0,
                    ),
                  );
                }
                //lost agreement container
                if (salesManPro.fiveGallonLostDeposit != 0) {
                  tableItems.add(
                    SalesTableItem(
                      itemName: 'Five Gallon',
                      saleType: 'Deposit',
                      price: 0,
                      quantity: salesManPro.fiveGallonLostDeposit,
                      amount: 0.0,
                    ),
                  );
                }
                // if (salesManPro.fiveGallonLostFacility != 0) {
                if (salesManPro.fiveGallonLostFacility != 0 ||
                    salesManPro.lostFocQuantity != 0) {
                  final int lostTotal = salesManPro.fiveGallonLostFacility +
                      salesManPro.lostFocQuantity;
                  tableItems.add(
                    SalesTableItem(
                      itemName: 'Five Gallon(Lost)',
                      saleType: 'Facility',
                      price: customerData.fiveGallonBottle.depositPrice,
                      // quantity: salesManPro.fiveGallonLostFacility,
                      // amount: salesManPro.fiveGallonLostFacility*customerData.fiveGallonBottle.depositPrice,
                      quantity: lostTotal,
                      amount: lostTotal *
                          customerData.fiveGallonBottle.depositPrice,
                    ),
                  );
                }
                for (var item in salesManPro.getSelectedLostAgreementItems().where((item) => !item.productName.toLowerCase().contains('coupon') || item.productName.toLowerCase().contains('cooler') || item.productName.toLowerCase().contains('dispenser'))) {
                  tableItems.add(
                    SalesTableItem(
                      itemName: item.productName,
                      saleType: 'Facility',
                      price: item.price,
                      quantity: item.salesCount,
                      amount: item.price * item.salesCount,
                    ),
                  );
                }


                if (salesManPro.isCancelAgreement == "YES") {
                  if (customerData.fiveGallonBottle.deposit != 0) {
                    tableItems.add(
                      SalesTableItem(
                        itemName: 'Five Gallon',
                        saleType: 'Deposit',
                        price: customerData.fiveGallonBottle.depositPrice,
                        quantity: customerData.fiveGallonBottle.deposit,
                        amount: customerData.fiveGallonBottle.deposit *
                            customerData.fiveGallonBottle.depositPrice,
                      ),
                    );
                  }
                  if (customerData.fiveGallonBottle.facility != 0) {
                    tableItems.add(
                      SalesTableItem(
                        itemName: 'Five Gallon',
                        saleType: 'Facility',
                        price: 0,
                        quantity: customerData.fiveGallonBottle.facility,
                        amount: 0,
                      ),
                    );
                  }
                  for (var item in salesManPro.cancelledAccessoriesList) {
                    tableItems.add(
                      SalesTableItem(
                        itemName: item.productName,
                        saleType: 'Facility',
                        price: item.price,
                        quantity: item.quantity,
                        amount: item.quantity * item.price,
                      ),
                    );
                  }
                }
                tableItems =
                    tableItems.where((item) => item.quantity > 0).toList();
                if (tableItems.isEmpty) {
                  return const SizedBox.shrink();
                }
                return Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: DataTable(
                        columnSpacing: 18,
                        horizontalMargin: 3,
                        dataRowMinHeight: 7,
                        dataRowMaxHeight: 18,
                        headingRowColor: MaterialStateColor.resolveWith(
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
                        rows: tableItems
                            .map((item) => DataRow(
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
                                ))
                            .toList(),
                      ),
                    ),
                    sizedBoxHT5,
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
                                  text: ": ",
                                  style: GoogleFonts.inter(
                                    fontSize: 9,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                TextSpan(
                                  text:
                                      "${tableItems.fold(0.0, (price, item) => price + item.amount).toStringAsFixed(2)} AED",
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
                );
              }),
            ),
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
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "Service Day : ${customerData.serviceDay} ",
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

String getShortCategory(String category) {
  if (category == "Extra") return "Ex";
  if (category == "Return") return "Rt";
  if (category == "Lost") return "Lt";
  return category; // fallback
}
