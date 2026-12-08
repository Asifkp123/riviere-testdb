import 'dart:convert';
import 'dart:developer';
import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
///asif
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Driver/views/homeScreen.dart/views/phoneOrderScreen/view/widget/salesDetailsContainer_Widget.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/storeOperator/showAddStoreOperatorDialog.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/orderCancellation_ForSalesman.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/service_agreement_subscreen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/showAddOtherProductsDialog.dart';
// import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/showCouponLeafScanDialog.dart';
// import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/showCouponBookScanDialog.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/InvoiceScreen.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButtonWithIcon_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/TextLine_widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../../../../Models/couponModel.dart';
import '../../../../../../../Services/PrefsHelper.dart';
import '../../../../../../Driver/Provider/Driver_provider.dart';
import '../../../../../../Driver/views/navBarScreen_Driver/navBarScreen_Driver.dart';
import '../../../../../../Salesman/controllers/salesmanHomeScreenController.dart';
import '../../../../../../Salesman/controllers/serviceAgreementController.dart';
import '../../../../../../Salesman/models/CouponListModel.dart';
import '../../../../../../Salesman/models/selectedCoupon_model.dart';
import '../../../../../../Salesman/models/ticketPendingModel.dart';
import '../../../../../../Salesman/views/navBarScreen/navBarScreen.dart';
import '../../../../../controller/serviceAgreementControllerForSE.dart';
import '../../../../../models/customerDetailsModel.dart';
import '../../../../navBar/bottomNavigation_Widget.dart';
import 'dart:async';

class SalesDetailsScreen extends StatefulWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String fromWhere;
  String userDesignation;
  String phoneOrderId;
  String fromShiftLocation;
  final CustomerDetailsModel customerData;
  TicketModelSm? ticketData;
  String? newfrom;
  DateTime? selectedDate;
  SalesDetailsScreen(
      {super.key,
      required this.customerData,
      required this.addedById,
      required this.addedByName,
      required this.addedByPhone,
      required this.fromWhere,
      required this.userDesignation,
      required this.phoneOrderId,
      required this.fromShiftLocation,
      this.ticketData,
      this.newfrom,
      this.selectedDate});

  @override
  State<SalesDetailsScreen> createState() => _SalesDetailsScreenState();
}

class _SalesDetailsScreenState extends State<SalesDetailsScreen> {
  // Map<String, String> couponImages = {};
  bool isLoaded = false;
  SalesExecutiveProvider? _salesEx;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _salesEx = Provider.of<SalesExecutiveProvider>(context, listen: false);
  }

  @override
  void dispose() {
    final salesEx = _salesEx;
    if (salesEx != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        salesEx.clearScannedRedeemedLeafs();
        salesEx.clearScannedCouponBooksForSale();
      });
    }
    super.dispose();
  }

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final salesEx =
          Provider.of<SalesExecutiveProvider>(context, listen: false);
      salesEx.clearScannedRedeemedLeafs();
      salesEx.clearScannedCouponBooksForSale();
      final salesmanPro = Provider.of<SalesManProvider>(context, listen: false);
      // salesmanPro.resetViewMore();
      // salesmanPro.clearSelectedCouponsInitial();

      if (widget.phoneOrderId.isNotEmpty &&
          (salesmanPro.referenceCode.isEmpty ||
              (salesmanPro.paymentLinkStatus.isEmpty &&
                  salesmanPro.bankTransferStatus.isEmpty))) {
        salesmanPro.fetchPhoneOrderProducts(widget.phoneOrderId);
      }

      // final salesExecutivePro =
      //     Provider.of<SalesExecutiveProvider>(context, listen: false);

      // if (widget.addedById.isNotEmpty) {
      //   await salesmanPro.fetchCouponsStaff(widget.addedById);
      // } else if (widget.customerData.regionId.isNotEmpty) {
      //   await salesmanPro.fetchCoupons(widget.customerData.regionId);
      // }
      // await salesExecutivePro.fetchPetBottlesAndAccessories(widget.customerData.region);
      // salesmanPro.fetchPetBottlesAndTissue();
      salesmanPro.initializeSelectedProductsFromCustomer(
          widget.customerData.products,
          clearFirst: true);
      salesmanPro.initializeSelectedProductsFromCustomer(
          widget.customerData.petBottleProducts,
          clearFirst: false);
      salesmanPro.fetchPaymentTypesFromFirestore();
      // salesmanPro.salesDetailsGrandTotalSum(widget.customerData);
      // salesmanPro.setApprovedFocCount(
      //     (widget.customerData.extraRequestedCount ?? 0));
      // salesmanPro.setMFocDetails(
      //     (widget.customerData.extraRequestedMFOCCount ?? 0));
