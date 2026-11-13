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
import 'package:riviere/Modules/Sales%20Executive/views/navBar/bottomNavigation_Widget.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Salesman/views/navBarScreen/navBarScreen.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riviere/Services/firestore_logger.dart';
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
  String? newfrom;
  InvoiceScreenForSalesMan({
    super.key,
    required this.customerData,
    required this.billId,
    required this.userPhone,
    required this.totalAmount,
    required this.fromWhere,
    required this.userDesignation,
    this.newfrom,
  });

  @override
  State<InvoiceScreenForSalesMan> createState() =>
      _InvoiceScreenForSalesManState();
}

class _InvoiceScreenForSalesManState extends State<InvoiceScreenForSalesMan> {
  String _detectCategoryFromMemory(SalesManProvider salesmanPro) {
    if (widget.fromWhere == "RETURN_PRODUCT" ||
        salesmanPro.fiveGallonReturnDeposit != 0 ||
        salesmanPro.fiveGallonReturnFacility != 0 ||
        salesmanPro.fiveGallonReturnFoc != 0 ||
        salesmanPro.getSelectedReturnAgreementItems().isNotEmpty) {
      return "Return";
    }
    if (salesmanPro.fiveGallonLostDeposit != 0 ||
        salesmanPro.fiveGallonLostFacility != 0 ||
        salesmanPro.lostFocQuantity != 0 ||
        salesmanPro.getSelectedLostAgreementItems().isNotEmpty) {
      return "Lost";
    }
    if (salesmanPro.isCancelAgreement == "YES") {
      return "Cancel";
    }
    return "Extra";
  }

  Future<void> _resolveAgreementCategory() async {
    SalesManProvider salesmanPro =
        Provider.of<SalesManProvider>(context, listen: false);
    ServiceAgreementProviderForSE provider =
        Provider.of<ServiceAgreementProviderForSE>(context, listen: false);
    ServiceAgreementProviderForSalesMan agreementPro =
        Provider.of<ServiceAgreementProviderForSalesMan>(context, listen: false);

    // 1. In-memory detection (instant fallback)
    String resolvedCategory = _detectCategoryFromMemory(salesmanPro);
    agreementPro.onCategorySelected(resolvedCategory);
    provider.onCategorySelected(resolvedCategory);

    // 2. Try fetching from Firestore DB (BILLS collection)
    try {
      if (widget.billId.isNotEmpty) {
        final String billDocId = widget.billId.contains('_')
            ? widget.billId
            : "${widget.customerData.route}_${widget.billId}";

        final session = FirestoreLogger.I.startSession(
          functionName: 'fetchInvoiceAgreementType',
        );
        final doc = await FirebaseFirestore.instance
            .collection("BILLS")
            .doc(billDocId)
            .get();
        session.trackRead('BILLS', 'doc', 1);
        session.end();

        if (doc.exists) {
          final data = doc.data();
          final String rawType =
              (data?["AGREEMENT_TYPE"] ?? "").toString().trim().toUpperCase();
          if (rawType.isNotEmpty) {
            String dbCategory;
            if (rawType == "RETURN") {
              dbCategory = "Return";
            } else if (rawType == "EXTRA") {
              dbCategory = "Extra";
            } else if (rawType == "LOST") {
              dbCategory = "Lost";
            } else if (rawType == "CANCEL") {
              dbCategory = "Cancel";
            } else {
              dbCategory = rawType[0].toUpperCase() +
                  rawType.substring(1).toLowerCase();
            }
            if (mounted) {
              agreementPro.onCategorySelected(dbCategory);
              provider.onCategorySelected(dbCategory);
            }
          }
        }
      }
    } catch (e) {
      debugPrint("Error fetching agreement from DB, kept in-memory: $e");
    }
  }

  @override
  void initState() {
    super.initState();
    // Set selectedIndexforinvoice based on whether there's a NEW agreement
    // If isAgreementGenerated == false → set to 1 (Tax Invoice only)
    // If isAgreementGenerated == true → set to 0 (Service Agreements)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _resolveAgreementCategory();
      SalesManProvider salesmanPro =
          Provider.of<SalesManProvider>(context, listen: false);
      ServiceAgreementProviderForSE provider =
          Provider.of<ServiceAgreementProviderForSE>(context, listen: false);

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
          for (var item in salesmanPro.getSelectedExtraAgreementItems(
              isForInvoice: false)) {
            if (item.productStatus != "COUPON_PRODUCT" ||
                item.productName.toLowerCase().contains('cooler') ||
                item.productName.toLowerCase().contains('dispenser')) {
              hasNonCouponAgreementItems = true;
              break;
            }
          }
        }

