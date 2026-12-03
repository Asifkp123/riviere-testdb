import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Sales%20Executive/models/customerDetailsModel.dart';

import '../Modules/Sales Executive/controller/salesExecutiveProvider.dart';
import '../Modules/Sales Executive/controller/serviceAgreementControllerForSE.dart';
import '../Modules/Sales Executive/views/homeScreen/view/AddEnquiryScreen/AgreementRecieptScreen.dart';
import '../Modules/Salesman/controllers/authProviderForSalesMan.dart';
import '../Modules/Salesman/controllers/salesManProvider.dart';
import '../Modules/Salesman/views/homeScreen/views/phoneOrderScreen/replace_screen.dart';
import '../Providers/MainProvider.dart';
import '../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../Widgets/textWidget/texts_Widget.dart';
import 'SizedBox.dart';
import 'fontSize.dart';
import 'fontWeights.dart';
import 'myColors.dart';
import 'my_functions.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NewAgreementOtpScreenForSalesScreen extends StatelessWidget {
  String callType;
  String phoneNumber,
      customerPhone,
      docId,
      customerId,
      fromWhere,
      userId,
      userName,
      userPhone,
      region,
      regionId,
      route,
      taskId,
      enquiryId;
  bool isFromTask;
  String? newDriverFrom;
  bool isExistingOneTimeCustomer;
  NewAgreementOtpScreenForSalesScreen({
    super.key,
    required this.callType,
    required this.phoneNumber,
    required this.customerPhone,
    required this.docId,
    required this.customerId,
    required this.fromWhere,
    required this.userId,
    required this.userName,
    required this.userPhone,
    required this.region,
    required this.regionId,
    required this.route,
    required this.taskId,
    required this.enquiryId,
    required this.isFromTask,
     this.newDriverFrom,
    this.isExistingOneTimeCustomer = false,
  });

  @override
  Widget build(BuildContext context) {
    print(customerPhone);
    print("adssssssssssssssssssss");
    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle:
          TextStyle(fontSize: font16, color: black0000, fontWeight: wt400),
      decoration: BoxDecoration(
        border: Border.all(color: const Color.fromRGBO(234, 239, 243, 1)),
        borderRadius: BorderRadius.circular(20),
      ),
    );

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: AppBar(
        backgroundColor: whiteFFFF,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.keyboard_arrow_left, color: Colors.black),
        ),
        title: const Text(
          "OTP Verification",
          style: TextStyle(
            color: Colors.black,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ListView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                sizedBoxHT35,
                Container(
                  // color: Colors.red,
                  padding: EdgeInsets.symmetric(horizontal: width / 30),
                  child: Column(
                    children: [
                      Consumer<SalesManProvider>(
                          builder: (context51, salesmanPro, child) {
                        return Text_Widget(
                          text: "Detecting OTP (${salesmanPro.otpValidity} s)",
                          fontSize: font14,
                          fontweight: wt500,
                        );
                      }),
                      sizedBoxHT25,
                      Text_Widget(
                        text:
                            'We have sent a 6-digit password on your mobile number',
                        fontSize: font12,
                        textAlign: TextAlign.center,
                      ),
                      sizedBoxHT8,
                      Text_Widget(
                        text: customerPhone,
                        fontSize: font12,
                        textAlign: TextAlign.center,
                      ),
                      sizedBoxHT25,
                    ],
                  ),
                ),
                Consumer5<
                        SalesExecutiveProvider,
                        SalesManProvider,
                        AuthProviderForSalesMan,
                        MainProvider,
                        ServiceAgreementProviderForSE>(
                    builder: (context23, provider, salesmanPro, authPro,
                        mainPro, agreementPro, child) {
                  return Pinput(
                    autofocus: true,
                    length: 6,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(6)
                    ],
                    defaultPinTheme: defaultPinTheme.copyWith(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(50),
                      ),
                    ),
                    focusedPinTheme: defaultPinTheme.copyWith(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          color: whiteFFFF,
                        )),
                    pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
                    showCursor: true,
                    // onChanged: (String pin) async {
                    //   final timestampMillis =
                    //       DateTime.now().microsecondsSinceEpoch;
                    //   String billId = timestampMillis.toString();
                    //   if (pin.length == 6) {
                    //     mainPro.updateTabHome('Enquiries');
                    //     showCustomBottomSheetAndNavigate(context);
                    //     provider.localSerialNumbers.removeWhere(
                    //             (serial) => serial.productCategory == "COUPON");
                    //     // salesmanPro.verifyNewAgreement(context);
                    //     if (provider.localSerialNumbers.isNotEmpty) {
                    //       await provider.allSerialNumbersAdd(
                    //         customerId: customerId,
                    //         customerName: provider.enquiryCustomerNameCt.text,
                    //         customerPhone: provider.enquiryCustomerPhoneCt.text,
                    //         // customerPhone: phoneNumbers.isNotEmpty ? phoneNumbers.first : '',
                    //         route: route,
                    //         routeId: route,
                    //         region: region,
                    //         regionId: regionId,
                    //         saleDate: DateTime.now().toString(),
                    //         saleDateMilli:
                    //             DateTime.now().millisecondsSinceEpoch,
                    //       );
                    //     }
                    //     if (fromWhere == "EnquiryDetails") {
                    //       print("entered to if condition");
                    //       print(docId);
                    //       print(customerId);
                    //       await provider.addNewCustomerFromEnquiriesList(
                    //         docId,
                    //         customerId,
                    //       );
                    //       await provider.addEnquiryFromContinue(
                    //           docId, customerId, context);
                    //       await provider.addToCustomerOrders(
                    //           docId, customerId, billId);
                    //       print("docId: $docId");
                    //     } else {
                    //       print("entered to els condition");
                    //       List<String> phoneNumbers = provider
                    //           .customerPhoneControllers
                    //           .map((controller) => controller.text.trim())
                    //           .toList();
                    //       await provider.addEnquiry(
                    //         context,
                    //         callType,
                    //         route,
                    //         region,
                    //         regionId,
                    //         userName,
                    //         userId,
                    //         userPhone,
                    //         docId,
                    //         'Continue',
                    //         fromWhere,
                    //         '',
                    //         '',
                    //         isFromTask,
                    //         false,
                    //       );
                    //       await provider.addEnquiryFromContinue(
                    //           docId, customerId, context);
                    //     }
                    //
                    //     Future.delayed(const Duration(seconds: 2), () async {
                    //       final customerDetailsModel = await provider
                    //           .getCustomerDetailsFromEnquiries(docId);
                    //       if (customerDetailsModel != null) {
                    //         // final timestampMillis =
                    //         //     DateTime.now().microsecondsSinceEpoch;
                    //         // String billId = timestampMillis.toString();
                    //         String agreementId = "Nw$billId";
                    //
                    //         print(
                    //             '${provider.selectedCoupons.length}  RMFKMRFRN ');
                    //         await provider.enquiryToBillsFromContinue(
                    //           billId,
                    //           customerDetailsModel,
                    //           taskId,
                    //           provider
                    //               .selectedCoupons, // <-- send list instead of 3 strings
                    //           enquiryId,
                    //           context,
                    //         );
                    //
                    //         String computeCustomerTypeForBill(CustomerDetailsModel customer) {
                    //           List<String> types = [];
                    //           if (customer.oneTimeCustomer.trim().toUpperCase() == 'YES') {
                    //             types.add('One Time');
                    //           }
                    //           if (customer.isCreditCustomer.trim().toUpperCase() == 'YES' ||
                    //               customer.approvedCreditCustomer.trim().toUpperCase() == 'YES') {
                    //             types.add('Credit');
                    //           }
                    //           if (customer.isPetBottleCustomer.trim().toUpperCase() == 'YES') {
                    //             types.add('PET Bottle');
                    //           }
                    //           if (types.isNotEmpty) {
                    //             return types.join(', ');
                    //           }
                    //           final cat = customer.classification.trim();
                    //           final catLower = cat.toLowerCase();
                    //           if (catLower.contains('one time') || catLower.contains('one - time')) return 'One Time';
                    //           if (catLower.contains('credit')) return 'Credit';
                    //           if (catLower.contains('pet')) return 'PET Bottle';
                    //
                    //           if (customer.customerType.trim().isNotEmpty && customer.customerType.trim() != '-') {
                    //             return customer.customerType.trim();
                    //           }
                    //
                    //           return '-';
                    //         }
                    //
                    //         FirebaseFirestore.instance
                    //             .collection('BILLS')
                    //             .doc("${customerDetailsModel.route}_$billId")
                    //             .set({'CUSTOMER_TYPE': computeCustomerTypeForBill(customerDetailsModel)}, SetOptions(merge: true))
                    //             .catchError((_) => Future.value());
                    //         provider.freshCoolerIdInDb();
                    //         List<Map<String, dynamic>> items = [];
                    //         List<Map<String, dynamic>> agreementItems = [];
                    //
                    //         // Fetch standalone cooler price from DB for the specific region
                    //         double dbCoolerPrice = 0.0;
                    //         bool foundCoolerPackage =
                    //             customerDetailsModel.coupons.values.any((v) {
                    //                   final matches = salesmanPro.couponsDataList
                    //                       .where((c) => c.couponId == v.couponId);
                    //                   if (matches.isNotEmpty) {
                    //                     return matches.first.couponProducts
                    //                         .isNotEmpty;
                    //                   }
                    //                   final nameLower = v.name.toLowerCase();
                    //                   return v.couponId == "1774249286458" ||
                    //                       (nameLower.contains("cooler") &&
                    //                           (nameLower.contains("coupon") ||
                    //                               nameLower
                    //                                   .contains("coupen")));
                    //                 }) ??
                    //                 false;
                    //
                    //         if (foundCoolerPackage) {
                    //           try {
                    //             DocumentSnapshot coolerDoc =
                    //                 await FirebaseFirestore.instance
                    //                     .collection('PRODUCTS')
                    //                     .doc('1774249286458')
                    //                     .get();
                    //             if (coolerDoc.exists) {
                    //               Map<String, dynamic> data =
                    //                   coolerDoc.data() as Map<String, dynamic>;
                    //               Map<String, dynamic> regionPrices =
                    //                   data['PRODUCT_PRICE'] ?? {};
                    //               String regionName =
                    //                   customerDetailsModel.region;
                    //
                    //               if (regionPrices.containsKey(regionName)) {
                    //                 dbCoolerPrice = (regionPrices[regionName]
                    //                             ['PRICE'] ??
                    //                         0.0)
                    //                     .toDouble();
                    //               } else if (regionPrices.isNotEmpty) {
                    //                 // Fallback to first available region price if specific region not found
                    //                 dbCoolerPrice =
                    //                     (regionPrices.values.first['PRICE'] ??
                    //                             0.0)
                    //                         .toDouble();
                    //               }
                    //             }
                    //           } catch (e) {
                    //             print("Error fetching live cooler price: $e");
                    //           }
                    //         }
                    //
                    //         final totalRedeemedCouponQty =
                    //             provider.selectedCoupons.fold<int>(
                    //           0,
                    //           (sum, c) => sum + c.redeemedCount,
                    //         );
                    //
                    //         final totalCount = provider.depositQuantity +
                    //             provider.facilityQuantity -
                    //             totalRedeemedCouponQty;
                    //
                    //         final totalWaterPrice =
                    //             provider.waterPrice * totalCount;
                    //         // if(totalCount>0){
                    //         items.add({
                    //           'name': 'Water',
                    //           'type': 'Sale',
                    //           'quantity': totalCount,
                    //           'rate': double.parse(
                    //               provider.enquiryCustomerWaterPriceCt.text),
                    //           // 'rate': customerDetailsModel.currentPrice.toString(),
                    //           'amount': totalWaterPrice.toString(),
                    //         });
                    //         // }
                    //
                    //         /// foc bottles
                    //         if (provider.approvedFocBottles > 0) {
                    //           items.add({
                    //             'name': 'FOC Water',
                    //             'type': 'Facility',
                    //             'quantity': provider.approvedFocBottles,
                    //             'rate': '0.0',
                    //             'amount': '0.0',
                    //           });
                    //         }
                    //
                    //         /// Marketing foc bottles
                    //         if (provider.approvedMarketingFocBottles > 0) {
                    //           items.add({
                    //             'name': 'M-FOC Water',
                    //             'type': 'Facility',
                    //             'quantity':
                    //                 provider.approvedMarketingFocBottles,
                    //             'rate': '0.0',
                    //             'amount': '0.0',
                    //           });
                    //         }
                    //
                    //         /// Pet Bottle FOC
                    //         for (var p in provider.petBottleList) {
                    //           if (p.focCount > 0) {
                    //             final focItem = {
                    //               'name': '${p.productName} (FOC)',
                    //               'type': 'FOC',
                    //               'quantity': p.focCount,
                    //               'rate': '0.0',
                    //               'amount': '0.0',
                    //             };
                    //             items.add(focItem);
                    //           }
                    //         }
                    //
                    //         // -- Five Gallon Bottle Deposit --
                    //         final bottle =
                    //             customerDetailsModel.fiveGallonBottle;
                    //
                    //         if (bottle.deposit != 0) {
                    //           final depositRate =
                    //               provider.fiveGallonBottlePrice;
                    //           final depositAmount =
                    //               bottle.deposit * depositRate;
                    //
                    //           final depositItem = {
                    //             'name': 'Five Gallon Bottle',
                    //             'type': 'Deposit',
                    //             'quantity': bottle.deposit,
                    //             'rate': depositRate.toString(),
                    //             'amount': depositAmount.toString(),
                    //           };
                    //
                    //           items.add(depositItem);
                    //           agreementItems
                    //               .add(depositItem); // Add to agreementItems
                    //         }
                    //
                    //         // -- Five Gallon Bottle Facility --
                    //         int totalFacilityBottles = bottle.facility +
                    //             provider.approvedFocBottles +
                    //             provider.approvedMarketingFocBottles;
                    //         if (totalFacilityBottles > 0) {
                    //           agreementItems.add({
                    //             'name': 'Five Gallon Bottle',
                    //             'type': 'Facility',
                    //             'quantity': totalFacilityBottles,
                    //             'rate': '0.0',
                    //             'amount': '0.0',
                    //           });
                    //         }
                    //         // if (bottle.facility != 0) {
                    //         //   const facilityAmount = 0.0;
                    //         //
                    //         //   final facilityItem = {
                    //         //     'name': 'Five Gallon Bottle',
                    //         //     'type': 'Facility',
                    //         //     'quantity': bottle.facility,
                    //         //     'rate': '0.0',
                    //         //     'amount': facilityAmount.toString(),
                    //         //   };
                    //         //
                    //         //   // items.add(facilityItem);
                    //         //   agreementItems
                    //         //       .add(facilityItem); // Add to agreementItems
                    //         // }
                    //         /// foc bottle
                    //
                    //         // if(provider.approvedFocBottles>0){
                    //         //   agreementItems.add({
                    //         //     'name': 'FOC Bottle',
                    //         //     'type': 'Facility',
                    //         //     'quantity': provider.approvedFocBottles,
                    //         //     'rate': '0.0',
                    //         //     'amount': '0.0',
                    //         //   });
                    //         // }
                    //         //
                    //         // /// Marketing foc bottle
                    //         // if(provider.approvedMarketingFocBottles>0){
                    //         //   agreementItems.add({
                    //         //     'name': 'M-FOC Bottle',
                    //         //     'type': 'Facility',
                    //         //     'quantity': provider.approvedMarketingFocBottles,
                    //         //     'rate': '0.0',
                    //         //     'amount': '0.0',
                    //         //   });
                    //         // }
                    //
                    //         // -- Other Products -
                    //
                    //         if (customerDetailsModel.products.isNotEmpty) {
                    //           customerDetailsModel.products
                    //               .forEach((key, value) {
                    //             final planType = (value.plans == 'Sale' ||
                    //                     value.plans == 'Facility')
                    //                 ? value.plans
                    //                 : 'Sale';
                    //             final amount = value.plans == 'Facility'
                    //                 ? '0.0'
                    //                 : (value.price * value.quantity).toString();
                    //             final rate = value.plans == 'Facility'
                    //                 ? '0.0'
                    //                 : value.price?.toString();
                    //
                    //             final item = {
                    //               'name': value.productName,
                    //               'type': value.productCategory != "Accessories"
                    //                   ? planType
                    //                   : value.plans,
                    //               'quantity': value.quantity,
                    //               'rate': rate,
                    //               'amount': amount,
                    //               'productStatus': value.productStatus,
                    //               'taxType': value.taxType,
                    //             };
                    //
                    //             if (value.productCategory == "Accessories") {
                    //               if (value.plans == 'Sale') {
                    //                 items.add(item);
                    //               } else {
                    //                 agreementItems.add(item);
                    //               }
                    //             } else {
                    //               items.add(item);
                    //             }
                    //           });
                    //         }
                    //
                    //         if (customerDetailsModel.products.isNotEmpty) {
                    //           final purchasedCouponsList = salesmanPro.getSelectedCouponItems();
                    //           double couponPriceVal = 0.0;
                    //           if (purchasedCouponsList.isNotEmpty) {
                    //             for (var coupon in purchasedCouponsList) {
                    //               final isCoolerCoupon = coupon.couponId == "1774249286458" ||
                    //                   salesmanPro.hasCoolerProductInCoupon(coupon.couponProducts);
                    //               final double p = (isCoolerCoupon && dbCoolerPrice > 0)
                    //                   ? dbCoolerPrice
                    //                   : coupon.couponPrice.toDouble();
                    //               if (p > 0) {
                    //                 couponPriceVal = p;
                    //                 break;
                    //               }
                    //             }
                    //           }
                    //
                    //           customerDetailsModel.products
                    //               .forEach((key, value) {
                    //             if (value.productCategory == "Accessories" &&
                    //                 value.plans == 'Sale') {
                    //               double itemRate = (value.productStatus == "COUPON_PRODUCT" && couponPriceVal > 0)
                    //                   ? couponPriceVal
                    //                   : (value.price ?? 0.0);
                    //
                    //               final item = {
                    //                 'name': value.productName,
                    //                 'type': value.plans,
                    //                 'quantity': value.quantity,
                    //                 'rate': itemRate.toString(),
                    //                 'amount': (itemRate * value.quantity)
                    //                     .toString(),
                    //                 'productStatus': value.productStatus,
                    //                 'COUPON_PRICE': couponPriceVal > 0 ? couponPriceVal : null,
                    //               };
                    //
                    //               agreementItems.add(item);
                    //             }
                    //           });
                    //         }
                    //
                    //         /// Add purchased coupons
                    //         final purchasedCoupons =
                    //             salesmanPro.getSelectedCouponItems();
                    //         if (purchasedCoupons.isNotEmpty) {
                    //           for (var coupon in purchasedCoupons) {
                    //             // Robust check: case-insensitive match for "cooler" and "coupon" / "coupen" or specific ID
                    //             final isCoolerCoupon =
                    //                 coupon.couponId == "1774249286458" ||
                    //                     salesmanPro.hasCoolerProductInCoupon(coupon.couponProducts);
                    //
                    //             int qty = coupon.selectedQuantity > 0
                    //                 ? coupon.selectedQuantity
                    //                 : 1;
                    //
                    //             // Use the DB-fetched cooler price if available, otherwise fallback to the selected coupon's price
                    //             final double rateValue =
                    //                 (isCoolerCoupon && dbCoolerPrice > 0)
                    //                     ? dbCoolerPrice
                    //                     : coupon.couponPrice.toDouble();
                    //             final double totalAmount = qty * rateValue;
                    //
                    //             if (isCoolerCoupon) {
                    //               // 1. Add to items (Tax Invoice) using the ORIGINAL coupon name (e.g., J Coupon...)
                    //               if (rateValue > 0) {
                    //                 items.add({
                    //                   'name': coupon
                    //                       .couponName, // Keep original j-coupon name here
                    //                   'type': 'Purchase',
                    //                   'rate': rateValue.toString(),
                    //                   'quantity': qty,
                    //                   'amount': totalAmount.toString(),
                    //                 });
                    //
                    //                 // 2. Add to agreementItems using the "Coupon cooler" name ONLY if no COUPON_PRODUCT item was added
                    //                 bool hasCouponProductInAgreement = agreementItems.any(
                    //                     (item) => item['productStatus'] == "COUPON_PRODUCT" || item['PRODUCT_STATUS'] == "COUPON_PRODUCT");
                    //                 if (!hasCouponProductInAgreement) {
                    //                   agreementItems.add({
                    //                     'name': "Coupon cooler",
                    //                     'type': 'Sale',
                    //                     'rate': rateValue.toString(),
                    //                     'quantity': qty,
                    //                     'amount': totalAmount.toString(),
                    //                   });
                    //                 }
                    //               }
                    //             } else {
                    //               // Regular purchased coupons added to BOTH
                    //               items.add({
                    //                 'name': coupon.couponName,
                    //                 'type': 'Purchase',
                    //                 'rate': rateValue.toString(),
                    //                 'quantity': qty,
                    //                 'amount': totalAmount.toString(),
                    //               });
                    //
                    //               agreementItems.add({
                    //                 'name': coupon.couponName,
                    //                 'type': 'Purchase',
                    //                 'rate': rateValue.toString(),
                    //                 'quantity': qty,
                    //                 'amount': totalAmount.toString(),
                    //               });
                    //             }
                    //           }
                    //         }
                    //
                    //         print(' JFRKJFRF ${provider.saleGrandTotalAmount}');
                    //
                    //         agreementPro.updateIndex(1);
                    //         agreementPro.notifyAgreementPdf(true);
                    //
                    //         // double totalAmount = items.fold(
                    //         //     0.0, (price, item) => price + double.parse(item['amount']) ?? 0.0);
                    //         final String taxCat =
                    //             customerDetailsModel.customerTaxCategory ??
                    //                 "EXCLUDING";
                    //         double totalAmount = items
                    //             .where((item) => !((item['name'] ?? '')
                    //                     .toString()
                    //                     .toLowerCase()
                    //                     .contains('five gallon') &&
                    //                 (item['type'] ?? '')
                    //                         .toString()
                    //                         .toLowerCase() ==
                    //                     'deposit'))
                    //             .fold(0.0, (price, item) {
                    //           double qty = (item['quantity'] is num)
                    //               ? item['quantity'].toDouble()
                    //               : double.tryParse(
                    //                       item['quantity'].toString()) ??
                    //                   0;
                    //           double rate =
                    //               double.tryParse(item['rate'].toString()) ?? 0;
                    //           // double unitPrice =
                    //           //     taxCat == "INCLUDING" ? rate / 1.05 : rate;
                    //           double unitPrice =
                    //           (taxCat == "INCLUDING" &&
                    //               (item['taxType'] ?? '').toString() != "EXCLUDING")
                    //               ? rate / 1.05
                    //               : rate;
                    //           double gross = qty * unitPrice;
                    //           double vat = gross * 0.05;
                    //           return price + gross + vat;
                    //         });
                    //         final prefs = await SharedPreferences.getInstance();
                    //         String? staffPhone = prefs.getString("phoneNumber");
                    //         String? jobRole = prefs.getString("job_role");
                    //         print("jobRoleASDSDASDASD: $jobRole");
                    //
                    //         if (jobRole == "Salesman") {
                    //           String routeDriverId = prefs.getString('routeDriverId') ?? userId;
                    //           print("routeDriverIdasfaSDFASDFASD: $routeDriverId");
                    //           provider.updateFiveGallonStock(
                    //               loginUserId: routeDriverId,
                    //               billId: "${route}_$billId",
                    //               driverId: routeDriverId,
                    //               context: context);
                    //         } else {
                    //           provider.updateFiveGallonStock(
                    //               loginUserId: userId,
                    //               billId: "${route}_$billId",
                    //               context: context);
                    //         }
                    //         // provider.updateFiveGallonStock(
                    //         //     loginUserId: userId,
                    //         //     billId: "${route}_$billId",
                    //         //     context: context);
                    //
                    //         if (provider.multiQRSerialData.isNotEmpty) {
                    //           await provider.addScannedCouponToDb(
                    //             customerId: customerDetailsModel.customerId,
                    //             customerName: customerDetailsModel.customerName,
                    //             customerPhone:
                    //                 customerDetailsModel.customerPhone,
                    //             route: route,
                    //             routeId: customerDetailsModel.routeId,
                    //             region: customerDetailsModel.region,
                    //             regionId: customerDetailsModel.regionId,
                    //             saleDate: DateTime.now().toString(),
                    //             saleDateMilli:
                    //                 DateTime.now().millisecondsSinceEpoch,
                    //           );
                    //         }
                    //         print("agremenettffffff");
                    //         print("ITEMS CHECK: $items");
                    //         callNextReplacement(
                    //           AgreementReceiptScreenSE(
                    //             customerData: customerDetailsModel,
                    //             items: items,
                    //             totalAmount: totalAmount,
                    //             userId: userId,
                    //             userName: userName,
                    //             userPhone: userPhone,
                    //             region: region,
                    //             regionId: regionId,
                    //             route: route,
                    //             loginUserType: '',
                    //             docId: billId,
                    //             staffPhone: staffPhone!,
                    //             agreementItems: agreementItems,
                    //             agreementId: agreementId,
                    //           ),
                    //           context,
                    //         );
                    //       } else {
                    //         ScaffoldMessenger.of(context).showSnackBar(
                    //           const SnackBar(
                    //               content: Text('Customer details not found')),
                    //         );
                    //       }
                    //     });
                    //
                    //
                    //     salesmanPro.isResendOtpLoader(false);
                    //   }
                    // },
                    onChanged: (String pin) async {
                      if (pin.length == 6) {

                        showDialog(
                          context: context,
                          barrierDismissible: false,
                          builder: (ctx) => PopScope(
                            canPop: false,
                            child: Center(
                                child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 5),
                            ),
                          ),
                        );

                        try {
                          final timestampMillis =
                              DateTime.now().microsecondsSinceEpoch;
                          String billId = timestampMillis.toString();

                          mainPro.updateTabHome('Enquiries');
                          provider.localSerialNumbers.removeWhere(
                                  (serial) => serial.productCategory == "COUPON");

                          if (provider.localSerialNumbers.isNotEmpty) {
                            await provider.allSerialNumbersAdd(
                              customerId: customerId,
                              customerName: provider.enquiryCustomerNameCt.text,
                              customerPhone: provider.enquiryCustomerPhoneCt.text,
                              route: route,
                              routeId: route,
                              region: region,
                              regionId: regionId,
                              saleDate: DateTime.now().toString(),
                              saleDateMilli: DateTime.now().millisecondsSinceEpoch,
                            );
                          }


                          if (fromWhere == "EnquiryDetails") {
                            await provider.addNewCustomerFromEnquiriesList(
                              docId,
                              customerId,
                            );
                            await provider.addEnquiryFromContinue(
                                docId, customerId, context);
                            await provider.addToCustomerOrders(
                                docId, customerId, billId);
                          } else {
                            await provider.addEnquiry(
                              context,
                              callType,
                              route,
                              region,
                              regionId,
                              userName,
                              userId,
                              userPhone,
                              docId,
                              'Continue',
                              fromWhere,
                              '',
                              '',
                              isFromTask,
                              false,
                            );
                            await provider.addEnquiryFromContinue(
                                docId, customerId, context);
                          }


                          CustomerDetailsModel? customerDetailsModel =
                          await provider.getCustomerDetailsFromEnquiries(docId);


                          if (customerDetailsModel == null) {
                            await Future.delayed(const Duration(milliseconds: 800));
                            customerDetailsModel =
                            await provider.getCustomerDetailsFromEnquiries(docId);
                          }

                          if (customerDetailsModel != null) {
                            String agreementId = "Nw$billId";


                            await provider.enquiryToBillsFromContinue(
                              billId,
                              customerDetailsModel,
                              taskId,
                              provider.selectedCoupons,
                              enquiryId,
                              context,
                              isExistingOneTimeCustomer:
                                  isExistingOneTimeCustomer,
                            );

                            String computeCustomerTypeForBill(CustomerDetailsModel customer) {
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

                            FirebaseFirestore.instance
                                .collection('BILLS')
                                .doc("${customerDetailsModel.route}_$billId")
                                .set({'CUSTOMER_TYPE': computeCustomerTypeForBill(customerDetailsModel)}, SetOptions(merge: true))
                                .catchError((_) => Future.value());

                            provider.freshCoolerIdInDb();
                            List<Map<String, dynamic>> items = [];
                            List<Map<String, dynamic>> agreementItems = [];

                            double dbCoolerPrice = 0.0;
                            bool foundCoolerPackage =
                                customerDetailsModel.coupons.values.any((v) {
                                  final matches = salesmanPro.couponsDataList
                                      .where((c) => c.couponId == v.couponId);
                                  if (matches.isNotEmpty) {
                                    return matches.first.couponProducts.isNotEmpty;
                                  }
                                  final nameLower = v.name.toLowerCase();
                                  return v.couponId == "1774249286458" ||
                                      (nameLower.contains("cooler") &&
                                          (nameLower.contains("coupon") ||
                                              nameLower.contains("coupen")));
                                }) ??
                                    false;

                            if (foundCoolerPackage) {
                              try {
                                DocumentSnapshot coolerDoc =
                                await FirebaseFirestore.instance
                                    .collection('PRODUCTS')
                                    .doc('1774249286458')
                                    .get();
                                if (coolerDoc.exists) {
                                  Map<String, dynamic> data =
                                  coolerDoc.data() as Map<String, dynamic>;
                                  Map<String, dynamic> regionPrices =
                                      data['PRODUCT_PRICE'] ?? {};
                                  String regionName =
                                      customerDetailsModel.region;

                                  if (regionPrices.containsKey(regionName)) {
                                    dbCoolerPrice = (regionPrices[regionName]['PRICE'] ?? 0.0).toDouble();
                                  } else if (regionPrices.isNotEmpty) {
                                    dbCoolerPrice = (regionPrices.values.first['PRICE'] ?? 0.0).toDouble();
                                  }
                                }
                              } catch (e) {
                                print("Error fetching live cooler price: $e");
                              }
                            }

                            final totalRedeemedCouponQty =
                            provider.selectedCoupons.fold<int>(
                              0,
                                  (sum, c) => sum + c.redeemedCount,
                            );

                            final totalCount = provider.depositQuantity +
                                provider.facilityQuantity -
                                totalRedeemedCouponQty;

                            final totalWaterPrice =
                                provider.waterPrice * totalCount;
                            items.add({
                              'name': 'Water',
                              'type': 'Sale',
                              'quantity': totalCount,
                              'rate': double.parse(
                                  provider.enquiryCustomerWaterPriceCt.text),
                              'amount': totalWaterPrice.toString(),
                            });

                            if (provider.approvedFocBottles > 0) {
                              items.add({
                                'name': 'FOC Water',
                                'type': 'Facility',
                                'quantity': provider.approvedFocBottles,
                                'rate': '0.0',
                                'amount': '0.0',
                              });
                            }

                            if (provider.approvedMarketingFocBottles > 0) {
                              items.add({
                                'name': 'M-FOC Water',
                                'type': 'Facility',
                                'quantity': provider.approvedMarketingFocBottles,
                                'rate': '0.0',
                                'amount': '0.0',
                              });
                            }

                            for (var p in provider.petBottleList) {
                              if (p.focCount > 0) {
                                items.add({
                                  'name': '${p.productName} (FOC)',
                                  'type': 'FOC',
                                  'quantity': p.focCount,
                                  'rate': '0.0',
                                  'amount': '0.0',
                                });
                              }
                            }

                            final bottle = customerDetailsModel.fiveGallonBottle;
                            if (bottle.deposit != 0) {
                              final depositRate = provider.fiveGallonBottlePrice;
                              final depositAmount = bottle.deposit * depositRate;
                              final depositItem = {
                                'name': 'Five Gallon Bottle',
                                'type': 'Deposit',
                                'quantity': bottle.deposit,
                                'rate': depositRate.toString(),
                                'amount': depositAmount.toString(),
                              };
                              items.add(depositItem);
                              agreementItems.add(depositItem);
                            }

                            int totalFacilityBottles = bottle.facility +
                                provider.approvedFocBottles +
                                provider.approvedMarketingFocBottles;
                            if (totalFacilityBottles > 0) {
                              agreementItems.add({
                                'name': 'Five Gallon Bottle',
                                'type': 'Facility',
                                'quantity': totalFacilityBottles,
                                'rate': '0.0',
                                'amount': '0.0',
                              });
                            }

                            if (isExistingOneTimeCustomer) {
                              for (var p in provider.petBottleList.where(
                                  (p) => p.isSelected && p.salesCount > 0)) {
                                final planType = (p.plans == 'Sale' ||
                                        p.plans == 'Facility')
                                    ? p.plans
                                    : 'Sale';
                                final amount = p.plans == 'Facility'
                                    ? '0.0'
                                    : (p.price * p.salesCount).toString();
                                final rate = p.plans == 'Facility'
                                    ? '0.0'
                                    : p.price.toString();

                                items.add({
                                  'name': p.productName,
                                  'type': planType,
                                  'quantity': p.salesCount,
                                  'rate': rate,
                                  'amount': amount,
                                  'productStatus': '',
                                  'taxType': p.taxType.isNotEmpty
                                      ? p.taxType
                                      : (customerDetailsModel
                                              .customerTaxCategory ??
                                          'EXCLUDING'),
                                });
                              }

                              for (var a in provider.accessoriesList.where(
                                  (a) => a.isSelected && a.salesCount > 0)) {
                                if (a.plans == 'Sale') {
                                  items.add({
                                    'name': a.productName,
                                    'type': a.plans,
                                    'quantity': a.salesCount,
                                    'rate': a.price.toString(),
                                    'amount':
                                        (a.price * a.salesCount).toString(),
                                    'productStatus': '',
                                    'taxType': a.taxType.isNotEmpty
                                        ? a.taxType
                                        : (customerDetailsModel
                                                .customerTaxCategory ??
                                            'EXCLUDING'),
                                  });
                                }
                              }
                            } else if (customerDetailsModel.products.isNotEmpty) {
                              customerDetailsModel.products.forEach((key, value) {
                                final planType = (value.plans == 'Sale' || value.plans == 'Facility')
                                    ? value.plans
                                    : 'Sale';
                                final amount = value.plans == 'Facility'
                                    ? '0.0'
                                    : (value.price * value.quantity).toString();
                                final rate = value.plans == 'Facility'
                                    ? '0.0'
                                    : value.price?.toString();

                                final item = {
                                  'name': value.productName,
                                  'type': value.productCategory != "Accessories"
                                      ? planType
                                      : value.plans,
                                  'quantity': value.quantity,
                                  'rate': rate,
                                  'amount': amount,
                                  'productStatus': value.productStatus,
                                  'taxType': value.taxType,
                                };

                                if (value.productCategory == "Accessories") {
                                  if (value.plans == 'Sale') {
                                    items.add(item);
                                  } else {
                                    agreementItems.add(item);
                                  }
                                } else {
                                  items.add(item);
                                }
                              });
                            }

                            if (customerDetailsModel.products.isNotEmpty) {
                              final purchasedCouponsList = salesmanPro.getSelectedCouponItems();
                              double couponPriceVal = 0.0;
                              if (purchasedCouponsList.isNotEmpty) {
                                for (var coupon in purchasedCouponsList) {
                                  final isCoolerCoupon = coupon.couponId == "1774249286458" ||
                                      salesmanPro.hasCoolerProductInCoupon(coupon.couponProducts);
                                  final double p = (isCoolerCoupon && dbCoolerPrice > 0)
                                      ? dbCoolerPrice
                                      : coupon.couponPrice.toDouble();
                                  if (p > 0) {
                                    couponPriceVal = p;
                                    break;
                                  }
                                }
                              }

                              customerDetailsModel.products.forEach((key, value) {
                                if (value.productCategory == "Accessories" && value.plans == 'Sale') {
                                  double itemRate = (value.productStatus == "COUPON_PRODUCT" && couponPriceVal > 0)
                                      ? couponPriceVal
                                      : (value.price ?? 0.0);

                                  final item = {
                                    'name': value.productName,
                                    'type': value.plans,
                                    'quantity': value.quantity,
                                    'rate': itemRate.toString(),
                                    'amount': (itemRate * value.quantity).toString(),
                                    'productStatus': value.productStatus,
                                    'COUPON_PRICE': couponPriceVal > 0 ? couponPriceVal : null,
                                  };
                                  agreementItems.add(item);
                                }
                              });
                            }

                            final purchasedCoupons = salesmanPro.getSelectedCouponItems();
                            if (purchasedCoupons.isNotEmpty) {
                              for (var coupon in purchasedCoupons) {
                                final isCoolerCoupon = coupon.couponId == "1774249286458" ||
                                    salesmanPro.hasCoolerProductInCoupon(coupon.couponProducts);

                                int qty = coupon.selectedQuantity > 0 ? coupon.selectedQuantity : 1;
                                final double rateValue = (isCoolerCoupon && dbCoolerPrice > 0)
                                    ? dbCoolerPrice
                                    : coupon.couponPrice.toDouble();
                                final double totalAmount = qty * rateValue;

                                if (isCoolerCoupon) {
                                  if (rateValue > 0) {
                                    items.add({
                                      'name': coupon.couponName,
                                      'type': 'Purchase',
                                      'rate': rateValue.toString(),
                                      'quantity': qty,
                                      'amount': totalAmount.toString(),
                                    });

                                    bool hasCouponProductInAgreement = agreementItems.any(
                                            (item) => item['productStatus'] == "COUPON_PRODUCT" || item['PRODUCT_STATUS'] == "COUPON_PRODUCT");
                                    if (!hasCouponProductInAgreement) {
                                      agreementItems.add({
                                        'name': "Coupon cooler",
                                        'type': 'Sale',
                                        'rate': rateValue.toString(),
                                        'quantity': qty,
                                        'amount': totalAmount.toString(),
                                      });
                                    }
                                  }
                                } else {
                                  items.add({
                                    'name': coupon.couponName,
                                    'type': 'Purchase',
                                    'rate': rateValue.toString(),
                                    'quantity': qty,
                                    'amount': totalAmount.toString(),
                                  });

                                  agreementItems.add({
                                    'name': coupon.couponName,
                                    'type': 'Purchase',
                                    'rate': rateValue.toString(),
                                    'quantity': qty,
                                    'amount': totalAmount.toString(),
                                  });
                                }
                              }
                            }

                            agreementPro.updateIndex(1);
                            agreementPro.notifyAgreementPdf(true);

                            final String taxCat = customerDetailsModel.customerTaxCategory ?? "EXCLUDING";
                            double totalAmount = items
                                .where((item) => !((item['name'] ?? '').toString().toLowerCase().contains('five gallon') &&
                                (item['type'] ?? '').toString().toLowerCase() == 'deposit'))
                                .fold(0.0, (price, item) {
                              double qty = (item['quantity'] is num)
                                  ? item['quantity'].toDouble()
                                  : double.tryParse(item['quantity'].toString()) ?? 0;
                              double rate = double.tryParse(item['rate'].toString()) ?? 0;
                              double unitPrice = (taxCat == "INCLUDING" &&
                                  (item['taxType'] ?? '').toString() != "EXCLUDING")
                                  ? rate / 1.05
                                  : rate;
                              double gross = qty * unitPrice;
                              double vat = gross * 0.05;
                              return price + gross + vat;
                            });

                            final prefs = await SharedPreferences.getInstance();
                            String? staffPhone = prefs.getString("phoneNumber") ?? '';
                            String? jobRole = prefs.getString("job_role");

                            if (jobRole == "Salesman") {
                              String routeDriverId = prefs.getString('routeDriverId') ?? userId;
                              provider.updateFiveGallonStock(
                                  loginUserId: routeDriverId,
                                  billId: "${route}_$billId",
                                  driverId: routeDriverId,
                                  context: context);
                            } else {
                              provider.updateFiveGallonStock(
                                  loginUserId: userId,
                                  billId: "${route}_$billId",
                                  context: context);
                            }

                            if (provider.multiQRSerialData.isNotEmpty) {
                              await provider.addScannedCouponToDb(
                                customerId: customerDetailsModel.customerId,
                                customerName: customerDetailsModel.customerName,
                                customerPhone: customerDetailsModel.customerPhone,
                                route: route,
                                routeId: customerDetailsModel.routeId,
                                region: customerDetailsModel.region,
                                regionId: customerDetailsModel.regionId,
                                saleDate: DateTime.now().toString(),
                                saleDateMilli: DateTime.now().millisecondsSinceEpoch,
                              );
                            }


                            if (context.mounted) {
                              Navigator.of(context, rootNavigator: true).pop();
                            }


                            if (context.mounted) {
                              callNextReplacement(
                                AgreementReceiptScreenSE(
                                  customerData: customerDetailsModel,
                                  items: items,
                                  totalAmount: totalAmount,
                                  userId: userId,
                                  userName: userName,
                                  userPhone: userPhone,
                                  region: region,
                                  regionId: regionId,
                                  route: route,
                                  loginUserType: '',
                                  docId: billId,
                                  staffPhone: staffPhone,
                                  agreementItems: agreementItems,
                                  agreementId: agreementId,
                                  isExistingOneTimeCustomer:
                                      isExistingOneTimeCustomer,
                                ),
                                context,
                              );
                            }
                          } else {
                            if (context.mounted) {
                              Navigator.of(context, rootNavigator: true).pop();
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Customer details not found. Please retry.'),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            }
                          }
                        } catch (e, st) {
                          print("❌ [OTP ERROR] $e\n$st");
                          if (context.mounted) {
                            Navigator.of(context, rootNavigator: true).pop();
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Error completing agreement: $e'),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        }

                        salesmanPro.isResendOtpLoader(false);
                      }
                    },
                  );
                }),
                sizedBoxHT25,
                // Consumer<SalesManProvider>(
                //     builder: (context21, salesmanPro, child) {
                //   return TextButton(
                //     // onPressed: (){},
                //     onPressed: !salesmanPro.canResendOtp
                //         ? () => salesmanPro.sendOTPForNewAgreement(
                //             context,
                //             phoneNumber,
                //             'ResendOtp',
                //             docId,
                //             customerId,
                //             fromWhere,
                //             userId,
                //             userName,
                //             userPhone,
                //             region,
                //             regionId,
                //             route,
                //             taskId,
                //             isFromTask,
                //             null)
                //         : null,
                //     child: Text(
                //       'Resend OTP',
                //       style: GoogleFonts.poppins(
                //         textStyle: TextStyle(
                //           fontSize: font14,
                //           fontWeight: wt500,
                //           color: blue8ED0,
                //           decoration: TextDecoration.underline,
                //           decorationColor: blue8ED0,
                //           decorationThickness: 2,
                //           decorationStyle: TextDecorationStyle.solid,
                //         ),
                //       ),
                //     ),
                //   );
                // }),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 43.0, left: 25, right: 25),
          child: PrimaryButton_Widget(
            text: "Verify",
            fontSize: 16,
            width: width / 1.15,
            height: height / 17,
            onPressed: () {
              // String agreementText = getAgreementTextForCategory(category);
              // _showCustomBottomSheetAndNavigate(context, agreementText);
            },
          ),
        ),
      ),
    );
  }

  void showCustomBottomSheetAndNavigate(
    BuildContext context,
  ) {
    showModalBottomSheet(
      backgroundColor: Colors.white,
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      isDismissible: true,
      enableDrag: false,
      builder: (BuildContext bottomSheetContext) {
        return SafeArea(
          child: WillPopScope(
            onWillPop: () async => false,
            child: Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      ClipOval(
                        child: Image.asset(
                          'assets/images/Right gif.gif',
                          width: 56,
                          height: 56,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 20),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(
                            text: 'New Agreement Updated!',
                            fontSize: 13,
                            fontweight: wt500,
                            color: black0000,
                          ),
                          Text_Widget(
                            text: 'New agreement has been upgraded',
                            fontSize: 11,
                            fontweight: wt400,
                            color: grey5454,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