// salesmanPro.initialFilterProductItem();
//       salesExecutivePro.fetchPetBottleFocStatus(widget.customerData.customerId);
//       print(widget.ticketData);
//       print("widget.ticketData");
      // loadCoupons();
    });
  }

  @override
  Widget build(BuildContext context) {
    print("======================================");
    print("SALES DETAILS SCREEN");
    print("Customer ID: ${widget.customerData.customerId}");
    print("Customer Name: ${widget.customerData.customerName}");
    print("Route Number: ${widget.customerData.route}");
    print("Route Number: ${widget.fromWhere}");
    print("======================================");
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    SalesExecutiveProvider salesExecutivePro =
        Provider.of<SalesExecutiveProvider>(context, listen: false);

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Sales Details',
        fontSize: font16,
        fontWeight: wt600,
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
            child: Consumer<SalesManProvider>(
                builder: (context34, salesmanPro, child) {
              // print(widget.userDesignation);
              // print(widget.addedByPhone);

              return Column(
                children: [
                  SalesDetailsContainer_Widget(
                    customerData: widget.customerData,
                    addedByName: widget.addedByName,
                    addedById: widget.addedById,
                    addedByPhone: widget.addedByPhone,
                    viewFrom: '',
                  ),
                  sizedBoxHT10,
                  if (salesmanPro.bankTransferAmount > 0)
                    Consumer<SalesManProvider>(
                        builder: (context56, salesmanPro, child) {
                      return Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: Card(
                          color: Colors.yellow[100], // light yellow background
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.info,
                                  color: Colors.yellow[800], // dark yellow icon
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text_Widget(
                                    text:
                                        "Received AED ${salesmanPro.bankTransferAmount} from the customer via ${salesmanPro.transactionType}.",
                                    fontSize: 14,
                                    fontweight: FontWeight.w500,
                                    color: Colors.yellow[800],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),
                  sizedBoxHT10,

                  /// phone orders
                  if (widget.fromWhere == "PHONE_ORDER" &&
                      (salesmanPro.phoneOrderProductsList.isNotEmpty ||
                          salesmanPro.orderedFiveGallonBottles != 0))
                    Column(
                      children: [
                        Container(
                          // height: 160,
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 3),
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              sizedBoxHT8,
                              Row(
                                children: [
                                  Text_Widget(
                                    text: 'Orders',
                                    fontSize: font16,
                                    fontweight: wt500,
                                    color: Colors.black,
                                  )
                                ],
                              ),
                              sizedBoxHT8,
                              ListView.builder(
                                padding: EdgeInsets.zero,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount:
                                    salesmanPro.phoneOrderProductsList.length,
                                itemBuilder: (context, index) {
                                  final product =
                                      salesmanPro.phoneOrderProductsList[index];
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 4.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          // Prevent overflow
                                          flex: 2,
                                          child: Text_Widget(
                                            text:
                                                '${product.name} (${product.quantity} item${product.quantity > 1 ? 's' : ''})',
                                            fontSize: font13,
                                            fontweight: wt500,
                                            color: Colors.black,
                                          ),
                                        ),
                                        Text_Widget(
                                          text:
                                              '${product.totalPrice.toStringAsFixed(2)} AED',
                                          fontSize: font13,
                                          fontweight: wt500,
                                          color: Colors.black,
                                          textAlign: TextAlign.right,
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                        sizedBoxHT10,
                        Consumer<SalesManProvider>(
                            builder: (context34, salesmanPro, child) {
                          return PrimaryButtonWithIcon_Widget(
                              text: 'Reschedule Phone Order',
                              backgroundColor: blue8ED0,
                              fontSize: font13,
                              fontweight: wt400,
                              width: width,
                              height: 40,
                              iconColor: blue8ED0,
                              onPressed: () {
                                salesmanPro.clearRescheduleCt();
                                salesmanPro.showRescheduledDialog(
                                    context, widget.phoneOrderId);
                              });
                        }),
                        Consumer<SalesManProvider>(
                            builder: (context34, salesmanPro, child) {
                          final txImg = widget.customerData.transactionImage ??
                              salesmanPro.phoneOrderTransactionImage;
                          final confImg = widget.customerData.confirmedImage ??
                              salesmanPro.phoneOrderConfirmedImage;

                          final String paymentTypeStr = [
                            salesmanPro.transactionType,
                            ...widget.customerData.paymentType,
                          ].join(' ').toUpperCase();

                          final bool isBankOrPaymentLink =
                              paymentTypeStr.contains("PAYMENT LINK") ||
                                  paymentTypeStr.contains("PAYMENT_LINK") ||
                                  paymentTypeStr.contains("BANK") ||
                                  paymentTypeStr.contains("BANK TRANSFER") ||
                                  salesmanPro.bankTransferStatus.isNotEmpty ||
                                  salesmanPro.paymentLinkStatus.isNotEmpty;

                          final bool showTxImage = _hasImage(txImg);
                          final bool showApprovedImage =
                              isBankOrPaymentLink && _hasImage(confImg);

                          if (!showTxImage && !showApprovedImage) {
                            return const SizedBox();
                          }

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (showTxImage)
                                Padding(
                                  padding: const EdgeInsets.only(top: 10),
                                  child: Row(
                                    children: [
                                      Text_Widget(
                                        text: 'Transaction Image',
                                        fontSize: font13,
                                        fontweight: wt500,
                                        color: Colors.black,
                                      ),
                                      const SizedBox(width: 10),
                                      InkWell(
                                        onTap: () => _showImageDialog(
                                            context, txImg,
                                            title: 'Transaction Image'),
                                        child: Container(
                                          width: 50,
                                          height: 50,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            border: Border.all(
                                                color: Colors.blue.shade200,
                                                width: 1.5),
                                            color: const Color(0xffF4F4F4),
                                          ),
                                          child: ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(6),
                                            child: _buildImageWidget(txImg,
                                                fit: BoxFit.cover),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              if (showApprovedImage)
                                Padding(
                                  padding: const EdgeInsets.only(top: 10),
                                  child: Row(
                                    children: [
                                      Text_Widget(
                                        text: 'Approved Image :',
                                        fontSize: font13,
                                        fontweight: wt500,
                                        color: Colors.black,
                                      ),
                                      const SizedBox(width: 10),
                                      InkWell(
                                        onTap: () => _showImageDialog(
                                            context, confImg,
                                            title: 'Approved Image'),
                                        child: Container(
                                          width: 50,
                                          height: 50,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            border: Border.all(
                                                color: Colors.blue.shade200,
                                                width: 1.5),
                                            color: const Color(0xffF4F4F4),
                                          ),
                                          child: ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(6),
                                            child: _buildImageWidget(confImg,
                                                fit: BoxFit.cover),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                            ],
                          );
                        }),
                        sizedBoxHT5,
                      ],
                    ),
                  sizedBoxHT10,

                  /// for multi agreement
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 13),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        sizedBoxHT8,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(
                              text: 'Five Gallon Bottle  ',
                              fontSize: font16,
                              fontweight: wt500,
                              color: blue3F9D,
                            ),
                            widget.customerData.isPetBottleCustomer == "YES"
                                ? Container(
                                    width: 130,
                                    margin:
                                        const EdgeInsets.symmetric(vertical: 4),
                                    child: TextButton.icon(
                                      style: TextButton.styleFrom(
                                        backgroundColor:
                                            blueF3FF, // keep container color visible
                                        shape: const RoundedRectangleBorder(
                                          borderRadius: BorderRadius.all(
                                            Radius.circular(16),
                                          ),
                                        ),
                                      ),
                                      onPressed: () {
                                        salesmanPro
                                            .toggleFiveGallenForSalesdDetails();
                                      },
                                      icon: Icon(
                                        salesmanPro.isViewMoreFiveSalesDetails
                                            ? Icons.keyboard_arrow_up_outlined
                                            : Icons
                                                .keyboard_arrow_down_outlined,
                                        color: blue3F9D,
                                        size: 22,
                                      ),
                                      label: Text_Widget(
                                        text: salesmanPro
                                                .isViewMoreFiveSalesDetails
                                            ? 'View Less'
                                            : 'View More',
                                        fontSize: font10,
                                        color: blue3F9D,
                                        fontweight: wt500,
                                      ),
                                    ),
                                  )
                                : const SizedBox.shrink(),
                          ],
                        ),
                        widget.customerData.isPetBottleCustomer == "YES" &&
                                salesmanPro.isViewMoreFiveSalesDetails == false
                            ? const SizedBox.shrink()
                            : sizedBoxHT15,
                        widget.customerData.isPetBottleCustomer == "YES" &&
                                salesmanPro.isViewMoreFiveSalesDetails == false
                            ? const SizedBox.shrink()
                            : Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  SizedBox(
                                    width: width / 3.7,
                                    child: Row(
                                      children: [
                                        const Icon(
                                          CupertinoIcons.tag,
                                          size: 24,
                                          color: black0000,
                                        ),
                                        sizedBoxWT20,
                                        Text_Widget(
                                          text: 'Sale',
                                          fontSize: font16,
                                          fontweight: wt600,
                                        ),
                                      ],
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      Consumer<SalesManProvider>(builder:
                                          (context23, salesmanPro, child) {
                                        return Container(
                                          width: width * .29,
                                          alignment: Alignment.center,
                                          child: Text_Widget(
                                            // text: (salesmanPro.showDSRSaleCount+salesmanPro.extraFiveGallonFacilityQty+salesmanPro.extraFiveGallonDepositQty).toString(),
                                            text:
                                                "${salesmanPro.dsrSaleCount + salesmanPro.soldFocBottles + salesmanPro.soldMFocBottles}",
                                            // text: "${salesmanPro.dsrSaleCount + salesmanPro.soldFocBottles + salesmanPro.soldMFocBottles + salesmanPro.extraFiveGallonFacilityQty + salesmanPro.extraFiveGallonDepositQty}",
                                            fontSize: font22,
                                            fontweight: wt500,
                                          ),
                                        );
                                      }),
                                    ],
                                  ),
                                ],
                              ),
                        widget.customerData.isPetBottleCustomer == "YES" &&
                                salesmanPro.isViewMoreFiveSalesDetails == false
                            ? const SizedBox.shrink()
                            : sizedBoxHT20,
                        widget.customerData.isPetBottleCustomer == "YES" &&
                                salesmanPro.isViewMoreFiveSalesDetails == false
                            ? const SizedBox.shrink()
                            : Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Row(
                                    children: [
                                      Icon(
                                        CupertinoIcons.tag,
                                        size: 24,
                                        color: black0000,
                                      ),

                                      /// new code.
                                      SizedBox(width: 12),
                                      Text(
                                        'Return',
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Consumer<SalesManProvider>(
                                    builder: (context8, salesManPro, child) {
                                      return Row(
                                        children: [
                                          InkWell(
                                            onTap: () async {
                                              if (salesManPro.isCancelAgreement == "YES") {
                                          showWarningSnackBar(context,
                                              '⚠️ Agreement is cancelled. Cannot modify bottles');
                                          return;
                                        }
                                              if (salesManPro.isAllBottlesLost(
                                                  widget.customerData)) {
                                          showWarningSnackBar(context,
                                              '⚠️ All bottles marked as lost. Cannot modify bottles');
                                          return;
                                        }final productId = salesManPro
                                                  .fiveGallonProductId;
                                              if (productId == null ||
                                                  productId.isEmpty) {
                                                showWarningSnackBar(context,
                                                    '⚠️ Product not found. Please wait..');
                                                return;
                                              }
                                              var stockId = '';
                                              if (widget.newfrom == 'CONSUMPTION_PORTAL') {
                                                stockId = '';
                                              } else if (widget.newfrom != null &&
                                                  widget.newfrom ==
                                                      'SALES_EXECUTIVE') {
                                                stockId = await PrefsHelper
                                                    .getSelectedId();
                                                print(
                                                    '$stockId sales executive stock id ');
                                              } else {
                                                stockId = (await salesManPro
                                                    .getUnifiedRouteId(
                                                        context)) ?? '';
                                                print('$stockId  stock id ');
                                              }
                                              salesManPro.decrementSale(
                                                widget.customerData.dsrBottles,
                                                widget.customerData
                                                    .approvedFocBottles,
                                                salesManPro
                                                    .selectedSaleAgreements,
                                                stockId, // unified stockId
                                                productId, widget.customerData,
                                                context,
                                              );

                                        // salesManPro.salesDetailsGrandTotalSum(customerData);
                                      },
                                      borderRadius: BorderRadius.circular(15),
                                      child: const CircleAvatar(
                                        radius: 15,
                                        backgroundColor: blueF3FF,
                                        child: Icon(CupertinoIcons.minus,
                                            color: blue3F9D, size: 18),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Container(
                                      width: 80,
                                      height: 30,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                            color: Colors.grey.shade300),
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: TextFormField(
                                        controller: salesManPro.sumOfDsrAndFOC(
                                            widget.customerData),
                                        // controller: salesManPro.returnDsrCt,
                                        textAlign: TextAlign.center,
                                        readOnly: salesManPro.isCancelAgreement == "YES" ||
                                            salesManPro.isAllBottlesLost(
                                                widget.customerData),
                                        keyboardType: TextInputType.number,
                                        focusNode:
                                        salesManPro.fiveGallonFocusNode,
                                        key: const ValueKey(
                                            'five_gallon_return_field'),
                                        onChanged: (value) async {
                                          if (salesManPro.isCancelAgreement == "YES") {
                                            showWarningSnackBar(context,
                                                '⚠️ Agreement is cancelled. Cannot modify bottles');
                                            salesManPro
                                                .sumOfDsrAndFOC(widget.customerData)
                                                .text = '0';
                                            return;
                                          }
                                          if (salesManPro.isAllBottlesLost(
                                              widget.customerData)) {
                                            showWarningSnackBar(context,
                                                '⚠️ All bottles marked as lost. Cannot modify bottles');
                                            salesManPro
                                                .sumOfDsrAndFOC(widget.customerData)
                                                .text = '0';
                                            return;
                                          }

                                          if (salesManPro
                                              .isIncrementSaleLoading ||
                                              salesManPro
                                                  .isDecrementSaleLoading)
                                            return;
                                        // keyboardType: TextInputType.number,
                                        // focusNode:
                                        //     salesManPro.fiveGallonFocusNode,
                                        // key: const ValueKey(
                                        //     'five_gallon_return_field'),
                                        // onChanged: (value) async {
                                        //   if (salesManPro
                                        //           .isIncrementSaleLoading ||
                                        //       salesManPro
                                        //           .isDecrementSaleLoading)
                                        //     return;

                                                final productId = salesManPro
                                                    .fiveGallonProductId;
                                                if (productId == null ||
                                                    productId.isEmpty) {
                                                  showWarningSnackBar(context,
                                                      '⚠️ Product not found. Please wait..');
                                                  return;
                                                }

                                                var stockId = '';
                                                if (widget.newfrom == 'CONSUMPTION_PORTAL') {
                                                  stockId = '';
                                                } else if (widget.newfrom != null &&
                                                    widget.newfrom ==
                                                        'SALES_EXECUTIVE') {
                                                  stockId = await PrefsHelper
                                                      .getSelectedId();
                                                  print(
                                                      '$stockId sales executive stock id ');
                                                } else {
                                                  stockId = (await salesManPro
                                                      .getUnifiedRouteId(
                                                          context)) ?? '';
                                                  print('$stockId  stock id ');
                                                }

                                                final int newCount =
                                                    int.tryParse(value) ?? 0;
                                                final int extra = widget
                                                        .customerData
                                                        .extraRequestedCount ??
                                                    0;
                                                final int mFocCount = widget
                                                        .customerData
                                                        .extraRequestedMFOCCount ??
                                                    0;
                                                final int result = (salesManPro
                                                            .dsrReturnCount +
                                                        salesManPro
                                                            .soldFocBottles +
                                                        salesManPro
                                                            .soldMFocBottles) -
                                                    extra -
                                                    mFocCount;
                                                final int prevCount =
                                                    result < 0 ? 0 : result;

                                                if (newCount == prevCount)
                                                  return;

                                                // ─────────────────────────────────────────
                                                // 🔴 ZERO: reset DSR + Sale only, keep FOC minimum
                                                // ─────────────────────────────────────────
                                                if (newCount == 0) {
                                                  if (salesManPro
                                                          .fiveGallonReturnFoc >
                                                      0) return;
                                                  if (salesManPro
                                                          .fiveGallonReturnQuantity >
                                                      0) return;
                                                  if (salesManPro
                                                          .lostFocQuantity >
                                                      0) return;
                                                  // 🔹 FOC minimum — cannot go below extraRequestedCount
                                                  final int minFoc = widget
                                                          .customerData
                                                          .extraRequestedCount ??
                                                      0;

                                                  salesManPro.dsrReturnCount =
                                                      0;
                                                  salesManPro.dsrSaleCount = 0;
                                                  salesManPro
                                                      .dsrSaleCount = salesManPro
                                                          .extraFiveGallonFacilityQty +
                                                      salesManPro
                                                          .extraFiveGallonDepositQty;

                                                  // ✅ Keep FOC at minimum, never reset to 0 if minFoc > 0
                                                  salesManPro.soldFocBottles =
                                                      minFoc;
                                                  salesManPro.focSelectedCountCT
                                                      .text = minFoc.toString();
                                                  salesManPro.returnDsrCt.text =
                                                      '0';
                                                  salesManPro
                                                      .selectedPaymentTypes
                                                      .clear();
                                                  // salesManPro.selectedSaleAgreements =
                                                  //     [];

                                                  // 🔥 Clear coupons on reset
                                                  if (salesManPro
                                                      .selectedCoupons
                                                      .isNotEmpty) {
                                                    salesManPro.selectedCoupons
                                                        .clear();
                                                    salesManPro
                                                        .paymentControllers[
                                                            "Coupon"]
                                                        ?.clear();
                                                    salesManPro
                                                        .numberOfCoupons = 0;
                                                    showWarningSnackBar(context,
                                                        "🚫 Coupons cleared because bottle count changed");
                                                  }

                                                  salesManPro
                                                      .salesDetailsGrandTotalSum(
                                                          widget.customerData);
                                                  salesManPro
                                                      .sumOfDsrAndFOC(
                                                          widget.customerData)
                                                      .text = '0';
                                                  salesManPro.notifyListeners();
                                                  return;
                                                }

                                                // 🔹 DSR-only max (Return field only tracks DSR returns)
                                                // final int maxDsr = widget.customerData.dsrBottles;
                                                // final int maxDsr =
                                                //     widget.customerData.dsrBottles +
                                                //         widget.customerData
                                                //             .approvedFocBottles;
                                                final int maxDsr = widget
                                                        .customerData
                                                        .dsrBottles +
                                                    widget.customerData
                                                        .approvedFocBottles +
                                                    salesManPro
                                                        .extraFiveGallonDepositQty +
                                                    salesManPro
                                                        .extraFiveGallonFacilityQty;
                                                if (newCount > maxDsr) {
                                                  showWarningSnackBar(context,
                                                      '⚠️ You can return up to $maxDsr bottles only');
                                                  // ✅ Restore field to current dsrReturnCount, don't reset everything
                                                  salesManPro
                                                          .sumOfDsrAndFOC(widget
                                                              .customerData)
                                                          .text =
                                                      salesManPro.dsrReturnCount
                                                          .toString();
                                                  salesManPro
                                                      .fiveGallonReturnFoc = 0;
                                                  salesManPro
                                                      .returnFocController
                                                      .text = '0';
                                                  salesmanPro.lostFocQuantity =
                                                      0;
                                                  salesmanPro
                                                      .fiveGallonLostFacility = 0;
                                                  // salesmanPro.salesDetailsGrandTotal = 0;
                                                  salesManPro.notifyListeners();
                                                  return;
                                                }

                                                // final int stockCount =
                                                //     await salesManPro
                                                //         .getStockCount(
                                                //             stockId, productId);
                                                // if (newCount > stockCount) {
                                                //   showWarningSnackBar(context,
                                                //       '⚠️ Only $stockCount items available in stock');
                                                //   salesManPro
                                                //           .sumOfDsrAndFOC(widget
                                                //               .customerData)
                                                //           .text =
                                                //       salesManPro.dsrReturnCount
                                                //           .toString();
                                                //   return;
                                                // }
                                          final int stockCount =
                                          await salesManPro
                                              .getStockCount(
                                              stockId, productId);
                                          if (widget.newfrom != 'CONSUMPTION_PORTAL' &&
                                              newCount > stockCount) {
                                            showWarningSnackBar(context,
                                                '⚠️ Only $stockCount items available in stock');
                                            salesManPro
                                                .sumOfDsrAndFOC(widget
                                                .customerData)
                                                .text =
                                                salesManPro.dsrReturnCount
                                                    .toString();
                                            return;
                                          }
                                                final int diff =
                                                    newCount - prevCount;

                                                if (diff > 0) {
                                                  // ✅ One call, handles all increments internally
                                                  await salesManPro
                                                      .bulkIncrementSale(
                                                    diff,
                                                    widget.customerData
                                                        .dsrBottles,
                                                    widget.customerData
                                                        .approvedFocBottles,
                                                    stockId,
                                                    productId,
                                                    salesManPro
                                                        .selectedSaleAgreements,
                                                    widget.customerData,
                                                    context,
                                                     widget.newfrom,
                                                  );
                                                } else {
                                                  // ✅ One call, handles all decrements internally
                                                  await salesManPro
                                                      .bulkDecrementSale(
                                                    diff.abs(),
                                                    widget.customerData
                                                        .dsrBottles,
                                                    widget.customerData
                                                        .approvedFocBottles,
                                                    salesManPro
                                                        .selectedSaleAgreements,
                                                    stockId,
                                                    productId,
                                                    widget.customerData,
                                                    context,
                                                  );
                                                }

                                                // ✅ Always restore field to dsrReturnCount only
                                                // Never use soldFocBottles here — FOC has its own separate field

                                                // salesManPro.sumOfDsrAndFOC(widget.customerData).text =
                                                //     salesManPro.dsrReturnCount.toString();
                                                // salesManPro.notifyListeners();

                                                salesManPro
                                                    .updateReturnDsrAndFocController(
                                                        widget.customerData);
                                                salesManPro.notifyListeners();
                                              },
                                              decoration: const InputDecoration(
                                                isDense: true,
                                                contentPadding: EdgeInsets.zero,
                                                border: InputBorder.none,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          InkWell(
                                            onTap: () async {
                                              print("hiii");
                                        if (salesManPro.isCancelAgreement == "YES") {
                                          showWarningSnackBar(context,
                                              '⚠️ Agreement is cancelled. Cannot add bottles');
                                          return;
                                        }
                                        if (salesManPro.isAllBottlesLost(
                                            widget.customerData)) {
                                          showWarningSnackBar(context,
                                              '⚠️ All bottles marked as lost. Cannot add bottles');
                                          return;
                                        }
                                              // 🔒 Prevent multiple simultaneous taps
                                              if (salesManPro
                                                  .isIncrementSaleLoading) {
                                                print(
                                                    "Already loading, ignoring tap");
                                                return;
                                              }

                                              // 🔒 Set flag to TRUE immediately to block other taps
                                              salesManPro
                                                      .isIncrementSaleLoading =
                                                  true;
                                              salesManPro.notifyListeners();
                                              print("worked");

                                              if (salesManPro.lostFocQuantity >
                                                      0 &&
                                                  salesManPro.dsrSaleCount >=
                                                      widget.customerData
                                                          .dsrBottles &&
                                                  salesManPro.soldFocBottles >=
                                                      widget.customerData
                                                              .approvedFocBottles -
                                                          salesManPro
                                                              .lostFocQuantity) {
                                                showWarningSnackBar(context,
                                                    '⚠️ ${salesManPro.lostFocQuantity} FOC bottle(s) marked as lost');
                                                salesManPro
                                                        .isIncrementSaleLoading =
                                                    false;
                                                salesManPro.notifyListeners();
                                                return;
                                              }
                                              try {
                                                final productId = salesManPro
                                                    .fiveGallonProductId;
                                                if (productId == null ||
                                                    productId.isEmpty) {
                                                  showWarningSnackBar(context,
                                                      '⚠️ Product not found. Please wait..');
                                                  return;
                                                }

                                                var stockId = '';
                                                if (widget.newfrom == 'CONSUMPTION_PORTAL') {
                                                  stockId = '';
                                                } else if (widget.newfrom != null &&
                                                    widget.newfrom ==
                                                        'SALES_EXECUTIVE') {
                                                  stockId = await PrefsHelper
                                                      .getSelectedId();
                                                  print(
                                                      '$stockId sales executive stock id ');
                                                } else {
                                                  stockId = (await salesManPro
                                                      .getUnifiedRouteId(
                                                          context)) ?? '';
                                                  print(
                                                      '$stockId  stock asasasasasasid ');
                                                }

                                                // 🔹 Get current return count from controller
                                                final currentReturnText =
                                                    salesManPro
                                                        .sumOfDsrAndFOC(
                                                            widget.customerData)
                                                        .text;
                                                final int currentCount =
                                                    int.tryParse(
                                                            currentReturnText) ??
                                                        0;
                                                final int newCount =
                                                    currentCount + 1;

                                                // 🔹 Fetch stock count from Firestore
                                                final int stockCount =
                                                    await salesManPro
                                                        .getStockCount(
                                                  stockId,
                                                  productId,
                                                );

                                                // 🔹 Calculate max return possible (DSR + FOC in parallel)
                                                // final int maxPossible = widget.customerData.dsrBottles + widget.customerData.approvedFocBottles;
                                                final int maxPossible = widget
                                                        .customerData
                                                        .dsrBottles +
                                                    widget.customerData
                                                        .approvedFocBottles +
                                                    salesManPro
                                                        .extraFiveGallonDepositQty +
                                                    salesManPro
                                                        .extraFiveGallonFacilityQty;
                                                print(maxPossible);

                                                // 🔹 Re-check current count AFTER async operations (SECOND CHECK - prevents race condition)
                                                final int recheckCount =
                                                    int.tryParse(salesManPro
                                                            .sumOfDsrAndFOC(widget
                                                                .customerData)
                                                            .text) ??
                                                        0;
                                                final int recheckNewCount =
                                                    recheckCount + 1;

                                                // 🔹 Stock-based restriction
                                                // if (recheckNewCount > stockCount) {
                                                if (widget.newfrom != 'CONSUMPTION_PORTAL' &&
                                                    recheckNewCount >
                                                    (stockCount +
                                                        recheckCount)) {
                                                  showWarningSnackBar(context,
                                                      '⚠️ Only $stockCount items available in stock');
                                                  salesManPro
                                                      .resetSaleAndReturnCounts(
                                                          widget.customerData);
                                                  salesManPro
                                                          .isIncrementSaleLoading =
                                                      false;
                                                  salesManPro.notifyListeners();
                                                  return;
                                                }

                                                // 🔹 Logical restriction based on bottles count
                                                if (maxPossible >=
                                                    recheckNewCount) {
                                                  // 🔹 FINAL CHECK: Re-validate count one more time right before incrementing
                                                  final int finalCheckCount =
                                                      int.tryParse(salesManPro
                                                              .sumOfDsrAndFOC(widget
                                                                  .customerData)
                                                              .text) ??
                                                          0;
                                                  final int finalNewCount =
                                                      finalCheckCount + 1;

                                                  if (finalNewCount >
                                                      maxPossible) {
                                                    showWarningSnackBar(context,
                                                        '⚠️ You can return up to $maxPossible bottles only');
                                                    salesManPro
                                                            .isIncrementSaleLoading =
                                                        false;
                                                    // salesManPro
                                                    //     .salesDetailsGrandTotal = 0;
                                                    salesManPro
                                                        .selectedSaleAgreements = [];
                                                    salesManPro
                                                        .notifyListeners();
                                                    return;
                                                  }

                                                  // if (finalNewCount > stockCount) {
                                                  // if (finalNewCount >
                                                  //     (stockCount +
                                                  //         finalCheckCount)) {
                                                  //   showWarningSnackBar(context,
                                                  //       '⚠️ Only $stockCount items available in stock');
                                                  //   salesManPro
                                                  //           .isIncrementSaleLoading =
                                                  //       false;
                                                  //   salesManPro
                                                  //       .notifyListeners();
                                                  //   return;
                                                  // }
                                                  // if (finalNewCount > stockCount) {
                                                  if (widget.newfrom != 'CONSUMPTION_PORTAL' &&
                                                      finalNewCount >
                                                          (stockCount +
                                                              finalCheckCount)) {
                                                    showWarningSnackBar(context,
                                                        '⚠️ Only $stockCount items available in stock');
                                                    salesManPro
                                                        .isIncrementSaleLoading =
                                                    false;
                                                    salesManPro
                                                        .notifyListeners();
                                                    return;
                                                  }
                                                  // 🔓 Clear flag right before calling incrementSale
                                                  // (incrementSale checks this flag and returns if true)
                                                  salesManPro
                                                          .isIncrementSaleLoading =
                                                      false;
                                                  salesManPro.notifyListeners();

                                                  // ✅ Valid input - proceed with increment
                                                  await salesManPro
                                                      .incrementSale(
                                                    widget.customerData
                                                        .dsrBottles,
                                                    widget.customerData
                                                        .approvedFocBottles,
                                                    stockId,
                                                    productId,
                                                    salesManPro
                                                        .selectedSaleAgreements,
                                                    widget.customerData,
                                                    context,

                                                    widget.newfrom,
                                                  );
                                                } else {
                                                  // ❌ Input exceeds available bottles
                                                  showWarningSnackBar(context,
                                                      '⚠️ You can return up to $maxPossible bottles only');
                                                  salesManPro
                                                          .isIncrementSaleLoading =
                                                      false;
                                                  // salesManPro.salesDetailsGrandTotal =
                                                  //     0;
                                                  salesManPro
                                                      .selectedSaleAgreements = [];
                                                  salesManPro.notifyListeners();
                                                }
                                              } catch (e) {
                                                // Handle any errors
                                                print('Error in increment: $e');
                                              } finally {
                                                // 🔓 Always clear flag to allow next operation
                                                salesManPro
                                                        .isIncrementSaleLoading =
                                                    false;
                                                salesManPro.notifyListeners();
                                              }
                                            },
                                            borderRadius:
                                                BorderRadius.circular(15),
                                            child: const CircleAvatar(
                                              radius: 15,
                                              backgroundColor: blueF3FF,
                                              child: Icon(CupertinoIcons.plus,
                                                  color: blue3F9D, size: 18),
                                            ),
                                          ),
                                        ],
                                      );
                                    },
                                  ),
                                ],
                              ),
                        if (widget.customerData.approvedFocBottles > 0 ||
                            (widget.customerData.extraRequestedCount ?? 0) > 0)
                          widget.customerData.isPetBottleCustomer == "YES" &&
                                  salesmanPro.isViewMoreFiveSalesDetails ==
                                      false
                              ? const SizedBox.shrink()
                              : Padding(
                                  padding: const EdgeInsets.only(top: 15.0),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Row(
                                        children: [
                                          Icon(
                                            CupertinoIcons.tag,
                                            size: 24,
                                            color: black0000,
                                          ),
                                          SizedBox(width: 12),
                                          Text(
                                            'FOC',
                                            style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                      widget.customerData.approvedFocBottles > 0
                                          ? Consumer<SalesManProvider>(
                                              builder:
                                                  (context3, provider, child) {
                                                return Row(
                                                  children: [
                                                    /// -------------------- MINUS BUTTON --------------------
                                                    InkWell(
                                                      onTap: () async {
                                                        final current =
                                                            int.tryParse(provider
                                                                    .focSelectedCountCT
                                                                    .text) ??
                                                                0;
                                                        final newValue =
                                                            current - 1;

                                                        provider
                                                            .setFocSelectedCount(
                                                          newValue,
                                                          widget.customerData
                                                              .approvedFocBottles,
                                                          widget.customerData
                                                                  .extraRequestedCount ??
                                                              0,
                                                          context,
                                                          activeDsr: widget
                                                              .customerData
                                                              .dsrBottles,
                                                        );

                                                        provider.focSelectedCountCT
                                                                .selection =
                                                            TextSelection
                                                                .fromPosition(
                                                          TextPosition(
                                                              offset: provider
                                                                  .focSelectedCountCT
                                                                  .text
                                                                  .length),
                                                        );
                                                        provider.setSoldFocCount(
                                                            widget
                                                                .customerData);
                                                      },
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              15),
                                                      child: const CircleAvatar(
                                                        radius: 15,
                                                        backgroundColor:
                                                            blueF3FF,
                                                        child: Icon(
                                                            CupertinoIcons
                                                                .minus,
                                                            color: blue3F9D,
                                                            size: 18),
                                                      ),
                                                    ),

                                                    const SizedBox(width: 8),

                                                    /// -------------------- TEXT INPUT BOX --------------------
                                                    Container(
                                                      width: 80,
                                                      height: 30,
                                                      alignment:
                                                          Alignment.center,
                                                      decoration: BoxDecoration(
                                                        border: Border.all(
                                                            color: Colors
                                                                .grey.shade300),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(4),
                                                      ),
                                                      child: TextFormField(
                                                        controller: provider
                                                            .focSelectedCountCT,
                                                        textAlign:
                                                            TextAlign.center,
                                                        keyboardType:
                                                            TextInputType
                                                                .number,
                                                        onChanged: (value) {
                                                          if (value.isEmpty) {
                                                            provider
                                                                .focSelectedCountCT
                                                                .text = '0';
                                                            provider.focSelectedCountCT
                                                                    .selection =
                                                                TextSelection
                                                                    .fromPosition(
                                                              TextPosition(
                                                                  offset: provider
                                                                      .focSelectedCountCT
                                                                      .text
                                                                      .length),
                                                            );
                                                            provider
                                                                .setFocSelectedCount(
                                                              0,
                                                              widget
                                                                  .customerData
                                                                  .approvedFocBottles,
                                                              widget.customerData
                                                                      .extraRequestedCount ??
                                                                  0,
                                                              context,
                                                              activeDsr: widget
                                                                  .customerData
                                                                  .dsrBottles,
                                                            );
                                                            return;
                                                          }

                                                          final newVal =
                                                              int.tryParse(
                                                                  value);

                                                          if (newVal == null ||
                                                              newVal < 0) {
                                                            provider
                                                                .focSelectedCountCT
                                                                .text = '0';
                                                            provider.focSelectedCountCT
                                                                    .selection =
                                                                TextSelection
                                                                    .fromPosition(
                                                              TextPosition(
                                                                  offset: provider
                                                                      .focSelectedCountCT
                                                                      .text
                                                                      .length),
                                                            );
                                                            provider
                                                                .setFocSelectedCount(
                                                              0,
                                                              widget
                                                                  .customerData
                                                                  .approvedFocBottles,
                                                              widget.customerData
                                                                      .extraRequestedCount ??
                                                                  0,
                                                              context,
                                                              activeDsr: widget
                                                                  .customerData
                                                                  .dsrBottles,
                                                            );
                                                            return;
                                                          }

                                                          provider
                                                              .setFocSelectedCount(
                                                            newVal,
                                                            widget.customerData
                                                                .approvedFocBottles,
                                                            widget.customerData
                                                                    .extraRequestedCount ??
                                                                0,
                                                            context,
                                                            activeDsr: widget
                                                                .customerData
                                                                .dsrBottles,
                                                          );
                                                          provider.setSoldFocCount(
                                                              widget
                                                                  .customerData);
                                                        },
                                                        decoration:
                                                            const InputDecoration(
                                                          isDense: true,
                                                          contentPadding:
                                                              EdgeInsets.zero,
                                                          border:
                                                              InputBorder.none,
                                                        ),
                                                      ),
                                                    ),

                                                    const SizedBox(width: 8),

                                                    /// -------------------- PLUS BUTTON --------------------
                                                    InkWell(
                                                      //                               onTap: () {
                                                      //                                 final current = int.tryParse(
                                                      //                                         provider
                                                      //                                             .focSelectedCountCT
                                                      //                                             .text) ??
                                                      //                                     0;
                                                      //                                 final int maxAllowedFoc = widget
                                                      //                                         .customerData
                                                      //                                         .approvedFocBottles -
                                                      //                                     provider.lostFocQuantity;
                                                      //                                 if (current >= maxAllowedFoc) {
                                                      //                                   print(provider.lostFocQuantity);
                                                      //                                   print("provider.lostFocQuantity");
                                                      //                                   if (provider.lostFocQuantity > 0) {  // ← only warn if actually lost
                                                      //
                                                      // showWarningSnackBar(context,
                                                      // '⚠️ ${provider.lostFocQuantity} FOC bottle(s) marked as lost');
                                                      // }
                                                      //                                   return;
                                                      //                                 }
                                                      //                                 final newValue = current + 1;
                                                      //
                                                      //                                 provider.setFocSelectedCount(
                                                      //                                   newValue,
                                                      //                                   widget.customerData
                                                      //                                       .approvedFocBottles,
                                                      //                                   widget.customerData
                                                      //                                           .extraRequestedCount ??
                                                      //                                       0,
                                                      //                                   context,
                                                      //                                   activeDsr: widget
                                                      //                                       .customerData
                                                      //                                       .dsrBottles,
                                                      //                                 );
                                                      //
                                                      //                                 provider.focSelectedCountCT
                                                      //                                         .selection =
                                                      //                                     TextSelection
                                                      //                                         .fromPosition(
                                                      //                                   TextPosition(
                                                      //                                       offset: provider
                                                      //                                           .focSelectedCountCT
                                                      //                                           .text
                                                      //                                           .length),
                                                      //                                 );
                                                      //                                 provider.setSoldFocCount(
                                                      //                                     widget.customerData);
                                                      //                               },
                                                      onTap: () {
                                                        final current =
                                                            int.tryParse(provider
                                                                    .focSelectedCountCT
                                                                    .text) ??
                                                                0;

                                                        // ← include extraRequestedCount in max
                                                        final int maxAllowedFoc = (widget
                                                                    .customerData
                                                                    .approvedFocBottles +
                                                                (widget.customerData
                                                                        .extraRequestedCount ??
                                                                    0)) -
                                                            provider
                                                                .lostFocQuantity;

                                                        if (current >=
                                                                maxAllowedFoc &&
                                                            maxAllowedFoc > 0) {
                                                          // ← added maxAllowedFoc > 0
                                                          if (provider
                                                                  .lostFocQuantity >
                                                              0) {
                                                            showWarningSnackBar(
                                                                context,
                                                                '⚠️ ${provider.lostFocQuantity} FOC bottle(s) marked as lost');
                                                          }
                                                          return;
                                                        }

                                                        final newValue =
                                                            current + 1;

                                                        provider
                                                            .setFocSelectedCount(
                                                          newValue,
                                                          widget.customerData
                                                              .approvedFocBottles,
                                                          widget.customerData
                                                                  .extraRequestedCount ??
                                                              0,
                                                          context,
                                                          activeDsr: widget
                                                              .customerData
                                                              .dsrBottles,
                                                        );

                                                        provider.focSelectedCountCT
                                                                .selection =
                                                            TextSelection
                                                                .fromPosition(
                                                          TextPosition(
                                                              offset: provider
                                                                  .focSelectedCountCT
                                                                  .text
                                                                  .length),
                                                        );
                                                        provider.setSoldFocCount(
                                                            widget
                                                                .customerData);
                                                      },
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              15),
                                                      child: const CircleAvatar(
                                                        radius: 15,
                                                        backgroundColor:
                                                            blueF3FF,
                                                        child: Icon(
                                                            CupertinoIcons.plus,
                                                            color: blue3F9D,
                                                            size: 18),
                                                      ),
                                                    ),
                                                  ],
                                                );
                                              },
                                            )
                                          : Row(
                                              children: [
                                                Consumer<SalesManProvider>(
                                                  builder: (context3, provider,
                                                      child) {
                                                    return Container(
                                                      width: 80,
                                                      height: 30,
                                                      alignment:
                                                          Alignment.center,
                                                      decoration: BoxDecoration(
                                                        border: Border.all(
                                                            color: Colors
                                                                .grey.shade300),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(4),
                                                      ),
                                                      child: TextFormField(
                                                        style: const TextStyle(
                                                          color: Colors
                                                              .black, // <-- Change text color here
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        ),
                                                        enabled: false,
                                                        controller: provider
                                                            .focSelectedCountCT,
                                                        textAlign:
                                                            TextAlign.center,
                                                        keyboardType:
                                                            TextInputType
                                                                .number,
                                                        onChanged: (value) {
                                                          if (value.isEmpty) {
                                                            provider
                                                                .focSelectedCountCT
                                                                .text = '0';
                                                            provider.focSelectedCountCT
                                                                    .selection =
                                                                TextSelection
                                                                    .fromPosition(
                                                              TextPosition(
                                                                  offset: provider
                                                                      .focSelectedCountCT
                                                                      .text
                                                                      .length),
                                                            );
                                                            provider
                                                                .setFocSelectedCount(
                                                              0,
                                                              widget
                                                                  .customerData
                                                                  .approvedFocBottles,
                                                              widget.customerData
                                                                      .extraRequestedCount ??
                                                                  0,
                                                              context,
                                                              activeDsr: widget
                                                                  .customerData
                                                                  .dsrBottles,
                                                            );
                                                            return;
                                                          }

                                                          final newVal =
                                                              int.tryParse(
                                                                  value);

                                                          if (newVal == null ||
                                                              newVal < 0) {
                                                            provider
                                                                .focSelectedCountCT
                                                                .text = '0';
                                                            provider.focSelectedCountCT
                                                                    .selection =
                                                                TextSelection
                                                                    .fromPosition(
                                                              TextPosition(
                                                                  offset: provider
                                                                      .focSelectedCountCT
                                                                      .text
                                                                      .length),
                                                            );
                                                            provider
                                                                .setFocSelectedCount(
                                                              0,
                                                              widget
                                                                  .customerData
                                                                  .approvedFocBottles,
                                                              widget.customerData
                                                                      .extraRequestedCount ??
                                                                  0,
                                                              context,
                                                              activeDsr: widget
                                                                  .customerData
                                                                  .dsrBottles,
                                                            );
                                                            return;
                                                          }

                                                          provider
                                                              .setFocSelectedCount(
                                                            newVal,
                                                            widget.customerData
                                                                .approvedFocBottles,
                                                            widget.customerData
                                                                    .extraRequestedCount ??
                                                                0,
                                                            context,
                                                            activeDsr: widget
                                                                .customerData
                                                                .dsrBottles,
                                                          );
                                                          provider.setSoldFocCount(
                                                              widget
                                                                  .customerData);
                                                        },
                                                        decoration:
                                                            const InputDecoration(
                                                          isDense: true,
                                                          contentPadding:
                                                              EdgeInsets.zero,
                                                          border:
                                                              InputBorder.none,
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                ),
                                                SizedBox(
                                                  width: width * 0.1,
                                                )
                                              ],
                                            ),
                                    ],
                                  ),
                                ),
                        widget.customerData.isPetBottleCustomer == "YES" &&
                                salesmanPro.isViewMoreFiveSalesDetails == false
                            ? const SizedBox.shrink()
                            : sizedBoxHT20,
                        if ((widget.customerData.approvedMarketingFocBottles ??
                                    0) >
                                0 ||
                            (widget.customerData.extraRequestedMFOCCount ?? 0) >
                                0)
                          widget.customerData.isPetBottleCustomer == "YES" &&
                                  salesmanPro.isViewMoreFiveSalesDetails ==
                                      false
                              ? const SizedBox.shrink()
                              : Padding(
                                  padding: const EdgeInsets.only(top: 20),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          const Icon(
                                            CupertinoIcons.tag,
                                            size: 24,
                                            color: black0000,
                                          ),
                                          const SizedBox(
                                            width: 10,
                                          ),
                                          Text_Widget(
                                            text: "M-FOC",
                                            fontSize: 14,
                                            fontweight: wt600,
                                            color: black0000,
                                          ),
                                        ],
                                      ),
                                      (widget.customerData
                                                      .approvedMarketingFocBottles ??
                                                  0) >
                                              0
                                          ? Consumer<SalesManProvider>(
                                              builder:
                                                  (context3, provider, child) {
                                                return Row(
                                                  children: [
                                                    /// -------------------- MINUS BUTTON --------------------
                                                    InkWell(
                                                      onTap: () async {
                                                        final current =
                                                            int.tryParse(provider
                                                                    .mFocSelectedCountCT
                                                                    .text) ??
                                                                0;
                                                        final newValue =
                                                            current - 1;

                                                        provider
                                                            .setMFocSelectedCount(
                                                          newValue,
                                                          widget.customerData
                                                                  .approvedMarketingFocBottles ??
                                                              0,
                                                          widget.customerData
                                                                  .extraRequestedMFOCCount ??
                                                              0,
                                                          context,
                                                        );

                                                        provider.mFocSelectedCountCT
                                                                .selection =
                                                            TextSelection
                                                                .fromPosition(
                                                          TextPosition(
                                                              offset: provider
                                                                  .mFocSelectedCountCT
                                                                  .text
                                                                  .length),
                                                        );

                                                        provider.setSoldMFocCount(
                                                            widget
                                                                .customerData);
                                                      },
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              15),
                                                      child: const CircleAvatar(
                                                        radius: 15,
                                                        backgroundColor:
                                                            blueF3FF,
                                                        child: Icon(
                                                            CupertinoIcons
                                                                .minus,
                                                            color: blue3F9D,
                                                            size: 18),
                                                      ),
                                                    ),

                                                    const SizedBox(width: 8),

                                                    /// -------------------- TEXT INPUT BOX --------------------
                                                    Container(
                                                      width: 80,
                                                      height: 30,
                                                      alignment:
                                                          Alignment.center,
                                                      decoration: BoxDecoration(
                                                        border: Border.all(
                                                            color: Colors
                                                                .grey.shade300),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(4),
                                                      ),
                                                      child: TextFormField(
                                                        controller: provider
                                                            .mFocSelectedCountCT, // TODO: wire up in next phase
                                                        textAlign:
                                                            TextAlign.center,
                                                        keyboardType:
                                                            TextInputType
                                                                .number,
                                                        onChanged: (value) {
                                                          // ✅ Let user clear the field freely while typing — don't snap yet
                                                          if (value.isEmpty)
                                                            return;

                                                          final newVal =
                                                              int.tryParse(
                                                                  value);

                                                          // ✅ Ignore non-numeric mid-type input silently
                                                          if (newVal == null)
                                                            return;

                                                          provider
                                                              .setMFocSelectedCount(
                                                            newVal,
                                                            widget.customerData
                                                                    .approvedMarketingFocBottles ??
                                                                0,
                                                            widget.customerData
                                                                    .extraRequestedMFOCCount ??
                                                                0,
                                                            context,
                                                          );
                                                          provider.setSoldMFocCount(
                                                              widget
                                                                  .customerData);
                                                        },

                                                        // ✅ Enforce min boundary only when user finishes typing
                                                        onEditingComplete: () {
                                                          final current = int
                                                              .tryParse(provider
                                                                  .mFocSelectedCountCT
                                                                  .text);

                                                          if (current == null ||
                                                              current <
                                                                  (widget.customerData
                                                                          .extraRequestedMFOCCount ??
                                                                      0)) {
                                                            provider
                                                                .setMFocSelectedCount(
                                                              widget.customerData
                                                                      .extraRequestedMFOCCount ??
                                                                  0,
                                                              widget.customerData
                                                                      .approvedMarketingFocBottles ??
                                                                  0,
                                                              widget.customerData
                                                                      .extraRequestedMFOCCount ??
                                                                  0,
                                                              context,
                                                            );
                                                          }

                                                          provider.setSoldMFocCount(
                                                              widget
                                                                  .customerData);
                                                          FocusScope.of(context)
                                                              .unfocus();
                                                        },
                                                        decoration:
                                                            const InputDecoration(
                                                          isDense: true,
                                                          contentPadding:
                                                              EdgeInsets.zero,
                                                          border:
                                                              InputBorder.none,
                                                        ),
                                                      ),
                                                    ),

                                                    const SizedBox(width: 8),

                                                    /// -------------------- PLUS BUTTON --------------------
                                                    InkWell(
                                                      onTap: () {
                                                        final current =
                                                            int.tryParse(provider
                                                                    .mFocSelectedCountCT
                                                                    .text) ??
                                                                0;
                                                        final newValue =
                                                            current + 1;

                                                        provider
                                                            .setMFocSelectedCount(
                                                          newValue,
                                                          widget.customerData
                                                                  .approvedMarketingFocBottles ??
                                                              0,
                                                          widget.customerData
                                                                  .extraRequestedMFOCCount ??
                                                              0,
                                                          context,
                                                        );

                                                        provider.mFocSelectedCountCT
                                                                .selection =
                                                            TextSelection
                                                                .fromPosition(
                                                          TextPosition(
                                                              offset: provider
                                                                  .mFocSelectedCountCT
                                                                  .text
                                                                  .length),
                                                        );

                                                        provider.setSoldMFocCount(
                                                            widget
                                                                .customerData);
                                                      },
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              15),
                                                      child: const CircleAvatar(
                                                        radius: 15,
                                                        backgroundColor:
                                                            blueF3FF,
                                                        child: Icon(
                                                            CupertinoIcons.plus,
                                                            color: blue3F9D,
                                                            size: 18),
                                                      ),
                                                    ),
                                                  ],
                                                );
                                              },
                                            )
                                          : Row(
                                              children: [
                                                Consumer<SalesManProvider>(
                                                  builder: (context3, provider,
                                                      child) {
                                                    return Container(
                                                      width: 80,
                                                      height: 30,
                                                      alignment:
                                                          Alignment.center,
                                                      decoration: BoxDecoration(
                                                        border: Border.all(
                                                            color: Colors
                                                                .grey.shade300),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(4),
                                                      ),
                                                      child: TextFormField(
                                                        style: const TextStyle(
                                                          color: Colors.black,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        ),
                                                        enabled: false,
                                                        controller: provider
                                                            .mFocSelectedCountCT, // TODO: wire up in next phase
                                                        textAlign:
                                                            TextAlign.center,
                                                        keyboardType:
                                                            TextInputType
                                                                .number,
                                                        onChanged: (value) {
                                                          // TODO: add logic in next phase
                                                        },
                                                        decoration:
                                                            const InputDecoration(
                                                          isDense: true,
                                                          contentPadding:
                                                              EdgeInsets.zero,
                                                          border:
                                                              InputBorder.none,
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                ),
                                                SizedBox(width: width * 0.1),
                                              ],
                                            ),
                                    ],
                                  ),
                                ),
                        Consumer<SalesManProvider>(
                          builder: (context34, salesmanPro, child) {
                            return salesmanPro.fiveGallonReturnFoc > 0
                                ? widget.customerData.isPetBottleCustomer ==
                                            "YES" &&
                                        salesmanPro
                                                .isViewMoreFiveSalesDetails ==
                                            false
                                    ? const SizedBox.shrink()
                                    : Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          const Row(
                                            children: [
                                              Icon(
                                                CupertinoIcons.tag,
                                                size: 24,
                                                color: black0000,
                                              ),
                                              SizedBox(width: 12),
                                              Text(
                                                'FOC Return',
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.only(
                                                right: 38),
                                            child: Container(
                                              width: 80,
                                              height: 30,
                                              alignment: Alignment.center,
                                              decoration: BoxDecoration(
                                                // border: Border.all(
                                                //     color: Colors.grey.shade300),
                                                borderRadius:
                                                    BorderRadius.circular(4),
                                              ),
                                              child: Text_Widget(
                                                text: salesmanPro
                                                    .fiveGallonReturnFoc
                                                    .toString(),
                                                fontweight: FontWeight.w500,
                                                fontSize: 16,
                                              ),
                                            ),
                                          ),
                                        ],
                                      )
                                : const SizedBox.shrink();
                          },
                        ),
                        widget.customerData.isPetBottleCustomer == "YES" &&
                                salesmanPro.isViewMoreFiveSalesDetails == false
                            ? const SizedBox.shrink()
                            : const Divider(
                                color: grey9B9B,
                                thickness: 1,
                              ),
                        widget.customerData.isPetBottleCustomer == "YES" &&
                                salesmanPro.isViewMoreFiveSalesDetails == false
                            ? const SizedBox.shrink()
                            : Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text_Widget(
                                    text: 'Total Price',
                                    fontSize: font14,
                                    fontweight: wt600,
                                  ),
                                  Consumer<SalesManProvider>(
                                      builder: (context23, salesManPro, child) {
                                    return Text_Widget(
                                      text:
                                          "${widget.customerData.customerPrice * (salesManPro.dsrSaleCount)} AED",
                                      fontSize: font16,
                                      fontweight: wt600,
                                      color: blue3F9D,
                                    );
                                  }),
                                ],
                              )
                      ],
                    ),
                  ),
                  sizedBoxHT16,
                  Consumer<SalesmenHomescreenProvider>(
                    builder: (context, salesDetailsProvider, child) {
                      return Column(
                        children: [
                          salesDetailsProvider.is220mlServiceAgreeSelected ==
                                  true
                              ? Padding(
                                  padding: const EdgeInsets.only(bottom: 16.0),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 13),
                                    decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      borderRadius: BorderRadius.circular(24),
                                    ),
                                    child: Column(
                                      children: [
                                        sizedBoxHT10,
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text_Widget(
                                              text: '200 ml x 1 Carton',
                                              fontSize: font16,
                                              fontweight: wt500,
                                              color: blue3F9D,
                                            ),
                                            const Spacer(),
                                            Text_Widget(
                                              text: '3 AED',
                                              fontSize: font16,
                                              fontweight: wt500,
                                              color: blue3F9D,
                                            ),
                                            IconButton(
                                                onPressed: () {
                                                  salesDetailsProvider
                                                      .unSelect220mlServiceAgree();
                                                },
                                                icon: const Icon(Icons.close))
                                          ],
                                        ),
                                        sizedBoxHT20,
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            SizedBox(
                                              width: width / 3.7,
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceAround,
                                                children: [
                                                  const Icon(
                                                    CupertinoIcons.tag,
                                                    size: 24,
                                                    color: black0000,
                                                  ),
                                                  Text_Widget(
                                                    text: "Sales",
                                                    fontSize: font16,
                                                    fontweight: wt600,
                                                  ),
                                                ],
                                              ),
                                            ),
                                            SizedBox(
                                              width: width / 3.4,
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  InkWell(
                                                    onTap: salesDetailsProvider
                                                        .decrement220mlServiceAgreeSale,
                                                    child: const CircleAvatar(
                                                      radius: 15,
                                                      backgroundColor: blueF3FF,
                                                      child: Icon(
                                                        CupertinoIcons.minus,
                                                        color: blue3F9D,
                                                        size: 18,
                                                      ),
                                                    ),
                                                  ),
                                                  Text_Widget(
                                                    text: salesDetailsProvider
                                                        .serviceAgreeCount
                                                        .toString(),
                                                    fontSize: font22,
                                                    fontweight: wt500,
                                                  ),
                                                  InkWell(
                                                    onTap: salesDetailsProvider
                                                        .incrementServiceAgree,
                                                    child: const CircleAvatar(
                                                      radius: 15,
                                                      backgroundColor: blueF3FF,
                                                      child: Icon(
                                                        CupertinoIcons.plus,
                                                        color: blue3F9D,
                                                        size: 18,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        sizedBoxHT20,
                                        const Divider(
                                          color: grey9B9B,
                                          thickness: 1,
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceAround,
                                          children: <Widget>[
                                            Transform.scale(
                                              scale: 1.3,
                                              child: Radio<String>(
                                                value: 'One Time',
                                                activeColor: blue3F9D,
                                                groupValue: salesDetailsProvider
                                                    .serviceAgreeValue,
                                                onChanged: salesDetailsProvider
                                                    .setServiceAgreeValue,
                                              ),
                                            ),
                                            Text_Widget(
                                              text: 'One Time',
                                              fontSize: font14,
                                              fontweight: wt600,
                                            ),
                                            Transform.scale(
                                              scale: 1.3,
                                              child: Radio<String>(
                                                value: 'Weekly',
                                                activeColor: blue3F9D,
                                                groupValue: salesDetailsProvider
                                                    .serviceAgreeValue,
                                                onChanged: salesDetailsProvider
                                                    .setServiceAgreeValue,
                                              ),
                                            ),
                                            Text_Widget(
                                              text: 'Weekly',
                                              fontSize: font14,
                                              fontweight: wt600,
                                            ),
                                            Transform.scale(
                                              scale: 1.3,
                                              child: Radio<String>(
                                                value: 'Monthly',
                                                activeColor: blue3F9D,
                                                groupValue: salesDetailsProvider
                                                    .serviceAgreeValue,
                                                onChanged: salesDetailsProvider
                                                    .setServiceAgreeValue,
                                              ),
                                            ),
                                            Text_Widget(
                                              text: 'Monthly',
                                              fontSize: font14,
                                              fontweight: wt600,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                              : const SizedBox(),
                          salesDetailsProvider.is300mlServiceAgreeSelected ==
                                  true
                              ? Padding(
                                  padding: const EdgeInsets.only(bottom: 16.0),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 13),
                                    decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      borderRadius: BorderRadius.circular(24),
                                    ),
                                    child: Column(
                                      children: [
                                        sizedBoxHT10,
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text_Widget(
                                              text: "330 ml x 24 Pcs",
                                              fontSize: font16,
                                              fontweight: wt500,
                                              color: blue3F9D,
                                            ),
                                            const Spacer(),
                                            Text_Widget(
                                              text: '3 AED',
                                              fontSize: font16,
                                              fontweight: wt500,
                                              color: blue3F9D,
                                            ),
                                            IconButton(
                                                onPressed: () {
                                                  salesDetailsProvider
                                                      .unSelect300mlServiceAgree();
                                                },
                                                icon: const Icon(Icons.close))
                                          ],
                                        ),
                                        sizedBoxHT20,
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            SizedBox(
                                              width: width / 3.7,
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceAround,
                                                children: [
                                                  const Icon(
                                                    CupertinoIcons.tag,
                                                    size: 24,
                                                    color: black0000,
                                                  ),
                                                  Text_Widget(
                                                    text: "Sales",
                                                    fontSize: font16,
                                                    fontweight: wt600,
                                                  ),
                                                ],
                                              ),
                                            ),
                                            SizedBox(
                                              width: width / 3.4,
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  InkWell(
                                                    onTap: salesDetailsProvider
                                                        .decrementServiceAgree300ml,
                                                    child: const CircleAvatar(
                                                      radius: 15,
                                                      backgroundColor: blueF3FF,
                                                      child: Icon(
                                                        CupertinoIcons.minus,
                                                        color: blue3F9D,
                                                        size: 18,
                                                      ),
                                                    ),
                                                  ),
                                                  Text_Widget(
                                                    text: salesDetailsProvider
                                                        .serviceAgree300mlCount
                                                        .toString(),
                                                    fontSize: font22,
                                                    fontweight: wt500,
                                                  ),
                                                  InkWell(
                                                    onTap: salesDetailsProvider
                                                        .incrementServiceAgree300ml,
                                                    child: const CircleAvatar(
                                                      radius: 15,
                                                      backgroundColor: blueF3FF,
                                                      child: Icon(
                                                        CupertinoIcons.plus,
                                                        color: blue3F9D,
                                                        size: 18,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        sizedBoxHT20,
                                        const Divider(
                                          color: grey9B9B,
                                          thickness: 1,
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceAround,
                                          children: <Widget>[
                                            Transform.scale(
                                              scale: 1.3,
                                              child: Radio<String>(
                                                value: 'One Time',
                                                activeColor: blue3F9D,
                                                groupValue: salesDetailsProvider
                                                    .serviceAgree300mlValue,
                                                onChanged: salesDetailsProvider
                                                    .setServiceAgree300mlValue,
                                              ),
                                            ),
                                            Text_Widget(
                                              text: 'One Time',
                                              fontSize: font14,
                                              fontweight: wt600,
                                            ),
                                            Transform.scale(
                                              scale: 1.3,
                                              child: Radio<String>(
                                                value: 'Weekly',
                                                activeColor: blue3F9D,
                                                groupValue: salesDetailsProvider
                                                    .serviceAgree300mlValue,
                                                onChanged: salesDetailsProvider
                                                    .setServiceAgree300mlValue,
                                              ),
                                            ),
                                            Text_Widget(
                                              text: 'Weekly',
                                              fontSize: font14,
                                              fontweight: wt600,
                                            ),
                                            Transform.scale(
                                              scale: 1.3,
                                              child: Radio<String>(
                                                value: 'Monthly',
                                                activeColor: blue3F9D,
                                                groupValue: salesDetailsProvider
                                                    .serviceAgree300mlValue,
                                                onChanged: salesDetailsProvider
                                                    .setServiceAgree300mlValue,
                                              ),
                                            ),
                                            Text_Widget(
                                              text: 'Monthly',
                                              fontSize: font14,
                                              fontweight: wt600,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                              : const SizedBox(),
                          salesDetailsProvider.is500mlServiceAgreeSelected ==
                                  true
                              ? Padding(
                                  padding: const EdgeInsets.only(bottom: 16.0),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 13),
                                    decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      borderRadius: BorderRadius.circular(24),
                                    ),
                                    child: Column(
                                      children: [
                                        sizedBoxHT10,
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text_Widget(
                                              text: '500 ml x 24 Pcs',
                                              fontSize: font16,
                                              fontweight: wt500,
                                              color: blue3F9D,
                                            ),
                                            const Spacer(),
                                            Text_Widget(
                                              text: '3 AED',
                                              fontSize: font16,
                                              fontweight: wt500,
                                              color: blue3F9D,
                                            ),
                                            IconButton(
                                                onPressed: () {
                                                  salesDetailsProvider
                                                      .unSelect500mlServiceAgree();
                                                },
                                                icon: const Icon(Icons.close))
                                          ],
                                        ),
                                        sizedBoxHT20,
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            SizedBox(
                                              width: width / 3.7,
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceAround,
                                                children: [
                                                  const Icon(
                                                    CupertinoIcons.tag,
                                                    size: 24,
                                                    color: black0000,
                                                  ),
                                                  Text_Widget(
                                                    text: "Sales",
                                                    fontSize: font16,
                                                    fontweight: wt600,
                                                  ),
                                                ],
                                              ),
                                            ),
                                            SizedBox(
                                              width: width / 3.4,
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  InkWell(
                                                    onTap: salesDetailsProvider
                                                        .decrementServiceAgree500ml,
                                                    child: const CircleAvatar(
                                                      radius: 15,
                                                      backgroundColor: blueF3FF,
                                                      child: Icon(
                                                        CupertinoIcons.minus,
                                                        color: blue3F9D,
                                                        size: 18,
                                                      ),
                                                    ),
                                                  ),
                                                  Text_Widget(
                                                    text: salesDetailsProvider
                                                        .serviceAgree500mlCount
                                                        .toString(),
                                                    fontSize: font22,
                                                    fontweight: wt500,
                                                  ),
                                                  InkWell(
                                                    onTap: salesDetailsProvider
                                                        .incrementServiceAgree500ml,
                                                    child: const CircleAvatar(
                                                      radius: 15,
                                                      backgroundColor: blueF3FF,
                                                      child: Icon(
                                                        CupertinoIcons.plus,
                                                        color: blue3F9D,
                                                        size: 18,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        sizedBoxHT20,
                                        const Divider(
                                          color: grey9B9B,
                                          thickness: 1,
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceAround,
                                          children: <Widget>[
                                            Transform.scale(
                                              scale: 1.3,
                                              child: Radio<String>(
                                                value: 'One Time',
                                                activeColor: blue3F9D,
                                                groupValue: salesDetailsProvider
                                                    .serviceAgree500mlValue,
                                                onChanged: salesDetailsProvider
                                                    .setServiceAgree500mlValue,
                                              ),
                                            ),
                                            Text_Widget(
                                              text: 'One Time',
                                              fontSize: font14,
                                              fontweight: wt600,
                                            ),
                                            Transform.scale(
                                              scale: 1.3,
                                              child: Radio<String>(
                                                value: 'Weekly',
                                                activeColor: blue3F9D,
                                                groupValue: salesDetailsProvider
                                                    .serviceAgree500mlValue,
                                                onChanged: salesDetailsProvider
                                                    .setServiceAgree500mlValue,
                                              ),
                                            ),
                                            Text_Widget(
                                              text: 'Weekly',
                                              fontSize: font14,
                                              fontweight: wt600,
                                            ),
                                            Transform.scale(
                                              scale: 1.3,
                                              child: Radio<String>(
                                                value: 'Monthly',
                                                activeColor: blue3F9D,
                                                groupValue: salesDetailsProvider
                                                    .serviceAgree500mlValue,
                                                onChanged: salesDetailsProvider
                                                    .setServiceAgree500mlValue,
                                              ),
                                            ),
                                            Text_Widget(
                                              text: 'Monthly',
                                              fontSize: font14,
                                              fontweight: wt600,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                              : const SizedBox(),
                          salesDetailsProvider.is1LServiceAgreeSelected == true
                              ? Padding(
                                  padding: const EdgeInsets.only(bottom: 16.0),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 13),
                                    decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      borderRadius: BorderRadius.circular(24),
                                    ),
                                    child: Column(
                                      children: [
                                        sizedBoxHT10,
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text_Widget(
                                              text: '1.5 Ltr x 12 Pcs',
                                              fontSize: font16,
                                              fontweight: wt500,
                                              color: blue3F9D,
                                            ),
                                            const Spacer(),
                                            Text_Widget(
                                              text: '3 AED',
                                              fontSize: font16,
                                              fontweight: wt500,
                                              color: blue3F9D,
                                            ),
                                            IconButton(
                                                onPressed: () {
                                                  salesDetailsProvider
                                                      .unSelect1LServiceAgree();
                                                },
                                                icon: const Icon(Icons.close))
                                          ],
                                        ),
                                        sizedBoxHT20,
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            SizedBox(
                                              width: width / 3.7,
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceAround,
                                                children: [
                                                  const Icon(
                                                    CupertinoIcons.tag,
                                                    size: 24,
                                                    color: black0000,
                                                  ),
                                                  Text_Widget(
                                                    text: "Sales",
                                                    fontSize: font16,
                                                    fontweight: wt600,
                                                  ),
                                                ],
                                              ),
                                            ),
                                            SizedBox(
                                              width: width / 3.4,
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  InkWell(
                                                    onTap: salesDetailsProvider
                                                        .decrementServiceAgree1L,
                                                    child: const CircleAvatar(
                                                      radius: 15,
                                                      backgroundColor: blueF3FF,
                                                      child: Icon(
                                                        CupertinoIcons.minus,
                                                        color: blue3F9D,
                                                        size: 18,
                                                      ),
                                                    ),
                                                  ),
                                                  Text_Widget(
                                                    text: salesDetailsProvider
                                                        .serviceAgree1LCount
                                                        .toString(),
                                                    fontSize: font22,
                                                    fontweight: wt500,
                                                  ),
                                                  InkWell(
                                                    onTap: salesDetailsProvider
                                                        .incrementServiceAgree1L,
                                                    child: const CircleAvatar(
                                                      radius: 15,
                                                      backgroundColor: blueF3FF,
                                                      child: Icon(
                                                        CupertinoIcons.plus,
                                                        color: blue3F9D,
                                                        size: 18,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        sizedBoxHT20,
                                        const Divider(
                                          color: grey9B9B,
                                          thickness: 1,
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceAround,
                                          children: <Widget>[
                                            Transform.scale(
                                              scale: 1.3,
                                              child: Radio<String>(
                                                value: 'One Time',
                                                activeColor: blue3F9D,
                                                groupValue: salesDetailsProvider
                                                    .serviceAgree1LValue,
                                                onChanged: salesDetailsProvider
                                                    .setServiceAgree1LValue,
                                              ),
                                            ),
                                            Text_Widget(
                                              text: 'One Time',
                                              fontSize: font14,
                                              fontweight: wt600,
                                            ),
                                            Transform.scale(
                                              scale: 1.3,
                                              child: Radio<String>(
                                                value: 'Weekly',
                                                activeColor: blue3F9D,
                                                groupValue: salesDetailsProvider
                                                    .serviceAgree1LValue,
                                                onChanged: salesDetailsProvider
                                                    .setServiceAgree1LValue,
                                              ),
                                            ),
                                            Text_Widget(
                                              text: 'Weekly',
                                              fontSize: font14,
                                              fontweight: wt600,
                                            ),
                                            Transform.scale(
                                              scale: 1.3,
                                              child: Radio<String>(
                                                value: 'Monthly',
                                                activeColor: blue3F9D,
                                                groupValue: salesDetailsProvider
                                                    .serviceAgree1LValue,
                                                onChanged: salesDetailsProvider
                                                    .setServiceAgree1LValue,
                                              ),
                                            ),
                                            Text_Widget(
                                              text: 'Monthly',
                                              fontSize: font14,
                                              fontweight: wt600,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                              : const SizedBox(),
                        ],
                      );
                    },
                  ),
                  sizedBoxHT16,
                  Consumer<SalesManProvider>(
                      builder: (context33, salesmanPro, child) {
                    return ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount:
                            salesmanPro.getSelectedProductsItems().length,
                        itemBuilder: (BuildContext context, int index) {
                          var item =
                              salesmanPro.getSelectedProductsItems()[index];
                          return Padding(
                              padding: const EdgeInsets.only(bottom: 16.0),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 13),
                                decoration: BoxDecoration(
                                  color: whiteFFFF,
                                  borderRadius: BorderRadius.circular(24),
                                ),
                                child: Column(
                                  children: [
                                    sizedBoxHT10,
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: Text_Widget(
                                            text: item.productName,
                                            fontSize: font16,
                                            fontweight: wt500,
                                            color: blue3F9D,
                                          ),
                                        ),
                                        const Spacer(),
                                        Text_Widget(
                                          text: '${item.price} AED',
                                          fontSize: font16,
                                          fontweight: wt500,
                                          color: blue3F9D,
                                        ),
                                        IconButton(
                                            onPressed: () {
                                              salesmanPro
                                                  .removeProductFromList(item);
                                              salesmanPro
                                                  .salesDetailsGrandTotalSum(
                                                      widget.customerData);
                                              salesmanPro
                                                  .clearPaymentSelections();
                                              salesmanPro
                                                  .revalidatePaymentAmounts(
                                                      context,
                                                      widget.customerData,
                                                      widget.fromWhere);
                                            },
                                            icon: const Icon(Icons.close))
                                      ],
                                    ),
                                    sizedBoxHT20,
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        SizedBox(
                                            width: width / 3.7,
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceAround,
                                              children: [
                                                const Icon(
                                                  CupertinoIcons.tag,
                                                  size: 24,
                                                  color: black0000,
                                                ),
                                                Text_Widget(
                                                  text: "Sales",
                                                  fontSize: font16,
                                                  fontweight: wt600,
                                                ),
                                              ],
                                            )),
                                        SizedBox(
                                          width: width / 2.80,
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Consumer<SalesManProvider>(
                                                  builder: (context58,
                                                      salesmanPro, child) {
                                                return InkWell(
                                                  onTap: () async {
                                                    List<String> staffRouteId =
                                                        [];

                                                    if (widget.newfrom ==
                                                        'SALES_EXECUTIVE') {
                                                      // It returns a String → convert to List<String>
                                                      final selectedId =
                                                          await PrefsHelper
                                                              .getSelectedId(); // String
                                                      staffRouteId = [
                                                        selectedId
                                                      ];
                                                    } else {
                                                      final prefs =
                                                          await SharedPreferences
                                                              .getInstance();
                                                      staffRouteId =
                                                          prefs.getStringList(
                                                                  'routeId') ??
                                                              [];
                                                    }

                                                    await salesmanPro
                                                        .decrementProduct(
                                                            context,
                                                            item,
                                                            staffRouteId);

                                                    salesmanPro
                                                        .salesDetailsGrandTotalSum(
                                                            widget
                                                                .customerData);
                                                    salesmanPro
                                                        .clearPaymentSelections();
                                                    salesmanPro
                                                        .revalidatePaymentAmounts(
                                                            context,
                                                            widget.customerData,
                                                            widget.fromWhere);
                                                  },
                                                  child: const CircleAvatar(
                                                    radius: 15,
                                                    backgroundColor: blueF3FF,
                                                    child: Icon(
                                                      CupertinoIcons.minus,
                                                      color: blue3F9D,
                                                      size: 18,
                                                    ),
                                                  ),
                                                );
                                              }),
                                              Consumer<SalesManProvider>(
                                                  builder: (context58,
                                                      salesmanPro, child) {
                                                // if (item.productSaleQuantity.text != item.salesCount.toString()) {
                                                //   item.productSaleQuantity.value = TextEditingValue(
                                                //     text: item.salesCount.toString(),
                                                //     selection: TextSelection.collapsed(offset: item.salesCount.toString().length),
                                                //   );
                                                // }
                                                return Container(
                                                  key: ValueKey(
                                                      'sales_${item.productId}'),
                                                  width: 70,
                                                  height: 30,
                                                  alignment: Alignment.center,
                                                  decoration: BoxDecoration(
                                                    border: Border.all(
                                                        color: Colors
                                                            .grey.shade300),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            4),
                                                  ),
                                                  child: TextFormField(
                                                    key: ValueKey(
                                                      'field_${item.productId}',
                                                    ),
                                                    controller: item
                                                        .productSaleQuantity,
                                                    textAlign: TextAlign.center,
                                                    keyboardType:
                                                        TextInputType.number,
                                                    onChanged: (value) async {
                                                      item.removalDebounce
                                                          ?.cancel();

                                                      if (value.isEmpty) {
                                                        item.removalDebounce =
                                                            Timer(
                                                                const Duration(
                                                                    milliseconds:
                                                                        1200),
                                                                () {
                                                          item.salesCount = 0;
                                                          item.isSelected =
                                                              false;
                                                          salesmanPro
                                                              .salesDetailsGrandTotalSum(
                                                                  widget
                                                                      .customerData);
                                                          salesmanPro
                                                              .clearPaymentSelections();
                                                          salesmanPro
                                                              .revalidatePaymentAmounts(
                                                                  context,
                                                                  widget
                                                                      .customerData,
                                                                  widget
                                                                      .fromWhere);
                                                          salesmanPro
                                                              .notifyListeners();
                                                        });
                                                        return;
                                                      }

                                                      final newCount =
                                                          int.tryParse(value);
                                                      if (newCount == null ||
                                                          newCount < 0) return;

                                                      item.removalDebounce =
                                                          Timer(
                                                              const Duration(
                                                                  milliseconds:
                                                                      1500),
                                                              () async {
                                                        List<String>
                                                            staffRouteId = [];
                                                        if (widget.newfrom ==
                                                            'SALES_EXECUTIVE') {
                                                          final selectedId =
                                                              await PrefsHelper
                                                                  .getSelectedId();
                                                          staffRouteId = [
                                                            selectedId
                                                          ];
                                                        } else {
                                                          final prefs =
                                                              await SharedPreferences
                                                                  .getInstance();
                                                          staffRouteId = prefs
                                                                  .getStringList(
                                                                      'routeId') ??
                                                              [];
                                                          if (staffRouteId
                                                              .isEmpty) {
                                                            showWarningSnackBar(
                                                                context,
                                                                '⚠️ Route ID not found');
                                                            return;
                                                          }
                                                        }

                                                        final availableStock =
                                                            await salesmanPro
                                                                .getStockCount(
                                                          staffRouteId[0],
                                                          item.productId,
                                                        );

                                                        if (newCount <=
                                                            availableStock) {
                                                          item.salesCount =
                                                              newCount;
                                                          if (item.salesCount >
                                                              0)
                                                            item.isSelected =
                                                                true;
                                                          salesmanPro
                                                              .salesDetailsGrandTotalSum(
                                                                  widget
                                                                      .customerData);
                                                          salesmanPro
                                                              .clearPaymentSelections();
                                                        } else {
                                                          item.productSaleQuantity
                                                                  .text =
                                                              availableStock
                                                                  .toString();
                                                          salesmanPro
                                                              .updateValidatedCount(
                                                                  item,
                                                                  availableStock);
                                                          salesmanPro
                                                              .salesDetailsGrandTotalSum(
                                                                  widget
                                                                      .customerData);
                                                          showWarningSnackBar(
                                                              context,
                                                              '⚠️ Only $availableStock items available in stock');
                                                        }
                                                        salesmanPro
                                                            .notifyListeners();
                                                      });
                                                    },
                                                    decoration:
                                                        const InputDecoration(
                                                      isDense: true,
                                                      contentPadding:
                                                          EdgeInsets.zero,
                                                      border: InputBorder.none,
                                                    ),
                                                  ),
                                                );
                                              }),
                                              Consumer<SalesManProvider>(
                                                  builder: (context58,
                                                      salesmanPro, child) {
                                                return InkWell(
                                                  onTap: () async {
                                                    List<String> staffRouteId =
                                                        [];

                                                    if (widget.newfrom ==
                                                        'SALES_EXECUTIVE') {
                                                      // It returns a String → convert to List<String>
                                                      final selectedId =
                                                          await PrefsHelper
                                                              .getSelectedId(); // String
                                                      staffRouteId = [
                                                        selectedId
                                                      ];
                                                    } else {
                                                      final prefs =
                                                          await SharedPreferences
                                                              .getInstance();
                                                      staffRouteId =
                                                          prefs.getStringList(
                                                                  'routeId') ??
                                                              [];
                                                    }
                                                    await salesmanPro
                                                        .incrementProduct(
                                                            context,
                                                            item,
                                                            staffRouteId);
                                                    salesmanPro
                                                        .salesDetailsGrandTotalSum(
                                                            widget
                                                                .customerData);
                                                    salesmanPro
                                                        .clearPaymentSelections();
                                                    salesmanPro
                                                        .revalidatePaymentAmounts(
                                                            context,
                                                            widget.customerData,
                                                            widget.fromWhere);
                                                  },
                                                  child: const CircleAvatar(
                                                    radius: 15,
                                                    backgroundColor: blueF3FF,
                                                    child: Icon(
                                                      CupertinoIcons.plus,
                                                      color: blue3F9D,
                                                      size: 18,
                                                    ),
                                                  ),
                                                );
                                              }),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),

                                    // ── Conditional Pet Bottle FOC row ──────
                                    Consumer<SalesExecutiveProvider>(
                                      builder: (context, salesExePro, child) {
                                        // Find maxApproved for this item from
                                        // the approved FOC products map
                                        final focEntry = (salesExePro
                                                        .petBottleFocRequestStatus ==
                                                    "APPROVED" &&
                                                salesExePro
                                                        .petBottleFocProducts !=
                                                    null)
                                            ? salesExePro
                                                .petBottleFocProducts!.values
                                                .cast<Map<dynamic, dynamic>?>()
                                                .firstWhere(
                                                  (f) =>
                                                      f?['PRODUCT_ID']
                                                          .toString() ==
                                                      item.productId,
                                                  orElse: () => null,
                                                )
                                            : null;
                                        final int maxApprovedFromRequest =
                                            focEntry != null
                                                ? (focEntry['FOC_QUANTITY']
                                                        as num)
                                                    .toInt()
                                                : 0;

                                        // Get original assigned FOC from customer data (default profile)
                                        int originalFocLimit = 0;

                                        // Try to find the product by iterating through both maps to find the one with matching productId
                                        ProductsModel? originalProd;
                                        widget.customerData.petBottleProducts
                                            .forEach((key, value) {
                                          if (value is ProductsModel &&
                                              value.productId ==
                                                  item.productId) {
                                            originalProd = value;
                                          }
                                        });

                                        if (originalProd == null) {
                                          widget.customerData.products
                                              .forEach((key, value) {
                                            if (value is ProductsModel &&
                                                value.productId ==
                                                    item.productId) {
                                              originalProd = value;
                                            }
                                          });
                                        }

                                        if (originalProd != null) {
                                          originalFocLimit =
                                              originalProd!.focCount;
                                        }

                                        // Total allowed FOC is the max of the static original assigned count or newly approved FOC limit
                                        final int maxApproved =
                                            (originalFocLimit >
                                                    maxApprovedFromRequest)
                                                ? originalFocLimit
                                                : maxApprovedFromRequest;

                                        if (maxApproved <= 0 &&
                                            item.focCount <= 0) {
                                          return const SizedBox.shrink();
                                        }

                                        return Padding(
                                          padding:
                                              const EdgeInsets.only(top: 15),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              SizedBox(
                                                width: width / 3.7,
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceAround,
                                                  children: [
                                                    const Icon(
                                                      CupertinoIcons.tag,
                                                      size: 24,
                                                      color: black0000,
                                                    ),
                                                    Text_Widget(
                                                      text:
                                                          "FOC ($maxApproved)",
                                                      fontSize: font16,
                                                      fontweight: wt600,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              SizedBox(
                                                width: width / 2.80,
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    // ── Decrement ──
                                                    Consumer<SalesManProvider>(
                                                      builder:
                                                          (ctx, smPro, child) {
                                                        return InkWell(
                                                          onTap: () async {
                                                            await smPro
                                                                .decrementProductFoc(
                                                              context,
                                                              item.productName,
                                                              item.productId,
                                                            );
                                                          },
                                                          child:
                                                              const CircleAvatar(
                                                            radius: 15,
                                                            backgroundColor:
                                                                blueF3FF,
                                                            child: Icon(
                                                              CupertinoIcons
                                                                  .minus,
                                                              color: blue3F9D,
                                                              size: 18,
                                                            ),
                                                          ),
                                                        );
                                                      },
                                                    ),
                                                    // ── Text field ──
                                                    Consumer<SalesManProvider>(
                                                      builder:
                                                          (ctx, smPro, child) {
                                                        return Container(
                                                          width: 70,
                                                          height: 30,
                                                          alignment:
                                                              Alignment.center,
                                                          decoration:
                                                              BoxDecoration(
                                                            border: Border.all(
                                                                color: Colors
                                                                    .grey
                                                                    .shade300),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        4),
                                                          ),
                                                          child: TextFormField(
                                                            controller: item
                                                                .focController,
                                                            textAlign: TextAlign
                                                                .center,
                                                            keyboardType:
                                                                TextInputType
                                                                    .number,
                                                            onChanged:
                                                                (val) async {
                                                              if (val.isEmpty) {
                                                                val = '0';
                                                              }
                                                              final int? q =
                                                                  int.tryParse(
                                                                      val);
                                                              if (q != null) {
                                                                await smPro
                                                                    .setProductFocQuantity(
                                                                  context,
                                                                  q,
                                                                  item.productId,
                                                                  maxApproved,
                                                                );
                                                              }
                                                            },
                                                            decoration:
                                                                const InputDecoration(
                                                              isDense: true,
                                                              contentPadding:
                                                                  EdgeInsets
                                                                      .zero,
                                                              border:
                                                                  InputBorder
                                                                      .none,
                                                            ),
                                                          ),
                                                        );
                                                      },
                                                    ),
                                                    // ── Increment ──
                                                    Consumer<SalesManProvider>(
                                                      builder:
                                                          (ctx, smPro, child) {
                                                        return InkWell(
                                                          onTap: () async {
                                                            await smPro
                                                                .incrementProductFoc(
                                                              context,
                                                              item.productName,
                                                              item.productId,
                                                              maxApproved,
                                                            );
                                                          },
                                                          child:
                                                              const CircleAvatar(
                                                            radius: 15,
                                                            backgroundColor:
                                                                blueF3FF,
                                                            child: Icon(
                                                              CupertinoIcons
                                                                  .plus,
                                                              color: blue3F9D,
                                                              size: 18,
                                                            ),
                                                          ),
                                                        );
                                                      },
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                    // ────────────────────────────────────────

                                    sizedBoxHT20,
                                    Consumer<SalesManProvider>(
                                      builder: (context60, salesmanPro, child) {
                                        return Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: <Widget>[
                                            Transform.scale(
                                              scale: 1.3,
                                              child: Radio<String>(
                                                value: 'EXCLUDING',
                                                activeColor: blue3F9D,
                                                groupValue: item.taxType,
                                                onChanged: (String? value) {
                                                  salesmanPro.setProductTaxType(
                                                      item.productId,
                                                      value!,
                                                      widget.customerData);
                                                },
                                              ),
                                            ),
                                            Text_Widget(
                                                text: 'Excluding',
                                                fontSize: font14,
                                                fontweight: wt600),
                                            Transform.scale(
                                              scale: 1.3,
                                              child: Radio<String>(
                                                value: 'INCLUDING',
                                                activeColor: blue3F9D,
                                                groupValue: item.taxType,
                                                onChanged: (String? value) {
                                                  salesmanPro.setProductTaxType(
                                                      item.productId,
                                                      value!,
                                                      widget.customerData);
                                                },
                                              ),
                                            ),
                                            Text_Widget(
                                                text: 'Including',
                                                fontSize: font14,
                                                fontweight: wt600),
                                          ],
                                        );
                                      },
                                    ),
                                    // dont remove this comments its used for plan selection if needed in future
                                    // const Divider(
                                    //   color: grey9B9B,
                                    //   thickness: 1,
                                    // ),
                                    // Consumer<SalesManProvider>(builder:
                                    //     (context58, salesmanPro, child) {
                                    //   return Row(
                                    //     mainAxisAlignment:
                                    //         MainAxisAlignment.spaceAround,
                                    //     children: <Widget>[
                                    //       Transform.scale(
                                    //         scale: 1.25,
                                    //         child: Radio<String>(
                                    //             value: 'One Time',
                                    //             activeColor: blue3F9D,
                                    //             groupValue: item.plans,
                                    //             onChanged: (value) {
                                    //               salesmanPro.selectedPlanType(
                                    //                   value!, item);
                                    //             }),
                                    //       ),
                                    //       Text_Widget(
                                    //         text: 'One Time',
                                    //         fontSize: font13,
                                    //         fontweight: wt600,
                                    //       ),
                                    //       Transform.scale(
                                    //         scale: 1.25,
                                    //         child: Radio<String>(
                                    //             value: 'Weekly',
                                    //             activeColor: blue3F9D,
                                    //             groupValue: item.plans,
                                    //             onChanged: (value) {
                                    //               salesmanPro.selectedPlanType(
                                    //                   value!, item);
                                    //             }),
                                    //       ),
                                    //       Text_Widget(
                                    //         text: 'Weekly',
                                    //         fontSize: font13,
                                    //         fontweight: wt600,
                                    //       ),
                                    //       Transform.scale(
                                    //         scale: 1.25,
                                    //         child: Radio<String>(
                                    //             value: 'Monthly',
                                    //             activeColor: blue3F9D,
                                    //             groupValue: item.plans,
                                    //             onChanged: (value) {
                                    //               salesmanPro.selectedPlanType(
                                    //                   value!, item);
                                    //             }),
                                    //       ),
                                    //       Text_Widget(
                                    //         text: 'Monthly',
                                    //         fontSize: font13,
                                    //         fontweight: wt600,
                                    //       ),
                                    //     ],
                                    //   );
                                    // }),
                                    const Divider(
                                      color: grey9B9B,
                                      thickness: 1,
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                          text: 'Total Price',
                                          fontSize: font14,
                                          fontweight: wt600,
                                        ),
                                        // Text_Widget(
                                        //   text:
                                        //       "${(item.price * item.salesCount).toStringAsFixed(2)} AED",
                                        //   fontSize: font16,
                                        //   fontweight: wt600,
                                        //   color: blue3F9D,
                                        // ),
                                        Text_Widget(
                                          text:
                                              "${(item.taxType == "EXCLUDING" ? (item.price * item.salesCount * 1.05) : (item.price * item.salesCount)).toStringAsFixed(2)} AED", // ← ITHU MAATHRAM: item.taxType check add cheythu
                                          fontSize: font16,
                                          fontweight: wt600,
                                          color: blue3F9D,
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              ));
                        });
                  }),
                  SizedBox(
                    height: 45,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: PrimaryButton_Widget(
                              text: 'Add other product +',
                              backgroundColor: blueF3FF,
                              textColor: blue3F9D,
                              width: width / 2.15,
                              height: 50,
                              fontweight: wt400,
                              fontSize: font13,
                              onPressed: () async {
                                await salesmanPro
                                    .fetchAndApplyApprovedPetBottlePrices(
                                        widget.customerData.customerId);
                                showDialog(
                                    context: context,
                                    barrierDismissible: false,
                                    builder: (BuildContext context5) {
                                      return Dialog(
                                          insetPadding:
                                              const EdgeInsets.symmetric(
                                                  horizontal: 15, vertical: 10),
                                          // backgroundColor: whiteF7F7,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(20.0),
                                          ),
                                          child: ShowAddOtherProductDialoge(
                                            customerData: widget.customerData,
                                            newFrom: widget.newfrom.toString(),
                                          ));
                                    });
                              }),
                        ),
                        sizedBoxWT5,
                        Expanded(
                          child: Consumer<SalesManProvider>(
                              builder: (context23, salesmanPro, child) {
                                return PrimaryButtonWithIcon_Widget(
                                  text: 'Service Agreements',
                                  image: 'assets/icons/serviceAgreement_Icon.png',
                                  backgroundColor: blue8ED0,
                                  fontSize: font12,
                                  fontweight: wt400,
                                  width: width / 2.5,
                                  height: 50,
                                  onPressed: () => runOnce(() async {
                                    showDialog(
                                      context: context,
                                      barrierDismissible: false,
                                      builder: (context) => Center(
                                        child: Image.asset(
                                            'assets/loading-ezgif.com-gif-to-webp-converter.webp',
                                            scale: 4.5),
                                      ),
                                    );

                                    print(
                                        'dsrBottlessssssssssssssssss: ${widget.customerData.dsrBottles}, approvedFocBottles: ${widget.customerData.approvedFocBottles}');
                                    print(
                                        'fiveGallonBottle.deposit: ${widget.customerData.fiveGallonBottle.deposit}, fiveGallonBottle.facility: ${widget.customerData.fiveGallonBottle.facility}');
                                    ServiceAgreementProviderForSalesMan
                                    agreementPro = Provider.of<
                                        ServiceAgreementProviderForSalesMan>(
                                        context,
                                        listen: false);
                                    final salesExPro =
                                    Provider.of<SalesExecutiveProvider>(context,
                                        listen: false);
                                    salesExecutivePro.clearQrControllers();
                                    agreementPro.onCategorySelected("Extra");
                                    salesmanPro.clearExtraAgreementControllers();
                                    salesmanPro.resetSalesSummaryValues();
                                    salesmanPro.clearReturnControllers();
                                    salesmanPro.clearLostControllers();
                                    salesmanPro.clearCancelAgreement();
                                    salesmanPro.isCancelAgreement = "";
                                    salesmanPro
                                        .clearAgreements(widget.customerData);
                                    salesmanPro.clearInHandControllers();
                                    salesmanPro.clearCouponSelection();
                                    salesmanPro.resetSaleAndReturnCounts(
                                        widget.customerData);
                                    salesmanPro.cancelledFocBottles = 0;
                                    salesmanPro.lostFocQuantity = 0;
                                    salesmanPro.salesDetailsGrandTotalSum(
                                        widget.customerData);
                                    salesmanPro.clearProducts();

                                    salesExPro.fetchWaterPriceByRegion(
                                        regionName: widget.customerData.region);
                                    Navigator.of(context, rootNavigator: true)
                                        .pop();
                                    callNext(
                                        ServiceAgreementSubscreen(
                                          customerData: widget.customerData,
                                          fromWhere: widget.fromWhere,
                                          phoneOrderId: widget.phoneOrderId,
                                          fromShiftLocation:
                                          widget.fromShiftLocation,
                                          newfrom: widget.newfrom,
                                        ),
                                        context);
                                  }),
                                );
                            // return InkWell(
                            //   onTap: () => runOnce(() async {
                            //     showDialog(
                            //       context: context,
                            //       barrierDismissible: false,
                            //       builder: (context) => Center(
                            //         child: Image.asset(
                            //             'assets/loading-ezgif.com-gif-to-webp-converter.webp',
                            //             scale: 4.5),
                            //       ),
                            //     );
                            //
                            //     print(
                            //         'dsrBottlessssssssssssssssss: ${widget.customerData.dsrBottles}, approvedFocBottles: ${widget.customerData.approvedFocBottles}');
                            //     print(
                            //         'fiveGallonBottle.deposit: ${widget.customerData.fiveGallonBottle.deposit}, fiveGallonBottle.facility: ${widget.customerData.fiveGallonBottle.facility}');
                            //     ServiceAgreementProviderForSalesMan
                            //         agreementPro = Provider.of<
                            //                 ServiceAgreementProviderForSalesMan>(
                            //             context,
                            //             listen: false);
                            //     final salesExPro =
                            //         Provider.of<SalesExecutiveProvider>(context,
                            //             listen: false);
                            //     salesExecutivePro.clearQrControllers();
                            //     agreementPro.onCategorySelected("Extra");
                            //     salesmanPro.clearExtraAgreementControllers();
                            //     salesmanPro.resetSalesSummaryValues();
                            //     salesmanPro.clearReturnControllers();
                            //     salesmanPro.clearLostControllers();
                            //     salesmanPro.clearCancelAgreement();
                            //     salesmanPro.isCancelAgreement = "";
                            //     salesmanPro
                            //         .clearAgreements(widget.customerData);
                            //     salesmanPro.clearInHandControllers();
                            //     salesmanPro.clearCouponSelection();
                            //     salesmanPro.resetSaleAndReturnCounts(
                            //         widget.customerData);
                            //     salesmanPro.cancelledFocBottles = 0;
                            //     salesmanPro.lostFocQuantity = 0;
                            //     salesmanPro.salesDetailsGrandTotalSum(
                            //         widget.customerData);
                            //     salesmanPro.clearProducts();
                            //
                            //     salesExPro.fetchWaterPriceByRegion(
                            //         regionName: widget.customerData.region);
                            //     Navigator.of(context, rootNavigator: true)
                            //         .pop();
                            //     callNext(
                            //         ServiceAgreementSubscreen(
                            //           customerData: widget.customerData,
                            //           fromWhere: widget.fromWhere,
                            //           phoneOrderId: widget.phoneOrderId,
                            //           fromShiftLocation:
                            //               widget.fromShiftLocation,
                            //           newfrom: widget.newfrom,
                            //         ),
                            //         context);
                            //   }),
                            //   child: PrimaryButtonWithIcon_Widget(
                            //     text: 'Service Agreements',
                            //     image: 'assets/icons/serviceAgreement_Icon.png',
                            //     backgroundColor: blue8ED0,
                            //     fontSize: font12,
                            //     fontweight: wt400,
                            //     width: width / 2.5,
                            //     height: 50,
                            //     onPressed: () {
                            //       callNext(
                            //         ServiceAgreementSubscreen(
                            //           customerData: widget.customerData,
                            //           fromWhere: widget.fromWhere,
                            //           phoneOrderId: widget.phoneOrderId,
                            //           fromShiftLocation: widget.fromShiftLocation,
                            //           newfrom: widget.newfrom,
                            //         ),
                            //         context,
                            //       );
                            //     },
                            //   ),
                            // );
                          }),
                        ),
                      ],
                    ),
                  ),

                  // Consumer<SalesManProvider>(
                  //   builder: (context32,salesmanPro,child) {
                  //     return
                  //       !salesmanPro.showAgreementPdf?
                  //       Column(
                  //        children: [
                  //          sizedBoxHT15,
                  //          Container(
                  //            padding: const EdgeInsets.symmetric(
                  //                horizontal: 11, vertical: 23),
                  //            decoration: BoxDecoration(
                  //                color: whiteFFFF,
                  //                borderRadius: BorderRadius.circular(24)),
                  //            child: Column(
                  //              crossAxisAlignment: CrossAxisAlignment.start,
                  //              children: [
                  //                Row(
                  //                  mainAxisAlignment:
                  //                      MainAxisAlignment.spaceBetween,
                  //                  children: [
                  //                    Text_Widget(
                  //                      text: "Service Agreement",
                  //                      fontSize: 15,
                  //                      color: blue3F9D,
                  //                      fontweight: wt500,
                  //                    ),
                  //                    InkWell(
                  //                      onTap: (){
                  //
                  //                      },
                  //                      child: Container(
                  //                        padding: const EdgeInsets.symmetric(
                  //                            horizontal: 11, vertical: 6),
                  //                        decoration: BoxDecoration(
                  //                            border: Border.all(
                  //                                color: blue3F9D, width: 0.5),
                  //                            borderRadius:
                  //                                BorderRadius.circular(11)),
                  //                        child: Row(
                  //                          children: [
                  //                            Image.asset(
                  //                              "assets/images/pdf_Img.png",
                  //                              scale: 2.3,
                  //                            ),
                  //                            sizedBoxWT3,
                  //                            Text_Widget(
                  //                              text: "Download PDF",
                  //                              fontSize: 15,
                  //                              color: blue3F9D,
                  //                              fontweight: wt500,
                  //                            ),
                  //                          ],
                  //                        ),
                  //                      ),
                  //                    )
                  //                  ],
                  //                ),
                  //                sizedBoxHT10,
                  //                Row(
                  //                  children: [
                  //                    Text_Widget(
                  //                      text: "Existing Agreement Upgraded",
                  //                      fontSize: 13,
                  //                      color: black0000,
                  //                      fontweight: wt400,
                  //                    ),
                  //                    sizedBoxWT5,
                  //                    const CircleAvatar(
                  //                      radius: 7,
                  //                      backgroundColor: greenE100,
                  //                      child: Center(
                  //                        child: Icon(
                  //                          Icons.check,
                  //                          size: 10,
                  //                          color: whiteFFFF,
                  //                        ),
                  //                      ),
                  //                    )
                  //                  ],
                  //                ),
                  //              ],
                  //            ),
                  //          ),
                  //        ],
                  //      )
                  //           :const SizedBox();
                  //   }
                  // ),

                  // const CoupenRedeemedContainerWidget(),

                  sizedBoxHT16,
                  // Container(
                  //   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                  //   decoration: BoxDecoration(
                  //     color: whiteFFFF,
                  //     borderRadius: BorderRadius.circular(24),
                  //   ),
                  //   child: Consumer<SalesManProvider>(
                  //       builder: (context, salesManPro, child) {
                  //       return Column(
                  //         children: [
                  //           Row(
                  //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //             children: [
                  //               Text_Widget(
                  //                 text: 'Coupons ',
                  //                 fontSize: font16,
                  //                 fontweight: wt500,
                  //                 color: blue3F9D,
                  //               ),
                  //               IconButton(onPressed: (){
                  //                 salesManPro.couponToggle();
                  //               }, icon: Column(
                  //                 children: [
                  //                   salesManPro.couponViewMore?
                  //                   const Icon(
                  //                     Icons.keyboard_arrow_up_outlined,
                  //                     color: blue3F9D,
                  //                     size: 27,
                  //                   ): const Icon(
                  //                     Icons.keyboard_arrow_down_outlined,
                  //                     color: blue3F9D,
                  //                     size: 27,
                  //                   ),
                  //                 ],
                  //               )),
                  //             ],
                  //           ),
                  //           if(salesManPro.couponViewMore)
                  //           GridView.builder(
                  //             physics: const NeverScrollableScrollPhysics(),
                  //             shrinkWrap: true,
                  //             itemCount: salesManPro.couponsDataList.length,
                  //             gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  //               crossAxisCount: 2,
                  //               mainAxisSpacing: 10,
                  //               crossAxisSpacing: 10,
                  //               childAspectRatio: 1.1,
                  //             ),
                  //             padding: const EdgeInsets.all(6),
                  //             itemBuilder: (context, index) {
                  //               var item = salesManPro.couponsDataList[index];
                  //               return GestureDetector(
                  //                 onTap: () {
                  //                   salesManPro.selectCoupon(item.couponId);
                  //                   bool hasQRProducts = salesExecutivePro.checkForQRRequiredCoupons(salesManPro.couponsDataList);
                  //                   if (hasQRProducts) {
                  //                     salesExecutivePro.startQRScanningProcessForCoupon(
                  //                       productsList: salesManPro.couponsDataList,
                  //                       context: context,
                  //                       customerData: customerData,
                  //                     );
                  //                   }
                  //                   salesManPro.salesDetailsGrandTotalSum(customerData);
                  //                 },
                  //                 child: Container(
                  //                   decoration: BoxDecoration(
                  //                     color: item.isSelected ? blueF3FF : whiteFFFF,
                  //                     borderRadius: BorderRadius.circular(12),
                  //                     border: Border.all(
                  //                       color: item.isSelected ? blue8ED0 : Colors.grey.withOpacity(0.2),
                  //                       width: item.isSelected ? 2 : 1,
                  //                     ),
                  //                     boxShadow: [
                  //                       BoxShadow(
                  //                         color: grey0D0D.withOpacity(0.1),
                  //                         blurRadius: 4,
                  //                         spreadRadius: 1,
                  //                         offset: const Offset(0, 2),
                  //                       ),
                  //                     ],
                  //                   ),
                  //                   child: Padding(
                  //                     padding: const EdgeInsets.all(10),
                  //                     child: Column(
                  //                       crossAxisAlignment: CrossAxisAlignment.start,
                  //                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //                       children: [
                  //                         // Image container
                  //                         Expanded(
                  //                           flex: 3,
                  //                           child: Container(
                  //                             width: double.infinity,
                  //                             decoration: BoxDecoration(
                  //                               borderRadius: BorderRadius.circular(8),
                  //                               image: DecorationImage(
                  //                                 image: NetworkImage(item.couponImage),
                  //                                 fit: BoxFit.cover,
                  //                               ),
                  //                             ),
                  //                           ),
                  //                         ),
                  //                         const SizedBox(height: 3),
                  //
                  //                         // Content section
                  //                         Expanded(
                  //                           flex: 2,
                  //                           child: Column(
                  //                             crossAxisAlignment: CrossAxisAlignment.start,
                  //                             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  //                             children: [
                  //                               // Coupon name
                  //                               Text_Widget(
                  //                                 text: item.couponName,
                  //                                 fontSize: font12,
                  //                               ),
                  //
                  //                               // Price row
                  //                               Row(
                  //                                 children: [
                  //                                   Text_Widget(
                  //                                     text: "${item.couponPrice} ${item.symbol}",
                  //                                     fontSize: font12,
                  //                                     fontweight: wt500,
                  //                                   ),
                  //                                   sizedBoxWT5,
                  //                                   if (item.couponOfferPrice > 0)
                  //                                     Expanded(
                  //                                       child: TextLine_Widget(
                  //                                         text: "${item.couponOfferPrice} ${item.symbol}",
                  //                                         fontSize: font11,
                  //                                       ),
                  //                                     ),
                  //                                 ],
                  //                               ),
                  //                             ],
                  //                           ),
                  //                         ),
                  //                       ],
                  //                     ),
                  //                   ),
                  //                 ),
                  //               );
                  //             },
                  //           )
                  //         ],
                  //       );
                  //     }
                  //   ),
                  // ),

                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 13),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Consumer2<SalesManProvider, SalesExecutiveProvider>(
                      builder: (context, salesManPro, salesExPro, child) {
                        salesManPro.couponsDataList
                            .sort((a, b) => a.index.compareTo(b.index));
                        final totalCoupons = salesManPro.couponsDataList.length;
                        final visibleCount = salesManPro.couponViewMore
                            ? totalCoupons
                            : (totalCoupons > 4 ? 4 : totalCoupons);
                        // final visibleCount =  totalCoupons;
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // 🔹 Header Row
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Text_Widget(
                                      text: 'Coupons ',
                                      fontSize: font16,
                                      fontweight: wt500,
                                      color: blue3F9D,
                                    ),
                                    /*
                                    const SizedBox(width: 8),
                                    InkWell(
                                      onTap: () {
                                        showDialog(
                                          context: context,
                                          builder: (_) =>
                                              ShowCouponBookScanDialog(
                                            customerData: widget.customerData,
                                            fromWhere: widget.fromWhere,
                                            staffId: widget.addedById,
                                          ),
                                        );
                                      },
                                      borderRadius: BorderRadius.circular(12),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 5),
                                        decoration: BoxDecoration(
                                          color: blueF3FF,
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          border: Border.all(
                                              color: blue3F9D.withOpacity(0.3)),
                                        ),
                                        child: const Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(Icons.qr_code_scanner,
                                                size: 15, color: blue3F9D),
                                            SizedBox(width: 4),
                                            Text(
                                              'Scan Book',
                                              style: TextStyle(
                                                fontSize: 11,
                                                fontWeight: FontWeight.bold,
                                                color: blue3F9D,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    */
                                  ],
                                ),
                                widget.customerData.isPetBottleCustomer == "YES"
                                    ? Container(
                                        width: 130,
                                        margin: const EdgeInsets.symmetric(
                                            vertical: 4),
                                        child: TextButton.icon(
                                          style: TextButton.styleFrom(
                                            backgroundColor:
                                                blueF3FF, // keep container color visible
                                            shape: const RoundedRectangleBorder(
                                              borderRadius: BorderRadius.all(
                                                Radius.circular(16),
                                              ),
                                            ),
                                          ),
                                          onPressed: () {
                                            salesmanPro
                                                .toggleCouponForSalesdDetails();
                                          },
                                          icon: Icon(
                                            salesmanPro
                                                    .isViewMoreCouponSalesDetails
                                                ? Icons
                                                    .keyboard_arrow_up_outlined
                                                : Icons
                                                    .keyboard_arrow_down_outlined,
                                            color: blue3F9D,
                                            size: 22,
                                          ),
                                          label: Text_Widget(
                                            text: salesmanPro
                                                    .isViewMoreCouponSalesDetails
                                                ? 'View Less'
                                                : 'View More',
                                            fontSize: font10,
                                            color: blue3F9D,
                                            fontweight: wt500,
                                          ),
                                        ),
                                      )
                                    : const SizedBox.shrink(),
                              ],
                            ),
                            const SizedBox(height: 8),

                            /*
                            if (salesExPro
                                .scannedSaleCouponBooks.isNotEmpty) ...[
                              Container(
                                width: double.infinity,
                                margin: const EdgeInsets.only(bottom: 8),
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Colors.blue.shade50,
                                  borderRadius: BorderRadius.circular(12),
                                  border:
                                      Border.all(color: Colors.blue.shade200),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'Scanned Books (${salesExPro.scannedSaleCouponBooks.length})',
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.blue.shade900,
                                          ),
                                        ),
                                        Text(
                                          'Total: ${(salesExPro.scannedSaleCouponBooks.fold<double>(0.0, (sum, b) => sum + ((b['couponBookPrice'] is num) ? (b['couponBookPrice'] as num).toDouble() : 0.0))).toStringAsFixed(2)} AED',
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.blue.shade900,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 6),
                                    Wrap(
                                      spacing: 6,
                                      runSpacing: 6,
                                      children: salesExPro
                                          .scannedSaleCouponBooks
                                          .map((book) {
                                        return Chip(
                                          avatar: const Icon(
                                              Icons.book_outlined,
                                              size: 15,
                                              color: blue3F9D),
                                          label: Text(
                                            '${book['bookId']} (${book['couponName']})',
                                            style: const TextStyle(
                                                fontSize: 11,
                                                fontWeight: FontWeight.bold,
                                                color: blue3F9D),
                                          ),
                                          backgroundColor: Colors.white,
                                          deleteIcon: const Icon(Icons.close,
                                              size: 15, color: Colors.red),
                                          onDeleted: () {
                                            salesExPro
                                                .removeScannedCouponBookForSale(
                                              bookItem: book,
                                              customerData: widget.customerData,
                                              fromWhere: widget.fromWhere,
                                              salesmanPro: salesManPro,
                                              context: context,
                                            );
                                          },
                                        );
                                      }).toList(),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                            */

                            // 🔹 GridView (Limited or Full)
                            widget.customerData.isPetBottleCustomer == "YES" &&
                                    salesManPro.isViewMoreCouponSalesDetails ==
                                        false
                                ? const SizedBox.shrink()
                                : GridView.builder(
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    shrinkWrap: true,
                                    itemCount: visibleCount,
                                    gridDelegate:
                                        const SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 2,
                                      mainAxisSpacing: 10,
                                      crossAxisSpacing: 10,
                                      childAspectRatio: 0.65,
                                    ),
                                    padding: const EdgeInsets.all(6),
                                    itemBuilder: (context, index) {
                                      var item =
                                          salesManPro.couponsDataList[index];

                                      return GestureDetector(
                                        onLongPress: () {
                                          showEditPriceDialog(context, item,
                                              widget.customerData);
                                        },
                                        onTap: () async {
                                          if (item.isSelected) {
                                            salesManPro
                                                .getCouponController(
                                                    item.couponId)
                                                .text = '0';
                                            salesExPro
                                                .clearLocalSerialNumbersForCoupon(
                                                    item.couponName);
                                            salesExPro
                                                .cancelAllQRProcessForCouponNew();
                                          }
                                          if (!(await salesManPro
                                              .checkCouponStock(
                                                  context, item, 1))) {
                                            return;
                                          }

                                          salesExPro.clearSelectedCouponsList();

                                          salesManPro
                                              .selectCoupon(item.couponId);
                                          salesExPro
                                              .startQRScanningProcessForCouponNew(
                                                  salesManPro.couponsDataList);
                                          if (salesExPro.isShowingQRDialog) {
                                            salesExPro
                                                .showQRScannerDialogForSingleProduct(
                                              context,
                                              salesManPro.couponsDataList,
                                              null,
                                            );
                                          }

                                          salesManPro.salesDetailsGrandTotalSum(
                                              widget.customerData);
                                          salesManPro.clearPaymentSelections();
                                          salesManPro.revalidatePaymentAmounts(
                                              context,
                                              widget.customerData,
                                              widget.fromWhere);

                                          log("length of selected coupons ${salesManPro.getSelectedCouponItems().length}");
                                        },
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color: item.isSelected
                                                ? blueF3FF
                                                : whiteFFFF,
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            border: Border.all(
                                              color: item.isSelected
                                                  ? blue8ED0
                                                  : Colors.grey
                                                      .withOpacity(0.2),
                                              width: item.isSelected ? 2 : 1,
                                            ),
                                            boxShadow: [
                                              BoxShadow(
                                                color:
                                                    grey0D0D.withOpacity(0.1),
                                                blurRadius: 4,
                                                spreadRadius: 1,
                                                offset: const Offset(0, 2),
                                              ),
                                            ],
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.all(10),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Expanded(
                                                  flex: 3,
                                                  child: Container(
                                                    width: double.infinity,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8),
                                                      // image: DecorationImage(

                                                      //   // image: AssetImage(couponImages[
                                                      //   //         item.couponId] ??
                                                      //   //     'assets/coupen_Img.png'),
                                                      //   fit: BoxFit.fill,
                                                      // ),
                                                    ),
                                                    child: CachedNetworkImage(
                                                      imageUrl:
                                                          item.couponImage,
                                                      fit: BoxFit.fill,
                                                      placeholder: (context,
                                                              url) =>
                                                          Shimmer.fromColors(
                                                        baseColor: Colors
                                                            .grey.shade300,
                                                        highlightColor: Colors
                                                            .grey.shade100,
                                                        child: Container(
                                                          width:
                                                              double.infinity,
                                                          height:
                                                              double.infinity,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: Colors.white,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8),
                                                          ),
                                                        ),
                                                      ),
                                                      errorWidget: (context,
                                                              url, error) =>
                                                          const Icon(
                                                              Icons.image),
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(height: 3),
                                                Expanded(
                                                  flex: 2,
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceEvenly,
                                                    children: [
                                                      Text_Widget(
                                                        text: item.couponName,
                                                        maxLine: 2,
                                                        textOverflow:
                                                            TextOverflow
                                                                .ellipsis,
                                                        fontSize: font12,
                                                      ),
                                                      Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          Column(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Text_Widget(
                                                                text:
                                                                    "${item.couponPrice} ${item.symbol}",
                                                                fontSize:
                                                                    font12,
                                                                fontweight:
                                                                    wt500,
                                                              ),
                                                              Text_Widget(
                                                                text:
                                                                    "Stock: ${item.stock}",
                                                                fontSize:
                                                                    font10,
                                                                color:
                                                                    Colors.grey,
                                                              ),
                                                            ],
                                                          ),
                                                        ],
                                                      ),
                                                      GestureDetector(
                                                        onTap:
                                                            () {}, // Prevent card's onTap
                                                        child: Row(
                                                          children: [
                                                            // InkWell(
                                                            //   onTap: () {
                                                            //     if (!item.isSelected) return;
                                                            //     salesManPro.decrementSalesCouponQuantity(item.couponId, widget.customerData);
                                                            //     salesManPro.getCouponController(item.couponId).text =
                                                            //         item.selectedQuantity.toString();
                                                            //     bool hasQRProducts =
                                                            //     salesExecutivePro
                                                            //         .checkForQRRequiredCoupons(
                                                            //         salesManPro
                                                            //             .couponsDataList);
                                                            //     if (hasQRProducts) {
                                                            //       salesExecutivePro
                                                            //           .startQRScanningProcessForCoupon(
                                                            //         productsList:
                                                            //         salesManPro
                                                            //             .couponsDataList,
                                                            //         context: context,
                                                            //         customerData:
                                                            //         widget.customerData,
                                                            //       );
                                                            //     }
                                                            //     salesManPro
                                                            //         .revalidatePaymentAmounts(
                                                            //         context,
                                                            //         widget.customerData,
                                                            //         widget.fromWhere);
                                                            //   },
                                                            //   child: const CircleAvatar(
                                                            //     radius: 12,
                                                            //     backgroundColor: blueF3FF,
                                                            //     child: Icon(
                                                            //       CupertinoIcons.minus,
                                                            //       color: blue3F9D,
                                                            //       size: 14,
                                                            //     ),
                                                            //   ),
                                                            // ),
                                                            // Padding(
                                                            //   padding: const EdgeInsets.symmetric(horizontal: 4),
                                                            //   child: Text_Widget(
                                                            //     text: "${item.selectedQuantity}",
                                                            //     fontSize: font12,
                                                            //     fontweight: wt600,
                                                            //     color: blue3F9D,
                                                            //   ),
                                                            // ),
                                                            Padding(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .symmetric(
                                                                      horizontal:
                                                                          4),
                                                              child: Consumer<
                                                                      SalesManProvider>(
                                                                  builder: (context,
                                                                      salesManPro,
                                                                      child) {
                                                                return Container(
                                                                  width: 70,
                                                                  height: 28,
                                                                  alignment:
                                                                      Alignment
                                                                          .center,
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    border: Border.all(
                                                                        color: item.isSelected
                                                                            ? blue3F9D
                                                                            : Colors.grey.shade300),
                                                                    borderRadius:
                                                                        BorderRadius
                                                                            .circular(4),
                                                                  ),
                                                                  child:
                                                                      TextFormField(
                                                                    controller:
                                                                        salesManPro
                                                                            .getCouponController(item.couponId),
                                                                    textAlign:
                                                                        TextAlign
                                                                            .center,
                                                                    keyboardType:
                                                                        TextInputType
                                                                            .number,
                                                                    textInputAction:
                                                                        TextInputAction
                                                                            .done,
                                                                    enabled: item
                                                                        .isSelected,
                                                                    decoration:
                                                                        const InputDecoration(
                                                                      border: InputBorder
                                                                          .none,
                                                                      contentPadding:
                                                                          EdgeInsets
                                                                              .zero,
                                                                      isDense:
                                                                          true,
                                                                    ),
                                                                    style: TextStyle(
                                                                        fontSize:
                                                                            font12,
                                                                        fontWeight:
                                                                            wt600,
                                                                        color:
                                                                            blue3F9D),
                                                                    onChanged:
                                                                        (value) async {
                                                                      if (!item
                                                                          .isSelected)
                                                                        return;

                                                                      if (value
                                                                          .isEmpty) {
                                                                        return;
                                                                      }

                                                                      final int?
                                                                          typed =
                                                                          int.tryParse(
                                                                              value);
                                                                      if (typed ==
                                                                          null)
                                                                        return;
                                                                      if (typed ==
                                                                          item.selectedQuantity)
                                                                        return;

                                                                      final bool
                                                                          hasStock =
                                                                          await salesManPro.checkCouponStock(
                                                                              context,
                                                                              item,
                                                                              typed);
                                                                      if (!hasStock) {
                                                                        salesManPro
                                                                            .getCouponController(item.couponId)
                                                                            .text = item.selectedQuantity.toString();
                                                                        return;
                                                                      }

                                                                      salesManPro.setCouponQtyDirectly(
                                                                          item
                                                                              .couponId,
                                                                          typed,
                                                                          widget
                                                                              .customerData,
                                                                          context);
                                                                      salesManPro.revalidatePaymentAmounts(
                                                                          context,
                                                                          widget
                                                                              .customerData,
                                                                          widget
                                                                              .fromWhere);
                                                                      salesExPro
                                                                          .startQRScanningProcessForCouponNew(
                                                                              salesManPro.couponsDataList);
                                                                      if (salesExPro
                                                                          .isShowingQRDialog) {
                                                                        await salesExPro
                                                                            .showQRScannerDialogForSingleProduct(
                                                                          context,
                                                                          salesManPro
                                                                              .couponsDataList,
                                                                          null,
                                                                        );
                                                                      }
                                                                    },
                                                                  ),
                                                                );
                                                              }),
                                                            ),
                                                            // InkWell(
                                                            //   onTap: () async {
                                                            //     if (item.isSelected) {
                                                            //       salesManPro.getCouponController(item.couponId).text = '0';
                                                            //     }
                                                            //     // If not selected, select it first
                                                            //     if (!item.isSelected) {
                                                            //       if (!(await salesManPro.checkCouponStock(context, item, 1))) {
                                                            //         return;
                                                            //       }
                                                            //       salesManPro.clearSelectedCoupons();
                                                            //       salesManPro.selectCoupon(item.couponId);
                                                            //     } else {
                                                            //       // Standard increment
                                                            //       if (!(await salesManPro.checkCouponStock(context, item, item.selectedQuantity + 1))) {
                                                            //         return;
                                                            //       }
                                                            //       salesManPro.incrementSalesCouponQuantity(item.couponId, widget.customerData);
                                                            //     }
                                                            //
                                                            //     bool hasQRProducts = salesExecutivePro.checkForQRRequiredCoupons(salesManPro.couponsDataList);
                                                            //     if (hasQRProducts) {
                                                            //       salesExecutivePro.startQRScanningProcessForCoupon(
                                                            //         productsList: salesManPro.couponsDataList,
                                                            //         context: context,
                                                            //         customerData: widget.customerData,
                                                            //       );
                                                            //     }
                                                            //     salesManPro.revalidatePaymentAmounts(context, widget.customerData, widget.fromWhere);
                                                            //   },
                                                            //   child: const CircleAvatar(
                                                            //     radius: 12,
                                                            //     backgroundColor: blueF3FF,
                                                            //     child: Icon(
                                                            //       CupertinoIcons.plus,
                                                            //       color: blue3F9D,
                                                            //       size: 14,
                                                            //     ),
                                                            //   ),
                                                            // ),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),

                            if (totalCoupons > 4) ...[
                              widget.customerData.isPetBottleCustomer ==
                                          "YES" &&
                                      salesManPro
                                              .isViewMoreCouponSalesDetails ==
                                          false
                                  ? const SizedBox.shrink()
                                  : const SizedBox(height: 10),
                              widget.customerData.isPetBottleCustomer ==
                                          "YES" &&
                                      salesManPro
                                              .isViewMoreCouponSalesDetails ==
                                          false
                                  ? const SizedBox.shrink()
                                  : Container(
                                      width: width,
                                      margin: const EdgeInsets.symmetric(
                                          vertical: 4),
                                      child: TextButton.icon(
                                        style: TextButton.styleFrom(
                                          backgroundColor:
                                              blueF3FF, // keep container color visible
                                          shape: const RoundedRectangleBorder(
                                            borderRadius: BorderRadius.all(
                                              Radius.circular(16),
                                            ),
                                          ),
                                        ),
                                        onPressed: () {
                                          salesManPro.couponToggle();
                                        },
                                        icon: Icon(
                                          salesManPro.couponViewMore
                                              ? Icons.keyboard_arrow_up_outlined
                                              : Icons
                                                  .keyboard_arrow_down_outlined,
                                          color: blue3F9D,
                                          size: 26,
                                        ),
                                        label: Text_Widget(
                                          text: salesManPro.couponViewMore
                                              ? 'View Less'
                                              : 'View More',
                                          fontSize: font13,
                                          color: blue3F9D,
                                          fontweight: wt500,
                                        ),
                                      ),
                                    ),
                            ],
                          ],
                        );
                      },
                    ),
                  ),

                  // if ((salesmanPro.salesDetailsGrandTotal - salesmanPro.bankTransferAmount> 0
                  // || (int.tryParse(salesmanPro.paymentControllers['Coupon']?.text ?? '0') ?? 0) > 0))
                  if (widget.customerData.approvedCreditCustomer != "YES")
                    Consumer<SalesManProvider>(
                      builder: (context56, salesmanPro, child) {
                        // print("creditCustomer Value: ${customerData.approvedCreditCustomer} ${salesmanPro.salesDetailsGrandTotal}");
                        return salesmanPro.salesDetailsGrandTotal > 0
                            ?
                            // customerData.isCreditCustomer!="YES"?
                            // salesmanPro.salesDetailsGrandTotal >0 || count>0 ?
                            Container(
                                margin: const EdgeInsets.only(top: 16),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 13),
                                decoration: BoxDecoration(
                                  color: whiteFFFF,
                                  borderRadius: BorderRadius.circular(24),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 8.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                        text: 'Payment type',
                                        fontSize: font14,
                                        fontweight: wt600,
                                      ),
                                      GridView.count(
                                        shrinkWrap: true,
                                        crossAxisCount: 2,
                                        childAspectRatio: 3.5,
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                        children: [
                                          buildPaymentCheckbox(context, 'Cash',
                                              widget.fromWhere),
                                          buildPaymentCheckbox(context, 'Card',
                                              widget.fromWhere),
                                          buildPaymentCheckbox(context,
                                              'Coupon', widget.fromWhere),
                                          buildPaymentCheckbox(context,
                                              'Online', widget.fromWhere),
                                        ],
                                      ),
                                      if (salesmanPro
                                                  .selectedPaymentTypes.length >
                                              1 ||
                                          salesmanPro.selectedPaymentTypes
                                              .contains("Coupon"))
                                        Column(
                                          children: [
                                            // ------------------------------------------
                                            // ⭐ SHOW AUTOCOMPLETE FIELD ONLY FOR COUPON
                                            // ------------------------------------------
                                            if (salesmanPro.selectedPaymentTypes
                                                .contains("Coupon"))
                                              InkWell(
                                                onTap: () async {
                                                  // 1️⃣ Stock lookup from grid-selected coupons
                                                  //    (selectedCustomerCoupons are always isCustomerCoupon: true)
                                                  final selectedStockById =
                                                      <String, int>{
                                                    for (final sc in salesmanPro
                                                        .selectedCustomerCoupons)
                                                      sc.couponId:
                                                          sc.currentStock,
                                                  };

                                                  // 2️⃣ Walk combinedFullCoupon as a LIST — never collapse by
                                                  //    couponId alone (regional + customer can share the same id).
                                                  //    • regional (isCustomerCoupon: false) → unchanged
                                                  //    • customer (isCustomerCoupon: true) with grid match
                                                  //        → rebuild with merged currentStock so the dialog
                                                  //          validation limit = Firestore stock + grid stock
                                                  final mappedCoupons =
                                                      salesmanPro
                                                          .combinedFullCoupon
                                                          .map((c) {
                                                    if (c.isCustomerCoupon &&
                                                        selectedStockById
                                                            .containsKey(
                                                                c.couponId)) {
                                                      return CouponPurchaseModel(
                                                        id: c.id,
                                                        couponId: c.couponId,
                                                        couponName:
                                                            c.couponName,
                                                        price: c.price,
                                                        leafCount: c.leafCount,
                                                        leafCalculationPrice: c
                                                            .leafCalculationPrice,
                                                        usedLeafCount:
                                                            c.usedLeafCount,
                                                        isCustomerCoupon:
                                                            c.isCustomerCoupon,
                                                        totalLeaf: c.totalLeaf,
                                                        currentStock: c
                                                                .currentStock +
                                                            selectedStockById[
                                                                c.couponId]!,
                                                      );
                                                    }
                                                    return c; // regional or unmatched customer → unchanged
                                                  }).toList();

                                                  // 3️⃣ Append grid coupons whose couponId has NO customer-coupon
                                                  //    entry in combinedFullCoupon (so they appear in dropdown)
                                                  final existingCustomerIds =
                                                      salesmanPro
                                                          .combinedFullCoupon
                                                          .where((c) => c
                                                              .isCustomerCoupon)
                                                          .map(
                                                              (c) => c.couponId)
                                                          .toSet();
                                                  final extraGridCoupons =
                                                      salesmanPro
                                                          .selectedCustomerCoupons
                                                          .where((sc) =>
                                                              !existingCustomerIds
                                                                  .contains(sc
                                                                      .couponId))
                                                          .toList();

                                                  final combinedListOfCoupons =
                                                      [
                                                    ...mappedCoupons,
                                                    ...extraGridCoupons,
                                                  ];

                                                  log("combinedListOfCoupons: ${combinedListOfCoupons.length} extraGridCoupons: ${extraGridCoupons.length} combinedFullCoupon: ${salesmanPro.combinedFullCoupon.length} selectedCustomerCoupons: ${salesmanPro.selectedCustomerCoupons.length}");
                                                  final coupons =
                                                      await showMultiCouponDialog(
                                                    context,
                                                    // salesmanPro
                                                    //     .couponPurchaseList,
                                                    combinedListOfCoupons,
                                                    salesmanPro.selectedCoupons,
                                                    widget.addedById,
                                                    widget.customerData
                                                        .customerTaxCategory,
                                                    salesmanPro,
                                                  );

                                                  if (coupons != null) {
                                                    salesmanPro
                                                            .selectedCoupons =
                                                        coupons;

                                                    // IMPORTANT — Recalculate entire bill first
                                                    salesmanPro
                                                        .salesDetailsGrandTotalSum(
                                                            widget
                                                                .customerData);

                                                    // Then validate payments
                                                    salesmanPro
                                                        .checkGrandTotalAmount(
                                                      context,
                                                      "COUPON_UPDATE",
                                                      widget.customerData,
                                                      widget.fromWhere,
                                                    );

                                                    // salesmanPro.notifyListeners();
                                                  }
                                                },
                                                child: Container(
                                                  width: width * 0.88,
                                                  height: 46,
                                                  decoration: BoxDecoration(
                                                    color: blue3F9D,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            14),
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: blue3F9D
                                                            .withOpacity(0.25),
                                                        blurRadius: 8,
                                                        offset:
                                                            const Offset(0, 3),
                                                      ),
                                                    ],
                                                  ),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      Container(
                                                        padding:
                                                            const EdgeInsets
                                                                .all(6),
                                                        decoration:
                                                            BoxDecoration(
                                                          color: Colors.white
                                                              .withOpacity(
                                                                  0.18),
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                        child: const Icon(
                                                            Icons
                                                                .local_offer_outlined,
                                                            color: Colors.white,
                                                            size: 17),
                                                      ),
                                                      const SizedBox(width: 10),
                                                      Text(
                                                        'Select From Coupons',
                                                        style:
                                                            GoogleFonts.poppins(
                                                          color: Colors.white,
                                                          fontSize: 14,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ...salesmanPro.selectedCoupons
                                                .asMap()
                                                .entries
                                                .map((entry) {
                                              int index = entry.key;
                                              var c = entry.value;

                                              return Card(
                                                elevation: 2,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(16),
                                                ),
                                                child: Container(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      vertical: 12,
                                                      horizontal: 16),
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            16),
                                                    gradient: LinearGradient(
                                                      colors: [
                                                        Colors.blue.shade50,
                                                        Colors.blue.shade100
                                                      ],
                                                      begin: Alignment.topLeft,
                                                      end:
                                                          Alignment.bottomRight,
                                                    ),
                                                  ),
                                                  child: Row(
                                                    children: [
                                                      // ICON
                                                      Container(
                                                        padding:
                                                            const EdgeInsets
                                                                .all(10),
                                                        decoration:
                                                            const BoxDecoration(
                                                          color: Colors.white,
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                        child: const Icon(
                                                            Icons.local_offer,
                                                            color: Colors.blue,
                                                            size: 20),
                                                      ),

                                                      const SizedBox(width: 15),

                                                      // NAME + QUANTITY
                                                      Expanded(
                                                        child: Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(c.couponName,
                                                                style: const TextStyle(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontSize:
                                                                        15)),
                                                            Text(
                                                              "Quantity: ${c.redeemedCount}",
                                                              style: const TextStyle(
                                                                  color: Colors
                                                                      .black54),
                                                            ),
                                                          ],
                                                        ),
                                                      ),

                                                      // TOTAL AMOUNT
                                                      Text(
                                                        "${(c.leafPrice * c.redeemedCount).toStringAsFixed(2)}AED",
                                                        style: const TextStyle(
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            fontSize: 16,
                                                            color: Colors.blue),
                                                      ),

                                                      const SizedBox(width: 10),

                                                      // ❌ DELETE BUTTON
                                                      InkWell(
                                                        onTap: () {
                                                          salesmanPro
                                                              .removeSelectedCoupon(
                                                                  index);
                                                          salesmanPro
                                                              .salesDetailsGrandTotalSum(
                                                                  widget
                                                                      .customerData);

                                                          // Then validate payments
                                                          salesmanPro
                                                              .checkGrandTotalAmount(
                                                            context,
                                                            "COUPON_UPDATE",
                                                            widget.customerData,
                                                            widget.fromWhere,
                                                          );
                                                        },
                                                        child: Container(
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(8),
                                                          decoration:
                                                              const BoxDecoration(
                                                            color: Colors
                                                                .redAccent,
                                                            shape:
                                                                BoxShape.circle,
                                                          ),
                                                          child: const Icon(
                                                              Icons.close,
                                                              size: 18,
                                                              color:
                                                                  Colors.white),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              );
                                            }),

                                            // ---------------------------------------------------
                                            // EXISTING PAYMENT FIELDS LOOP
                                            // ---------------------------------------------------
                                          ],
                                        ),
                                      ...salesmanPro.selectedPaymentTypes
                                          .map((payment) {
                                        // Skip generating a text field for coupon
                                        if (payment == "Coupon") {
                                          return const SizedBox.shrink();
                                        }
                                        if (salesmanPro
                                                .selectedPaymentTypes.length ==
                                            1) {
                                          return const SizedBox.shrink();
                                        }

                                        return Padding(
                                          padding:
                                              const EdgeInsets.only(top: 10),
                                          child: DecoratedBox(
                                            decoration: BoxDecoration(
                                              color: whiteFFFF,
                                              borderRadius:
                                                  BorderRadius.circular(14.0),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.grey
                                                      .withOpacity(0.1),
                                                  spreadRadius: 1,
                                                  blurRadius: 2,
                                                  offset: const Offset(0, 2),
                                                ),
                                              ],
                                            ),
                                            child: TextFormField(
                                              controller: salesmanPro
                                                  .paymentControllers[payment],
                                              decoration: InputDecoration(
                                                contentPadding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 10),
                                                hintText:
                                                    "Enter $payment Amount",
                                                hintStyle: TextStyle(
                                                  fontSize: font14,
                                                  fontWeight: wt400,
                                                  color: Colors.black54,
                                                ),
                                                border:
                                                    const OutlineInputBorder(
                                                  borderRadius:
                                                      BorderRadius.all(
                                                          Radius.circular(20)),
                                                  borderSide: BorderSide(
                                                      color: Colors.black12),
                                                ),
                                                errorText: payment == "Cash"
                                                    ? salesmanPro.errorText1
                                                    : payment == "Card"
                                                        ? salesmanPro.errorText2
                                                        : salesmanPro
                                                            .errorText3,
                                              ),
                                              onChanged: (value) {
                                                salesmanPro
                                                    .checkGrandTotalAmount(
                                                  context,
                                                  payment,
                                                  widget.customerData,
                                                  widget.fromWhere,
                                                );
                                              },
                                              keyboardType:
                                                  TextInputType.number,
                                              inputFormatters: [
                                                FilteringTextInputFormatter
                                                    .deny(RegExp(r'[-,]')),
                                              ],
                                            ),
                                          ),
                                        );
                                      }),
                                    ],
                                  ),
                                ),
                              )
                            : const SizedBox();
                        // :emptySizedBox;
                      },
                    ),

                  /*
                  Consumer<SalesManProvider>(
                      builder: (context458, salesmanPro, child) {
                    return salesmanPro.selectedPaymentTypes.contains('Coupon')
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              sizedBoxHT20,
                              PrimaryButtonWithIcon_Widget(
                                  text: 'Scan Barcode and Redeem',
                                  image:
                                      'assets/icons/barcodeAndRedeem_Icon.png',
                                  iconColor: blue3F9D,
                                  textColor: blue3F9D,
                                  backgroundColor: blueF3FF,
                                  fontSize: font12,
                                  fontweight: wt400,
                                  width: width / 1.1,
                                  onPressed: () {
                                    showDialog(
                                      context: context,
                                      builder: (_) => ShowCouponLeafScanDialog(
                                        customerData: widget.customerData,
                                        fromWhere: widget.fromWhere,
                                      ),
                                    );
                                  }),
                              Consumer<SalesExecutiveProvider>(
                                builder: (context, salesExPro, _) {
                                  final leaves =
                                      salesExPro.scannedRedeemedLeafs;
                                  if (leaves.isEmpty)
                                    return const SizedBox.shrink();

                                  return Padding(
                                    padding: const EdgeInsets.only(top: 12.0),
                                    child: Container(
                                      width: width / 1.1,
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: Colors.green.shade50,
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                            color: Colors.green.shade200),
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                'Scanned Leaves (${leaves.length})',
                                                style: TextStyle(
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.green.shade800,
                                                ),
                                              ),
                                              Text(
                                                'Total Value: ${(leaves.length * widget.customerData.customerPrice).toStringAsFixed(2)} AED',
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w600,
                                                  color: Colors.green.shade800,
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 8),
                                          Wrap(
                                            spacing: 8,
                                            runSpacing: 8,
                                            children: leaves.map((leaf) {
                                              return Chip(
                                                avatar: const Icon(
                                                    Icons
                                                        .confirmation_number_outlined,
                                                    size: 16,
                                                    color: blue3F9D),
                                                label: Text(
                                                  '${leaf['leafBarcode']} (Book ${leaf['bookId']} #${leaf['leafIndex']})',
                                                  style: const TextStyle(
                                                      fontSize: 11,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: blue3F9D),
                                                ),
                                                backgroundColor: Colors.white,
                                                deleteIcon: const Icon(
                                                    Icons.close,
                                                    size: 16,
                                                    color: Colors.red),
                                                onDeleted: () {
                                                  final smPro = Provider.of<
                                                          SalesManProvider>(
                                                      context,
                                                      listen: false);
                                                  salesExPro
                                                      .removeScannedCouponLeaf(
                                                    leaf: leaf,
                                                    customerData:
                                                        widget.customerData,
                                                    fromWhere: widget.fromWhere,
                                                    salesmanPro: smPro,
                                                    context: context,
                                                  );
                                                },
                                              );
                                            }).toList(),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ],
                          )
                        : emptySizedBox;
                  }),
                  */

                  Container(
                    margin: const EdgeInsets.only(top: 16),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 13),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Text_Widget(
                              text: 'Order Summary ',
                              fontSize: font14,
                              fontweight: wt500,
                            ),
                          ],
                        ),
                        sizedBoxHT5,
                        Consumer<SalesManProvider>(
                            builder: (context12, salesManPro, child) {
                          // Only use coupon count if "Coupon" is selected in payment section
                          double totalCouponUnits = salesManPro.selectedCoupons
                              .fold(0, (sum, c) => sum + c.redeemedCount);

                          double waterPrice =
                              (widget.customerData.customerPrice *
                                      salesManPro.dsrSaleCount) -
                                  (totalCouponUnits *
                                      widget.customerData.customerPrice);

                          return Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text:
                                    'Water (${salesManPro.dsrSaleCount} Item)',
                                fontSize: font14,
                              ),
                              Text_Widget(
                                text: "${waterPrice.toStringAsFixed(2)} AED",
                                fontSize: font14,
                              ),
                            ],
                          );
                        }),
                        // Removed redundant Pet bottle FOC summary block (merged into getSelectedProductsItems below)

                        // ─────────────────────────────────────────────────
                        if (widget.customerData.approvedFocBottles > 0 &&
                            (int.tryParse(
                                        salesmanPro.focSelectedCountCT.text) ??
                                    0) >
                                0)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 4),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text:
                                      'FOC Water (${salesmanPro.focSelectedCountCT.text})',
                                  fontSize: font14,
                                ),
                                Text_Widget(
                                  text: "0.0 AED",
                                  fontSize: font14,
                                ),
                              ],
                            ),
                          ),
                        if (((widget.customerData.approvedMarketingFocBottles ??
                                        0) >
                                    0 ||
                                (widget.customerData.extraRequestedMFOCCount ??
                                        0) >
                                    0) &&
                            (int.tryParse(
                                        salesmanPro.mFocSelectedCountCT.text) ??
                                    0) >
                                0)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 4),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text:
                                      'MFOC Water (${(salesmanPro.mFocSelectedCountCT.text)})',
                                  fontSize: font14,
                                ),
                                Text_Widget(
                                  text: "0.0 AED",
                                  fontSize: font14,
                                ),
                              ],
                            ),
                          ),
                        if ((widget.customerData.extraRequestedCount ?? 0) > 0)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 4),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text:
                                      'FOC Water (${salesmanPro.focSelectedCountCT.text})',
                                  fontSize: font14,
                                ),
                                Text_Widget(
                                  text: "0.0 AED",
                                  fontSize: font14,
                                ),
                              ],
                            ),
                          ),
                        sizedBoxHT10,
                        Visibility(
                          visible: salesmanPro.selectedCoupons.isNotEmpty,
                          child: Padding(
                            padding: const EdgeInsets.only(top: 4.0),
                            child: Consumer<SalesManProvider>(
                              builder: (context12, salesManPro, child) {
                                return Column(
                                  children:
                                      salesManPro.selectedCoupons.map((coupon) {
                                    return Padding(
                                      padding:
                                          const EdgeInsets.only(bottom: 2.0),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          Text_Widget(
                                            text: coupon.couponName,
                                            fontSize: font14,
                                          ),
                                          Text_Widget(
                                            text: " - ",
                                            fontSize: font14,
                                          ),
                                          Text_Widget(
                                            text: "(${coupon.redeemedCount})",
                                            fontSize: font14,
                                          ),
                                        ],
                                      ),
                                    );
                                  }).toList(),
                                );
                              },
                            ),
                          ),
                        ),

                        Consumer<SalesManProvider>(
                            builder: (context33, salesmanPro, child) {
                          return salesmanPro.petBottlesWithTissueList.any((e) =>
                                      e.isSelected && e.salesCount != 0) ||
                                  salesmanPro
                                      .getSelectedCouponItems()
                                      .isNotEmpty
                              ? Padding(
                                  padding: const EdgeInsets.only(top: 5),
                                  child: Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 4),
                                        decoration: BoxDecoration(
                                            color: blueF3FF,
                                            borderRadius:
                                                BorderRadius.circular(26)),
                                        child: Text_Widget(
                                          text: 'Other Items',
                                          fontSize: font10,
                                          color: blue3F9D,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : emptySizedBox;
                        }),
                        Consumer<SalesManProvider>(
                            builder: (context33, salesmanPro, child) {
                          return salesmanPro
                                  .getSelectedProductsItems()
                                  .isNotEmpty
                              ? Padding(
                                  padding: const EdgeInsets.only(top: 10),
                                  // Removed redundant Pet Bottle FOC Section (already listed in products)
                                  child: ListView.builder(
                                      itemCount: salesmanPro
                                          .getSelectedProductsItems()
                                          .length,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      itemBuilder:
                                          (BuildContext context5, int index) {
                                        var item = salesmanPro
                                            .getSelectedProductsItems()[index];
                                        return Column(
                                          children: [
                                            if (item.salesCount > 0)
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    bottom: 3),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Expanded(
                                                      child: Text_Widget(
                                                        text:
                                                            '${item.productName} (${item.salesCount})',
                                                        fontSize: font13,
                                                      ),
                                                    ),
                                                    // Text_Widget(
                                                    //   text:
                                                    //       '${(item.price * item.salesCount).toStringAsFixed(2)} AED',
                                                    //   fontSize: font13,
                                                    // )
                                                    Text_Widget(
                                                      text:
                                                          '${(item.taxType == "EXCLUDING" ? (item.price * item.salesCount * 1.05) : (item.price * item.salesCount)).toStringAsFixed(2)} AED', // ← ITHU MAATHRAM: same check
                                                      fontSize: font13,
                                                    )
                                                  ],
                                                ),
                                              ),
                                            if (item.focCount > 0)
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    bottom: 3),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Expanded(
                                                      child: Text_Widget(
                                                        text:
                                                            '${item.productName} (${item.focCount}) Foc',
                                                        fontSize: font13,
                                                      ),
                                                    ),
                                                    Text_Widget(
                                                      text: '0.00 AED',
                                                      fontSize: font13,
                                                    )
                                                  ],
                                                ),
                                              ),
                                          ],
                                        );
                                      }),
                                )
                              : emptySizedBox;
                        }),
                        Consumer<SalesManProvider>(
                            builder: (context33, salesmanPro, child) {
                          return salesmanPro.getSelectedCouponItems().isNotEmpty
                              ? Padding(
                                  padding: const EdgeInsets.only(top: 10),
                                  child: ListView.builder(
                                      itemCount: salesmanPro
                                          .getSelectedCouponItems()
                                          .length,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      itemBuilder:
                                          (BuildContext context5, int index) {
                                        var item = salesmanPro
                                            .getSelectedCouponItems()[index];
                                        return Padding(
                                          padding:
                                              const EdgeInsets.only(bottom: 5),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Expanded(
                                                child: Text_Widget(
                                                  text:
                                                      '${item.couponName} (${item.selectedQuantity})',
                                                  fontSize: font13,
                                                  fontweight: FontWeight.w400,
                                                ),
                                              ),
                                              Text_Widget(
                                                text:
                                                    '${(item.couponPrice * item.selectedQuantity).toStringAsFixed(2)} AED',
                                                fontSize: font13,
                                              )
                                            ],
                                          ),
                                        );
                                      }),
                                )
                              : emptySizedBox;
                        }),

                        /// extra
                        Consumer<SalesManProvider>(
                            builder: (context33, salesmanPro, child) {
                          return salesmanPro.extraFiveGallonDepositQty != 0 ||
                                  salesmanPro.extraFiveGallonFacilityQty != 0 ||
                                  salesmanPro
                                      .getSelectedExtraAgreementItems()
                                      .any((e) =>
                                          e.isSelected &&
                                          e.salesCount != 0 &&
                                          (!e.productName
                                                  .toLowerCase()
                                                  .contains('coupon') ||
                                              e.productName
                                                  .toLowerCase()
                                                  .contains('cooler') ||
                                              e.productName
                                                  .toLowerCase()
                                                  .contains('dispenser')))
                              ? Padding(
                                  padding: const EdgeInsets.only(top: 10),
                                  child: Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 4),
                                        decoration: BoxDecoration(
                                            color: blueF3FF,
                                            borderRadius:
                                                BorderRadius.circular(26)),
                                        child: Text_Widget(
                                          text: 'Extra Agreement',
                                          fontSize: font10,
                                          color: blue3F9D,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : const SizedBox();
                        }),
                        // Consumer<SalesManProvider>(
                        //     builder: (context12,salesManPro,child) {
                        //       return salesmanPro.extraFiveGallonDepositQty!=0||
                        //           salesmanPro.extraFiveGallonFacilityQty!=0?
                        //         Padding(
                        //         padding: const EdgeInsets.only(top: 8),
                        //         child: Row(
                        //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        //           children: [
                        //             Text_Widget(
                        //               text: 'Water (${(salesManPro.extraFiveGallonFacilityQty+salesManPro.extraFiveGallonDepositQty)} Item)',
                        //               fontSize: font14,
                        //             ),
                        //             Text_Widget(
                        //               text:"${customerData.customerPrice*(salesManPro.extraFiveGallonFacilityQty+salesManPro.extraFiveGallonDepositQty)} AED",
                        //               fontSize: font14,
                        //             ),
                        //           ],
                        //         ),
                        //       ):emptySizedBox;
                        //     }
                        // ),
                        Consumer<SalesManProvider>(
                            builder: (context23, salesManPro, child) {
                          return salesManPro.extraFiveGallonDepositQty != 0
                              ? Padding(
                                  padding: const EdgeInsets.only(top: 5),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                        text:
                                            'Five Gallon - Deposit (${salesManPro.extraFiveGallonDepositQty})',
                                        fontSize: font14,
                                      ),
                                      Text_Widget(
                                        text:
                                            '${salesManPro.extraFiveGallonTotalPrice} AED',
                                        fontSize: font14,
                                      )
                                    ],
                                  ),
                                )
                              : emptySizedBox;
                        }),
                        Consumer<SalesManProvider>(
                            builder: (context23, salesManPro, child) {
                          return salesManPro.extraFiveGallonFacilityQty != 0
                              ? Padding(
                                  padding: const EdgeInsets.only(top: 5),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                        text:
                                            'Five Gallon - Facility (${salesManPro.extraFiveGallonFacilityQty})',
                                        fontSize: font14,
                                      ),
                                      Text_Widget(
                                        text: '0 AED',
                                        fontSize: font14,
                                      )
                                    ],
                                  ),
                                )
                              : emptySizedBox;
                        }),
                        Consumer<SalesManProvider>(
                            builder: (context33, salesManPro, child) {
                          return salesManPro
                                  .getSelectedExtraAgreementItems()
                                  .where((item) => !item.productName
                                      .toLowerCase()
                                      .contains('coupon'))
                                  .isNotEmpty
                              ? Padding(
                                  padding: const EdgeInsets.only(top: 5),
                                  child: ListView.builder(
                                      itemCount: salesManPro
                                          .getSelectedExtraAgreementItems()
                                          .where((item) => !item.productName
                                              .toLowerCase()
                                              .contains('coupon'))
                                          .length,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      itemBuilder:
                                          (BuildContext context5, int index) {
                                        var item = salesManPro
                                            .getSelectedExtraAgreementItems()
                                            .where((item) => !item.productName
                                                .toLowerCase()
                                                .contains('coupon'))
                                            .toList()[index];
                                        return Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Text_Widget(
                                                text:
                                                    '${item.productName} - ${item.plans}(${item.salesCount})',
                                                fontSize: font14,
                                              ),
                                            ),
                                            // Text_Widget(
                                            //   text:
                                            //       '${item.plans == "Sale" ? item.price * item.salesCount : 0} AED',
                                            //   fontSize: font14,
                                            // )
                                            Text_Widget(
                                              text: item.plans == "Sale"
                                                  ? '${(item.taxType == "EXCLUDING" ? (item.price * item.salesCount * 1.05) : (item.price * item.salesCount)).toStringAsFixed(2)} AED' // ← ITHU MAATHRAM: taxType check add cheythu
                                                  : '0 AED',
                                              fontSize: font14,
                                            )
                                          ],
                                        );
                                      }),
                                )
                              : emptySizedBox;
                        }),

                        /// return
                        Consumer<SalesManProvider>(
                            builder: (context33, salesmanPro, child) {
                          return salesmanPro.fiveGallonReturnDeposit != 0 ||
                                  salesmanPro.fiveGallonReturnFacility != 0 ||
                                  salesmanPro.fiveGallonReturnFoc != 0 ||
                                  salesmanPro
                                      .getSelectedReturnAgreementItems()
                                      .any((e) =>
                                          e.salesCount != 0 &&
                                          !e.productName
                                              .toLowerCase()
                                              .contains('coupon'))
                              ? Padding(
                                  padding: const EdgeInsets.only(
                                      bottom: 8.0, top: 8),
                                  child: Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 4),
                                        decoration: BoxDecoration(
                                            color: blueF3FF,
                                            borderRadius:
                                                BorderRadius.circular(26)),
                                        child: Text_Widget(
                                          text: 'Return Agreement',
                                          fontSize: font10,
                                          color: blue3F9D,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : const SizedBox();
                        }),
                        Consumer<SalesManProvider>(
                            builder: (context34, salesmanPro, child) {
                          return salesmanPro.fiveGallonReturnDeposit != 0
                              ? Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                      text:
                                          'Five Gallon - Deposit (${salesmanPro.fiveGallonReturnDeposit})',
                                      fontSize: font13,
                                      fontweight: wt400,
                                      color: Colors.black,
                                    ),
                                    Text_Widget(
                                      text:
                                          '${salesmanPro.fiveGallonReturnDeposit * widget.customerData.fiveGallonBottle.depositPrice} AED',
                                      fontSize: font13,
                                      fontweight: wt400,
                                      color: Colors.black,
                                    ),
                                  ],
                                )
                              : emptySizedBox;
                        }),
                        Consumer<SalesManProvider>(
                            builder: (context34, salesmanPro, child) {
                          return salesmanPro.fiveGallonReturnFacility != 0
                              ? Padding(
                                  padding: const EdgeInsets.only(top: 5),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                        text:
                                            'Five Gallon - Facility (${salesmanPro.fiveGallonReturnFacility})',
                                        fontSize: font13,
                                        fontweight: wt400,
                                        color: Colors.black,
                                      ),
                                      Text_Widget(
                                        text: '0 AED',
                                        fontSize: font13,
                                        fontweight: wt400,
                                        color: Colors.black,
                                      ),
                                    ],
                                  ),
                                )
                              : emptySizedBox;
                        }),
                        Consumer<SalesManProvider>(
                            builder: (context34, salesmanPro, child) {
                          return salesmanPro.fiveGallonReturnFoc != 0
                              ? Padding(
                                  padding: const EdgeInsets.only(top: 5),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                        text:
                                            'Five Gallon - FOC (${salesmanPro.fiveGallonReturnFoc})',
                                        fontSize: font13,
                                        fontweight: wt400,
                                        color: Colors.black,
                                      ),
                                      Text_Widget(
                                        text: '0 AED',
                                        fontSize: font13,
                                        fontweight: wt400,
                                        color: Colors.black,
                                      ),
                                    ],
                                  ),
                                )
                              : emptySizedBox;
                        }),
                        Consumer<SalesManProvider>(
                            builder: (context33, salesExPro, child) {
                          return salesExPro
                                  .getSelectedReturnAgreementItems()
                                  .where((item) => !item.productName
                                      .toLowerCase()
                                      .contains('coupon'))
                                  .isNotEmpty
                              ? Padding(
                                  padding: const EdgeInsets.only(
                                    top: 5,
                                  ),
                                  child: ListView.builder(
                                      itemCount: salesExPro
                                          .getSelectedReturnAgreementItems()
                                          .where((item) => !item.productName
                                              .toLowerCase()
                                              .contains('coupon'))
                                          .length,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      itemBuilder:
                                          (BuildContext context5, int index) {
                                        var item = salesExPro
                                            .getSelectedReturnAgreementItems()
                                            .where((item) => !item.productName
                                                .toLowerCase()
                                                .contains('coupon'))
                                            .toList()[index];
                                        return Padding(
                                          padding:
                                              const EdgeInsets.only(bottom: 5),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Expanded(
                                                child: Text_Widget(
                                                  text:
                                                      '${item.productName} - Facility(${item.salesCount})',
                                                  fontSize: font13,
                                                ),
                                              ),
                                              Text_Widget(
                                                // text: '${item.price*item.saleCount} AED',
                                                text: '0 AED',
                                                fontSize: font13,
                                              )
                                            ],
                                          ),
                                        );
                                      }),
                                )
                              : emptySizedBox;
                        }),

                        /// lost
                        Consumer<SalesManProvider>(
                            builder: (context33, salesmanPro, child) {
                          return salesmanPro.fiveGallonLostDeposit != 0 ||
                                  salesmanPro.fiveGallonLostFacility != 0 ||
                                  salesmanPro.lostFocQuantity != 0 ||
                                  salesmanPro
                                      .getSelectedLostAgreementItems()
                                      .any((e) => e.salesCount != 0)
                              ? Padding(
                                  padding: const EdgeInsets.only(
                                      bottom: 8.0, top: 8),
                                  child: Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 4),
                                        decoration: BoxDecoration(
                                            color: blueF3FF,
                                            borderRadius:
                                                BorderRadius.circular(26)),
                                        child: Text_Widget(
                                          text: 'Lost Agreement',
                                          fontSize: font10,
                                          color: blue3F9D,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : const SizedBox();
                        }),
                        Consumer<SalesManProvider>(
                            builder: (context34, salesmanPro, child) {
                          return salesmanPro.fiveGallonLostDeposit != 0
                              ? Padding(
                                  padding: const EdgeInsets.only(bottom: 5),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                        text:
                                            'Five Gallon - Deposit (${salesmanPro.fiveGallonLostDeposit})',
                                        fontSize: font13,
                                        fontweight: wt400,
                                        color: Colors.black,
                                      ),
                                      Text_Widget(
                                        text:
                                            '${salesmanPro.fiveGallonLostDeposit * widget.customerData.fiveGallonBottle.depositPrice} AED',
                                        fontSize: font13,
                                        fontweight: wt400,
                                        color: Colors.black,
                                      ),
                                    ],
                                  ),
                                )
                              : emptySizedBox;
                        }),
                        Consumer<SalesManProvider>(
                            builder: (context34, salesmanPro, child) {
                          return salesmanPro.fiveGallonLostFacility != 0
                              ? Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                      text:
                                          'Five Gallon - Facility (${salesmanPro.fiveGallonLostFacility})',
                                      fontSize: font13,
                                      fontweight: wt400,
                                      color: Colors.black,
                                    ),
                                    Text_Widget(
                                      text:
                                          '${salesmanPro.fiveGallonLostFacility * widget.customerData.fiveGallonBottle.depositPrice} AED',
                                      fontSize: font13,
                                      fontweight: wt400,
                                      color: Colors.black,
                                    ),
                                  ],
                                )
                              : emptySizedBox;
                        }),
                        Consumer<SalesManProvider>(
                            builder: (context34, salesmanPro, child) {
                          return salesmanPro.lostFocQuantity != 0
                              ? Padding(
                                  padding: const EdgeInsets.only(top: 5),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                        text:
                                            'Five Gallon - FOC (${salesmanPro.lostFocQuantity})',
                                        fontSize: font13,
                                        fontweight: wt400,
                                        color: Colors.black,
                                      ),
                                      Text_Widget(
                                        text:
                                            '${salesmanPro.lostFocQuantity * widget.customerData.fiveGallonBottle.depositPrice} AED',
                                        fontSize: font13,
                                        fontweight: wt400,
                                        color: Colors.black,
                                      ),
                                    ],
                                  ),
                                )
                              : emptySizedBox;
                        }),
                        Consumer<SalesManProvider>(
                            builder: (context33, salesExPro, child) {
                          return salesExPro
                                  .getSelectedLostAgreementItems()
                                  .where((item) => !item.productName
                                      .toLowerCase()
                                      .contains('coupon'))
                                  .isNotEmpty
                              ? Padding(
                                  padding: const EdgeInsets.only(top: 5),
                                  child: ListView.builder(
                                      itemCount: salesExPro
                                          .getSelectedLostAgreementItems()
                                          .where((item) => !item.productName
                                              .toLowerCase()
                                              .contains('coupon'))
                                          .length,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      itemBuilder:
                                          (BuildContext context5, int index) {
                                        var item = salesExPro
                                            .getSelectedLostAgreementItems()
                                            .where((item) => !item.productName
                                                .toLowerCase()
                                                .contains('coupon'))
                                            .toList()[index];
                                        return Padding(
                                          padding:
                                              const EdgeInsets.only(bottom: 5),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Expanded(
                                                child: Text_Widget(
                                                  text:
                                                      '${item.productName} - Facility(${item.salesCount})',
                                                  fontSize: font13,
                                                ),
                                              ),
                                              Text_Widget(
                                                text:
                                                    '${item.price * item.salesCount} AED',
                                                fontSize: font13,
                                              )
                                            ],
                                          ),
                                        );
                                      }),
                                )
                              : emptySizedBox;
                        }),
                        Consumer<SalesManProvider>(
                            builder: (context32, salesmanPro, child) {
                          return salesmanPro.isCancelAgreement == "YES"
                              ? Column(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(bottom: 8, top: 8),
                                      child: Row(
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 4),
                                            decoration: BoxDecoration(
                                                color: blueF3FF,
                                                borderRadius: BorderRadius.circular(26)),
                                            child: Text_Widget(
                                              text: 'Cancel Agreement',
                                              fontSize: font10,
                                              color: blue3F9D,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    // Consumer<SalesManProvider>(builder:
                                    //     (context33, salesmanPro, child) {
                                    //   return salesmanPro
                                    //                   .fiveGallonLostDeposit !=
                                    //               0 ||
                                    //           salesmanPro
                                    //                   .fiveGallonLostFacility !=
                                    //               0 ||
                                    //           salesmanPro
                                    //               .getSelectedLostAgreementItems()
                                    //               .any((e) => e.salesCount != 0)
                                    //       ? Padding(
                                    //           padding: const EdgeInsets.only(
                                    //               bottom: 8, top: 8),
                                    //           child: Row(
                                    //             children: [
                                    //               Container(
                                    //                 padding: const EdgeInsets
                                    //                     .symmetric(
                                    //                     horizontal: 4),
                                    //                 decoration: BoxDecoration(
                                    //                     color: blueF3FF,
                                    //                     borderRadius:
                                    //                         BorderRadius
                                    //                             .circular(26)),
                                    //                 child: Text_Widget(
                                    //                   text: 'Cancel Agreement',
                                    //                   fontSize: font10,
                                    //                   color: blue3F9D,
                                    //                 ),
                                    //               ),
                                    //             ],
                                    //           ),
                                    //         )
                                    //       : const SizedBox();
                                    // }),
                                    // Consumer<SalesManProvider>(builder:
                                    //     (context34, salesmanPro, child) {
                                    //   return Row(
                                    //     mainAxisAlignment:
                                    //         MainAxisAlignment.spaceBetween,
                                    //     children: [
                                    //       Text_Widget(
                                    //         text:
                                    //             'Five Gallon - Deposit (${widget.customerData.fiveGallonBottle.deposit})',
                                    //         fontSize: font13,
                                    //         fontweight: wt400,
                                    //         color: Colors.black,
                                    //       ),
                                    //       Text_Widget(
                                    //         text:
                                    //             '${widget.customerData.fiveGallonBottle.deposit * widget.customerData.fiveGallonBottle.depositPrice} AED',
                                    //         fontSize: font13,
                                    //         fontweight: wt400,
                                    //         color: Colors.black,
                                    //       ),
                                    //     ],
                                    //   );
                                    // }),
                                    // Consumer<SalesManProvider>(builder:
                                    //     (context34, salesmanPro, child) {
                                    //   return Padding(
                                    //     padding: const EdgeInsets.only(top: 5),
                                    //     child: Row(
                                    //       mainAxisAlignment:
                                    //           MainAxisAlignment.spaceBetween,
                                    //       children: [
                                    //         Text_Widget(
                                    //           text:
                                    //               'Five Gallon - Facility (${widget.customerData.fiveGallonBottle.facility})',
                                    //           fontSize: font13,
                                    //           fontweight: wt400,
                                    //           color: Colors.black,
                                    //         ),
                                    //         Text_Widget(
                                    //           text: '0 AED',
                                    //           fontSize: font13,
                                    //           fontweight: wt400,
                                    //           color: Colors.black,
                                    //         ),
                                    //       ],
                                    //     ),
                                    //   );
                                    // }),
                                    // Consumer<SalesManProvider>(builder:
                                    //     (context53, salesmanPro, child) {
                                    //   return Padding(
                                    //     padding: const EdgeInsets.only(top: 5),
                                    //     child: ListView.builder(
                                    //         itemCount: salesmanPro
                                    //             .cancelledAccessoriesList
                                    //             .length,
                                    //         physics:
                                    //             const NeverScrollableScrollPhysics(),
                                    //         shrinkWrap: true,
                                    //         itemBuilder: (BuildContext context5,
                                    //             int index) {
                                    //           var item = salesmanPro
                                    //                   .cancelledAccessoriesList[
                                    //               index];
                                    //           return Row(
                                    //             mainAxisAlignment:
                                    //                 MainAxisAlignment
                                    //                     .spaceBetween,
                                    //             children: [
                                    //               Expanded(
                                    //                 child: Text_Widget(
                                    //                   text:
                                    //                       '${item.productName} - Facility(${item.quantity})',
                                    //                   fontSize: font13,
                                    //                 ),
                                    //               ),
                                    //               Text_Widget(
                                    //                 text: '0 AED',
                                    //                 fontSize: font13,
                                    //               )
                                    //             ],
                                    //           );
                                    //         }),
                                    //   );
                                    // }),
                                    Consumer<SalesManProvider>(builder:
                                        (context34, salesmanPro, child) {
                                      final bool isLostAgreementFlow =
                                          widget.ticketData?.callType ==
                                                  "LostAgreement" ||
                                              widget.ticketData?.callType ==
                                                  "LostAdjustment";
                                      final int cancelDepositQty =
                                          isLostAgreementFlow
                                              ? salesmanPro
                                                  .cancelledDepositFiveGallon
                                              : widget.customerData
                                                  .fiveGallonBottle.deposit;

                                      if (isLostAgreementFlow &&
                                          cancelDepositQty <= 0) {
                                        return emptySizedBox;
                                      }

                                      return Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text_Widget(
                                            text:
                                                'Five Gallon - Deposit ($cancelDepositQty)',
                                            fontSize: font13,
                                            fontweight: wt400,
                                            color: Colors.black,
                                          ),
                                          Text_Widget(
                                            text:
                                                '${cancelDepositQty * widget.customerData.fiveGallonBottle.depositPrice} AED',
                                            fontSize: font13,
                                            fontweight: wt400,
                                            color: Colors.black,
                                          ),
                                        ],
                                      );
                                    }),
                                    Consumer<SalesManProvider>(builder:
                                        (context34, salesmanPro, child) {
                                      final bool isLostAgreementFlow =
                                          widget.ticketData?.callType ==
                                                  "LostAgreement" ||
                                              widget.ticketData?.callType ==
                                                  "LostAdjustment";
                                      final int cancelFacilityQty =
                                          isLostAgreementFlow
                                              ? salesmanPro
                                                  .cancelledFacilityFiveGallon
                                              : widget.customerData
                                                  .fiveGallonBottle.facility;

                                      if (isLostAgreementFlow &&
                                          cancelFacilityQty <= 0) {
                                        return emptySizedBox;
                                      }

                                      return Padding(
                                        padding: const EdgeInsets.only(top: 5),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text_Widget(
                                              text:
                                                  'Five Gallon - Facility ($cancelFacilityQty)',
                                              fontSize: font13,
                                              fontweight: wt400,
                                              color: Colors.black,
                                            ),
                                            Text_Widget(
                                              text: '0 AED',
                                              fontSize: font13,
                                              fontweight: wt400,
                                              color: Colors.black,
                                            ),
                                          ],
                                        ),
                                      );
                                    }),
                                    Consumer<SalesManProvider>(builder:
                                        (context53, salesmanPro, child) {
                                      final bool isLostAgreementFlow =
                                          widget.ticketData?.callType ==
                                                  "LostAgreement" ||
                                              widget.ticketData?.callType ==
                                                  "LostAdjustment";
                                      final accessoriesToShow =
                                          isLostAgreementFlow
                                              ? salesmanPro
                                                  .cancelledAccessoriesList
                                                  .where(
                                                      (e) => e.salesCount > 0)
                                                  .toList()
                                              : salesmanPro
                                                  .cancelledAccessoriesList;

                                      if (accessoriesToShow.isEmpty) {
                                        return emptySizedBox;
                                      }

                                      return Padding(
                                        padding: const EdgeInsets.only(top: 5),
                                        child: ListView.builder(
                                            itemCount:
                                                accessoriesToShow.length,
                                            physics:
                                                const NeverScrollableScrollPhysics(),
                                            shrinkWrap: true,
                                            itemBuilder: (BuildContext context5,
                                                int index) {
                                              var item =
                                                  accessoriesToShow[index];
                                              final int displayQty =
                                                  isLostAgreementFlow
                                                      ? item.salesCount
                                                      : item.quantity;
                                              return Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Expanded(
                                                    child: Text_Widget(
                                                      text:
                                                          '${item.productName} - Facility($displayQty)',
                                                      fontSize: font13,
                                                    ),
                                                  ),
                                                  Text_Widget(
                                                    text: '0 AED',
                                                    fontSize: font13,
                                                  )
                                                ],
                                              );
                                            }),
                                      );
                                    }),
                                  ],
                                )
                              : emptySizedBox;
                        }),
                        // Consumer<SalesManProvider>(
                        //     builder: (context12, salesManPro, child) {
                        //   return salesManPro.bankTransferAmount > 0
                        //       ? Padding(
                        //           padding: const EdgeInsets.only(top: 5),
                        //           child: Row(
                        //             mainAxisAlignment:
                        //                 MainAxisAlignment.spaceBetween,
                        //             children: [
                        //               Text_Widget(
                        //                 text: 'Bank Transfer Amount',
                        //                 fontSize: font14,
                        //                 color: red3B30,
                        //               ),
                        //               Text_Widget(
                        //                 text:
                        //                     "${salesManPro.bankTransferAmount} AED",
                        //                 fontSize: font14,
                        //                 fontweight: FontWeight.w500,
                        //                 color: red3B30,
                        //               ),
                        //             ],
                        //           ),
                        //         )
                        //       : emptySizedBox;
                        // }),
                        sizedBoxHT5,

                        const Divider(
                          color: grey9B9B,
                          thickness: 1,
                        ),
                        sizedBoxHT5,
                        Consumer<SalesManProvider>(
                          builder: (context23, saleManPro, child) {
                            // Get values directly from provider
                            double subtotal = saleManPro
                                .taxableTotal; // Subtotal (taxable items only, no VAT, no deposit)
                            double vatAmount = saleManPro
                                .vatValue; // VAT amount (5% on taxable items)
                            double totalDepositAmount =
                                saleManPro.depositTotal; // Deposit amount
                            double finalTotal = (saleManPro.isCancelAgreement == "YES" && saleManPro.salesDetailsGrandTotal == 0)
                                ? saleManPro.cancelAgreementGrandTotal
                                : saleManPro.salesDetailsGrandTotal; // Grand total
                            // For display: show absolute values for subtotal and VAT (always positive)
                            // But keep deposit and total with their actual sign
                            double displaySubtotal = subtotal.abs();
                            double displayVAT = vatAmount.abs();
                            double displayNetAmount =
                                displaySubtotal + displayVAT;

                            // print(customerData.customerTaxCategory);
                            // print("customerData.customerTaxCategory");
                            // print("Subtotal (taxable items only, no VAT): $subtotal");
                            // print("Display Subtotal (absolute): $displaySubtotal");
                            // print("VAT Amount (5%): $vatAmount");
                            // print("Display VAT (absolute): $displayVAT");
                            // print("Display Net Amount: $displayNetAmount");
                            // print("Deposit Amount: $totalDepositAmount");
                            // print("Final Total: $finalTotal");

                            return Column(
                              children: [
                                // Show Subtotal and VAT breakdown ONLY for EXCLUDING customers
                                // Show for both positive (sales) and negative (returns) amounts
                                if ((widget.customerData.customerTaxCategory ==
                                                "EXCLUDING" ||
                                            (widget
                                                    .customerData
                                                    .customerTaxCategory
                                                    ?.isEmpty ??
                                                true)) &&
                                        vatAmount != 0 ||
                                    saleManPro.extraVatForExcludingOverride >
                                        0) ...[
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                        text: 'Subtotal',
                                        fontSize: font14,
                                        fontweight: wt500,
                                      ),
                                      Text_Widget(
                                        text:
                                            '${displaySubtotal.toStringAsFixed(2)} AED',
                                        fontSize: font14,
                                        fontweight: wt500,
                                      ),
                                    ],
                                  ),
                                  sizedBoxHT5,
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                        text: 'VAT (5%)',
                                        fontSize: font14,
                                        fontweight: wt500,
                                      ),
                                      Text_Widget(
                                        text:
                                            '${displayVAT.toStringAsFixed(2)} AED',
                                        fontSize: font14,
                                        fontweight: wt500,
                                      ),
                                    ],
                                  ),
                                  if (totalDepositAmount != 0) ...[
                                    sizedBoxHT5,
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                          text: 'Net Amount',
                                          fontSize: font14,
                                          fontweight: wt600,
                                          color: blue3F9D,
                                        ),
                                        Text_Widget(
                                          text:
                                              '${displayNetAmount.toStringAsFixed(2)} AED',
                                          fontSize: font14,
                                          fontweight: wt600,
                                          color: blue3F9D,
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT5,
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                          text: totalDepositAmount < 0
                                              ? 'Deposit Return (No VAT)'
                                              : 'Deposit (No VAT)',
                                          fontSize: font14,
                                          fontweight: wt500,
                                        ),
                                        Text_Widget(
                                          text:
                                              '${totalDepositAmount.toStringAsFixed(2)} AED',
                                          fontSize: font14,
                                          fontweight: wt500,
                                        ),
                                      ],
                                    ),
                                  ],
                                  sizedBoxHT5,
                                ],
                                // Total - always shown
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                      text: 'Total',
                                      fontSize: font14,
                                      fontweight: wt600,
                                    ),
                                    Text_Widget(
                                      text:
                                          "${finalTotal.toStringAsFixed(2)} AED",
                                      fontSize: font14,
                                      fontweight: wt600,
                                    ),
                                  ],
                                ),
                              ],
                            );
                          },
                        ),
                        sizedBoxHT5,
                        if (widget.fromWhere == "PHONE_ORDER" &&
                            // salesmanPro.salesDetailsGrandTotal - salesmanPro.bankTransferAmount > 0)
                            salesmanPro.salesDetailsGrandTotal > 0)
                          Consumer<SalesManProvider>(
                            builder: (context24, saleManPro, child) {
                              // Simply use the already calculated final total from the provider
                              double finalTotal =
                                  saleManPro.salesDetailsGrandTotal;
                              // double payableAmount = finalTotal - saleManPro.bankTransferAmount;
                              double payableAmount = finalTotal;

                              return Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text_Widget(
                                    text: 'Payable Amount',
                                    fontSize: font14,
                                    fontweight: wt600,
                                  ),
                                  Text_Widget(
                                    text:
                                        "${payableAmount.toStringAsFixed(2)} AED",
                                    fontSize: font14,
                                    fontweight: wt600,
                                  ),
                                ],
                              );
                            },
                          ),
                      ],
                    ),
                  ),
                  sizedBoxHT20,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Consumer<SalesManProvider>(
                          builder: (context15, salesmanPro, child) {
                        return SecondaryButton_Widget(
                            width: width / 2.2,
                            text: 'Cancel Order',
                            onPressed: () {
                              salesmanPro.selectedCancelReason = "";
                              salesmanPro.unAvailableReason = "";
                              salesmanPro.selectedCancellationTye("Cancelled");
                              callNext(
                                  OrderCancellationForSalesman(
                                    customerData: widget.customerData,
                                    fromWhere: widget.fromWhere,
                                    phoneOrderId: widget.phoneOrderId,
                                    userDesignation: widget.userDesignation,
                                  ),
                                  context);
                            });
                      }),
                      Consumer<SalesManProvider>(
                        builder: (context32, salesManProvider, child) {
                          return PrimaryButton_Widget(
                            text: salesManProvider.isProcessing
                                ? 'Processing...'
                                : 'Submit',
                            width: width / 2.2,
                            onPressed: (salesManProvider.isProcessing ||
                                    !salesManProvider.itemSelectedOrNot())
                                ? null
                                : () => salesManProvider.saleRunOnce(() async {
                                      log("Submit button pressed sales cusromer id "
                                          "${widget.customerData.customerId} and name ${widget.customerData.customerName} and phone ${widget.customerData.customerPhone}");
                                      ServiceAgreementProviderForSE
                                          agreementPro = Provider.of<
                                                  ServiceAgreementProviderForSE>(
                                              context,
                                              listen: false);
                                      print(salesManProvider.dsrSaleCount);
                                      print('bhjbhjbdajhbhjbash');
                                      final bool stockOk = widget.newfrom == 'CONSUMPTION_PORTAL'
                                          ? true
                                          : await salesManProvider
                                          .checkStockAvailability(context);
                                      if (!stockOk) return;

                                      // Set selectedIndexforinvoice based on whether there's a NEW agreement
                                      // If selectedSaleAgreements.isEmpty AND no products selected → set to 1 (Tax Invoice only)
                                      // If selectedSaleAgreements.isNotEmpty OR products selected → set to 0 (Service Agreements)
                                      bool hasNewAgreement = salesManProvider
                                              .selectedSaleAgreements
                                              .isNotEmpty ||
                                          !salesManProvider
                                              .itemSelectedOrNot(); // products selected
                                      agreementPro.updateIndexforinvoice(
                                          hasNewAgreement ? 0 : 1);

                                      if (salesManProvider.selectedPaymentTypes
                                          .contains("Coupon")) {
                                        if (salesManProvider
                                            .selectedCoupons.isEmpty) {
                                          showSnackbar(context,
                                              "Please select at least one coupon");
                                          return;
                                        }

                                        int totalUnits = salesManProvider
                                            .selectedCoupons
                                            .fold(
                                                0,
                                                (sum, c) =>
                                                    sum + c.redeemedCount);

                                        if (totalUnits <= 0) {
                                          showSnackbar(context,
                                              "Please enter coupon quantities");
                                          return;
                                        }
                                      }

                                      final int focCount = int.tryParse(
                                              salesManProvider
                                                  .focSelectedCountCT.text) ??
                                          0;
                                      final int mFoc = int.tryParse(
                                              salesManProvider
                                                  .mFocSelectedCountCT.text) ??
                                          0;

                                      print(
                                          '${salesManProvider.itemSelectedOrNot()} KMRFKRMFRKF '
                                          '${salesManProvider.selectedSaleAgreements.isEmpty} $focCount');
                                      if (!salesManProvider
                                          .itemSelectedOrNot()) {
                                        showSnackbar(context,
                                            "Please select a product or agreement");
                                        return;
                                      }
                                      // await handleSale(context);
                                      showDialog(
                                        context: context,
                                        barrierDismissible: false,
                                        builder: (dialogContext) {
                                          return Dialog(
                                            backgroundColor: Colors.transparent,
                                            insetPadding:
                                                const EdgeInsets.symmetric(
                                                    horizontal: 18,
                                                    vertical: 15),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(28),
                                                gradient: const LinearGradient(
                                                  colors: [
                                                    Color(0xff1E3C72),
                                                    Color(0xff2A5298),
                                                    Color(0xff4A90E2),
                                                  ],
                                                  begin: Alignment.topLeft,
                                                  end: Alignment.bottomRight,
                                                ),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Colors.blue
                                                        .withOpacity(.35),
                                                    blurRadius: 30,
                                                    offset: const Offset(0, 15),
                                                  ),
                                                ],
                                              ),
                                              child: Container(
                                                margin: const EdgeInsets.all(2),
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(26),
                                                  color:
                                                      const Color(0xffF4F8FF),
                                                ),
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.fromLTRB(
                                                          18, 16, 18, 16),
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      // Header Icon
                                                      Container(
                                                        height: 52,
                                                        width: 52,
                                                        decoration:
                                                            BoxDecoration(
                                                          gradient:
                                                              const LinearGradient(
                                                            colors: [
                                                              Color(0xff3A8DFF),
                                                              Color(0xff0059D6),
                                                            ],
                                                          ),
                                                          shape:
                                                              BoxShape.circle,
                                                          boxShadow: [
                                                            BoxShadow(
                                                              color: Colors.blue
                                                                  .withOpacity(
                                                                      .35),
                                                              blurRadius: 14,
                                                            ),
                                                          ],
                                                        ),
                                                        child: const Icon(
                                                          Icons
                                                              .shopping_cart_checkout_outlined,
                                                          color: Colors.white,
                                                          size: 26,
                                                        ),
                                                      ),
                                                      const SizedBox(
                                                          height: 10),

                                                      Text_Widget(
                                                        text: 'Confirm Order',
                                                        fontSize: font16,
                                                        fontweight: wt600,
                                                      ),
                                                      const SizedBox(height: 4),
                                                      Text(
                                                        "Please review your order details before proceeding",
                                                        style: TextStyle(
                                                          fontSize: 13,
                                                          color: Colors
                                                              .grey.shade600,
                                                        ),
                                                      ),
                                                      const SizedBox(
                                                          height: 16),

                                                      ConstrainedBox(
                                                        constraints:
                                                            BoxConstraints(
                                                          maxHeight:
                                                              MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.55,
                                                        ),
                                                        child: Container(
                                                          decoration:
                                                              BoxDecoration(
                                                            color: Colors.white,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        16),
                                                            border: Border.all(
                                                                color: Colors
                                                                    .blue
                                                                    .shade100),
                                                            boxShadow: [
                                                              BoxShadow(
                                                                color: Colors
                                                                    .black
                                                                    .withOpacity(
                                                                        0.03),
                                                                blurRadius: 8,
                                                                offset:
                                                                    const Offset(
                                                                        0, 2),
                                                              ),
                                                            ],
                                                          ),
                                                          child:
                                                              SingleChildScrollView(
                                                            padding:
                                                                const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        14,
                                                                    vertical:
                                                                        12),
                                                            child:
                                                                _buildOrderSummaryContent(),
                                                          ),
                                                        ),
                                                      ),

                                                      const SizedBox(
                                                          height: 16),

                                                      // Action Buttons
                                                      Row(
                                                        children: [
                                                          Expanded(
                                                            child:
                                                                OutlinedButton(
                                                              style:
                                                                  OutlinedButton
                                                                      .styleFrom(
                                                                padding:
                                                                    const EdgeInsets
                                                                        .symmetric(
                                                                        vertical:
                                                                            13),
                                                                side: BorderSide(
                                                                    color: Colors
                                                                        .grey
                                                                        .shade400),
                                                                shape:
                                                                    RoundedRectangleBorder(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              14),
                                                                ),
                                                              ),
                                                              onPressed: () {
                                                                Navigator.pop(
                                                                    dialogContext);
                                                              },
                                                              child: const Text(
                                                                'Cancel',
                                                                style:
                                                                    TextStyle(
                                                                  color: Colors
                                                                      .black87,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                          const SizedBox(
                                                              width: 12),
                                                          Expanded(
                                                            child: Container(
                                                              height: 46,
                                                              decoration:
                                                                  BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            14),
                                                                gradient:
                                                                    const LinearGradient(
                                                                  colors: [
                                                                    Color(
                                                                        0xff3A8DFF),
                                                                    Color(
                                                                        0xff0059D6),
                                                                  ],
                                                                ),
                                                              ),
                                                              child:
                                                                  ElevatedButton(
                                                                style: ElevatedButton
                                                                    .styleFrom(
                                                                  backgroundColor:
                                                                      Colors
                                                                          .transparent,
                                                                  shadowColor:
                                                                      Colors
                                                                          .transparent,
                                                                  shape:
                                                                      RoundedRectangleBorder(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            14),
                                                                  ),
                                                                ),
                                                                onPressed: () {
                                                                  Navigator.pop(
                                                                      dialogContext);
                                                                  handleSale(
                                                                      context); // Sale proceed
                                                                },
                                                                child:
                                                                    const Text(
                                                                  'Confirm',
                                                                  style:
                                                                      TextStyle(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold,
                                                                    fontSize:
                                                                        15,
                                                                    color: Colors
                                                                        .white,
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      );
                                    }),
                          );
                        },
                      ),
                    ],
                  ),
                ],
              );
            }),
          ),
        ),
      ),
    );
  }

  Widget _buildOrderSummaryContent() {
    final salesmanPro = Provider.of<SalesManProvider>(context, listen: false);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Text_Widget(
                      text: 'Order Summary ',
                      fontSize: font14,
                      fontweight: wt500,
                    ),
                  ],
                ),
                sizedBoxHT5,
                Consumer<SalesManProvider>(
                    builder: (context12, salesManPro, child) {
                  // Only use coupon count if "Coupon" is selected in payment section
                  double totalCouponUnits = salesManPro.selectedCoupons
                      .fold(0, (sum, c) => sum + c.redeemedCount);

                  double waterPrice = (widget.customerData.customerPrice *
                          salesManPro.dsrSaleCount) -
                      (totalCouponUnits * widget.customerData.customerPrice);

                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: 'Water (${salesManPro.dsrSaleCount} Item)',
                        fontSize: font14,
                      ),
                      Text_Widget(
                        text: "${waterPrice.toStringAsFixed(2)} AED",
                        fontSize: font14,
                      ),
                    ],
                  );
                }),
                // Removed redundant Pet bottle FOC summary block (merged into getSelectedProductsItems below)

                // ─────────────────────────────────────────────────
                if (widget.customerData.approvedFocBottles > 0 &&
                    (int.tryParse(salesmanPro.focSelectedCountCT.text) ?? 0) >
                        0)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text:
                              'FOC Water (${salesmanPro.focSelectedCountCT.text})',
                          fontSize: font14,
                        ),
                        Text_Widget(
                          text: "0.0 AED",
                          fontSize: font14,
                        ),
                      ],
                    ),
                  ),
                if (((widget.customerData.approvedMarketingFocBottles ?? 0) >
                            0 ||
                        (widget.customerData.extraRequestedMFOCCount ?? 0) >
                            0) &&
                    (int.tryParse(salesmanPro.mFocSelectedCountCT.text) ?? 0) >
                        0)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text:
                              'MFOC Water (${(salesmanPro.mFocSelectedCountCT.text)})',
                          fontSize: font14,
                        ),
                        Text_Widget(
                          text: "0.0 AED",
                          fontSize: font14,
                        ),
                      ],
                    ),
                  ),
                if ((widget.customerData.extraRequestedCount ?? 0) > 0)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text:
                              'FOC Water (${salesmanPro.focSelectedCountCT.text})',
                          fontSize: font14,
                        ),
                        Text_Widget(
                          text: "0.0 AED",
                          fontSize: font14,
                        ),
                      ],
                    ),
                  ),
                sizedBoxHT10,
                Visibility(
                  visible: salesmanPro.selectedCoupons.isNotEmpty,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 4.0),
                    child: Consumer<SalesManProvider>(
                      builder: (context12, salesManPro, child) {
                        return Column(
                          children: salesManPro.selectedCoupons.map((coupon) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 2.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text_Widget(
                                    text: coupon.couponName,
                                    fontSize: font14,
                                  ),
                                  Text_Widget(
                                    text: " - ",
                                    fontSize: font14,
                                  ),
                                  Text_Widget(
                                    text: "(${coupon.redeemedCount})",
                                    fontSize: font14,
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        );
                      },
                    ),
                  ),
                ),

                Consumer<SalesManProvider>(
                    builder: (context33, salesmanPro, child) {
                  return salesmanPro.petBottlesWithTissueList.any((e) =>
                              e.isSelected &&
                              e.salesCount != 0 &&
                              e.productStatus != "COUPON_PRODUCT") ||
                          salesmanPro
                              .getSelectedCouponItems()
                              .where((item) =>
                                  !item.couponName
                                      .toLowerCase()
                                      .contains('coupon') ||
                                  salesmanPro.hasCoolerProductInCoupon(
                                      item.couponProducts))
                              .isNotEmpty
                      ? Padding(
                          padding: const EdgeInsets.only(top: 5),
                          child: Row(
                            children: [
                              Container(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 4),
                                decoration: BoxDecoration(
                                    color: blueF3FF,
                                    borderRadius: BorderRadius.circular(26)),
                                child: Text_Widget(
                                  text: 'Other Items',
                                  fontSize: font10,
                                  color: blue3F9D,
                                ),
                              ),
                            ],
                          ),
                        )
                      : emptySizedBox;
                }),
                Consumer<SalesManProvider>(
                    builder: (context33, salesmanPro, child) {
                  return salesmanPro.getSelectedProductsItems().isNotEmpty
                      ? Padding(
                          padding: const EdgeInsets.only(top: 10),
                          // Removed redundant Pet Bottle FOC Section (already listed in products)
                          child: ListView.builder(
                              itemCount: salesmanPro
                                  .getSelectedProductsItems()
                                  .where((item) =>
                                      item.productStatus != "COUPON_PRODUCT")
                                  .length,
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemBuilder: (BuildContext context5, int index) {
                                var item = salesmanPro
                                    .getSelectedProductsItems()
                                    .where((item) =>
                                        item.productStatus != "COUPON_PRODUCT")
                                    .toList()[index];
                                return Column(
                                  children: [
                                    if (item.salesCount > 0)
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(bottom: 3),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Text_Widget(
                                                text:
                                                    '${item.productName} (${item.salesCount})',
                                                fontSize: font13,
                                              ),
                                            ),
                                            // Text_Widget(
                                            //   text:
                                            //   '${(item.price * item.salesCount).toStringAsFixed(2)} AED',
                                            //   fontSize: font13,
                                            // )
                                            Text_Widget(
                                              text:
                                                  '${(item.taxType == "EXCLUDING" ? (item.price * item.salesCount * 1.05) : (item.price * item.salesCount)).toStringAsFixed(2)} AED', // ← ITHU MAATHRAM: same check
                                              fontSize: font13,
                                            )
                                          ],
                                        ),
                                      ),
                                    if (item.focCount > 0)
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(bottom: 3),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Text_Widget(
                                                text:
                                                    '${item.productName} (${item.focCount}) Foc',
                                                fontSize: font13,
                                              ),
                                            ),
                                            Text_Widget(
                                              text: '0.00 AED',
                                              fontSize: font13,
                                            )
                                          ],
                                        ),
                                      ),
                                  ],
                                );
                              }),
                        )
                      : emptySizedBox;
                }),
                Consumer<SalesManProvider>(
                    builder: (context33, salesmanPro, child) {
                  return salesmanPro.getSelectedCouponItems().isNotEmpty
                      ? Padding(
                          padding: const EdgeInsets.only(top: 10),
                          child: ListView.builder(
                              itemCount:
                                  salesmanPro.getSelectedCouponItems().length,
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemBuilder: (BuildContext context5, int index) {
                                var item =
                                    salesmanPro.getSelectedCouponItems()[index];
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 5),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text_Widget(
                                          text:
                                              '${item.couponName} (${item.selectedQuantity})',
                                          fontSize: font13,
                                          fontweight: FontWeight.w400,
                                        ),
                                      ),
                                      Text_Widget(
                                        text:
                                            '${(item.couponPrice * item.selectedQuantity).toStringAsFixed(2)} AED',
                                        fontSize: font13,
                                      )
                                    ],
                                  ),
                                );
                              }),
                        )
                      : emptySizedBox;
                }),

                /// extra
                Consumer<SalesManProvider>(
                    builder: (context33, salesmanPro, child) {
                  return salesmanPro.extraFiveGallonDepositQty != 0 ||
                          salesmanPro.extraFiveGallonFacilityQty != 0 ||
                          salesmanPro
                              .getSelectedExtraAgreementItems()
                              .any((e) => e.isSelected && e.salesCount != 0)
                      ? Padding(
                          padding: const EdgeInsets.only(top: 10),
                          child: Row(
                            children: [
                              Container(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 4),
                                decoration: BoxDecoration(
                                    color: blueF3FF,
                                    borderRadius: BorderRadius.circular(26)),
                                child: Text_Widget(
                                  text: 'Extra Agreement',
                                  fontSize: font10,
                                  color: blue3F9D,
                                ),
                              ),
                            ],
                          ),
                        )
                      : const SizedBox();
                }),
                // Consumer<SalesManProvider>(
                //     builder: (context12,salesManPro,child) {
                //       return salesmanPro.extraFiveGallonDepositQty!=0||
                //           salesmanPro.extraFiveGallonFacilityQty!=0?
                //         Padding(
                //         padding: const EdgeInsets.only(top: 8),
                //         child: Row(
                //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //           children: [
                //             Text_Widget(
                //               text: 'Water (${(salesManPro.extraFiveGallonFacilityQty+salesManPro.extraFiveGallonDepositQty)} Item)',
                //               fontSize: font14,
                //             ),
                //             Text_Widget(
                //               text:"${customerData.customerPrice*(salesManPro.extraFiveGallonFacilityQty+salesManPro.extraFiveGallonDepositQty)} AED",
                //               fontSize: font14,
                //             ),
                //           ],
                //         ),
                //       ):emptySizedBox;
                //     }
                // ),
                Consumer<SalesManProvider>(
                    builder: (context23, salesManPro, child) {
                  return salesManPro.extraFiveGallonDepositQty != 0
                      ? Padding(
                          padding: const EdgeInsets.only(top: 5),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text:
                                    'Five Gallon - Deposit (${salesManPro.extraFiveGallonDepositQty})',
                                fontSize: font14,
                              ),
                              Text_Widget(
                                text:
                                    '${salesManPro.extraFiveGallonTotalPrice} AED',
                                fontSize: font14,
                              )
                            ],
                          ),
                        )
                      : emptySizedBox;
                }),
                Consumer<SalesManProvider>(
                    builder: (context23, salesManPro, child) {
                  return salesManPro.extraFiveGallonFacilityQty != 0
                      ? Padding(
                          padding: const EdgeInsets.only(top: 5),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text:
                                    'Five Gallon - Facility (${salesManPro.extraFiveGallonFacilityQty})',
                                fontSize: font14,
                              ),
                              Text_Widget(
                                text: '0 AED',
                                fontSize: font14,
                              )
                            ],
                          ),
                        )
                      : emptySizedBox;
                }),
                Consumer<SalesManProvider>(
                    builder: (context33, salesManPro, child) {
                  return salesManPro
                          .getSelectedExtraAgreementItems()
                          .where((item) =>
                              !item.productName
                                  .toLowerCase()
                                  .contains('coupon') ||
                              item.productName
                                  .toLowerCase()
                                  .contains('cooler') ||
                              item.productName
                                  .toLowerCase()
                                  .contains('dispenser'))
                          .isNotEmpty
                      ? Padding(
                          padding: const EdgeInsets.only(top: 5),
                          child: ListView.builder(
                              itemCount: salesManPro
                                  .getSelectedExtraAgreementItems()
                                  .where((item) =>
                                      !item.productName
                                          .toLowerCase()
                                          .contains('coupon') ||
                                      item.productName
                                          .toLowerCase()
                                          .contains('cooler') ||
                                      item.productName
                                          .toLowerCase()
                                          .contains('dispenser') ||
                                      item.productStatus == "COUPON_PRODUCT")
                                  .length,
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemBuilder: (BuildContext context5, int index) {
                                var item = salesManPro
                                    .getSelectedExtraAgreementItems()
                                    .where((item) =>
                                        !item.productName
                                            .toLowerCase()
                                            .contains('coupon') ||
                                        item.productName
                                            .toLowerCase()
                                            .contains('cooler') ||
                                        item.productName
                                            .toLowerCase()
                                            .contains('dispenser') ||
                                        item.productStatus == "COUPON_PRODUCT")
                                    .toList()[index];
                                return Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text_Widget(
                                        text:
                                            '${item.productName} - ${item.plans}(${item.salesCount})',
                                        fontSize: font14,
                                      ),
                                    ),
                                    Text_Widget(
                                      text:
                                          '${item.plans == "Sale" ? item.price * item.salesCount : 0} AED',
                                      fontSize: font14,
                                    )
                                  ],
                                );
                              }),
                        )
                      : emptySizedBox;
                }),

                /// return
                Consumer<SalesManProvider>(
                    builder: (context33, salesmanPro, child) {
                  return salesmanPro.fiveGallonReturnDeposit != 0 ||
                          salesmanPro.fiveGallonReturnFacility != 0 ||
                          salesmanPro.fiveGallonReturnFoc != 0 ||
                          salesmanPro
                              .getSelectedReturnAgreementItems()
                              .any((e) => e.salesCount != 0)
                      ? Padding(
                          padding: const EdgeInsets.only(bottom: 8.0, top: 8),
                          child: Row(
                            children: [
                              Container(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 4),
                                decoration: BoxDecoration(
                                    color: blueF3FF,
                                    borderRadius: BorderRadius.circular(26)),
                                child: Text_Widget(
                                  text: 'Return Agreement',
                                  fontSize: font10,
                                  color: blue3F9D,
                                ),
                              ),
                            ],
                          ),
                        )
                      : const SizedBox();
                }),
                Consumer<SalesManProvider>(
                    builder: (context34, salesmanPro, child) {
                  return salesmanPro.fiveGallonReturnDeposit != 0
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(
                              text:
                                  'Five Gallon - Deposit (${salesmanPro.fiveGallonReturnDeposit})',
                              fontSize: font13,
                              fontweight: wt400,
                              color: Colors.black,
                            ),
                            Text_Widget(
                              text:
                                  '${salesmanPro.fiveGallonReturnDeposit * widget.customerData.fiveGallonBottle.depositPrice} AED',
                              fontSize: font13,
                              fontweight: wt400,
                              color: Colors.black,
                            ),
                          ],
                        )
                      : emptySizedBox;
                }),
                Consumer<SalesManProvider>(
                    builder: (context34, salesmanPro, child) {
                  return salesmanPro.fiveGallonReturnFacility != 0
                      ? Padding(
                          padding: const EdgeInsets.only(top: 5),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text:
                                    'Five Gallon - Facility (${salesmanPro.fiveGallonReturnFacility})',
                                fontSize: font13,
                                fontweight: wt400,
                                color: Colors.black,
                              ),
                              Text_Widget(
                                text: '0 AED',
                                fontSize: font13,
                                fontweight: wt400,
                                color: Colors.black,
                              ),
                            ],
                          ),
                        )
                      : emptySizedBox;
                }),
                Consumer<SalesManProvider>(
                    builder: (context34, salesmanPro, child) {
                  return salesmanPro.fiveGallonReturnFoc != 0
                      ? Padding(
                          padding: const EdgeInsets.only(top: 5),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text:
                                    'Five Gallon - FOC (${salesmanPro.fiveGallonReturnFoc})',
                                fontSize: font13,
                                fontweight: wt400,
                                color: Colors.black,
                              ),
                              Text_Widget(
                                text: '0 AED',
                                fontSize: font13,
                                fontweight: wt400,
                                color: Colors.black,
                              ),
                            ],
                          ),
                        )
                      : emptySizedBox;
                }),
                Consumer<SalesManProvider>(
                    builder: (context33, salesExPro, child) {
                  return salesExPro.getSelectedReturnAgreementItems().isNotEmpty
                      ? Padding(
                          padding: const EdgeInsets.only(
                            top: 5,
                          ),
                          child: ListView.builder(
                              itemCount: salesExPro
                                  .getSelectedReturnAgreementItems()
                                  .where((item) =>
                                      !item.productName
                                          .toLowerCase()
                                          .contains('coupon') ||
                                      item.productName
                                          .toLowerCase()
                                          .contains('cooler') ||
                                      item.productName
                                          .toLowerCase()
                                          .contains('dispenser') ||
                                      item.productStatus == "COUPON_PRODUCT")
                                  .length,
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemBuilder: (BuildContext context5, int index) {
                                var item = salesExPro
                                    .getSelectedReturnAgreementItems()
                                    .where((item) =>
                                        !item.productName
                                            .toLowerCase()
                                            .contains('coupon') ||
                                        item.productName
                                            .toLowerCase()
                                            .contains('cooler') ||
                                        item.productName
                                            .toLowerCase()
                                            .contains('dispenser') ||
                                        item.productStatus == "COUPON_PRODUCT")
                                    .toList()[index];
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 5),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text_Widget(
                                          text:
                                              '${item.productName} - Facility(${item.salesCount})',
                                          fontSize: font13,
                                        ),
                                      ),
                                      Text_Widget(
                                        // text: '${item.price*item.saleCount} AED',
                                        text: '0 AED',
                                        fontSize: font13,
                                      )
                                    ],
                                  ),
                                );
                              }),
                        )
                      : emptySizedBox;
                }),

                /// lost
                Consumer<SalesManProvider>(
                    builder: (context33, salesmanPro, child) {
                  return salesmanPro.fiveGallonLostDeposit != 0 ||
                          salesmanPro.fiveGallonLostFacility != 0 ||
                          salesmanPro.lostFocQuantity != 0 ||
                          salesmanPro
                              .getSelectedLostAgreementItems()
                              .any((e) => e.salesCount != 0)
                      ? Padding(
                          padding: const EdgeInsets.only(bottom: 8.0, top: 8),
                          child: Row(
                            children: [
                              Container(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 4),
                                decoration: BoxDecoration(
                                    color: blueF3FF,
                                    borderRadius: BorderRadius.circular(26)),
                                child: Text_Widget(
                                  text: 'Lost Agreement',
                                  fontSize: font10,
                                  color: blue3F9D,
                                ),
                              ),
                            ],
                          ),
                        )
                      : const SizedBox();
                }),
                Consumer<SalesManProvider>(
                    builder: (context34, salesmanPro, child) {
                  return salesmanPro.fiveGallonLostDeposit != 0
                      ? Padding(
                          padding: const EdgeInsets.only(bottom: 5),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text:
                                    'Five Gallon - Deposit (${salesmanPro.fiveGallonLostDeposit})',
                                fontSize: font13,
                                fontweight: wt400,
                                color: Colors.black,
                              ),
                              Text_Widget(
                                text:
                                    '${salesmanPro.fiveGallonLostDeposit * widget.customerData.fiveGallonBottle.depositPrice} AED',
                                fontSize: font13,
                                fontweight: wt400,
                                color: Colors.black,
                              ),
                            ],
                          ),
                        )
                      : emptySizedBox;
                }),
                Consumer<SalesManProvider>(
                    builder: (context34, salesmanPro, child) {
                  return salesmanPro.fiveGallonLostFacility != 0
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(
                              text:
                                  'Five Gallon - Facility (${salesmanPro.fiveGallonLostFacility})',
                              fontSize: font13,
                              fontweight: wt400,
                              color: Colors.black,
                            ),
                            Text_Widget(
                              text:
                                  '${salesmanPro.fiveGallonLostFacility * widget.customerData.fiveGallonBottle.depositPrice} AED',
                              fontSize: font13,
                              fontweight: wt400,
                              color: Colors.black,
                            ),
                          ],
                        )
                      : emptySizedBox;
                }),
                Consumer<SalesManProvider>(
                    builder: (context34, salesmanPro, child) {
                  return salesmanPro.lostFocQuantity != 0
                      ? Padding(
                          padding: const EdgeInsets.only(top: 5),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text:
                                    'Five Gallon - FOC (${salesmanPro.lostFocQuantity})',
                                fontSize: font13,
                                fontweight: wt400,
                                color: Colors.black,
                              ),
                              Text_Widget(
                                text:
                                    '${salesmanPro.lostFocQuantity * widget.customerData.fiveGallonBottle.depositPrice} AED',
                                fontSize: font13,
                                fontweight: wt400,
                                color: Colors.black,
                              ),
                            ],
                          ),
                        )
                      : emptySizedBox;
                }),
                Consumer<SalesManProvider>(
                    builder: (context33, salesExPro, child) {
                  return salesExPro.getSelectedLostAgreementItems().isNotEmpty
                      ? Padding(
                          padding: const EdgeInsets.only(top: 5),
                          child: ListView.builder(
                              itemCount: salesExPro
                                  .getSelectedLostAgreementItems()
                                  .where((item) =>
                                      !item.productName
                                          .toLowerCase()
                                          .contains('coupon') ||
                                      item.productName
                                          .toLowerCase()
                                          .contains('cooler') ||
                                      item.productName
                                          .toLowerCase()
                                          .contains('dispenser') ||
                                      item.productStatus == "COUPON_PRODUCT")
                                  .length,
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemBuilder: (BuildContext context5, int index) {
                                var item = salesExPro
                                    .getSelectedLostAgreementItems()
                                    .where((item) =>
                                        !item.productName
                                            .toLowerCase()
                                            .contains('coupon') ||
                                        item.productName
                                            .toLowerCase()
                                            .contains('cooler') ||
                                        item.productName
                                            .toLowerCase()
                                            .contains('dispenser') ||
                                        item.productStatus == "COUPON_PRODUCT")
                                    .toList()[index];
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 5),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text_Widget(
                                          text:
                                              '${item.productName} - Facility(${item.salesCount})',
                                          fontSize: font13,
                                        ),
                                      ),
                                      Text_Widget(
                                        text:
                                            '${item.price * item.salesCount} AED',
                                        fontSize: font13,
                                      )
                                    ],
                                  ),
                                );
                              }),
                        )
                      : emptySizedBox;
                }),
                Consumer<SalesManProvider>(
                    builder: (context32, salesmanPro, child) {
                      return salesmanPro.isCancelAgreement == "YES"
                          ? Column(
                        children: [
                          // Consumer<SalesManProvider>(builder:
                          //     (context33, salesmanPro, child) {
                          //   return salesmanPro
                          //       .fiveGallonLostDeposit !=
                          //       0 ||
                          //       salesmanPro
                          //           .fiveGallonLostFacility !=
                          //           0 ||
                          //       salesmanPro
                          //           .getSelectedLostAgreementItems()
                          //           .any((e) => e.salesCount != 0)
                          //       ? Padding(
                          //     padding: const EdgeInsets.only(
                          //         bottom: 8, top: 8),
                          //     child: Row(
                          //       children: [
                          //         Container(
                          //           padding: const EdgeInsets
                          //               .symmetric(
                          //               horizontal: 4),
                          //           decoration: BoxDecoration(
                          //               color: blueF3FF,
                          //               borderRadius:
                          //               BorderRadius
                          //                   .circular(26)),
                          //           child: Text_Widget(
                          //             text: 'Cancel Agreement',
                          //             fontSize: font10,
                          //             color: blue3F9D,
                          //           ),
                          //         ),
                          //       ],
                          //     ),
                          //   )
                          //       : const SizedBox();
                          // }),
                          Padding(
                            padding: const EdgeInsets.only(
                                bottom: 8, top: 8),
                            child: Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets
                                      .symmetric(
                                      horizontal: 4),
                                  decoration: BoxDecoration(
                                      color: blueF3FF,
                                      borderRadius:
                                      BorderRadius
                                          .circular(26)),
                                  child: Text_Widget(
                                    text: 'Cancel Agreement',
                                    fontSize: font10,
                                    color: blue3F9D,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // Consumer<SalesManProvider>(builder:
                          //     (context34, salesmanPro, child) {
                          //   return Row(
                          //     mainAxisAlignment:
                          //     MainAxisAlignment.spaceBetween,
                          //     children: [
                          //       Text_Widget(
                          //         text:
                          //         'Five Gallon - Deposit (${widget.customerData.fiveGallonBottle.deposit})',
                          //         fontSize: font13,
                          //         fontweight: wt400,
                          //         color: Colors.black,
                          //       ),
                          //       Text_Widget(
                          //         text:
                          //         '${widget.customerData.fiveGallonBottle.deposit * widget.customerData.fiveGallonBottle.depositPrice} AED',
                          //         fontSize: font13,
                          //         fontweight: wt400,
                          //         color: Colors.black,
                          //       ),
                          //     ],
                          //   );
                          // }),
                          // Consumer<SalesManProvider>(builder:
                          //     (context34, salesmanPro, child) {
                          //   return Padding(
                          //     padding: const EdgeInsets.only(top: 5),
                          //     child: Row(
                          //       mainAxisAlignment:
                          //       MainAxisAlignment.spaceBetween,
                          //       children: [
                          //         Text_Widget(
                          //           text:
                          //           'Five Gallon - Facility (${widget.customerData.fiveGallonBottle.facility})',
                          //           fontSize: font13,
                          //           fontweight: wt400,
                          //           color: Colors.black,
                          //         ),
                          //         Text_Widget(
                          //           text: '0 AED',
                          //           fontSize: font13,
                          //           fontweight: wt400,
                          //           color: Colors.black,
                          //         ),
                          //       ],
                          //     ),
                          //   );
                          // }),
                          // Consumer<SalesManProvider>(builder:
                          //     (context53, salesmanPro, child) {
                          //   return Padding(
                          //     padding: const EdgeInsets.only(top: 5),
                          //     child: ListView.builder(
                          //         itemCount: salesmanPro
                          //             .cancelledAccessoriesList
                          //             .length,
                          //         physics:
                          //         const NeverScrollableScrollPhysics(),
                          //         shrinkWrap: true,
                          //         itemBuilder: (BuildContext context5,
                          //             int index) {
                          //           var item = salesmanPro
                          //               .cancelledAccessoriesList[
                          //           index];
                          //           return Row(
                          //             mainAxisAlignment:
                          //             MainAxisAlignment
                          //                 .spaceBetween,
                          //             children: [
                          //               Expanded(
                          //                 child: Text_Widget(
                          //                   text:
                          //                   '${item.productName} - Facility(${item.quantity})',
                          //                   fontSize: font13,
                          //                 ),
                          //               ),
                          //               Text_Widget(
                          //                 text: '0 AED',
                          //                 fontSize: font13,
                          //               )
                          //             ],
                          //           );
                          //         }),
                          //   );
                          // }),
                          Consumer<SalesManProvider>(builder:
                              (context34, salesmanPro, child) {
                            final bool isLostAgreementFlow =
                                widget.ticketData?.callType == "LostAgreement" ||
                                widget.ticketData?.callType == "LostAdjustment";
                            final int cancelDepositQty = isLostAgreementFlow
                                ? salesmanPro.cancelledDepositFiveGallon
                                : widget.customerData.fiveGallonBottle.deposit;

                            if (isLostAgreementFlow && cancelDepositQty <= 0) {
                              return emptySizedBox;
                            }

                            return Row(
                              mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text:
                                  'Five Gallon - Deposit ($cancelDepositQty)',
                                  fontSize: font13,
                                  fontweight: wt400,
                                  color: Colors.black,
                                ),
                                Text_Widget(
                                  text:
                                  '${cancelDepositQty * widget.customerData.fiveGallonBottle.depositPrice} AED',
                                  fontSize: font13,
                                  fontweight: wt400,
                                  color: Colors.black,
                                ),
                              ],
                            );
                          }),
                          Consumer<SalesManProvider>(builder:
                              (context34, salesmanPro, child) {
                            final bool isLostAgreementFlow =
                                widget.ticketData?.callType == "LostAgreement" ||
                                widget.ticketData?.callType == "LostAdjustment";
                            final int cancelFacilityQty = isLostAgreementFlow
                                ? salesmanPro.cancelledFacilityFiveGallon
                                : widget.customerData.fiveGallonBottle.facility;

                            if (isLostAgreementFlow && cancelFacilityQty <= 0) {
                              return emptySizedBox;
                            }

                            return Padding(
                              padding: const EdgeInsets.only(top: 5),
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  Text_Widget(
                                    text:
                                    'Five Gallon - Facility ($cancelFacilityQty)',
                                    fontSize: font13,
                                    fontweight: wt400,
                                    color: Colors.black,
                                  ),
                                  Text_Widget(
                                    text: '0 AED',
                                    fontSize: font13,
                                    fontweight: wt400,
                                    color: Colors.black,
                                  ),
                                ],
                              ),
                            );
                          }),
                          Consumer<SalesManProvider>(builder:
                              (context53, salesmanPro, child) {
                            final bool isLostAgreementFlow =
                                widget.ticketData?.callType == "LostAgreement" ||
                                widget.ticketData?.callType == "LostAdjustment";
                            final accessoriesToShow = isLostAgreementFlow
                                ? salesmanPro.cancelledAccessoriesList
                                    .where((e) => e.salesCount > 0)
                                    .toList()
                                : salesmanPro.cancelledAccessoriesList;

                            if (accessoriesToShow.isEmpty) {
                              return emptySizedBox;
                            }

                            return Padding(
                              padding: const EdgeInsets.only(top: 5),
                              child: ListView.builder(
                                  itemCount: accessoriesToShow.length,
                                  physics:
                                  const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemBuilder: (BuildContext context5,
                                      int index) {
                                    var item = accessoriesToShow[index];
                                    final int displayQty = isLostAgreementFlow
                                        ? item.salesCount
                                        : item.quantity;
                                    return Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment
                                          .spaceBetween,
                                      children: [
                                        Expanded(
                                          child: Text_Widget(
                                            text:
                                            '${item.productName} - Facility($displayQty)',
                                            fontSize: font13,
                                          ),
                                        ),
                                        Text_Widget(
                                          text: '0 AED',
                                          fontSize: font13,
                                        )
                                      ],
                                    );
                                  }),
                            );
                          }),
                        ],
                      )
                          : emptySizedBox;
                    }),
                // Consumer<SalesManProvider>(
                //     builder: (context12, salesManPro, child) {
                //       return salesManPro.bankTransferAmount > 0
                //           ? Padding(
                //         padding: const EdgeInsets.only(top: 5),
                //         child: Row(
                //           mainAxisAlignment:
                //           MainAxisAlignment.spaceBetween,
                //           children: [
                //             Text_Widget(
                //               text: 'Bank Transfer Amount',
                //               fontSize: font14,
                //               color: red3B30,
                //             ),
                //             Text_Widget(
                //               text:
                //               "${salesManPro.bankTransferAmount} AED",
                //               fontSize: font14,
                //               fontweight: FontWeight.w500,
                //               color: red3B30,
                //             ),
                //           ],
                //         ),
                //       )
                //           : emptySizedBox;
                //     }),
                sizedBoxHT5,

                const Divider(
                  color: grey9B9B,
                  thickness: 1,
                ),
                sizedBoxHT5,
                Consumer<SalesManProvider>(
                  builder: (context23, saleManPro, child) {
                    // Get values directly from provider
                    double subtotal = saleManPro
                        .taxableTotal; // Subtotal (taxable items only, no VAT, no deposit)
                    double vatAmount =
                        saleManPro.vatValue; // VAT amount (5% on taxable items)
                    double totalDepositAmount =
                        saleManPro.depositTotal; // Deposit amount
                    double finalTotal = (saleManPro.isCancelAgreement == "YES" && saleManPro.salesDetailsGrandTotal == 0)
                        ? saleManPro.cancelAgreementGrandTotal
                        : saleManPro.salesDetailsGrandTotal; // Grand totall

                    // For display: show absolute values for subtotal and VAT (always positive)
                    // But keep deposit and total with their actual sign
                    double displaySubtotal = subtotal.abs();
                    double displayVAT = vatAmount.abs();
                    double displayNetAmount = displaySubtotal + displayVAT;

                    // print(customerData.customerTaxCategory);
                    // print("customerData.customerTaxCategory");
                    // print("Subtotal (taxable items only, no VAT): $subtotal");
                    // print("Display Subtotal (absolute): $displaySubtotal");
                    // print("VAT Amount (5%): $vatAmount");
                    // print("Display VAT (absolute): $displayVAT");
                    // print("Display Net Amount: $displayNetAmount");
                    // print("Deposit Amount: $totalDepositAmount");
                    // print("Final Total: $finalTotal");

                    return Column(
                      children: [
                        // Show Subtotal and VAT breakdown ONLY for EXCLUDING customers
                        // Show for both positive (sales) and negative (returns) amounts
                        if ((widget.customerData.customerTaxCategory ==
                                    "EXCLUDING" ||
                                (widget.customerData.customerTaxCategory
                                        ?.isEmpty ??
                                    true)) &&
                            vatAmount != 0) ...[
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text: 'Subtotal',
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                              Text_Widget(
                                text:
                                    '${displaySubtotal.toStringAsFixed(2)} AED',
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                            ],
                          ),
                          sizedBoxHT5,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text: 'VAT (5%)',
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                              Text_Widget(
                                text: '${displayVAT.toStringAsFixed(2)} AED',
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                            ],
                          ),
                          if (totalDepositAmount != 0) ...[
                            sizedBoxHT5,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: 'Net Amount',
                                  fontSize: font14,
                                  fontweight: wt600,
                                  color: blue3F9D,
                                ),
                                Text_Widget(
                                  text:
                                      '${displayNetAmount.toStringAsFixed(2)} AED',
                                  fontSize: font14,
                                  fontweight: wt600,
                                  color: blue3F9D,
                                ),
                              ],
                            ),
                            sizedBoxHT5,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: totalDepositAmount < 0
                                      ? 'Deposit Return (No VAT)'
                                      : 'Deposit (No VAT)',
                                  fontSize: font14,
                                  fontweight: wt500,
                                ),
                                Text_Widget(
                                  text:
                                      '${totalDepositAmount.toStringAsFixed(2)} AED',
                                  fontSize: font14,
                                  fontweight: wt500,
                                ),
                              ],
                            ),
                          ],
                          sizedBoxHT5,
                        ],
                        // Total - always shown
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(
                              text: 'Total',
                              fontSize: font14,
                              fontweight: wt600,
                            ),
                            Text_Widget(
                              text: "${finalTotal.toStringAsFixed(2)} AED",
                              fontSize: font14,
                              fontweight: wt600,
                            ),
                          ],
                        ),
                      ],
                    );
                  },
                ),
                sizedBoxHT5,
                if (widget.fromWhere == "PHONE_ORDER" &&
                    // salesmanPro.salesDetailsGrandTotal - salesmanPro.bankTransferAmount > 0)
                    salesmanPro.salesDetailsGrandTotal > 0)
                  Consumer<SalesManProvider>(
                    builder: (context24, saleManPro, child) {
                      // Simply use the already calculated final total from the provider
                      double finalTotal = saleManPro.salesDetailsGrandTotal;
                      // double payableAmount = finalTotal - saleManPro.bankTransferAmount;
                      double payableAmount = finalTotal;

                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: 'Payable Amount',
                            fontSize: font14,
                            fontweight: wt600,
                          ),
                          Text_Widget(
                            text: "${payableAmount.toStringAsFixed(2)} AED",
                            fontSize: font14,
                            fontweight: wt600,
                          ),
                        ],
                      );
                    },
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> handleSale(BuildContext context) async {
    print("DEBUG: handleSale called");
    print("🚀🚀🚀 HANDLE SALE ENTERED ON PHONE! 🚀🚀🚀");
    SalesManProvider salesmanPro =
        Provider.of<SalesManProvider>(context, listen: false);
    ServiceAgreementProviderForSE agreementPro =
        Provider.of<ServiceAgreementProviderForSE>(context, listen: false);
    SalesExecutiveProvider salesExPro =
        Provider.of<SalesExecutiveProvider>(context, listen: false);
    DriverProvider driverPro =
        Provider.of<DriverProvider>(context, listen: false);
    final isBackendOk = await salesmanPro.checkBackendConnection();
    if (!isBackendOk) {
      showSnackbar(context, "Server unavailable. Please try again.");
      return;
    }
    print("DEBUG: isSaleInProgress = ${salesmanPro.isSaleInProgress}");
    if (salesmanPro.isSaleInProgress) {
      print("DEBUG: BLOCKED by isSaleInProgress — returning early");
      return;
    }

    print("DEBUG: setSaleInProgress = true");
    print("DEBUG: grandTotal = ${salesmanPro.salesDetailsGrandTotal}");
    print("DEBUG: bankTransfer = ${salesmanPro.bankTransferAmount}");
    print("DEBUG: selectedPaymentTypes = ${salesmanPro.selectedPaymentTypes}");
    print(
        "DEBUG: approvedCreditCustomer = ${widget.customerData.approvedCreditCustomer}");
    print("DEBUG: isCreditCustomer = ${widget.customerData.isCreditCustomer}");
    print(
        "DEBUG: checkGrandAmountEqual = ${salesmanPro.checkGrandAmountEqual}");
    if (salesmanPro.salesDetailsGrandTotal > 0 &&
        salesmanPro.salesDetailsGrandTotal - salesmanPro.bankTransferAmount >
            0) {
      if (salesmanPro.selectedPaymentTypes.isEmpty &&
          widget.customerData.approvedCreditCustomer != "YES") {
        showSnackbar(context, "Please select payment type");
        return;
      }

      if (salesmanPro.checkGrandAmountEqual &&
          widget.customerData.isCreditCustomer != 'YES') {
        showSnackbar(
            context, "The entered amount does not match the total amount");
        return;
      }
    }

    agreementPro.isGeneratePdf = false;

    final prefs = await SharedPreferences.getInstance();
    final staffRouteId = prefs.getStringList('routeId');
    final route = prefs.getString('route');
    final key = DateTime.now().microsecondsSinceEpoch.toString();
    print("🔑 GENERATED KEY : $key");
    print("📄 EXPECTED BILL DOC ID : ${widget.customerData.route}_$key");
    showConfirmationDialog(context);
    salesmanPro.setSaleInProgress(true);

    final now = DateTime.now().toUtc();
    final uaeTime = DateTime(
      now.year,
      now.month,
      now.day,
      now.hour + 4,
      now.minute,
      now.second,
    );
    final String deliveredDateTimeStr = "${uaeTime.year}-"
        "${uaeTime.month.toString().padLeft(2, '0')}-"
        "${uaeTime.day.toString().padLeft(2, '0')} "
        "${uaeTime.hour.toString().padLeft(2, '0')}:"
        "${uaeTime.minute.toString().padLeft(2, '0')}:"
        "${uaeTime.second.toString().padLeft(2, '0')}";

    try {
      if (widget.phoneOrderId != null &&
          widget.phoneOrderId.isNotEmpty &&
          salesmanPro.confirmedReferenceCode.isEmpty) {
        try {
          final poDoc = await FirebaseFirestore.instance
              .collection('PHONE_ORDERS')
              .doc(widget.phoneOrderId)
              .get();
          if (poDoc.exists) {
            final poData = poDoc.data() ?? {};
            final cRef = (poData['CONFIRMED_REFERENCE_CODE'] ??
                    poData['confirmed_reference_code'] ??
                    poData['confirmedReferenceCode'] ??
                    '')
                .toString()
                .trim();
            if (cRef.isNotEmpty) {
              salesmanPro.confirmedReferenceCode = cRef;
            }
          }
        } catch (e) {
          print("DEBUG: Error fetching phone order confirmed reference code: $e");
        }
      }

      await salesmanPro.addDailySales(
        context,
        widget.customerData,
        key,
        widget.fromWhere,
        widget.phoneOrderId,
        widget.fromShiftLocation,
        ticketData: widget.ticketData,
        newfrom: widget.newfrom,
        selectedDate: widget.selectedDate,
      );
      if (widget.ticketData != null &&
          (widget.ticketData!.callType == "LostAgreement" ||
              widget.ticketData!.callType == "LostAdjustment")) {
        await salesmanPro.updateLostAdjustmentStatus(
          agreementId: widget.ticketData!.agreementId,
        );
      }
      if (widget.phoneOrderId != null && widget.phoneOrderId.isNotEmpty) {
        FirebaseFirestore.instance
            .collection('PHONE_ORDERS')
            .doc(widget.phoneOrderId)
            .set({'DELIVERED_DATE': deliveredDateTimeStr}, SetOptions(merge: true))
            .catchError((_) => Future.value());
      }
    } catch (e) {
      print("DEBUG: Sale failed in handleSale: $e");
      salesmanPro.setSaleInProgress(false);
      if (!context.mounted) return;
      return;
    }

    String billRoute = widget.customerData.route.trim();
    if (widget.fromWhere == "PHONE_ORDER") {
      final loggedRoute = (route ?? "").trim();
      if (loggedRoute.isNotEmpty && loggedRoute != billRoute) {
        billRoute = loggedRoute;
      }
    }

    final String customerTypeForBill = getCustomerTypeForBill(widget.customerData);
    final String confirmedRefCode = salesmanPro.confirmedReferenceCode.trim();
    FirebaseFirestore.instance
        .collection('BILLS')
        .doc("${billRoute}_$key")
        .set({
          'CUSTOMER_TYPE': customerTypeForBill,
          if (confirmedRefCode.isNotEmpty) 'CONFIRMED_REFERENCE_CODE': confirmedRefCode,
        }, SetOptions(merge: true))
        .catchError((e) {
      print("DEBUG: Error updating CUSTOMER_TYPE in BILLS: $e");
    });

    final bool isOnlinePayment = salesmanPro.selectedPaymentTypes
            .contains("Online") ||
        salesmanPro.transactionType.toUpperCase().contains("ONLINE") ||
        salesmanPro.transactionType.toUpperCase().contains("BANK") ||
        salesmanPro.transactionType.toUpperCase().contains("PAYMENT LINK") ||
        salesmanPro.transactionType.toUpperCase().contains("PAYMENT_LINK") ||
        salesmanPro.bankTransferAmount > 0 ||
        salesmanPro.bankTransferAmountNew > 0 ||
        widget.customerData.paymentType
            .any((p) => p.toString().toUpperCase().contains("ONLINE"));

    if (isOnlinePayment) {
      try {
        String refCode = salesmanPro.referenceCode;
        String paymentLinkStatus = salesmanPro.paymentLinkStatus;
        String bankTransferStatus = salesmanPro.bankTransferStatus;

        final String typeCombined = [
          salesmanPro.bankTransferTypeNew,
          salesmanPro.transactionType,
          ...widget.customerData.paymentType,
        ].where((e) => e != null).join(' ').toUpperCase();

        final bool isPaymentLink = typeCombined.contains("PAYMENT LINK") ||
            typeCombined.contains("PAYMENT_LINK") ||
            paymentLinkStatus.isNotEmpty;
        final bool isBankTransfer =
            typeCombined.contains("BANK") || bankTransferStatus.isNotEmpty;

        final String plStatus = paymentLinkStatus.isNotEmpty
            ? paymentLinkStatus
            : (salesmanPro.phoneOrderPaymentStatus.isNotEmpty &&
                    salesmanPro.phoneOrderPaymentStatus.toUpperCase() !=
                        'COMPLETED'
                ? salesmanPro.phoneOrderPaymentStatus
                : 'PENDING');

        final String btStatus = bankTransferStatus.isNotEmpty
            ? bankTransferStatus
            : (salesmanPro.phoneOrderPaymentStatus.isNotEmpty &&
                    salesmanPro.phoneOrderPaymentStatus.toUpperCase() !=
                        'COMPLETED'
                ? salesmanPro.phoneOrderPaymentStatus
                : 'PENDING');

        final Map<String, dynamic> billUpdateData = {
          'REFERENCE_CODE': refCode,
          'CUSTOMER_TYPE': customerTypeForBill,
          if (confirmedRefCode.isNotEmpty) 'CONFIRMED_REFERENCE_CODE': confirmedRefCode,
        };

        if (isPaymentLink) {
          billUpdateData['PAYMENT_LINK_STATUS'] = plStatus;
        }
        if (isBankTransfer) {
          billUpdateData['BANK_TRANSFER_STATUS'] = btStatus;
        }
        if (!isPaymentLink && !isBankTransfer) {
          billUpdateData['PAYMENT_LINK_STATUS'] = plStatus;
          billUpdateData['BANK_TRANSFER_STATUS'] = btStatus;
        }

        // Non-blocking merge so sale confirmation has zero latency and no lag
        FirebaseFirestore.instance
            .collection('BILLS')
            .doc("${billRoute}_$key")
            .set(billUpdateData, SetOptions(merge: true))
            .catchError((e) {
          print("DEBUG: Error updating REFERENCE_CODE and status in BILLS: $e");
        });
      } catch (e) {
        print("DEBUG: Error preparing bill update data: $e");
      }
    }

    if (salesExPro.localSerialNumbers.isNotEmpty) {
      salesExPro.localSerialNumbers
          .removeWhere((serial) => serial.productCategory == "COUPON");

      await salesExPro.allSerialNumbersAdd(
        customerId: widget.customerData.customerId,
        customerName: widget.customerData.customerName,
        customerPhone: widget.customerData.customerPhone,
        route: route,
        routeId: staffRouteId!.first,
        region: widget.customerData.region,
        regionId: widget.customerData.regionId,
        saleDate: DateTime.now().toString(),
        saleDateMilli: DateTime.now().millisecondsSinceEpoch,
      );
    }
    if (salesExPro.multiQRSerialData.isNotEmpty) {
      await salesExPro.addScannedCouponToDb(
        customerId: widget.customerData.customerId,
        customerName: widget.customerData.customerName,
        customerPhone: widget.customerData.customerPhone,
        route: route,
        routeId: staffRouteId!.first,
        region: widget.customerData.region,
        regionId: widget.customerData.regionId,
        saleDate: DateTime.now().toString(),
        saleDateMilli: DateTime.now().millisecondsSinceEpoch,
      );
    }

    // Finalize sold coupon books in COUPONBOOKS
    if (salesExPro.scannedSaleCouponBooks.isNotEmpty) {
      await salesExPro.finalizeScannedCouponBooksSale(
        billId: key,
        customerId: widget.customerData.customerId,
        customerName: widget.customerData.customerName,
        customerPhone: widget.customerData.customerPhone,
        salesmanId: widget.addedById,
      );
    }

    // Burn scanned coupon leaves
    if (salesExPro.scannedRedeemedLeafs.isNotEmpty) {
      await salesExPro.burnAllCurrentScannedLeafs(
        billId: key,
        customerId: widget.customerData.customerId,
        customerName: widget.customerData.customerName,
      );
    }

    // showConfirmationDialog(context);
    salesmanPro.removeCustomerFromFilter(widget.customerData.customerId);
    final categoryProvider =
        Provider.of<SalesmenHomescreenProvider>(context, listen: false);
    categoryProvider.selectCategory("Pending");

    // Force fetch pending customers to update the UI with the correct list
    // if (staffRouteId != null && staffRouteId.isNotEmpty) {
    //   DateTime now = DateTime.now();
    //   DateTime firstDate = DateTime(now.year, now.month, now.day);
    //   DateTime endDate =
    //       firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
    //   String regionId = prefs.getString('regionId') ?? "";
    //   String section = prefs.getString('section') ?? "";
    //
    //   await salesmanPro.fetchSaleBuildings('pending', firstDate, endDate,
    //       staffRouteId.first, route ?? "", regionId, section);
    // }

    Future.delayed(const Duration(seconds: 4), () async {
      salesmanPro.setSaleInProgress(false);
      //
      // if (salesmanPro.selectedPaymentTypes.length == 1 &&
      //     salesmanPro.selectedPaymentTypes.contains("Coupon")
      // )
      if (salesmanPro.selectedPaymentTypes.length == 1 &&
          salesmanPro.selectedPaymentTypes.contains("Coupon") &&
          salesmanPro.isAgreementGenerated == false) {
        if (widget.newfrom == 'CONSUMPTION_PORTAL') {
          Navigator.pop(context);
          return;
        }
        final prefs = await SharedPreferences.getInstance();

        String? userId = prefs.getString('userId');
        String? userName = prefs.getString('userName');
        String? phoneNumber = prefs.getString('phoneNumber');
        String? route = prefs.getString('route');
        String? region = prefs.getString('region');
        String? regionId = prefs.getString('regionId');
        String? jobRole = prefs.getString('job_role');
        String smJobRole = prefs.getString('SM_job_role') ?? '';
        List<String>? routeId = prefs.getStringList('routeId');
        // String jobRole=

        if ((jobRole == "Driver" || smJobRole == "Driver") ||
            (widget.userDesignation == "Driver" &&
                widget.fromWhere == "PHONE_ORDER")) {
          DateTime day = DateTime.now();
          DateTime firstDate = DateTime(day.year, day.month, day.day);
          DateTime endDate = firstDate
              .add(const Duration(hours: 23, seconds: 59, minutes: 59));
          driverPro.fetchSharedToDriverPendingBuilding(
              firstDate, endDate, route!, regionId!);
          pushAndRemoveUntil(
              NavBarScreen_Driver(
                userId: userId!,
                userName: userName!,
                userPhone: phoneNumber!,
                userRouteNumber: route,
                userRegionId: regionId,
                userRegion: region!,
                userDesignation: jobRole!,
                userRouteId: routeId!.first,
              ),
              context);
        } else if (jobRole == "Sales Executive" ||
            (widget.userDesignation == "Sales Executive" &&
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
      } else {
        back(context);
        print(widget.fromWhere);
        print(widget.phoneOrderId);
        print(widget.fromShiftLocation);
        print(widget.userDesignation);
        print(widget.addedByPhone);
        print("invoicescreen............for salesmaan");
        if ((widget.customerData.extraRequestedCount ?? 0) > 0 ||
            (widget.customerData.extraRequestedMFOCCount ?? 0) > 0) {
          salesmanPro.notifyAgreementPdf(true);
        }
        callNextReplacement(
          InvoiceScreenForSalesMan(
            customerData: widget.customerData,
            billId: key,
            totalAmount: salesmanPro.salesDetailsGrandTotal,
            userPhone: widget.addedByPhone,
            fromWhere: widget.fromWhere,
            userDesignation: widget.userDesignation,
            newfrom: widget.newfrom,
          ),
          context,
        );
      }
    });

    salesmanPro.isResendOtpLoader(false);
  }

  String getCustomerTypeForBill(CustomerDetailsModel customer) {
    List<String> types = [];
    if (customer.oneTimeCustomer.trim().toUpperCase() == 'YES') {
      types.add('One Time');
    }
    if (customer.isCreditCustomer.trim().toUpperCase() == 'YES' ||
        customer.approvedCreditCustomer.trim().toUpperCase() == 'YES') {
      types.add('Credit');
    }
    if (customer.isPetBottleCustomer.trim().toUpperCase() == 'YES') {
      types.add('PET Bottle');
    }
    if (types.isNotEmpty) {
      return types.join(', ');
    }
    final cat = customer.classification.trim();
    final catLower = cat.toLowerCase();
    if (catLower.contains('one time') || catLower.contains('one - time')) return 'One Time';
    if (catLower.contains('credit')) return 'Credit';
    if (catLower.contains('pet')) return 'PET Bottle';

    if (customer.customerType.trim().isNotEmpty && customer.customerType.trim() != '-') {
      return customer.customerType.trim();
    }

    return '-';
  }
  Widget buildPaymentCheckbox(
      BuildContext context, String paymentType, String fromWhere) {
    return Consumer<SalesManProvider>(builder: (context32, provider, child) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Transform.scale(
            scale: 1.2,
            child: Checkbox(
              value: provider.selectedPaymentTypes.contains(paymentType),
              activeColor: Colors.blue,
              onChanged: (bool? value) {
                provider.togglePaymentSelection(paymentType);
                // if(!value!){
                //   provider.checkGrandTotalAmount(context,paymentType,customerData);
                // }
                if (!value! && provider.selectedPaymentTypes.length > 1) {
                  provider.checkGrandTotalAmount(
                    context,
                    paymentType,
                    widget.customerData,
                    fromWhere,
                  );
                }
                if (paymentType == 'Coupon') {
                  provider.clearSelectedCoupons();
                  provider.salesDetailsGrandTotalSum(widget.customerData);

                  provider.checkGrandTotalAmount(
                    context,
                    paymentType,
                    widget.customerData,
                    fromWhere,
                  );
                }
                if (paymentType == 'Cash') {
                  if (!value!) {
                    provider.paymentControllers["Cash"]?.clear();
                    provider.checkGrandTotalAmount(
                      context,
                      paymentType,
                      widget.customerData,
                      fromWhere,
                    );
                  }
                }
                if (paymentType == 'Online') {
                  if (value == true) {
                    showBankTransferDialog(context, provider,
                        widget.customerData, widget.fromWhere);
                  } else {
                    provider.bankTransferAmountNew = 0.0;
                    provider.bankTransferTypeNew = null;
                    provider.checkGrandTotalAmount(
                        context, paymentType, widget.customerData, fromWhere);
                  }
                }
                if (paymentType == 'Card') {
                  if (value == true) {
                    showCardPaymentDialog(context, provider,
                        widget.customerData, widget.fromWhere);
                  } else {
                    provider.cardTypeNew = null;
                    provider.checkGrandTotalAmount(
                        context, paymentType, widget.customerData, fromWhere);
                  }
                }
              },
            ),
          ),
          Text(paymentType,
              style:
              const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
        ],
      );
    });
  }

  void showConfirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return PopScope(
            canPop: false,
            child: AlertDialog(
              backgroundColor: Colors.white,
              insetPadding: const EdgeInsets.symmetric(horizontal: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    "assets/images/Comfirm_Successfull.gif",
                    scale: 7,
                  ),
                  const Text(
                    'Successfully Delivered ',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Consumer<SalesManProvider>(
                      builder: (context23, salesmanPro, child) {
                        return Text_Widget(
                          text:
                          'Sale Bottle Count: ${salesmanPro.dsrSaleCount + double.parse(salesmanPro.focSelectedCountCT.text) + double.parse(salesmanPro.mFocSelectedCountCT.text)} ',
                          fontSize: 13,
                          fontweight: FontWeight.w600,
                          color: black1111,
                          textAlign: TextAlign.center,
                        );
                      }),
                  const SizedBox(height: 5),
                  Consumer<SalesManProvider>(
                      builder: (context23, salesmanPro, child) {
                        return Text_Widget(
                          text:
                          'Return Bottle Count: ${salesmanPro.returnDsrAndFocCt.text} ',
                          fontSize: 13,
                          fontweight: FontWeight.w600,
                          color: black1111,
                          textAlign: TextAlign.center,
                        );
                      }),
                  const SizedBox(height: 10),
                  const Text_Widget(
                    text: 'Please verify that the payment has been received.',
                    fontSize: 11,
                    fontweight: FontWeight.w400,
                    color: grey5454,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ));
      },
    );
  }
  //

  Future<List<SelectedCouponModel>?> showMultiCouponDialog(
      BuildContext context,
      List<CouponPurchaseModel> couponList,
      List<SelectedCouponModel> alreadySelected,
      String staffId,
      String? customerTaxCategory,
      SalesManProvider salesManProvider,
      ) {
    TextEditingController countController = TextEditingController();

    CouponPurchaseModel? selectedCoupon;

    // Load previous selections into dialog
    List<SelectedCouponModel> selectedCoupons = alreadySelected
        .map((c) => SelectedCouponModel(
      couponId: c.couponId,
      couponName: c.couponName,
      leafCount: c.leafCount,
      leafPrice: c.leafPrice,
      redeemedCount: c.redeemedCount,
      currentStock: c.currentStock,
      totalLeaf: c.totalLeaf,
    ))
        .toList();

    return showDialog<List<SelectedCouponModel>>(
      context: context,
      barrierDismissible: false,
      builder: (dialogCtx) {
        return StatefulBuilder(
          builder: (dialogCtx, setState) {
            return Dialog(
              backgroundColor: Colors.transparent,
              insetPadding:
              const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xff1E3C72),
                      Color(0xff2A5298),
                      Color(0xff4A90E2),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blue.withOpacity(.35),
                      blurRadius: 30,
                      offset: const Offset(0, 15),
                    ),
                  ],
                ),
                child: Container(
                  margin: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(26),
                    color: const Color(0xffF4F8FF),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Header Icon
                        Container(
                          height: 52,
                          width: 52,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xff3A8DFF),
                                Color(0xff0059D6),
                              ],
                            ),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.blue.withOpacity(.35),
                                blurRadius: 14,
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.confirmation_number_outlined,
                            color: Colors.white,
                            size: 26,
                          ),
                        ),
                        const SizedBox(height: 10),

                        Text_Widget(
                          text: "Select Coupons",
                          fontSize: font16,
                          fontweight: wt600,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "Choose and redeem coupons for this order",
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        const SizedBox(height: 16),

                        // --------------------------
                        // 1. Dropdown - select coupon
                        // --------------------------
                        DropdownButtonFormField<CouponPurchaseModel>(
                          isExpanded: true,
                          decoration: InputDecoration(
                            labelText: "Choose Coupon",
                            labelStyle: TextStyle(
                                fontSize: 13.5,
                                color: Colors.grey.shade700,
                                fontWeight: FontWeight.w500),
                            filled: true,
                            fillColor: Colors.white,
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 12),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide:
                              BorderSide(color: Colors.grey.shade300),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide:
                              BorderSide(color: Colors.grey.shade300),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide: const BorderSide(
                                  color: Color(0xff3A8DFF), width: 1.5),
                            ),
                          ),
                          value: selectedCoupon,
                          items: () {
                            final customerCoupons = couponList
                                .where((c) => c.isCustomerCoupon)
                                .toList();
                            final regionCoupons = couponList
                                .where((c) => !c.isCustomerCoupon)
                                .toList();
                            final List<DropdownMenuItem<CouponPurchaseModel>>
                            items = [];

                            if (customerCoupons.isNotEmpty) {
                              items.add(
                                  const DropdownMenuItem<CouponPurchaseModel>(
                                    enabled: false,
                                    value: null,
                                    child: Text(
                                      "── Customer Coupons ──",
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.blueGrey,
                                          fontSize: 13),
                                    ),
                                  ));
                              for (final coupon in customerCoupons) {
                                items.add(DropdownMenuItem(
                                  value: coupon,
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 8.0),
                                    child: Text(
                                        "${coupon.couponName} (${coupon.price} AED)"),
                                  ),
                                ));
                              }
                            }

                            if (regionCoupons.isNotEmpty) {
                              items.add(
                                  const DropdownMenuItem<CouponPurchaseModel>(
                                    enabled: false,
                                    value: null,
                                    child: Text(
                                      "── Region Coupons ──",
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.blueGrey,
                                          fontSize: 13),
                                    ),
                                  ));
                              for (final coupon in regionCoupons) {
                                items.add(DropdownMenuItem(
                                  value: coupon,
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 8.0),
                                    child: Text(
                                        "${coupon.couponName} (${coupon.price} AED)"),
                                  ),
                                ));
                              }
                            }

                            return items;
                          }(),
                          onChanged: (value) {
                            setState(() {
                              selectedCoupon = value;
                            });
                          },
                        ),

                        const SizedBox(height: 12),

                        // --------------------------------
                        // 2. Enter redeemed count
                        // --------------------------------
                        TextField(
                          controller: countController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            labelText: "Enter No. of Coupons",
                            labelStyle: TextStyle(
                                fontSize: 13.5,
                                color: Colors.grey.shade700,
                                fontWeight: FontWeight.w500),
                            filled: true,
                            fillColor: Colors.white,
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 12),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide:
                              BorderSide(color: Colors.grey.shade300),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide:
                              BorderSide(color: Colors.grey.shade300),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide: const BorderSide(
                                  color: Color(0xff3A8DFF), width: 1.5),
                            ),
                          ),
                        ),

                        const SizedBox(height: 12),

                        // --------------------------------
                        // 3. Add or Update Coupon Button
                        // --------------------------------
                        Consumer<SalesManProvider>(
                            builder: (contextsss, salesManPro, child) {
                              return Container(
                                height: 46,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(14),
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xff3A8DFF),
                                      Color(0xff0059D6),
                                    ],
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.blue.withOpacity(.25),
                                      blurRadius: 10,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: ElevatedButton.icon(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.transparent,
                                    shadowColor: Colors.transparent,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                  ),
                                  icon: const Icon(Icons.add, color: Colors.white),
                                  label: const Text(
                                    "Add Coupon",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14.5,
                                      color: Colors.white,
                                    ),
                                  ),
                                  onPressed: () {
                                    if (selectedCoupon == null ||
                                        countController.text.trim().isEmpty) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                            content: Text(
                                                "Select a coupon and enter count")),
                                      );
                                      return;
                                    }

                                    int qty = int.parse(countController.text);
                                    if (qty <= 0) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                            content: Text(
                                                "Coupon count must be greater than 0")),
                                      );
                                      return; // stop dialog close
                                    }

                                    // -------------------------------
                                    // 1️⃣ Calculate total coupons BEFORE adding
                                    // -------------------------------
                                    int currentTotal = selectedCoupons.fold(
                                      0,
                                          (sum, c) => sum + c.redeemedCount,
                                    );

                                    // If editing an existing coupon → subtract old count
                                    int foundIndex = selectedCoupons.indexWhere(
                                            (e) => e.couponId == selectedCoupon!.id);

                                    int adjustedTotal = currentTotal;
                                    if (foundIndex != -1) {
                                      adjustedTotal -=
                                          selectedCoupons[foundIndex].redeemedCount;
                                    }

                                    // -------------------------------
                                    // 2️⃣ Calculate new total if added
                                    // -------------------------------
                                    int newTotal = adjustedTotal + qty;

                                    // -------------------------------
                                    // 3️⃣ Compare with dsrSaleCount
                                    // -------------------------------
                                    int maxAllowed = salesManPro.dsrSaleCount;

                                    if (newTotal > maxAllowed) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            "Total coupons cannot exceed $maxAllowed (DSR Quantity)",
                                          ),
                                        ),
                                      );
                                      return;
                                    }

                                    //validate the leaf count validation for only customer coupons
                                    // 1 - qty count must be less than or equal used + qty count in the list
                                    if (selectedCoupon!.isCustomerCoupon) {
                                      int totalCurrentStock =
                                          selectedCoupon!.currentStock;
                                      log("totalCurrentStock $totalCurrentStock and qty $qty");

                                      if (qty > totalCurrentStock) {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text(
                                                "You can only redeem ${selectedCoupon!.currentStock} more for this coupon"),
                                          ),
                                        );
                                        return; // stop dialog close
                                      }
                                    }

                                    // -------------------------------
                                    // 4️⃣ Add or update coupon safely
                                    // -------------------------------
                                    if (foundIndex != -1) {
                                      selectedCoupons[foundIndex].redeemedCount =
                                          qty;
                                    } else {
                                      selectedCoupons.add(
                                        SelectedCouponModel(
                                          couponId: selectedCoupon!.id,
                                          couponName: selectedCoupon!.couponName,
                                          leafCount: selectedCoupon!.leafCount,
                                          // leafPrice: selectedCoupon!.price / selectedCoupon!.leafCount,
                                          // leafPrice: salesManProvider.calculateLeafPrice(selectedCoupon!, customerTaxCategory),
                                          // leafPrice: selectedCoupon!.isCustomerCoupon
                                          //     ? (selectedCoupon!.leafCount > 0
                                          //     ? selectedCoupon!.price / selectedCoupon!.leafCount
                                          //     : 0.0)
                                          //     : salesManProvider.calculateLeafPrice(
                                          //     selectedCoupon!, customerTaxCategory),
                                          leafPrice:
                                          salesManProvider.calculateLeafPrice(
                                              selectedCoupon!,
                                              customerTaxCategory),
                                          redeemedCount: qty,
                                          isCustomerCoupon:
                                          selectedCoupon!.isCustomerCoupon,
                                          currentStock:
                                          selectedCoupon!.currentStock,
                                          totalLeaf: selectedCoupon!.totalLeaf,
                                        ),
                                      );
                                    }

                                    setState(() {});

                                    selectedCoupon = null;
                                    countController.clear();
                                  },
                                ),
                              );
                            }),

                        const SizedBox(height: 14),

                        // --------------------------------
                        // 4. Selected Coupon List
                        // --------------------------------
                        Flexible(
                          child: selectedCoupons.isEmpty
                              ? const SizedBox.shrink()
                              : ConstrainedBox(
                            constraints: const BoxConstraints(
                              maxHeight: 180,
                            ),
                            child: ListView.builder(
                              shrinkWrap: true,
                              itemCount: selectedCoupons.length,
                              itemBuilder: (context, index) {
                                final c = selectedCoupons[index];

                                return Container(
                                  margin:
                                  const EdgeInsets.only(bottom: 8),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 14, vertical: 10),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius:
                                    BorderRadius.circular(14),
                                    border: Border.all(
                                        color: Colors.blue.shade100),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black
                                            .withOpacity(0.03),
                                        blurRadius: 8,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        height: 36,
                                        width: 36,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Colors.blue.shade50,
                                        ),
                                        child: const Icon(
                                          Icons
                                              .confirmation_number_outlined,
                                          color: Color(0xff0059D6),
                                          size: 18,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "${c.couponName} × ${c.redeemedCount}",
                                              style: const TextStyle(
                                                fontWeight:
                                                FontWeight.bold,
                                                fontSize: 14,
                                                color: Colors.black87,
                                              ),
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              "Total: ${(c.leafPrice * c.redeemedCount).toStringAsFixed(2)} AED",
                                              style: TextStyle(
                                                fontSize: 12.5,
                                                fontWeight:
                                                FontWeight.w600,
                                                color:
                                                Colors.grey.shade700,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      IconButton(
                                        constraints:
                                        const BoxConstraints(),
                                        padding: EdgeInsets.zero,
                                        icon: const Icon(Icons.delete,
                                            color: Colors.redAccent,
                                            size: 22),
                                        onPressed: () {
                                          setState(() {
                                            selectedCoupons
                                                .removeAt(index);
                                          });
                                        },
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                        ),

                        const SizedBox(height: 16),

                        // --------------------------------
                        // 5. Action Buttons (Cancel / Done)
                        // --------------------------------
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                style: OutlinedButton.styleFrom(
                                  padding:
                                  const EdgeInsets.symmetric(vertical: 13),
                                  side: BorderSide(color: Colors.grey.shade400),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                ),
                                onPressed: () => Navigator.pop(context, null),
                                child: const Text(
                                  "Cancel",
                                  style: TextStyle(
                                    color: Colors.black87,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Container(
                                height: 46,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(14),
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xff3A8DFF),
                                      Color(0xff0059D6),
                                    ],
                                  ),
                                ),
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.transparent,
                                    shadowColor: Colors.transparent,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                  ),
                                  onPressed: () async {
                                    // AUTO-ADD pending coupon if fields are filled
                                    if (selectedCoupon != null &&
                                        countController.text
                                            .trim()
                                            .isNotEmpty) {
                                      int qty = int.tryParse(
                                          countController.text.trim()) ??
                                          0;

                                      // -------------------------------
                                      // 1️⃣ Count must be > 0
                                      // -------------------------------
                                      if (qty <= 0) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                              content: Text(
                                                  "Coupon count must be greater than 0")),
                                        );
                                        return; // Do NOT close the dialog
                                      }

                                      // -------------------------------
                                      // 2️⃣ Total validation (same as Add)
                                      // -------------------------------
                                      int currentTotal = selectedCoupons.fold(
                                        0,
                                            (sum, c) => sum + c.redeemedCount,
                                      );

                                      // Check if this coupon already exists in list
                                      int foundIndex =
                                      selectedCoupons.indexWhere(
                                            (e) => e.couponId == selectedCoupon!.id,
                                      );

                                      int adjustedTotal = currentTotal;

                                      if (foundIndex != -1) {
                                        adjustedTotal -= selectedCoupons[
                                        foundIndex]
                                            .redeemedCount; // subtract old qty
                                      }

                                      int newTotal = adjustedTotal + qty;

                                      int maxAllowed = context
                                          .read<SalesManProvider>()
                                          .dsrSaleCount;

                                      if (newTotal > maxAllowed) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text(
                                                "Total coupons cannot exceed $maxAllowed (DSR Quantity)"),
                                          ),
                                        );
                                        return; // Stop closing dialog
                                      }

                                      //validate the leaf count validation for only customer coupons
                                      // 1 - qty count must be less than or equal used + qty count in the list
                                      if (selectedCoupon!.isCustomerCoupon) {
                                        int totalCurrentStock =
                                            selectedCoupon!.currentStock;
                                        log("totalCurrentStock $totalCurrentStock and qty $qty");

                                        if (qty > totalCurrentStock) {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                  "You can only redeem ${selectedCoupon!.currentStock} more for this coupon"),
                                            ),
                                          );
                                          return; // stop dialog close
                                        }
                                      }
                                      // -------------------------------
                                      // 3️⃣ Add / update the coupon
                                      // -------------------------------
                                      if (foundIndex != -1) {
                                        selectedCoupons[foundIndex]
                                            .redeemedCount = qty;
                                      } else {
                                        selectedCoupons.add(
                                          SelectedCouponModel(
                                            couponId: selectedCoupon!.id,
                                            couponName:
                                            selectedCoupon!.couponName,
                                            leafCount:
                                            selectedCoupon!.leafCount,
                                            leafPrice: salesManProvider
                                                .calculateLeafPrice(
                                                selectedCoupon!,
                                                customerTaxCategory),
                                            redeemedCount: qty,
                                            isCustomerCoupon: selectedCoupon!
                                                .isCustomerCoupon,
                                            currentStock:
                                            selectedCoupon!.currentStock,
                                            totalLeaf:
                                            selectedCoupon!.totalLeaf,
                                          ),
                                        );
                                      }
                                    }

                                    // -------------------------------
                                    // 4️⃣ Close with final list
                                    // -------------------------------
                                    Navigator.pop(context, selectedCoupons);
                                  },
                                  child: const Text(
                                    "Done",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class SalesDetailsBottleServiceAgreement extends StatelessWidget {
  const SalesDetailsBottleServiceAgreement({super.key});

  @override
  Widget build(BuildContext context) {
    final homeProvider =
    Provider.of<SalesmenHomescreenProvider>(context, listen: false);

    List<String> petbottleimage = [
      'assets/petBottles/b200ml.png', // Corrected image names for SE
      'assets/petBottles/b330ml.png',
      "assets/petBottles/b500ml.png",
      "assets/petBottles/b1.5l.png"
    ];
    List<String> bottlename = [
      "200 ml x 1 Carton",
      "330 ml x 24 Pcs",
      "500 ml x 24 Pcs",
      "1.5 Ltr x 12 Pcs",
    ];
    List<String> bottleAmount = ["10", "10", "10", "10"];

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF7F7,
      body: Stack(
        children: [
          Consumer<SalesmenHomescreenProvider>(
            builder: (context, saleValue, child) {
              return Container(
                width: 500,
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                ),
                decoration: BoxDecoration(
                  color: whiteF7F7,
                  borderRadius: BorderRadius.circular(20.0),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      // Pet Bottles Section
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 10),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Row(
                            children: [
                              Text_Widget(
                                text: 'Pet Bottles',
                                fontSize: font12,
                                color: grey5454,
                              ),
                              const Spacer(),
                              IconButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
                                  icon: const Icon(Icons.close,
                                      color: Colors.black, size: 16))
                            ],
                          ),
                        ),
                      ),
                      ListView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: bottlename.length,
                        shrinkWrap: true,
                        itemBuilder: (BuildContext context, int index) {
                          bool isSelected = saleValue
                              .selectedBottlesServiveAgree
                              .contains(index);
                          return InkWell(
                            onTap: () {
                              if (isSelected) {
                                saleValue.removeSelectedBottleServAgree(index);
                              } else {
                                saleValue.addSelectedBottleServiceAgree(index);
                              }
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 10, horizontal: 10),
                              margin: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 5),
                              width: width / 1.1,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                color: isSelected ? blueF3FF : whiteFFFF,
                                border: isSelected
                                    ? Border.all(color: blue3F9D, width: 1)
                                    : null,
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    height: height / 19,
                                    width: width / 8,
                                    margin: const EdgeInsets.only(right: 10),
                                    padding: const EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      boxShadow: const [
                                        BoxShadow(
                                          color: grey0D0D,
                                          blurRadius: 1,
                                          spreadRadius: 1,
                                        ),
                                      ],
                                      color: whiteFFFF,
                                    ),
                                    child: Image.asset(petbottleimage[index]),
                                  ),
                                  Text_Widget(
                                    text: bottlename[index],
                                    fontSize: font13,
                                  ),
                                  const Spacer(),
                                  Text_Widget(
                                    text: '${bottleAmount[index]} AED',
                                    fontSize: font13,
                                  )
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      sizedBoxHT5,
                      SizedBox(
                        width: double.infinity,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 27, vertical: 10),
                          child: PrimaryButton_Widget(
                            text: "Continue",
                            onPressed: (saleValue
                                .selectedBottlesServiveAgree.isNotEmpty)
                                ? () {
                              if (saleValue.selectedBottlesServiveAgree
                                  .contains(0)) {
                                homeProvider.select220mlServiceAgree();
                              }
                              if (saleValue.selectedBottlesServiveAgree
                                  .contains(1)) {
                                homeProvider.select300mlServiceAgree();
                              }
                              if (saleValue.selectedBottlesServiveAgree
                                  .contains(2)) {
                                homeProvider.select500mlServiceAgree();
                              }
                              if (saleValue.selectedBottlesServiveAgree
                                  .contains(3)) {
                                homeProvider.select1LServiceAgree();
                              }
                              saleValue.clearSelections();
                              Navigator.pop(context);
                            }
                                : () {}, // Disable button if nothing is selected
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

Widget buildAgreementSection({
  required BuildContext context,
  required String label,
  required int saleCount,
  required TextEditingController controller,
  required VoidCallback onIncrement,
  required VoidCallback onDecrement,
  required Function(String) onReturnChange,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 10),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("$label Agreement",
            style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Sale'),
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.remove),
                  onPressed: onDecrement,
                ),
                Text(saleCount.toString(),
                    style: const TextStyle(fontSize: 18)),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: onIncrement,
                ),
              ],
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Return'),
            SizedBox(
              width: 80,
              child: TextFormField(
                controller: controller,
                textAlign: TextAlign.center,
                keyboardType: TextInputType.number,
                onChanged: onReturnChange,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  isDense: true,
                  contentPadding: EdgeInsets.all(8),
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

void showEditPriceDialog(BuildContext context, CouponDetailsModel item,
    CustomerDetailsModel customerData) {
  final provider = Provider.of<SalesManProvider>(context, listen: false);

  provider.newPriceController.text = item.couponPrice.toString();

  showDialog(
    context: context,
    builder: (BuildContext dialogContext) {
      return AlertDialog(
        title: Text('Edit Price for ${item.couponName}'),
        content: Consumer<SalesManProvider>(
          builder: (contexts, provider, child) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'Current Price: ${item.couponPrice} AED',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.blueGrey,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'No of Leafs: ${item.leafCount}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.blueGrey,
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: provider.newPriceController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'New Price (AED)',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            );
          },
        ),
        actions: <Widget>[
          TextButton(
            child: const Text('Cancel'),
            onPressed: () {
              provider.clearNewPriceController();
              Navigator.of(dialogContext).pop();
            },
          ),
          TextButton(
            child: const Text('Save',
                style: TextStyle(fontWeight: FontWeight.bold)),
            onPressed: () {
              final newPriceText = provider.newPriceController.text.trim();

              if (double.tryParse(newPriceText) != null) {
                final double newPrice = double.parse(newPriceText);

                // ✔ Update model price
                item.couponPrice = newPrice;
                item.couponOfferPrice = newPrice;

                // Optional: Update offer price also if needed
                // item.couponOfferPrice = newPrice;

                // Notify provider that the list changed
                // provider.notifyListeners();

                provider.salesDetailsGrandTotalSum(customerData);
                provider.clearNewPriceController();
                Navigator.of(dialogContext).pop();
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Please enter a valid number')),
                );
              }
            },
          ),
        ],
      );
    },
  ).then((_) {
    provider.clearNewPriceController();
  });
}

double _getCouponTotal(SalesManProvider pro) {
  final qtyText = pro.paymentControllers['Coupon']?.text.trim() ?? "0";

  final qty = double.tryParse(qtyText) ?? 0.0;
  final leafPrice = double.tryParse(pro.couponLeafPriceController.text) ?? 0.0;

  return qty * leafPrice;
}

Future<void> showBankTransferDialog(
    BuildContext context,
    SalesManProvider provider,
    CustomerDetailsModel customerData,
    String fromWhere,
    ) {
  final List<String> bankTypes = provider.firestoreOnlineTypes.isNotEmpty
      ? provider.firestoreOnlineTypes
      : ['Payment Link', 'Insta Shop', 'Bank Transfer'];
  String? selectedType = provider.bankTransferTypeNew;
  final TextEditingController amountCtrl = TextEditingController(
    text: provider.bankTransferAmountNew > 0
        ? provider.bankTransferAmountNew.toString()
        : '',
  );

  final Map<String, IconData> bankTypeIcons = {
    'Payment Link': Icons.link,
    'Insta Shop': Icons.storefront,
    'Bank Transfer': Icons.account_balance,
  };

  return showDialog(
    context: context,
    barrierDismissible: false,
    builder: (dialogCtx) {
      return StatefulBuilder(
        builder: (dialogCtx, setState) {
          bool showAmountField = provider.selectedPaymentTypes.length > 1;

          return Dialog(
            backgroundColor: Colors.transparent,
            insetPadding:
            const EdgeInsets.symmetric(horizontal: 18, vertical: 5),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                gradient: const LinearGradient(
                  colors: [
                    Color(0xff1E3C72),
                    Color(0xff2A5298),
                    Color(0xff4A90E2),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.withOpacity(.35),
                    blurRadius: 30,
                    offset: const Offset(0, 15),
                  ),
                ],
              ),
              child: Container(
                margin: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(26),
                  color: const Color(0xffF4F8FF),
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(18, 14, 18, 14), // reduced
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Top Icon (reduced)
                      Container(
                        height: 52,
                        width: 52,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [
                              Color(0xff3A8DFF),
                              Color(0xff0059D6),
                            ],
                          ),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.blue.withOpacity(.35),
                              blurRadius: 14,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.account_balance,
                          color: Colors.white,
                          size: 26,
                        ),
                      ),
                      const SizedBox(height: 12), // reduced

                      // Title
                      Text_Widget(
                        text: "Bank Transfer",
                        fontSize: font16,
                        fontweight: wt600,
                      ),
                      const SizedBox(height: 4), // reduced
                      Text(
                        "Choose your preferred payment method",
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const SizedBox(height: 16), // reduced

                      // Section Title
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text_Widget(
                          text: 'Select Payment Method',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                      ),
                      const SizedBox(height: 10), // reduced

                      // Payment Options
                      ...bankTypes.map((t) {
                        final bool isSelected = selectedType == t;
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedType = t;
                            });
                          },
                          child: Container(
                            margin:
                            const EdgeInsets.only(bottom: 10), // reduced
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 12, // reduced
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              gradient: isSelected
                                  ? const LinearGradient(
                                colors: [
                                  Color(0xff3A8DFF),
                                  Color(0xff0059D6),
                                ],
                              )
                                  : const LinearGradient(
                                colors: [
                                  Color(0xffFFFFFF),
                                  Color(0xffEEF5FF),
                                ],
                              ),
                              border: Border.all(
                                color: isSelected
                                    ? Colors.transparent
                                    : Colors.grey.shade300,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: isSelected
                                      ? Colors.blue.withOpacity(.25)
                                      : Colors.black.withOpacity(.05),
                                  blurRadius: 12,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    t,
                                    style: TextStyle(
                                      fontSize: 14.5,
                                      fontWeight: FontWeight.w700,
                                      color: isSelected
                                          ? Colors.white
                                          : Colors.black87,
                                    ),
                                  ),
                                ),
                                Container(
                                  height: 24,
                                  width: 24,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: isSelected
                                        ? Colors.white
                                        : Colors.transparent,
                                    border: Border.all(
                                      color: isSelected
                                          ? Colors.white
                                          : Colors.grey.shade400,
                                    ),
                                  ),
                                  child: isSelected
                                      ? const Icon(
                                    Icons.check,
                                    size: 14,
                                    color: Colors.blue,
                                  )
                                      : null,
                                ),
                              ],
                            ),
                          ),
                        );
                      }),

                      const SizedBox(height: 12), // reduced

                      // Buttons
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 13), // reduced
                                side: BorderSide(color: Colors.grey.shade400),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              onPressed: () {
                                provider.togglePaymentSelection('Online');
                                Navigator.pop(dialogCtx);
                              },
                              child: const Text(
                                "Cancel",
                                style: TextStyle(
                                  color: Colors.black87,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Container(
                              height: 46, // reduced
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xff3A8DFF),
                                    Color(0xff0059D6),
                                  ],
                                ),
                              ),
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.transparent,
                                  shadowColor: Colors.transparent,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                ),
                                onPressed: () {
                                  if (selectedType == null) return;
                                  provider.bankTransferTypeNew = selectedType;
                                  provider.bankTransferAmountNew =
                                  showAmountField
                                      ? (double.tryParse(
                                      amountCtrl.text.trim()) ??
                                      0.0)
                                      : provider.salesDetailsGrandTotal;
                                  provider.checkGrandTotalAmount(
                                    context,
                                    'Online',
                                    customerData,
                                    fromWhere,
                                  );
                                  Navigator.pop(dialogCtx);
                                },
                                child: const Text(
                                  "Confirm",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      );
    },
  );
}