        // Standardized check for coupon-associated physical hardware (coolers/dispensers/etc)
        if (!hasNonCouponAgreementItems) {
          bool hasCouponProducts = salesmanPro.couponsDataList
              .any((c) => c.isSelected && c.couponProducts.isNotEmpty);
          if (hasCouponProducts) {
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
            if (item.productStatus != "COUPON_PRODUCT" ||
                item.productName.toLowerCase().contains('cooler') ||
                item.productName.toLowerCase().contains('dispenser')) {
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
            if (item.productStatus != "COUPON_PRODUCT" ||
                item.productName.toLowerCase().contains('cooler') ||
                item.productName.toLowerCase().contains('dispenser')) {
              hasNonCouponAgreementItems = true;
              break;
            }
          }
        }

        if (!hasNonCouponAgreementItems &&
            salesmanPro.isCancelAgreement == "YES") {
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
    return PopScope(
      canPop: widget.newfrom == 'CONSUMPTION_PORTAL',
      child: Consumer2<ServiceAgreementProviderForSE, SalesManProvider>(
        builder: (context, provider, salesmanPro, child) {
          // 🔍 DEBUG PRINTS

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
                showBackButton: false,
                title: appBarTitle,
                fontSize: 16,
                fontWeight: wt500,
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
                                          ? Consumer<SalesManProvider>(
                                              builder: (context53, salesManPro,
                                                  child) {
                                                List<SalesTableItem>
                                                    tableItems = [];

                                                int waterQuantityForInvoice =
                                                    salesManPro.dsrSaleCount;
                                                if (salesManPro
                                                    .selectedPaymentTypes
                                                    .contains("Coupon")) {
                                                  int totalCouponUnits =
                                                      salesManPro
                                                          .selectedCoupons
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
                                                    waterQuantityForInvoice = 0;
                                                  }
                                                }

                                                if (waterQuantityForInvoice >
                                                    0) {
                                                  tableItems.add(
                                                    SalesTableItem(
                                                      itemName: 'Water',
                                                      saleType: 'Sale',
                                                      price: widget.customerData
                                                          .customerPrice,
                                                      quantity:
                                                          waterQuantityForInvoice,
                                                      amount: widget
                                                              .customerData
                                                              .customerPrice *
                                                          waterQuantityForInvoice,
                                                      uom: "1 PCS",
                                                    ),
                                                  );
                                                }

                                                if (salesManPro
                                                        .soldMFocBottles >
                                                    0) {
                                                  tableItems.add(
                                                    SalesTableItem(
                                                      itemName: 'MFOC Water',
                                                      saleType: 'Facility',
                                                      price: 0.0,
                                                      quantity: salesManPro
                                                          .soldMFocBottles,
                                                      amount: 0.0,
                                                      uom: "1 PCS",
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
                                                      uom: "1 PCS",
                                                    ),
                                                  );
                                                }

                                                for (var item in salesManPro
                                                    .getSelectedProductsItems()) {
                                                  tableItems.add(
                                                    SalesTableItem(
                                                      itemName:
                                                          item.productName,
                                                      saleType: "Sale",
                                                      price: item.price,
                                                      quantity: item.salesCount,
                                                      amount: item.price *
                                                          item.salesCount,
                                                      uom: (item.piecesCount !=
                                                                  null &&
                                                              item.piecesCount! >
                                                                  0)
                                                          ? "${item.piecesCount} PCS"
                                                          : "1 PCS",
                                                      taxType: item.taxType,
                                                    ),
                                                  );
                                                }
                                                for (var item in salesManPro
                                                    .petBottlesWithTissueList
                                                    .where((e) =>
                                                        e.focCount > 0)) {
                                                  tableItems.add(
                                                    SalesTableItem(
                                                      itemName:
                                                          '${item.productName} (FOC)',
                                                      saleType: "FOC",
                                                      price: 0.0,
                                                      quantity: item.focCount,
                                                      amount: 0.0,
                                                      uom: (item.piecesCount !=
                                                                  null &&
                                                              item.piecesCount! >
                                                                  0)
                                                          ? "${item.piecesCount} PCS"
                                                          : "1 PCS",
                                                    ),
                                                  );
                                                }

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
                                                      uom: "1 PCS",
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
                                                    final int lostTotal = salesManPro
                                                            .fiveGallonLostFacility +
                                                        salesManPro
                                                            .lostFocQuantity;
                                                    tableItems.add(
                                                      SalesTableItem(
                                                        itemName:
                                                            'Five Gallon (Lost)',
                                                        saleType: 'Facility',
                                                        price: widget
                                                            .customerData
                                                            .fiveGallonBottle
                                                            .depositPrice,
                                                        quantity: lostTotal,
                                                        amount: lostTotal *
                                                            widget
                                                                .customerData
                                                                .fiveGallonBottle
                                                                .depositPrice,
                                                        uom: "1 PCS",
                                                      ),
                                                    );
                                                  }
                                                  if (salesManPro
                                                          .fiveGallonLostDeposit !=
                                                      0) {
                                                    tableItems.add(
                                                      SalesTableItem(
                                                        itemName:
                                                            'Five Gallon (Lost)',
                                                        saleType: 'Deposit',
                                                        price: 0,
                                                        quantity: salesManPro
                                                            .fiveGallonLostDeposit,
                                                        amount: 0,
                                                        uom: "1 PCS",
                                                      ),
                                                    );
                                                  }
                                                }

                                                for (var item in salesManPro
                                                    .getSelectedLostAgreementItems()) {
                                                  tableItems.add(
                                                    SalesTableItem(
                                                      itemName:
                                                          item.productName,
                                                      saleType: 'Facility',
                                                      price: item.price,
                                                      quantity: item.salesCount,
                                                      amount: item.price *
                                                          item.salesCount,
                                                      uom: (item.piecesCount !=
                                                                  null &&
                                                              item.piecesCount! >
                                                                  0)
                                                          ? "${item.piecesCount} PCS"
                                                          : "1 PCS",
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
                                                        quantity:
                                                            item.salesCount,
                                                        amount: item.plans ==
                                                                "Sale"
                                                            ? item.price *
                                                                item.salesCount
                                                            : 0,
                                                        uom: (item.piecesCount !=
                                                                    null &&
                                                                item.piecesCount! >
                                                                    0)
                                                            ? "${item.piecesCount} PCS"
                                                            : "1 PCS",
                                                        taxType: item.taxType,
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
                                                            price +
                                                            item.amount);

                                                return InvoiceDocumentLayout(
                                                  customerData:
                                                      widget.customerData,
                                                  billId: widget.billId,
                                                  title: "Tax Invoice",
                                                  tableItems: tableItems,
                                                  totalAmount:
                                                      invoiceTotalAmount,
                                                );
                                              },
                                            )
                                          : Consumer<SalesManProvider>(
                                              builder: (context53, salesManPro,
                                                  child) {
                                                List<SalesTableItem>
                                                    tableItems = [];

                                                int waterQuantityForInvoice =
                                                    salesManPro.dsrSaleCount;
                                                if (salesManPro
                                                    .selectedPaymentTypes
                                                    .contains("Coupon")) {
                                                  int totalCouponUnits =
                                                      salesManPro
                                                          .selectedCoupons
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
                                                    waterQuantityForInvoice = 0;
                                                  }
                                                }

                                                if (waterQuantityForInvoice >
                                                    0) {
                                                  tableItems.add(
                                                    SalesTableItem(
                                                      itemName: 'Water',
                                                      saleType: 'Sale',
                                                      price: widget.customerData
                                                          .customerPrice,
                                                      quantity:
                                                          waterQuantityForInvoice,
                                                      amount: widget
                                                              .customerData
                                                              .customerPrice *
                                                          waterQuantityForInvoice,
                                                      uom: "1 PCS",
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
                                                      uom: "1 PCS",
                                                    ),
                                                  );
                                                }
                                                if (salesManPro
                                                        .soldMFocBottles >
                                                    0) {
                                                  tableItems.add(
                                                    SalesTableItem(
                                                      itemName: 'MFOC Water',
                                                      saleType: 'Facility',
                                                      price: 0.0,
                                                      quantity: salesManPro
                                                          .soldMFocBottles,
                                                      amount: 0.0,
                                                      uom: "1 PCS",
                                                    ),
                                                  );
                                                }
                                                for (var item in salesManPro
                                                    .getSelectedProductsItems()) {
                                                  tableItems.add(
                                                    SalesTableItem(
                                                      itemName:
                                                          item.productName,
                                                      saleType: "Sale",
                                                      price: item.price,
                                                      quantity: item.salesCount,
                                                      amount: item.price *
                                                          item.salesCount,
                                                      uom: (item.piecesCount !=
                                                                  null &&
                                                              item.piecesCount! >
                                                                  0)
                                                          ? "${item.piecesCount} PCS"
                                                          : "1 PCS",
                                                      taxType: item.taxType,
                                                    ),
                                                  );
                                                }
                                                for (var item in salesManPro
                                                    .petBottlesWithTissueList
                                                    .where((e) =>
                                                        e.focCount > 0)) {
                                                  tableItems.add(
                                                    SalesTableItem(
                                                      itemName:
                                                          '${item.productName}',
                                                      saleType: "FOC",
                                                      price: 0.0,
                                                      quantity: item.focCount,
                                                      amount: 0.0,
                                                      uom: (item.piecesCount !=
                                                                  null &&
                                                              item.piecesCount! >
                                                                  0)
                                                          ? "${item.piecesCount} PCS"
                                                          : "1 PCS",
                                                    ),
                                                  );
                                                }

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
                                                      uom: "1 PCS",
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
                                                        quantity:
                                                            item.salesCount,
                                                        amount: item.plans ==
                                                                "Sale"
                                                            ? item.price *
                                                                item.salesCount
                                                            : 0,
                                                        uom: (item.piecesCount !=
                                                                    null &&
                                                                item.piecesCount! >
                                                                    0)
                                                            ? "${item.piecesCount} PCS"
                                                            : "1 PCS",
                                                        taxType: item.taxType,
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
                                                            price +
                                                            item.amount);

                                                return InvoiceDocumentLayout(
                                                  customerData:
                                                      widget.customerData,
                                                  billId: widget.billId,
                                                  title: "Delivery Note",
                                                  tableItems: tableItems,
                                                  totalAmount:
                                                      invoiceTotalAmount,
                                                );
                                              },
                                            )
                                      : ServiceAgreementContainer(
                                          customerData: widget.customerData,
                                          totalAmount: widget.totalAmount,
                                          userPhone: widget.userPhone,
                                          billId: widget.billId,
                                          userDesignation:
                                              widget.userDesignation,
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
                                ? Consumer<SalesManProvider>(
                                    builder: (context53, salesManPro, child) {
                                      List<SalesTableItem> tableItems = [];

                                      int waterQuantityForInvoice =
                                          salesManPro.dsrSaleCount;
                                      if (salesManPro.selectedPaymentTypes
                                          .contains("Coupon")) {
                                        int totalCouponUnits =
                                            salesManPro.selectedCoupons.fold(
                                          0,
                                          (sum, c) => sum + c.redeemedCount,
                                        );
                                        waterQuantityForInvoice =
                                            salesManPro.dsrSaleCount -
                                                totalCouponUnits;
                                        if (waterQuantityForInvoice < 0) {
                                          waterQuantityForInvoice = 0;
                                        }
                                      }

                                      if (waterQuantityForInvoice > 0) {
                                        tableItems.add(
                                          SalesTableItem(
                                            itemName: 'Water',
                                            saleType: 'Sale',
                                            price: widget
                                                .customerData.customerPrice,
                                            quantity: waterQuantityForInvoice,
                                            amount: widget.customerData
                                                    .customerPrice *
                                                waterQuantityForInvoice,
                                            uom: "1 PCS",
                                          ),
                                        );
                                      }

                                      if (salesManPro.soldMFocBottles > 0) {
                                        tableItems.add(
                                          SalesTableItem(
                                            itemName: 'MFOC Water',
                                            saleType: 'Facility',
                                            price: 0.0,
                                            quantity:
                                                salesManPro.soldMFocBottles,
                                            amount: 0.0,
                                            uom: "1 PCS",
                                          ),
                                        );
                                      }
                                      if (salesManPro.soldFocBottles > 0) {
                                        tableItems.add(
                                          SalesTableItem(
                                            itemName: 'FOC Water',
                                            saleType: 'Facility',
                                            price: 0.0,
                                            quantity:
                                                salesManPro.soldFocBottles,
                                            amount: 0.0,
                                            uom: "1 PCS",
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
                                            amount:
                                                item.price * item.salesCount,
                                            uom: (item.piecesCount != null &&
                                                    item.piecesCount! > 0)
                                                ? "${item.piecesCount} PCS"
                                                : "1 PCS",
                                            taxType: item.taxType,
                                          ),
                                        );
                                      }
                                      for (var item in salesManPro
                                          .petBottlesWithTissueList
                                          .where((e) => e.focCount > 0)) {
                                        tableItems.add(
                                          SalesTableItem(
                                            itemName:
                                                '${item.productName} (FOC)',
                                            saleType: "FOC",
                                            price: 0.0,
                                            quantity: item.focCount,
                                            amount: 0.0,
                                            uom: (item.piecesCount != null &&
                                                    item.piecesCount! > 0)
                                                ? "${item.piecesCount} PCS"
                                                : "1 PCS",
                                            taxType: item.taxType,
                                          ),
                                        );
                                      }

                                      for (var item in salesManPro
                                          .couponsDataList
                                          .where((item) => item.isSelected)) {
                                        tableItems.add(
                                          SalesTableItem(
                                            itemName: item.couponName,
                                            saleType: "Sale",
                                            price: item.couponPrice.toDouble(),
                                            quantity: item.selectedQuantity,
                                            amount:
                                                item.couponPrice.toDouble() *
                                                    item.selectedQuantity,
                                            uom: "1 PCS",
                                          ),
                                        );
                                      }

                                      if (salesManPro.fiveGallonLostFacility !=
                                              0 ||
                                          salesManPro.fiveGallonLostDeposit !=
                                              0 ||
                                          salesManPro.lostFocQuantity != 0) {
                                        if (salesManPro
                                                    .fiveGallonLostFacility !=
                                                0 ||
                                            salesManPro.lostFocQuantity != 0) {
                                          final int lostTotal = salesManPro
                                                  .fiveGallonLostFacility +
                                              salesManPro.lostFocQuantity;
                                          tableItems.add(
                                            SalesTableItem(
                                              itemName: 'Five Gallon (Lost)',
                                              saleType: 'Facility',
                                              price: widget
                                                  .customerData
                                                  .fiveGallonBottle
                                                  .depositPrice,
                                              quantity: lostTotal,
                                              amount: lostTotal *
                                                  widget
                                                      .customerData
                                                      .fiveGallonBottle
                                                      .depositPrice,
                                              uom: "1 PCS",
                                            ),
                                          );
                                        }
                                        if (salesManPro.fiveGallonLostDeposit !=
                                            0) {
                                          tableItems.add(
                                            SalesTableItem(
                                              itemName: 'Five Gallon (Lost)',
                                              saleType: 'Deposit',
                                              price: 0,
                                              quantity: salesManPro
                                                  .fiveGallonLostDeposit,
                                              amount: 0,
                                              uom: "1 PCS",
                                            ),
                                          );
                                        }
                                      }

                                      for (var item in salesManPro
                                          .getSelectedLostAgreementItems()) {
                                        tableItems.add(
                                          SalesTableItem(
                                            itemName: item.productName,
                                            saleType: 'Facility',
                                            price: item.price,
                                            quantity: item.salesCount,
                                            amount:
                                                item.price * item.salesCount,
                                            uom: (item.piecesCount != null &&
                                                    item.piecesCount! > 0)
                                                ? "${item.piecesCount} PCS"
                                                : "1 PCS",
                                          ),
                                        );
                                      }

                                      for (var item in salesManPro
                                          .getSelectedExtraAgreementItemsForInvoice()) {
                                        if (item.plans == "Sale") {
                                          tableItems.add(
                                            SalesTableItem(
                                              itemName: item.productName,
                                              saleType: item.plans,
                                              price: item.plans == "Sale"
                                                  ? item.price
                                                  : 0,
                                              quantity: item.salesCount,
                                              amount: item.plans == "Sale"
                                                  ? item.price * item.salesCount
                                                  : 0,
                                              uom: (item.piecesCount != null &&
                                                      item.piecesCount! > 0)
                                                  ? "${item.piecesCount} PCS"
                                                  : "1 PCS",
                                              taxType: item.taxType,
                                            ),
                                          );
                                        }
                                      }
                                      tableItems = tableItems
                                          .where((item) => item.quantity > 0)
                                          .toList();
                                      double invoiceTotalAmount =
                                          tableItems.fold(
                                              0.0,
                                              (price, item) =>
                                                  price + item.amount);

                                      return InvoiceDocumentLayout(
                                        customerData: widget.customerData,
                                        billId: widget.billId,
                                        title: "Tax Invoice",
                                        tableItems: tableItems,
                                        totalAmount: invoiceTotalAmount,
                                      );
                                    },
                                  )
                                : Consumer<SalesManProvider>(
                                    builder: (context53, salesManPro, child) {
                                      List<SalesTableItem> tableItems = [];

                                      int waterQuantityForInvoice =
                                          salesManPro.dsrSaleCount;
                                      if (salesManPro.selectedPaymentTypes
                                          .contains("Coupon")) {
                                        int totalCouponUnits =
                                            salesManPro.selectedCoupons.fold(
                                          0,
                                          (sum, c) => sum + c.redeemedCount,
                                        );
                                        waterQuantityForInvoice =
                                            salesManPro.dsrSaleCount -
                                                totalCouponUnits;
                                        if (waterQuantityForInvoice < 0) {
                                          waterQuantityForInvoice = 0;
                                        }
                                      }

                                      if (waterQuantityForInvoice > 0) {
                                        tableItems.add(
                                          SalesTableItem(
                                            itemName: 'Water',
                                            saleType: 'Sale',
                                            price: widget
                                                .customerData.customerPrice,
                                            quantity: waterQuantityForInvoice,
                                            amount: widget.customerData
                                                    .customerPrice *
                                                waterQuantityForInvoice,
                                            uom: "1 PCS",
                                          ),
                                        );
                                      }
                                      if (salesManPro.soldFocBottles > 0) {
                                        tableItems.add(
                                          SalesTableItem(
                                            itemName: 'FOC Water',
                                            saleType: 'Facility',
                                            price: 0.0,
                                            quantity:
                                                salesManPro.soldFocBottles,
                                            amount: 0.0,
                                            uom: "1 PCS",
                                          ),
                                        );
                                      }
                                      if (salesManPro.soldMFocBottles > 0) {
                                        tableItems.add(
                                          SalesTableItem(
                                            itemName: 'MFOC Water',
                                            saleType: 'Facility',
                                            price: 0.0,
                                            quantity:
                                                salesManPro.soldMFocBottles,
                                            amount: 0.0,
                                            uom: "1 PCS",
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
                                            amount:
                                                item.price * item.salesCount,
                                            uom: (item.piecesCount != null &&
                                                    item.piecesCount! > 0)
                                                ? "${item.piecesCount} PCS"
                                                : "1 PCS",
                                            taxType: item.taxType,
                                          ),
                                        );
                                      }
                                      for (var item in salesManPro
                                          .petBottlesWithTissueList
                                          .where((e) => e.focCount > 0)) {
                                        tableItems.add(
                                          SalesTableItem(
                                            itemName: '${item.productName}',
                                            saleType: "FOC",
                                            price: 0.0,
                                            quantity: item.focCount,
                                            amount: 0.0,
                                            uom: (item.piecesCount != null &&
                                                    item.piecesCount! > 0)
                                                ? "${item.piecesCount} PCS"
                                                : "1 PCS",
                                            taxType: item.taxType,
                                          ),
                                        );
                                      }

                                      for (var item in salesManPro
                                          .couponsDataList
                                          .where((item) => item.isSelected)) {
                                        tableItems.add(
                                          SalesTableItem(
                                            itemName: item.couponName,
                                            saleType: "Sale",
                                            price: item.couponPrice.toDouble(),
                                            quantity: item.selectedQuantity,
                                            amount:
                                                item.couponPrice.toDouble() *
                                                    item.selectedQuantity,
                                            uom: "1 PCS",
                                          ),
                                        );
                                      }
                                      for (var item in salesManPro
                                          .getSelectedExtraAgreementItemsForInvoice()) {
                                        if (item.plans == "Sale") {
                                          tableItems.add(
                                            SalesTableItem(
                                              itemName: item.productName,
                                              saleType: item.plans,
                                              price: item.plans == "Sale"
                                                  ? item.price
                                                  : 0,
                                              quantity: item.salesCount,
                                              amount: item.plans == "Sale"
                                                  ? item.price * item.salesCount
                                                  : 0,
                                              uom: (item.piecesCount != null &&
                                                      item.piecesCount! > 0)
                                                  ? "${item.piecesCount} PCS"
                                                  : "1 PCS",
                                              taxType: item.taxType,
                                            ),
                                          );
                                        }
                                      }
                                      tableItems = tableItems
                                          .where((item) => item.quantity > 0)
                                          .toList();
                                      double invoiceTotalAmount =
                                          tableItems.fold(
                                              0.0,
                                              (price, item) =>
                                                  price + item.amount);

                                      return InvoiceDocumentLayout(
                                        customerData: widget.customerData,
                                        billId: widget.billId,
                                        title: "Delivery Note",
                                        tableItems: tableItems,
                                        totalAmount: invoiceTotalAmount,
                                      );
                                    },
                                  ),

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
                                  if (widget.newfrom == 'CONSUMPTION_PORTAL') {
                                    Navigator.pop(context);
                                    return;
                                  }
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
  final String userDesignation;
  ServiceAgreementContainer(
      {super.key,
      required this.customerData,
      required this.totalAmount,
      required this.userPhone,
      required this.billId,
      required this.userDesignation});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    final provider = Provider.of<ServiceAgreementProviderForSE>(context);
    // Note: This is a StatelessWidget, so use customerData directly, not widget.customerData

    return Container(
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
                    scale: 14,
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
                    final salesManPro =
                        Provider.of<SalesManProvider>(context, listen: false);
                    final bool hasReturnItems =
                        salesManPro.fiveGallonReturnDeposit != 0 ||
                            salesManPro.fiveGallonReturnFacility != 0 ||
                            salesManPro.fiveGallonReturnFoc != 0 ||
                            salesManPro
                                .getSelectedReturnAgreementItems()
                                .isNotEmpty;

                    final String category = (agreementPro.serviceAgreementCategory.isNotEmpty &&
                            agreementPro.serviceAgreementCategory != "Extra")
                        ? agreementPro.serviceAgreementCategory
                        : (hasReturnItems
                            ? "Return"
                            : ((userDesignation.toLowerCase() == "salesman")
                                ? agreementPro.serviceAgreementCategory
                                : provider.selectedCategoryy));


                    print(userDesignation);
                    print("userDesignation");
                    return Column(
                      children: [
                        Text(
                          "$category Agreement",
                          style: GoogleFonts.inter(
                            fontSize: 13,
                            color: Colors.black,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          "${getShortCategory(category) + billId}",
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
              final bool hasReturnItems =
                  salesManPro.fiveGallonReturnDeposit != 0 ||
                      salesManPro.fiveGallonReturnFacility != 0 ||
                      salesManPro.fiveGallonReturnFoc != 0 ||
                      salesManPro
                          .getSelectedReturnAgreementItems()
                          .isNotEmpty;

              final String category = (agreementPro.serviceAgreementCategory.isNotEmpty &&
                      agreementPro.serviceAgreementCategory != "Extra")
                  ? agreementPro.serviceAgreementCategory
                  : (hasReturnItems
                      ? "Return"
                      : ((userDesignation.toLowerCase() == "salesman")
                          ? agreementPro.serviceAgreementCategory
                          : provider.selectedCategoryy));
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

              for (var item in salesManPro
                  .getSelectedExtraAgreementItems(isForInvoice: false)
                  .where((item) =>
                      item.productStatus != "COUPON_PRODUCT" ||
                      item.productName.toLowerCase().contains('cooler') ||
                      item.productName.toLowerCase().contains('dispenser'))) {
                if (category == "Extra") {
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

              // Add coupon-associated physical hardware to agreement table
              for (var coupon in salesManPro.couponsDataList
                  .where((c) => c.isSelected && c.couponProducts.isNotEmpty)) {
                coupon.couponProducts.forEach((productId, productData) {
                  final pd = productData as Map<String, dynamic>;
                  String itemName = pd['NAME'] ?? "Coupon Product";
                  double itemPrice = coupon.couponPrice.toDouble();
                  int itemQty = (pd['QUANTITY'] as num?)?.toInt() ?? 1;
                  int finalQty = (coupon.selectedQuantity > 0)
                      ? coupon.selectedQuantity * itemQty
                      : itemQty;

                  tableItems.add(
                    SalesTableItem(
                      itemName: itemName,
                      saleType: "Sale",
                      price: itemPrice,
                      quantity: finalQty,
                      amount: itemPrice * finalQty,
                    ),
                  );
                });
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

              for (var item in salesManPro
                  .getSelectedReturnAgreementItems()
                  .where((item) =>
                      item.productStatus != "COUPON_PRODUCT" ||
                      item.productName.toLowerCase().contains('cooler') ||
                      item.productName.toLowerCase().contains('dispenser'))) {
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
                    amount:
                        lostTotal * customerData.fiveGallonBottle.depositPrice,
                  ),
                );
              }
              for (var item in salesManPro
                  .getSelectedLostAgreementItems()
                  .where((item) =>
                      item.productStatus != "COUPON_PRODUCT" ||
                      item.productName.toLowerCase().contains('cooler') ||
                      item.productName.toLowerCase().contains('dispenser'))) {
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
          const SizedBox(height: 25),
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
  final String uom;
  final String taxType;

  SalesTableItem({
    required this.itemName,
    required this.saleType,
    required this.price,
    required this.quantity,
    required this.amount,
    this.uom = '',
    this.taxType = '',
  });
}

class InvoiceDocumentLayout extends StatelessWidget {
  final CustomerDetailsModel customerData;
  final String billId;
  final String title; // "Tax Invoice" or "Delivery Note"
  final List<SalesTableItem> tableItems;
  final double totalAmount;

  const InvoiceDocumentLayout({
    super.key,
    required this.customerData,
    required this.billId,
    required this.title,
    required this.tableItems,
    required this.totalAmount,
  });

  Widget _buildTotalRow(String label, String value, bool isBold) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        border: isBold
            ? const Border(top: BorderSide(color: Colors.black, width: 0.8))
            : null,
        color: isBold ? grey9B9B.withOpacity(0.1) : null,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 6.5,
              fontWeight: isBold ? FontWeight.w700 : FontWeight.w500,
              color: Colors.black,
            ),
          ),
          Text(
            value,
            style: GoogleFonts.inter(
              fontSize: 6.5,
              fontWeight: isBold ? FontWeight.w800 : FontWeight.w500,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final docWidth = MediaQuery.of(context).size.width - 60;
    final bool isDeliveryNote = title == "Delivery Note";
    final String poNumber =
        (customerData.poNumber != null && customerData.poNumber!.isNotEmpty)
            ? customerData.poNumber!
            : 'N/A';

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

    double subtotal = 0;
    double vatTotal = 0;
    for (var item in tableItems) {
      double quantity = item.quantity.toDouble();
      double rate = item.price;
      // double unitPrice =
      //     customerData.customerTaxCategory == "INCLUDING" ? rate / 1.05 : rate;
      double unitPrice =
      (customerData.customerTaxCategory == "INCLUDING" &&
          item.taxType != "EXCLUDING")
          ? rate / 1.05
          : rate;
      double grossAmount = quantity * unitPrice;
      double vatAmount = grossAmount * 0.05;
      subtotal += grossAmount;
      vatTotal += vatAmount;
    }
    double netTotal = subtotal + vatTotal;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color(0x1A000000),
            offset: Offset(0, 0),
            blurRadius: 6,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Image.asset(
                "assets/images/agitha.png",
                width: 90,
                height: 50,
                fit: BoxFit.contain,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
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
                            text:
                                "Plot No 504, ICAD 1, Mussaffah, 9745, Abu Dhabi\n"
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
              ),
              const SizedBox(width: 8),
              Text(
                title,
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: Colors.black,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Divider(color: grey9B9B.withOpacity(0.5), height: 1),
          const SizedBox(height: 6),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        border: Border.all(color: grey9B9B.withOpacity(0.3)),
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(4),
                          topRight: Radius.circular(4),
                        ),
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
                        borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(4),
                          bottomRight: Radius.circular(4),
                        ),
                        color: Colors.white,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            customerData.customerName,
                            style: GoogleFonts.inter(
                              fontSize: 7.5,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(height: 1),
                          Text(
                            "${customerData.buildingName}, ${customerData.buildingNumber},\n"
                            "${customerData.region}, ${customerData.route}",
                            style: GoogleFonts.inter(
                              fontSize: 7,
                              fontWeight: FontWeight.w400,
                              color: Colors.black,
                              height: 1.2,
                            ),
                          ),
                          const SizedBox(height: 1),
                          Text(
                            "TEL: ${customerData.customerPhone}",
                            style: GoogleFonts.inter(
                              fontSize: 7,
                              fontWeight: FontWeight.w400,
                              color: Colors.black,
                            ),
                          ),
                          if (customerData.trnNumber.isNotEmpty) ...[
                            const SizedBox(height: 2),
                            Text(
                              "TRN: ${customerData.trnNumber}",
                              style: GoogleFonts.inter(
                                fontSize: 7.5,
                                fontWeight: FontWeight.w700,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                flex: 2,
                child: Table(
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
                            padding: const EdgeInsets.symmetric(
                                vertical: 5, horizontal: 4),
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
                            padding: const EdgeInsets.symmetric(
                                vertical: 5, horizontal: 4),
                            child: Text(
                              isDeliveryNote ? "Delivery Note " : "Invoice ",
                              textAlign: TextAlign.center,
                              style: GoogleFonts.inter(
                                fontSize: 6.5,
                                fontWeight: FontWeight.w600,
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
                            padding: const EdgeInsets.symmetric(
                                vertical: 6, horizontal: 4),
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
                            padding: const EdgeInsets.symmetric(
                                vertical: 6, horizontal: 4),
                            child: Text(
                              "${customerData.route}_$billId",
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
                    if (isDeliveryNote) ...[
                      TableRow(
                        children: [
                          TableCell(
                            verticalAlignment:
                                TableCellVerticalAlignment.middle,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 5, horizontal: 4),
                              child: Text(
                                "P.O. Number",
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
                            verticalAlignment:
                                TableCellVerticalAlignment.middle,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 5, horizontal: 4),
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
                            verticalAlignment:
                                TableCellVerticalAlignment.middle,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 6, horizontal: 4),
                              child: Text(
                                poNumber,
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
                            verticalAlignment:
                                TableCellVerticalAlignment.middle,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 6, horizontal: 4),
                              child: Text(
                                "CREDIT",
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
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: Colors.grey.shade300, width: 0.5),
            ),
            child: SingleChildScrollView(
              child: DataTable(
                border: TableBorder(
                  verticalInside:
                      BorderSide(color: Colors.grey.shade300, width: 0.5),
                ),
                columnSpacing: 4,
                horizontalMargin: 4,
                dataRowMinHeight: 12,
                dataRowMaxHeight: 22,
                headingRowHeight: 28,
                headingRowColor: MaterialStateColor.resolveWith(
                    (states) => Colors.grey.shade100),
                dividerThickness: 0.5,
                showBottomBorder: true,
                columns: isDeliveryNote
                    ? [
                        DataColumn(
                            label: Center(
                                child: Text("S.No",
                                    textAlign: TextAlign.center,
                                    style: _headerStyle))),
                        DataColumn(
                            label: Center(
                                child: Text("Description",
                                    textAlign: TextAlign.center,
                                    style: _headerStyle))),
                        DataColumn(
                            label: Center(
                                child: Text("Qty",
                                    textAlign: TextAlign.center,
                                    style: _headerStyle))),
                      ]
                    : [
                        DataColumn(
                            label: Center(
                                child: Text("S.No",
                                    textAlign: TextAlign.center,
                                    style: _headerStyle))),
                        DataColumn(
                            label: Center(
                                child: Text("Description",
                                    textAlign: TextAlign.center,
                                    style: _headerStyle))),
                        DataColumn(
                            label: Center(
                                child: Text("UOM",
                                    textAlign: TextAlign.center,
                                    style: _headerStyle))),
                        DataColumn(
                            label: Center(
                                child: Text("Quantity",
                                    textAlign: TextAlign.center,
                                    style: _headerStyle))),
                        DataColumn(
                            label: Center(
                                child: Text("Price\n(AED)",
                                    textAlign: TextAlign.center,
                                    style: _headerStyle))),
                        DataColumn(
                            label: Center(
                                child: Text("Taxable\nValue\n(AED)",
                                    textAlign: TextAlign.center,
                                    style: _headerStyle))),
                        DataColumn(
                            label: Center(
                                child: Text("Vat Rate\n(%)",
                                    textAlign: TextAlign.center,
                                    style: _headerStyle))),
                        DataColumn(
                            label: Center(
                                child: Text("VAT Amt.\n(AED)",
                                    textAlign: TextAlign.center,
                                    style: _headerStyle))),
                        DataColumn(
                            label: Center(
                                child: Text("Total\nAmount\n(AED)",
                                    textAlign: TextAlign.center,
                                    style: _headerStyle))),
                      ],
                rows: tableItems.asMap().entries.map((entry) {
                  int index = entry.key;
                  var item = entry.value;
                  double quantity = item.quantity.toDouble();
                  double rate = item.price;
                  // double unitPrice =
                  //     customerData.customerTaxCategory == "INCLUDING"
                  //         ? rate / 1.05
                  //         : rate;
                  double unitPrice =
                  (customerData.customerTaxCategory == "INCLUDING" &&
                      item.taxType != "EXCLUDING")
                      ? rate / 1.05
                      : rate;
                  double grossAmount = quantity * unitPrice;
                  double vatPercentage = 5.0;
                  double vatAmount = grossAmount * 0.05;
                  double netAmount = grossAmount + vatAmount;

                  return DataRow(
                    cells: isDeliveryNote
                        ? [
                            DataCell(Center(
                                child:
                                    Text("${index + 1}", style: _cellStyle))),
                            DataCell(Text(item.itemName, style: _cellStyle)),
                            DataCell(Center(
                                child: Text(quantity.toStringAsFixed(0),
                                    style: _cellStyle))),
                          ]
                        : [
                            DataCell(Center(
                                child:
                                    Text("${index + 1}", style: _cellStyle))),
                            DataCell(Text(item.itemName, style: _cellStyle)),
                            DataCell(Center(
                                child: Text(item.uom, style: _cellStyle))),
                            DataCell(Center(
                                child: Text(quantity.toStringAsFixed(0),
                                    style: _cellStyle))),
                            DataCell(Center(
                                child: Text(unitPrice.toStringAsFixed(4),
                                    style: _cellStyle))),
                            DataCell(Center(
                                child: Text(grossAmount.toStringAsFixed(2),
                                    style: _cellStyle))),
                            DataCell(Center(
                                child: Text(vatPercentage.toStringAsFixed(2),
                                    style: _cellStyle))),
                            DataCell(Center(
                                child: Text(vatAmount.toStringAsFixed(2),
                                    style: _cellStyle))),
                            DataCell(Center(
                                child: Text(netAmount.toStringAsFixed(2),
                                    style: _cellStyle))),
                          ],
                  );
                }).toList(),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.start,
            children: [
              Container(
                width: docWidth * 0.53,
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
                      "Account Name: RIVIERE MINERAL WATER DESALINATION AND FILLING FACTORY LLc SPC\n"
                      "Account Number: 019101090480\n"
                      "Swift Code: BOMLAEAD\n"
                      "IBAN: AE110330000019101090480\n"
                      "Bank Name: Mashreg Bank PSC, P.O.Box 1250, Dubai, UAE\n"
                      "Address: Abu-Dhabi-Main",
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
                    width: docWidth * 0.42,
                    child: Column(
                      children: [
                        if (!isDeliveryNote) ...[
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 4),
                            decoration: BoxDecoration(
                              border:
                                  Border.all(color: Colors.black, width: 0.8),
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
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 3),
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
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 3),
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
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 3),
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
                        ],
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 4),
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
                    width: docWidth * 0.42,
                    padding:
                        const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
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
                  color: index % 2 == 0
                      ? Colors.transparent
                      : Colors.grey.shade400,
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

String amountToWords(double amount) {
  if (amount <= 0) return "ZERO AED ONLY";

  int dirhams = amount.truncate();
  int fils = ((amount - dirhams) * 100).round();

  String dirhamWords = _convertIntegerToWords(dirhams);
  String filsWords = fils > 0 ? _convertIntegerToWords(fils) : "";

  String result = dirhamWords.toUpperCase() + " AED";
  if (filsWords.isNotEmpty) {
    result += " AND " + filsWords.toUpperCase() + " FILS";
  }
  result += " ONLY";
  return result;
}

String _convertIntegerToWords(int number) {
  if (number == 0) return "zero";

  const ones = [
    "",
    "one",
    "two",
    "three",
    "four",
    "five",
    "six",
    "seven",
    "eight",
    "nine",
    "ten",
    "eleven",
    "twelve",
    "thirteen",
    "fourteen",
    "fifteen",
    "sixteen",
    "seventeen",
    "eighteen",
    "nineteen"
  ];

  const tens = [
    "",
    "",
    "twenty",
    "thirty",
    "forty",
    "fifty",
    "sixty",
    "seventy",
    "eighty",
    "ninety"
  ];

  String convertLessThanOneThousand(int n) {
    String words = "";
    if (n >= 100) {
      words += ones[n ~/ 100] + " hundred";
      n %= 100;
      if (n > 0) words += " ";
    }
    if (n >= 20) {
      words += tens[n ~/ 10];
      n %= 10;
      if (n > 0) words += " " + ones[n];
    } else if (n > 0) {
      words += ones[n];
    }
    return words;
  }

  int temp = number;
  String result = "";
  int place = 0;

  const thousands = ["", "thousand", "million", "billion"];

  while (temp > 0) {
    int n = temp % 1000;
    if (n != 0) {
      String s = convertLessThanOneThousand(n);
      result = s +
          (thousands[place].isNotEmpty ? " " + thousands[place] : "") +
          (result.isNotEmpty ? " " + result : "");
    }
    temp ~/= 1000;
    place++;
  }

  return result.trim();
}

String getShortCategory(String category) {
  if (category == "Extra") return "Ex";
  if (category == "Return") return "Rt";
  if (category == "Lost") return "Lt";
  return category; // fallback
}