Future<void> showCardPaymentDialog(
    BuildContext context,
    SalesManProvider provider,
    CustomerDetailsModel customerData,
    String fromWhere,
    ) {
  final List<String> cardTypes = provider.firestoreCardTypes.isNotEmpty
      ? provider.firestoreCardTypes
      : ['NETWORK PAYMENT', 'ADCB MERCHANT'];
  String? selectedType = provider.cardTypeNew;

  final Map<String, IconData> cardTypeIcons = {
    'NETWORK PAYMENT': Icons.credit_card,
    'ADCB MERCHANT': Icons.point_of_sale,
  };

  return showDialog(
    context: context,
    barrierDismissible: false,
    builder: (dialogCtx) {
      return StatefulBuilder(
        builder: (dialogCtx, setState) {
          return Dialog(
            backgroundColor: Colors.transparent,
            insetPadding:
            const EdgeInsets.symmetric(horizontal: 18, vertical: 5),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                gradient: const LinearGradient(
                  colors: [
                    Color(0xff1E3C72),
                    Color(0xff2A5298),
                    Color(0xff4A90E2),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.withOpacity(.35),
                    blurRadius: 30,
                    offset: const Offset(0, 15),
                  ),
                ],
              ),
              child: Container(
                margin: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(26),
                  color: const Color(0xffF4F8FF),
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(18, 14, 18, 14),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        height: 52,
                        width: 52,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [
                              Color(0xff3A8DFF),
                              Color(0xff0059D6),
                            ],
                          ),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.blue.withOpacity(.35),
                              blurRadius: 14,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.credit_card,
                          color: Colors.white,
                          size: 26,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text_Widget(
                        text: "Card Payment",
                        fontSize: font16,
                        fontweight: wt600,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Choose your preferred card payment method",
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text_Widget(
                          text: 'Select Card Type',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                      ),
                      const SizedBox(height: 10),
                      ...cardTypes.map((t) {
                        final bool isSelected = selectedType == t;
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedType = t;
                            });
                          },
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 10),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              gradient: isSelected
                                  ? const LinearGradient(
                                colors: [
                                  Color(0xff3A8DFF),
                                  Color(0xff0059D6),
                                ],
                              )
                                  : const LinearGradient(
                                colors: [
                                  Color(0xffFFFFFF),
                                  Color(0xffEEF5FF),
                                ],
                              ),
                              border: Border.all(
                                color: isSelected
                                    ? Colors.transparent
                                    : Colors.grey.shade300,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: isSelected
                                      ? Colors.blue.withOpacity(.25)
                                      : Colors.black.withOpacity(.05),
                                  blurRadius: 12,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    t,
                                    style: TextStyle(
                                      fontSize: 14.5,
                                      fontWeight: FontWeight.w700,
                                      color: isSelected
                                          ? Colors.white
                                          : Colors.black87,
                                    ),
                                  ),
                                ),
                                Container(
                                  height: 24,
                                  width: 24,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: isSelected
                                        ? Colors.white
                                        : Colors.transparent,
                                    border: Border.all(
                                      color: isSelected
                                          ? Colors.white
                                          : Colors.grey.shade400,
                                    ),
                                  ),
                                  child: isSelected
                                      ? const Icon(
                                    Icons.check,
                                    size: 14,
                                    color: Colors.blue,
                                  )
                                      : null,
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                padding:
                                const EdgeInsets.symmetric(vertical: 13),
                                side: BorderSide(color: Colors.grey.shade400),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              onPressed: () {
                                provider.togglePaymentSelection('Card');
                                Navigator.pop(dialogCtx);
                              },
                              child: const Text(
                                "Cancel",
                                style: TextStyle(
                                  color: Colors.black87,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Container(
                              height: 46,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xff3A8DFF),
                                    Color(0xff0059D6),
                                  ],
                                ),
                              ),
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.transparent,
                                  shadowColor: Colors.transparent,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                ),
                                onPressed: () {
                                  if (selectedType == null) return;
                                  provider.cardTypeNew = selectedType;
                                  provider.checkGrandTotalAmount(
                                    context,
                                    'Card',
                                    customerData,
                                    fromWhere,
                                  );
                                  Navigator.pop(dialogCtx);
                                },
                                child: const Text(
                                  "Confirm",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      );
    },
  );
}

bool _hasImage(dynamic img) {
  if (img == null) return false;
  if (img is Uint8List) return img.isNotEmpty;
  if (img is Blob) return img.bytes.isNotEmpty;
  if (img.runtimeType.toString() == 'Blob') {
    try {
      final b = (img as dynamic).bytes;
      if (b is List) return b.isNotEmpty;
    } catch (_) {}
  }
  if (img is List) return img.isNotEmpty;
  if (img is String) return img.trim().isNotEmpty;
  return false;
}

Widget _buildImageWidget(dynamic img, {BoxFit fit = BoxFit.cover}) {
  if (img == null) return const SizedBox();
  if (img is Uint8List) {
    return Image.memory(img, fit: fit, filterQuality: FilterQuality.high);
  }
  if (img is Blob) {
    return Image.memory(img.bytes, fit: fit, filterQuality: FilterQuality.high);
  }
  if (img.runtimeType.toString() == 'Blob') {
    try {
      final bytes = (img as dynamic).bytes;
      if (bytes != null) {
        return Image.memory(Uint8List.fromList(List<int>.from(bytes)),
            fit: fit, filterQuality: FilterQuality.high);
      }
    } catch (_) {}
  }
  if (img is List) {
    try {
      return Image.memory(Uint8List.fromList(List<int>.from(img)),
          fit: fit, filterQuality: FilterQuality.high);
    } catch (_) {}
  }
  if (img is String && img.isNotEmpty) {
    final trimmed = img.trim();
    if (trimmed.startsWith('http')) {
      return Image.network(trimmed,
          fit: fit, errorBuilder: (_, __, ___) => const SizedBox());
    }
    try {
      String cleanBase64 = trimmed;
      if (cleanBase64.contains(',')) {
        cleanBase64 = cleanBase64.split(',').last;
      }
      final decodedBytes = base64Decode(cleanBase64);
      if (decodedBytes.isNotEmpty) {
        return Image.memory(decodedBytes,
            fit: fit, filterQuality: FilterQuality.high);
      }
    } catch (_) {}
  }
  return const SizedBox();
}

void _showImageDialog(BuildContext context, dynamic img,
    {String title = "Transaction Image"}) {
  showDialog(
    context: context,
    barrierColor: Colors.black87,
    builder: (context) {
      return Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.all(20),
        child: Container(
          constraints: const BoxConstraints(
            maxWidth: 700,
            maxHeight: 750,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppBar(
                title: Text(title,
                    style: const TextStyle(color: Colors.black, fontSize: 16)),
                backgroundColor: Colors.white,
                elevation: 0,
                automaticallyImplyLeading: false,
                actions: [
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.black),
                    onPressed: () => Navigator.of(context).pop(),
                  )
                ],
              ),
              Flexible(
                child: InteractiveViewer(
                  panEnabled: true,
                  minScale: 0.5,
                  maxScale: 4.0,
                  child: _buildImageWidget(img, fit: BoxFit.contain),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      );
    },
  );
}